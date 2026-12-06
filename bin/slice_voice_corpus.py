#!/usr/bin/env python3
"""
name: slice_voice_corpus.py
domain: media
purpose: Split Zoom H2n WAV recordings at silence boundaries, transcribe in
         loop-safe windows via whisper-cli, drop "retake" flubs, map takes
         against Tier 2 prompts, emit a recording audit, and export 24 kHz
         mono 16-bit WAV clips + manifest.json for voice model training.
usage: python3 bin/slice_voice_corpus.py --input <wav> --out-dir <dir> [options]
"""

import argparse
import difflib
import json
import pathlib
import re
import subprocess
import sys
import tempfile


DEFAULT_MODEL = "/Users/mike/.local/share/whisper-cpp/models/ggml-large-v3-turbo.bin"
DEFAULT_PROMPTS = "docs/voice-corpus-tier2-prompts.md"
DEFAULT_PROMPT_BIAS = (
    "Mike Hall, just3ws, UGtastic, SCMC, The Sound Above, Ramblin' and Amblin', "
    "Angine de Poitrine, Khn, Klek, Salt Shed, Phalanx Duel, Panoramic View, "
    "WindyCityRails, WebVisions, ChicagoWebConf, scratch that, retake"
)
RETAKE_RE = re.compile(r"\b(retake|scratch that)\b", re.IGNORECASE)


def parse_prompts(prompts_path: pathlib.Path) -> list[dict]:
    """Parse numbered/prefixed prompts and optional [tone] tags from markdown."""
    items = []
    block = ""
    for line in prompts_path.read_text(encoding="utf-8").splitlines():
        mb = re.match(r"^## (Block \d+: .+)$", line)
        if mb:
            block = mb.group(1)
            continue
        mp = re.match(r"^- \*\*([A-Z]?\d+):\*\* (.+)$", line)
        if not mp:
            continue
        pid, raw = mp.group(1), mp.group(2).strip()
        tone = None
        mt = re.match(r"^`\[([^\]]+)\]`\s*(.+)$", raw)
        if mt:
            tone = mt.group(1).strip()
            raw = mt.group(2).strip()
        items.append({"id": pid, "block": block, "tone": tone, "text": raw})
    return items


def normalize_text(text: str) -> str:
    return re.sub(r"[^a-z0-9\s]", "", text.lower()).split()


def similarity(a: str, b: str) -> float:
    ta = " ".join(normalize_text(a))
    tb = " ".join(normalize_text(b))
    if not ta or not tb:
        return 0.0
    return difflib.SequenceMatcher(None, ta, tb).ratio()


def run_silencedetect(wav_path: pathlib.Path, noise_db: str = "-38dB", min_dur: float = 0.85) -> list[tuple[float, float]]:
    res = subprocess.run(
        ["ffmpeg", "-nostats", "-i", str(wav_path), "-af", f"silencedetect=noise={noise_db}:d={min_dur}", "-f", "null", "-"],
        capture_output=True, text=True, check=True,
    )
    silences = []
    cur_start = None
    for line in res.stderr.splitlines():
        m1 = re.search(r"silence_start:\s*([\d.]+)", line)
        if m1:
            cur_start = float(m1.group(1))
        m2 = re.search(r"silence_end:\s*([\d.]+)", line)
        if m2 and cur_start is not None:
            silences.append((cur_start, float(m2.group(1))))
            cur_start = None
    return silences


def probe_duration(wav_path: pathlib.Path) -> float:
    res = subprocess.run(
        ["ffprobe", "-v", "error", "-show_entries", "format=duration", "-of", "default=nw=1:nk=1", str(wav_path)],
        capture_output=True, text=True, check=True,
    )
    return float(res.stdout.strip())


def audio_stats(wav_path: pathlib.Path) -> dict:
    res = subprocess.run(
        ["ffmpeg", "-nostats", "-i", str(wav_path), "-af", "astats=metadata=0:reset=0", "-f", "null", "-"],
        capture_output=True, text=True, check=True,
    )
    peak = None
    rms = None
    for line in res.stderr.splitlines():
        if "Peak level dB:" in line:
            peak = float(line.split(":")[-1].strip())
        elif "RMS level dB:" in line:
            rms = float(line.split(":")[-1].strip())
    return {"peak_db": peak, "rms_db": rms}


def transcribe_windowed(
    wav_16k: pathlib.Path,
    model_path: str,
    window_sec: float,
    work_dir: pathlib.Path,
    prompt_bias: str,
) -> list[dict]:
    dur = probe_duration(wav_16k)
    silences = run_silencedetect(wav_16k)
    splits = [0.0]
    target = window_sec
    for s_start, s_end in silences:
        mid = (s_start + s_end) / 2.0
        if mid >= target:
            splits.append(mid)
            target = mid + window_sec
    splits.append(dur)

    merged = []
    for i in range(len(splits) - 1):
        w_start, w_end = splits[i], splits[i + 1]
        w_wav = work_dir / f"win_{i:03d}.wav"
        w_base = work_dir / f"win_{i:03d}"
        subprocess.run(
            ["ffmpeg", "-y", "-v", "error", "-ss", f"{w_start:.3f}", "-t", f"{w_end - w_start:.3f}",
             "-i", str(wav_16k), "-c:a", "copy", str(w_wav)],
            check=True,
        )
        subprocess.run(
            ["whisper-cli", "-m", model_path, "-f", str(w_wav), "-of", str(w_base),
             "-oj", "-mc", "0", "--prompt", prompt_bias],
            stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, check=True,
        )
        data = json.loads((work_dir / f"win_{i:03d}.json").read_text(encoding="utf-8"))
        for seg in data.get("transcription", []):
            offs = seg.get("offsets", {})
            txt = seg.get("text", "").strip()
            if txt:
                merged.append({
                    "start_sec": round(w_start + offs.get("from", 0) / 1000.0, 3),
                    "end_sec": round(w_start + offs.get("to", 0) / 1000.0, 3),
                    "text": txt,
                })
    return merged


def split_long_segments(
    segments: list[dict],
    wav_16k: pathlib.Path,
    model_path: str,
    work_dir: pathlib.Path,
    prompt_bias: str,
    max_seg_sec: float = 18.0,
) -> list[dict]:
    """Break any Whisper segment > max_seg_sec on >=0.45s silences and re-transcribe."""
    out = []
    sub_idx = 0
    for seg in segments:
        dur = seg["end_sec"] - seg["start_sec"]
        if dur <= max_seg_sec or RETAKE_RE.search(seg["text"]):
            out.append(seg)
            continue
        sub_wav = work_dir / f"long_{sub_idx:03d}.wav"
        sub_idx += 1
        subprocess.run(
            ["ffmpeg", "-y", "-v", "error", "-ss", f"{seg['start_sec']:.3f}", "-t", f"{dur:.3f}",
             "-i", str(wav_16k), "-c:a", "copy", str(sub_wav)],
            check=True,
        )
        silences = run_silencedetect(sub_wav, noise_db="-36dB", min_dur=0.45)
        if not silences:
            out.append(seg)
            continue
        bounds = [0.0]
        for s_start, s_end in silences:
            mid = (s_start + s_end) / 2.0
            if mid - bounds[-1] >= 1.0:
                bounds.append(mid)
        if dur - bounds[-1] >= 0.8:
            bounds.append(dur)
        else:
            bounds[-1] = dur
        for j in range(len(bounds) - 1):
            c_start, c_end = bounds[j], bounds[j + 1]
            c_wav = work_dir / f"sub_{sub_idx:03d}_{j:03d}.wav"
            c_base = work_dir / f"sub_{sub_idx:03d}_{j:03d}"
            subprocess.run(
                ["ffmpeg", "-y", "-v", "error", "-ss", f"{c_start:.3f}", "-t", f"{c_end - c_start:.3f}",
                 "-i", str(sub_wav), "-c:a", "copy", str(c_wav)],
                check=True,
            )
            subprocess.run(
                ["whisper-cli", "-m", model_path, "-f", str(c_wav), "-of", str(c_base),
                 "-oj", "-mc", "0", "--prompt", prompt_bias],
                stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, check=True,
            )
            data = json.loads((work_dir / f"sub_{sub_idx:03d}_{j:03d}.json").read_text(encoding="utf-8"))
            for s in data.get("transcription", []):
                offs = s.get("offsets", {})
                txt = s.get("text", "").strip()
                if txt:
                    out.append({
                        "start_sec": round(seg["start_sec"] + c_start + offs.get("from", 0) / 1000.0, 3),
                        "end_sec": round(seg["start_sec"] + c_start + offs.get("to", 0) / 1000.0, 3),
                        "text": txt,
                    })
    return out


def load_transcript_segments(tx_json: pathlib.Path) -> list[dict]:
    raw = json.loads(tx_json.read_text(encoding="utf-8"))
    if isinstance(raw, list):
        return raw
    segs = []
    for seg in raw.get("transcription", []):
        offs = seg.get("offsets", {})
        txt = seg.get("text", "").strip()
        if txt:
            segs.append({
                "start_sec": round(offs.get("from", 0) / 1000.0, 3),
                "end_sec": round(offs.get("to", 0) / 1000.0, 3),
                "text": txt,
            })
    return segs


def filter_retakes(utterances: list[dict]) -> tuple[list[dict], list[dict]]:
    """Drop any utterance containing 'retake'/'scratch that' and the flub right before it."""
    dropped = []
    kept = []
    for utt in utterances:
        if RETAKE_RE.search(utt["text"]):
            if kept and not RETAKE_RE.search(kept[-1]["text"]):
                flub = kept.pop()
                dropped.append({"reason": "preceded_retake", **flub})
            dropped.append({"reason": "retake_marker", **utt})
            # If the marker itself also included the start of the retry, keep nothing from it.
            continue
        kept.append(utt)
    return kept, dropped


def group_into_takes(segments: list[dict], gap_sec: float = 0.30) -> list[dict]:
    """Merge Whisper sub-segments separated by tiny pauses (< gap_sec) or mid-sentence splits."""
    takes = []
    for seg in segments:
        if RETAKE_RE.search(seg["text"]):
            takes.append(dict(seg))
            continue
        if takes and not RETAKE_RE.search(takes[-1]["text"]):
            gap = seg["start_sec"] - takes[-1]["end_sec"]
            prev_ends_sentence = takes[-1]["text"].rstrip().endswith((".", "!", "?"))
            if gap < gap_sec or (not prev_ends_sentence and gap < 0.70):
                takes[-1]["end_sec"] = max(takes[-1]["end_sec"], seg["end_sec"])
                takes[-1]["text"] = f"{takes[-1]['text']} {seg['text']}".strip()
                continue
        takes.append(dict(seg))
    return takes


def map_takes_to_prompts(takes: list[dict], prompts: list[dict]) -> tuple[list[dict], list[dict]]:
    mapped = []
    unmapped = []
    for take in takes:
        best_score = 0.0
        best_prompt = None
        for p in prompts:
            sc = similarity(take["text"], p["text"])
            if sc > best_score:
                best_score = sc
                best_prompt = p
        dur = round(take["end_sec"] - take["start_sec"], 3)
        entry = {
            **take,
            "duration_sec": dur,
            "match_score": round(best_score, 3),
            "prompt_id": best_prompt["id"] if best_prompt and best_score >= 0.55 else None,
            "prompt_text": best_prompt["text"] if best_prompt and best_score >= 0.55 else None,
            "tone": best_prompt["tone"] if best_prompt and best_score >= 0.55 else None,
            "block": best_prompt["block"] if best_prompt and best_score >= 0.55 else None,
        }
        if entry["prompt_id"] and dur >= 0.6:
            mapped.append(entry)
        else:
            unmapped.append(entry)
    return mapped, unmapped


def main() -> int:
    ap = argparse.ArgumentParser(description="Slice, audit, and export Zoom H2n voice corpus takes.")
    ap.add_argument("--input", nargs="+", required=True, help="One or more source 48 kHz WAV files")
    ap.add_argument("--out-dir", required=True, help="Output dataset directory (creates wavs/ and manifest.json)")
    ap.add_argument("--tx-json", help="Optional pre-computed transcript JSON (single-input mode)")
    ap.add_argument("--prompts", default=DEFAULT_PROMPTS, help="Prompts markdown path")
    ap.add_argument("--model", default=DEFAULT_MODEL, help="whisper.cpp ggml model path")
    ap.add_argument("--window-sec", type=float, default=180.0, help="Target silence-aligned transcription window (sec)")
    ap.add_argument("--sample-rate", type=int, default=24000, help="Output WAV sample rate (Hz)")
    ap.add_argument("--prefix", default="mike_h2n_v2", help="Output clip filename prefix")
    ap.add_argument("--start-index", type=int, default=1, help="Starting clip index")
    ap.add_argument("--audit-only", action="store_true", help="Write audit JSON only without slicing WAV clips")
    args = ap.parse_args()

    src_wavs = [pathlib.Path(p).resolve() for p in args.input]
    out_dir = pathlib.Path(args.out_dir).resolve()
    out_dir.mkdir(parents=True, exist_ok=True)
    prompts = parse_prompts(pathlib.Path(args.prompts))

    all_stats = []
    all_dropped = []
    all_unmapped = []
    by_pid = {}
    superseded = []
    raw_seg_total = 0
    grouped_total = 0

    for src_wav in src_wavs:
        all_stats.append({"file": src_wav.name, **audio_stats(src_wav)})
        if args.tx_json and len(src_wavs) == 1:
            raw_segs = load_transcript_segments(pathlib.Path(args.tx_json))
        else:
            with tempfile.TemporaryDirectory(prefix="slice_voice_") as td:
                td_path = pathlib.Path(td)
                wav16 = td_path / "input_16k.wav"
                subprocess.run(
                    ["ffmpeg", "-y", "-v", "error", "-i", str(src_wav), "-ar", "16000", "-ac", "1", "-c:a", "pcm_s16le", str(wav16)],
                    check=True,
                )
                raw_segs = transcribe_windowed(wav16, args.model, args.window_sec, td_path, DEFAULT_PROMPT_BIAS)
                raw_segs = split_long_segments(raw_segs, wav16, args.model, td_path, DEFAULT_PROMPT_BIAS)

        raw_seg_total += len(raw_segs)
        clean_segs, dropped = filter_retakes(raw_segs)
        grouped = group_into_takes(clean_segs)
        grouped_total += len(grouped)
        mapped, unmapped = map_takes_to_prompts(grouped, prompts)
        all_dropped.extend({"file": src_wav.name, **d} for d in dropped)
        all_unmapped.extend({"file": src_wav.name, **u} for u in unmapped)

        for item in mapped:
            item["source_wav"] = src_wav
            pid = item["prompt_id"]
            if pid in by_pid:
                superseded.append(by_pid[pid])
            by_pid[pid] = item

    final_takes = sorted(by_pid.values(), key=lambda x: (str(x["source_wav"]), x["start_sec"]))
    audit = {
        "sources": [str(p) for p in src_wavs],
        "audio_stats": all_stats,
        "raw_segments": raw_seg_total,
        "grouped_takes": grouped_total,
        "retakes_dropped": len(all_dropped),
        "superseded_duplicates": len(superseded),
        "mapped_unique_prompts": len(final_takes),
        "total_prompts_in_deck": len(prompts),
        "coverage_pct": round(100.0 * len(final_takes) / max(1, len(prompts)), 1),
        "unmapped_count": len(all_unmapped),
        "dropped_samples": all_dropped[:20],
        "unmapped_samples": all_unmapped[:20],
    }
    (out_dir / "audit.json").write_text(json.dumps(audit, indent=2), encoding="utf-8")

    if not args.audit_only:
        wavs_dir = out_dir / "wavs"
        wavs_dir.mkdir(parents=True, exist_ok=True)
        manifest = []
        idx = args.start_index
        for item in final_takes:
            src_wav = item["source_wav"]
            s = max(0.0, item["start_sec"] - 0.12)
            d = (item["end_sec"] - s) + 0.15
            fname = f"{args.prefix}_{idx:04d}.wav"
            out_wav = wavs_dir / fname
            subprocess.run(
                ["ffmpeg", "-y", "-v", "error", "-ss", f"{s:.3f}", "-t", f"{d:.3f}",
                 "-i", str(src_wav), "-ar", str(args.sample_rate), "-ac", "1", "-c:a", "pcm_s16le", str(out_wav)],
                check=True,
            )
            manifest.append({
                "audio_path": f"wavs/{fname}",
                "prompt_id": item["prompt_id"],
                "text": item["prompt_text"],
                "asr_text": item["text"],
                "match_score": item["match_score"],
                "tone": item["tone"],
                "block": item["block"],
                "duration_sec": round(d, 3),
                "source_file": src_wav.name,
                "source_start_sec": item["start_sec"],
                "source_end_sec": item["end_sec"],
            })
            idx += 1
        (out_dir / "manifest.json").write_text(json.dumps(manifest, indent=2), encoding="utf-8")

    print(json.dumps(audit, indent=2))
    return 0


if __name__ == "__main__":
    sys.exit(main())
