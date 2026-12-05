#!/usr/bin/env python3
"""
Two-stage GCC-PHAT FFT audio synchronization:
1. Pre-extract all 4 kHz & 16 kHz WAVs + ffprobe metadata before initializing FFTs.
2. Stage 1: 4 kHz GCC-PHAT across the 74-minute master clock.
3. Stage 2: 16 kHz GCC-PHAT in a +-2s window around the coarse peak.
"""
import json
import subprocess
import sys
from pathlib import Path

import numpy as np
import yaml
from scipy.fft import irfft, next_fast_len, rfft
from scipy.io import wavfile

BASE_DIR = Path.home() / "ai/media-pipeline/just3ws-mike/_external_archive/angine-2026-11-30-supercut"
RAW_DIR = BASE_DIR / "raw"
SCRATCH_DIR = Path("/tmp/angine-supercut")
WAV4_DIR = SCRATCH_DIR / "wav4k"
WAV16_DIR = SCRATCH_DIR / "wav16k"
META_JSON = Path("/tmp/angine_playlist_meta.json")
MASTER_ID = "9z3roD9s6rc"
SR4 = 4000
SR16 = 16000
CHUNK_SEC = 45


def ensure_wav(video_path: Path, wav_path: Path, sr: int, af: str) -> None:
    if wav_path.exists() and wav_path.stat().st_size > 1000:
        return
    subprocess.run(
        [
            "ffmpeg", "-y", "-loglevel", "error",
            "-i", str(video_path),
            "-vn", "-ac", "1", "-ar", str(sr),
            "-af", af,
            "-c:a", "pcm_s16le", str(wav_path),
        ],
        check=True,
    )


def ffprobe_meta(video_path: Path) -> dict:
    out = subprocess.check_output(
        [
            "ffprobe", "-v", "error",
            "-select_streams", "v:0",
            "-show_entries", "stream=width,height,r_frame_rate:format=duration",
            "-of", "json", str(video_path),
        ],
        text=True,
    )
    data = json.loads(out)
    stream = (data.get("streams") or [{}])[0]
    fmt = data.get("format") or {}
    return {
        "width": int(stream.get("width") or 0),
        "height": int(stream.get("height") or 0),
        "fps": stream.get("r_frame_rate", "30/1"),
        "duration": float(fmt.get("duration") or 0.0),
    }


def gcc_phat_coarse(master_fft: np.ndarray, n_fft: int, master_len: int, clip_4k: np.ndarray) -> tuple[float, float]:
    if len(clip_4k) < SR4 * 3:
        return 0.0, 0.0
    clip_fft = rfft(clip_4k, n=n_fft)
    cross = master_fft * np.conj(clip_fft)
    cc = irfft(cross / np.maximum(np.abs(cross), 1e-10), n=n_fft)
    valid_len = master_len - len(clip_4k) + 1
    if valid_len <= 0:
        return 0.0, 0.0
    cc_valid = cc[:valid_len]
    idx = int(np.argmax(cc_valid))
    std = float(np.std(cc_valid)) or 1e-9
    return idx / SR4, float(cc_valid[idx]) / std


def gcc_phat_fine(master_16k: np.ndarray, clip_16k: np.ndarray, coarse_offset: float) -> tuple[float, float]:
    win = min(len(clip_16k), SR16 * 60)
    pad_s = SR16 * 2
    start_m = max(0, int(coarse_offset * SR16) - pad_s)
    end_m = min(len(master_16k), int(coarse_offset * SR16) + win + pad_s)
    m_seg = master_16k[start_m:end_m]
    c_seg = clip_16k[:win]
    if len(m_seg) <= len(c_seg):
        return coarse_offset, 0.0
    n_fft = next_fast_len(len(m_seg) + len(c_seg))
    cross = rfft(m_seg, n=n_fft) * np.conj(rfft(c_seg, n=n_fft))
    cc = irfft(cross / np.maximum(np.abs(cross), 1e-10), n=n_fft)
    valid = cc[: len(m_seg) - len(c_seg) + 1]
    idx = int(np.argmax(valid))
    std = float(np.std(valid)) or 1e-9
    return (start_m + idx) / SR16, float(valid[idx]) / std


def main() -> None:
    WAV4_DIR.mkdir(parents=True, exist_ok=True)
    WAV16_DIR.mkdir(parents=True, exist_ok=True)
    video_files = sorted(RAW_DIR.glob("*.mp4"))
    print(f"Pre-extracting WAVs & metadata for {len(video_files)} files...", flush=True)

    metas = {}
    for vp in video_files:
        vid = vp.stem
        ensure_wav(vp, WAV4_DIR / f"{vid}.wav", SR4, "highpass=f=120,lowpass=f=1600")
        ensure_wav(vp, WAV16_DIR / f"{vid}.wav", SR16, "highpass=f=120,lowpass=f=4000")
        metas[vid] = ffprobe_meta(vp)
    print("All WAVs extracted. Loading master...", flush=True)

    _, m4_raw = wavfile.read(WAV4_DIR / f"{MASTER_ID}.wav")
    _, m16_raw = wavfile.read(WAV16_DIR / f"{MASTER_ID}.wav")
    master_4k = m4_raw.astype(np.float32) / 32768.0
    master_16k = m16_raw.astype(np.float32) / 32768.0

    n_fft = next_fast_len(len(master_4k))
    master_fft = rfft(master_4k, n=n_fft)
    print(f"Master FFT ready ({len(master_4k)} samples @ 4kHz, n_fft={n_fft})", flush=True)

    meta_map = json.loads(META_JSON.read_text()) if META_JSON.exists() else {}
    results = []
    for vp in video_files:
        vid = vp.stem
        info = meta_map.get(vid, {})
        meta = metas[vid]
        entry = {
            "id": vid,
            "title": info.get("title", vid),
            "channel": info.get("channel", "Unknown"),
            "channel_url": f"https://www.youtube.com/channel/{info['channel_id']}" if info.get("channel_id") else "",
            "webpage_url": info.get("webpage_url", f"https://youtu.be/{vid}"),
            "duration": round(meta["duration"], 2),
            "width": meta["width"],
            "height": meta["height"],
            "fps": meta["fps"],
            "is_master": vid == MASTER_ID,
        }

        if vid == MASTER_ID:
            entry.update({"matched": True, "offset_seconds": 0.0, "end_seconds": round(meta["duration"], 2), "z_score": 999.0, "chunks": []})
            results.append(entry)
            print(f"[MASTER   ] {vid} | {entry['duration']:6.1f}s | {entry['channel']} | {entry['title'][:45]}", flush=True)
            continue

        print(f"  -> correlating {vid}...", flush=True)
        _, c4_raw = wavfile.read(WAV4_DIR / f"{vid}.wav")
        _, c16_raw = wavfile.read(WAV16_DIR / f"{vid}.wav")
        if c4_raw.size < SR4 * 3:
            entry.update({"matched": False, "offset_seconds": None, "z_score": 0.0, "chunks": []})
            results.append(entry)
            continue

        clip_4k = c4_raw.astype(np.float32) / 32768.0
        clip_16k = c16_raw.astype(np.float32) / 32768.0

        c_off, c_z = gcc_phat_coarse(master_fft, n_fft, len(master_4k), clip_4k)
        f_off, f_z = gcc_phat_fine(master_16k, clip_16k, c_off)
        best_z = max(c_z, f_z)

        chunks = []
        # If long clip didn't match as a single unbroken take (or is > 4 min), check 45s chunks
        if meta["duration"] > 75 and (best_z < 7.0 or meta["duration"] > 240):
            step16 = CHUNK_SEC * SR16
            step4 = CHUNK_SEC * SR4
            for idx_c, s16 in enumerate(range(0, len(clip_16k) - SR16 * 15, step16)):
                e16 = min(s16 + step16, len(clip_16k))
                s4 = idx_c * step4
                e4 = min(s4 + step4, len(clip_4k))
                co, cz = gcc_phat_coarse(master_fft, n_fft, len(master_4k), clip_4k[s4:e4])
                fo, fz = gcc_phat_fine(master_16k, clip_16k[s16:e16], co)
                chunks.append({
                    "clip_start": round(s16 / SR16, 2),
                    "clip_end": round(e16 / SR16, 2),
                    "master_offset": round(fo, 3),
                    "z_score": round(max(cz, fz), 2),
                })

        matched = best_z >= 7.0 or any(c["z_score"] >= 7.0 for c in chunks)
        entry.update({
            "matched": matched,
            "offset_seconds": round(f_off, 3) if best_z >= 7.0 else None,
            "end_seconds": round(f_off + meta["duration"], 3) if best_z >= 7.0 else None,
            "z_score": round(best_z, 2),
            "chunks": chunks,
        })
        results.append(entry)
        status = "MATCH" if matched else "UNMATCHED"
        print(f"[{status:9s}] {vid} | dur={entry['duration']:6.1f}s | off={str(entry['offset_seconds']):>8s}s | z={best_z:5.1f} | chunks={len(chunks):2d} | {entry['width']}x{entry['height']} | {entry['channel']} | {entry['title'][:38]}", flush=True)

    out_yml = BASE_DIR / "supercut_sync.yml"
    out_yml.write_text(yaml.safe_dump({"master_id": MASTER_ID, "master_duration": round(len(master_16k) / SR16, 2), "videos": results}, sort_keys=False))
    print(f"\nWrote {out_yml}", flush=True)


if __name__ == "__main__":
    main()
