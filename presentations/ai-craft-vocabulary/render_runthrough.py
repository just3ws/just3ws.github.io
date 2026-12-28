#!/usr/bin/env python3
"""Render the text-first presentation with local macOS synthetic narration."""

from pathlib import Path
import re
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parent
OUT = Path.home() / "Desktop" / "studio-workbench-2026-12-28" / "words-that-let-us-steer-runthrough.mp4"
FFMPEG = "/opt/homebrew/opt/ffmpeg-full/bin/ffmpeg"
TYPST = "/opt/homebrew/bin/typst"

script = (ROOT / "live-talk-script.md").read_text()
body = script.split("## Script and slide cues", 1)[1].split("## Discussion branches", 1)[0]
body = re.sub(r"^\*\*Slide:\*\*.*$", "", body, flags=re.M)
body = re.sub(r"^\*\*Pause.*$", "", body, flags=re.M)
body = re.sub(r"^\*\*Take answers.*$", "", body, flags=re.M)
body = re.sub(r"^\*\*Ask:\*\*", "", body, flags=re.M)
body = re.sub(r"^\*\*Small exercise:\*\*", "", body, flags=re.M)
body = re.sub(r"^\*\*Invite.*$", "", body, flags=re.M)
body = re.sub(r"^### .*\|.*$", "", body, flags=re.M)
body = re.sub(r"[*`]", "", body)
body = re.sub(r"\n{3,}", "\n\n", body).strip()

OUT.parent.mkdir(parents=True, exist_ok=True)
with tempfile.TemporaryDirectory(prefix="ai-craft-runthrough-") as temp:
    temp = Path(temp)
    text_path = temp / "narration.txt"
    aiff_path = temp / "narration.aiff"
    audio_path = temp / "narration.wav"
    text_path.write_text(body)
    subprocess.run(["/usr/bin/say", "-v", "Samantha", "-r", "176", "-f", str(text_path), "-o", str(aiff_path)], check=True)
    subprocess.run([FFMPEG, "-hide_banner", "-loglevel", "error", "-y", "-i", str(aiff_path), "-af", "loudnorm=I=-16:TP=-1.5:LRA=9", "-ar", "48000", "-ac", "2", str(audio_path)], check=True)
    subprocess.run([TYPST, "compile", "--ppi", "120", str(ROOT / "slides.typ"), str(temp / "slide-{n}.png")], check=True)
    slides = sorted(temp.glob("slide-*.png"), key=lambda p: int(p.stem.split("-")[-1]))
    durations = [max(1.0, len(body) / len(slides) / 13.5)] * len(slides)
    concat = temp / "slides.txt"
    concat.write_text("".join(f"file '{slide}'\nduration {duration:.2f}\n" for slide, duration in zip(slides, durations)) + f"file '{slides[-1]}'\n")
    subprocess.run([
        FFMPEG, "-hide_banner", "-loglevel", "error", "-y", "-f", "concat", "-safe", "0", "-i", str(concat),
        "-i", str(audio_path), "-map", "0:v:0", "-map", "1:a:0", "-vf", "fps=12,format=yuv420p",
        "-af", "apad", "-shortest", "-c:v", "libx264", "-preset", "veryfast", "-crf", "19",
        "-c:a", "aac", "-b:a", "192k", "-movflags", "+faststart", str(OUT)
    ], check=True)
print(OUT)
