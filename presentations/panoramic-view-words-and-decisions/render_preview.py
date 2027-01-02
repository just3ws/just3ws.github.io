#!/usr/bin/env python3
"""Render a voice-model narrated preview MP4 for the Panoramic View rewatch prep."""

from __future__ import annotations

import shutil
import subprocess
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent
SLIDES_TYP = ROOT / "slides.typ"
OUT = ROOT / "panoramic-view-words-and-decisions-preview.mp4"
SAMPLE_FRAME = ROOT / "preview-title-frame.png"

VOICE_REF = Path.home() / "ai/media-pipeline/just3ws-mike/the-sound-above/assets/voice-corpus/h2n-calm-reflective-ref.wav"
FFMPEG = "/opt/homebrew/opt/ffmpeg-full/bin/ffmpeg"
FFPROBE = "/opt/homebrew/opt/ffmpeg-full/bin/ffprobe"
TYPST = "/opt/homebrew/bin/typst"
UVX = "/opt/homebrew/bin/uvx"
MODEL = "mlx-community/chatterbox-turbo-fp16"

NARRATION: list[str] = [
    (
        "This is a narrated synthetic-voice preview for today's Panoramic View rewatch, "
        "using a local voice model conditioned on Mike Hall's voice corpus, not a recording of the live broadcast. "
        "Over the last week and change, several threads pulled together: December twenty-second and twenty-third live stack demos, "
        "the Ruby Fridays essay and ninety-four card engineering deck, and Words That Let Us Steer on Software Craftsmanship with AI. "
        "Stepping back today means pulling Panoramic View apart from lived intuition into clear, isolated concepts."
    ),
    (
        "For years, my habits in production lived ahead of my vocabulary. You learn to squint past green dashboards, "
        "ask awkward questions before touching legacy code, and look behind queues when things feel off. "
        "That leaves a words gap: you have the behavior before you have the name for the behavior. "
        "Without shared handles, every team and every AI session has to guess what the scale zero point is."
    ),
    (
        "First is a shared semantic library anchored by boundary objects. "
        "Product, Operations, Engineering, Support, and AI tools all sit under different pressures and incentives. "
        "You don't need to force everyone into one head. You need mutual awareness of definitions and agreement on what a word points to in the system. "
        "Saying the gateway returned HTTP two hundred and saying checkout settled stay two separate facts, held apart by a concrete boundary object."
    ),
    (
        "Next are actor journeys and decision intersections. Instead of starting with static box diagrams, "
        "follow an actual usage path from start to finish: what a person, partner webhook, worker, or AI agent tries to complete. "
        "Along that path sit decision intersections: validation gates, permissions, queue locks, flags, and state changes. "
        "Mapping real usages through real decisions builds conceptual scaffolding from the paths actually embedded in the system."
    ),
    (
        "Once you track where work enters and where decisions settle, you can spot what the system doesn't tell you about. "
        "In World War Two, Abraham Wald looked at returning bombers and noticed bullet holes across the wings. "
        "He pointed out the armor belonged on the engines and cockpits, because planes hit there never returned to be counted. "
        "HTTP two hundred charts mostly count survivors. Pairing each start with an expected finish exposes silent drops as open pairs."
    ),
    (
        "Trace a tiny checkout example inside one teaching diagram. "
        "First, a usage starts and records an ingress marker. Second, it reaches a decision intersection where the gateway answers HTTP two hundred. "
        "Third, the downstream handoff to settle checkout silently fails. "
        "You didn't need more log volume to catch it. You needed clear words that don't confuse answering a request with completing checkout."
    ),
    (
        "From there, three-account reconciliation puts three views side by side: "
        "the stated narrative people expect, the implemented topology enforced in code and tests, "
        "and the observed runtime behavior with synthetic control probes cleanly isolated from customer traffic. "
        "The tension between any two accounts shows you exactly where a silent drop or drifted assumption lives."
    ),
    (
        "Pre-AI, that conceptual scaffolding kept human teams from talking past each other, slowed tribal knowledge rot, "
        "and exposed blast radius before editing legacy workflows. "
        "With AI collaborators, it becomes the whole foundation. Models move fast and carry zero institutional memory. "
        "Using AI to test definitions, name intersections, and expose missing signals turns speed from silent drift into shared steering."
    ),
    (
        "The meta-commentary essay, launch control cockpit, and updated Panoramic View Labs concepts are all linked for today's live rewatch. "
        "Let's keep our words clear, our maps tied to real usage paths, and our eyes on what the system isn't telling us."
    ),
]


def run(cmd: list[str]) -> None:
    subprocess.run(cmd, check=True)


def probe_duration(path: Path) -> float:
    out = subprocess.check_output(
        [
            FFPROBE,
            "-v",
            "error",
            "-show_entries",
            "format=duration",
            "-of",
            "default=noprint_wrappers=1:nokey=1",
            str(path),
        ],
        text=True,
    ).strip()
    return float(out)


def main() -> None:
    if not VOICE_REF.is_file():
        raise FileNotFoundError(f"Configured voice corpus reference missing: {VOICE_REF}")

    work = Path(tempfile.mkdtemp(prefix="pv-words-preview-"))
    render_succeeded = False
    try:
        # 1. Render Typst slides -> 1920x1080 PNGs
        slide_pattern = work / "slide-{p}.png"
        run([TYPST, "compile", "--root", str(SLIDES_TYP.parent.parent), "--format", "png", "--ppi", "120", str(SLIDES_TYP), str(slide_pattern)])
        slides = sorted(work.glob("slide-*.png"), key=lambda p: int(p.stem.split("-")[1]))
        if len(slides) != len(NARRATION):
            raise RuntimeError(f"Expected {len(NARRATION)} slides, Typst produced {len(slides)}")

        # Save title slide PNG for quick visual inspection
        shutil.copy2(slides[0], SAMPLE_FRAME)

        segments: list[Path] = []
        for idx, (slide_png, script) in enumerate(zip(slides, NARRATION), start=1):
            prefix = f"seg_{idx:02d}"
            run(
                [
                    UVX,
                    "--from",
                    "mlx-audio",
                    "mlx_audio.tts.generate",
                    "--model",
                    MODEL,
                    "--ref_audio",
                    str(VOICE_REF),
                    "--text",
                    script,
                    "--output_path",
                    str(work),
                    "--file_prefix",
                    prefix,
                    "--audio_format",
                    "wav",
                    "--join_audio",
                ]
            )
            candidates = sorted(work.glob(f"{prefix}*.wav"))
            if not candidates:
                raise RuntimeError(f"No WAV output generated for segment {idx}")
            raw_wav = candidates[-1]

            padded_wav = work / f"padded_{idx:02d}.wav"
            run(
                [
                    FFMPEG,
                    "-y",
                    "-i",
                    str(raw_wav),
                    "-af",
                    "aresample=48000,apad=pad_dur=0.65,loudnorm=I=-16:TP=-1.5:LRA=11",
                    "-ac",
                    "1",
                    "-ar",
                    "48000",
                    "-c:a",
                    "pcm_s16le",
                    str(padded_wav),
                ]
            )
            dur = probe_duration(padded_wav)

            seg_mp4 = work / f"part_{idx:02d}.mp4"
            run(
                [
                    FFMPEG,
                    "-y",
                    "-loop",
                    "1",
                    "-framerate",
                    "24",
                    "-i",
                    str(slide_png),
                    "-i",
                    str(padded_wav),
                    "-t",
                    f"{dur:.3f}",
                    "-c:v",
                    "libx264",
                    "-tune",
                    "stillimage",
                    "-pix_fmt",
                    "yuv420p",
                    "-r",
                    "24",
                    "-c:a",
                    "aac",
                    "-b:a",
                    "192k",
                    "-ar",
                    "48000",
                    "-shortest",
                    str(seg_mp4),
                ]
            )
            segments.append(seg_mp4)
            print(f"Segment {idx}/{len(NARRATION)} rendered ({dur:.2f}s)")

        concat_txt = work / "concat.txt"
        concat_txt.write_text(
            "".join(f"file '{seg.as_posix()}'\n" for seg in segments),
            encoding="utf-8",
        )
        run(
            [
                FFMPEG,
                "-y",
                "-f",
                "concat",
                "-safe",
                "0",
                "-i",
                str(concat_txt),
                "-c",
                "copy",
                "-movflags",
                "+faststart",
                str(OUT),
            ]
        )
        total_dur = probe_duration(OUT)
        render_succeeded = True
        print(f"Rendered {OUT} ({OUT.stat().st_size} bytes, {total_dur:.2f}s)")
    finally:
        if render_succeeded:
            shutil.rmtree(work, ignore_errors=True)


if __name__ == "__main__":
    main()
