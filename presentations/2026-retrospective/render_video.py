#!/usr/bin/env python3
"""Compile Typst slides, generate Chatterbox Turbo voice narration, and render 1080p H.264 rewatch video."""

from __future__ import annotations

import json
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parent
BUILD_DIR = ROOT / "build"
SLIDES_DIR = BUILD_DIR / "slides"
AUDIO_DIR = BUILD_DIR / "audio"
SEGMENTS_DIR = BUILD_DIR / "segments"

TYP_FILE = ROOT / "slides.typ"
OUT_VIDEO = ROOT / "2026-retrospective-rewatch.mp4"
REF_AUDIO = Path.home() / "ai/media-pipeline/just3ws-mike/the-sound-above/assets/voice-corpus/h2n-calm-reflective-ref.wav"
TTS_MODEL = "mlx-community/chatterbox-turbo-fp16"

NARRATION = [
    (
        "Slide 01 - Introduction",
        "Welcome to the 2026 Retrospective Rewatch. This narration uses Chatterbox Turbo voice synthesis "
        "matched to my voice corpus, not a live camera capture. Today I am rewinding to January 2026 "
        "using verified git history, ninety-six dated essays, and two hundred seventy-three videos "
        "to trace where we actually started and where we landed entering 2027.",
    ),
    (
        "Slide 02 - Calendar Bias",
        "If you only look at the last week of December 2026, Panoramic View Labs, ninety-four engineering cards, "
        "and 4D telemetry maps look like an overnight machine. That is survivorship bias on a calendar. "
        "Auditing sixty-seven repositories across the year shows every quarter forced one habit: "
        "replace fluent guesswork with primary artifacts and inspectable boundaries.",
    ),
    (
        "Slide 03 - Q1 Baseline",
        "In January 2026, there was no grand AI framework. Fifteen site commits writing career history, "
        "cleaning up my editor config, and setting down resume print layouts came first. "
        "Then on February 9, Phalanx Duel started from a card game Conrad and I played at the table, "
        "forcing implicit habits into deterministic TypeScript rules and later Z3 proofs.",
    ),
    (
        "Slide 04 - Q2 Tokens & Truth",
        "On April 4, my first essay of the year, The Sound of Tokens, compared 1980s arcades flashing "
        "insert token to continue with coding agents stopping mid-flight. In May, auditing transcripts across "
        "two hundred and seven UGtastic interviews showed how fast models invent domain names "
        "whenever you skip verifying against primary audio.",
    ),
    (
        "Slide 05 - Q3 Seams & 4% Drops",
        "August brought four hundred fourteen commits and thirty essays: Chicago craft history, "
        "System Cartography across seven seams, and Restoring a Hidden Four Percent on August 30. "
        "Healthy HTTP two hundred logs hid Rails session cookies silently overflowing four thousand ninety-six bytes. "
        "Dashboards only see what the schema remembers to count.",
    ),
    (
        "Slide 06 - Q4 Physics Over Plausibility",
        "In October, nondeterministic hype hit physics. Ramblin' and Amblin' started October 9 under "
        "three hundred forty-five kilovolt power lines. An assistant swore the audio hum was quartz clock drift, "
        "until local spectrum plots showed sixty-hertz harmonics and produced dehum. "
        "Then media-pipeline and ztranscribe made intake and Whisper inspectable local pipelines.",
    ),
    (
        "Slide 07 - Doing It Scared",
        "On November 8, Doing It Scared ended sixteen years of hiding behind separate brand umbrellas "
        "like UGtastic and WHOIS Tech Community. Consolidating everything publicly under just3ws.com "
        "opened the door for The Sound Above Episode 1 on November 22 and unified telemetry across the whole workbench.",
    ),
    (
        "Slide 08 - December Convergence",
        "December connected those threads fast: Tea Leaves, Runes, and the Elephant on December 5, "
        "4D Orbit on December 15, launching Panoramic View Labs on December 22, proving silent four percent drops "
        "live on December 23, and publishing ninety-four flashcards plus Words That Let Us Steer on December 28.",
    ),
    (
        "Slide 09 - New Year's Eve Ontology",
        "On New Year's Eve I stepped back live for forty-eight minutes to name the connective vocabulary "
        "earlier demos skipped: Shared Semantic Libraries, rolling-ollie Actor Journeys, Decision Intersections, "
        "and Negative Space. Pairing that with Signal and Noise ontology videos produced the "
        "interactive Perspective Lab and a recursive episode loop for 2027.",
    ),
    (
        "Slide 10 - Open 2027 Ledger",
        "Entering 2027, we leave the unfinished seams visible on purpose: concept catalogs still overlap across repos, "
        "stewardship roles stay open, and background cloud workers still need permission care. "
        "Every research plan link and rewatch asset sits in the episode workbench. "
        "Until next time, keep your feedback loops fast, and your code humane.",
    ),
]


def run(cmd: list[str]) -> str:
    res = subprocess.run(cmd, check=True, text=True, capture_output=True)
    return res.stdout


def probe_duration(media_path: Path) -> float:
    out = run([
        "ffprobe", "-v", "error", "-show_entries", "format=duration",
        "-of", "json", str(media_path),
    ])
    return float(json.loads(out)["format"]["duration"])


def main() -> None:
    if not REF_AUDIO.exists():
        raise FileNotFoundError(f"Missing reference audio: {REF_AUDIO}")

    SLIDES_DIR.mkdir(parents=True, exist_ok=True)
    AUDIO_DIR.mkdir(parents=True, exist_ok=True)
    SEGMENTS_DIR.mkdir(parents=True, exist_ok=True)

    for old in SLIDES_DIR.glob("slide-*.png"):
        old.unlink()
    for old in AUDIO_DIR.glob("*"):
        old.unlink()
    for old in SEGMENTS_DIR.glob("*"):
        old.unlink()

    print("1/4 Compiling Typst slides -> PNG (1920x1080 @ 120 ppi)...")
    subprocess.run([
        "typst", "compile", "--root", str(ROOT.parent), str(TYP_FILE), str(SLIDES_DIR / "slide-{0p}.png"),
        "--format", "png", "--ppi", "120",
    ], check=True)

    slide_pngs = sorted(SLIDES_DIR.glob("slide-*.png"))
    if len(slide_pngs) != len(NARRATION):
        raise RuntimeError(f"Slide/narration count mismatch: {len(slide_pngs)} PNGs vs {len(NARRATION)} scripts")

    concat_list = BUILD_DIR / "concat.txt"
    concat_entries: list[str] = []

    print(f"2/4 Synthesizing {len(NARRATION)} slides via Chatterbox Turbo...")
    for idx, (label, text) in enumerate(NARRATION, start=1):
        prefix = f"slide_{idx:02d}"
        raw_wav = AUDIO_DIR / f"{prefix}_raw.wav"
        norm_wav = AUDIO_DIR / f"{prefix}_norm.wav"
        seg_mp4 = SEGMENTS_DIR / f"{prefix}.mp4"
        png = slide_pngs[idx - 1]

        print(f"  -> {label} ({len(text.split())} words)")
        subprocess.run([
            "uvx", "--from", "mlx-audio", "mlx_audio.tts.generate",
            "--model", TTS_MODEL,
            "--text", text,
            "--ref_audio", str(REF_AUDIO),
            "--audio_format", "wav",
            "--join_audio",
            "--output_path", str(AUDIO_DIR),
            "--file_prefix", f"{prefix}_gen",
        ], check=True)

        candidates = sorted(AUDIO_DIR.glob(f"{prefix}_gen*.wav"))
        if not candidates:
            raise FileNotFoundError(f"No wav generated for {prefix}")
        candidates[-1].rename(raw_wav)

        subprocess.run([
            "ffmpeg", "-y", "-v", "error",
            "-i", str(raw_wav),
            "-af", "aresample=48000,apad=pad_dur=0.65,loudnorm=I=-16:TP=-1.5:LRA=11",
            "-ar", "48000", "-ac", "1",
            str(norm_wav),
        ], check=True)

        dur = probe_duration(norm_wav)
        subprocess.run([
            "ffmpeg", "-y", "-v", "error",
            "-loop", "1", "-framerate", "24", "-i", str(png),
            "-i", str(norm_wav),
            "-t", f"{dur:.3f}",
            "-c:v", "libx264", "-preset", "medium", "-tune", "stillimage",
            "-pix_fmt", "yuv420p", "-r", "24",
            "-c:a", "aac", "-b:a", "192k", "-ar", "48000",
            str(seg_mp4),
        ], check=True)
        concat_entries.append(f"file '{seg_mp4.resolve()}'")

    concat_list.write_text("\n".join(concat_entries) + "\n", encoding="utf-8")

    print("3/4 Concatenating 1080p MP4 with faststart...")
    subprocess.run([
        "ffmpeg", "-y", "-v", "error",
        "-f", "concat", "-safe", "0", "-i", str(concat_list),
        "-c", "copy", "-movflags", "+faststart",
        str(OUT_VIDEO),
    ], check=True)

    print("4/4 Auditing final container...")
    probe = run([
        "ffprobe", "-v", "error", "-show_entries",
        "format=duration,size:stream=codec_type,codec_name,width,height,r_frame_rate,sample_rate",
        "-of", "json", str(OUT_VIDEO),
    ])
    print(probe)


if __name__ == "__main__":
    main()
