#!/usr/bin/env python3
"""Render the SCMC preview with the configured local model of Mike's voice."""

from pathlib import Path
import re
import shutil
import subprocess

ROOT = Path(__file__).resolve().parent
OUT = Path.home() / "Desktop" / "studio-workbench-2026-12-28" / "words-that-let-us-steer-mike-voice-preview.mp4"
VOICE_REF = Path.home() / "ai/media-pipeline/just3ws-mike/the-sound-above/assets/voice-corpus/h2n-calm-reflective-ref.wav"
FFMPEG = "/opt/homebrew/opt/ffmpeg-full/bin/ffmpeg"
FFPROBE = "/opt/homebrew/opt/ffmpeg-full/bin/ffprobe"
TYPST = "/opt/homebrew/bin/typst"
UVX = "/opt/homebrew/bin/uvx"
MODEL = "mlx-community/chatterbox-turbo-fp16"


def run(command: list[str], *, quiet: bool = False) -> str:
    result = subprocess.run(command, check=False, text=True, capture_output=True)
    if result.returncode:
        detail = (result.stderr or result.stdout)[-3000:]
        raise RuntimeError(f"Command failed ({result.returncode}): {command[0]}\n{detail}")
    return result.stdout.strip()


def duration(path: Path) -> float:
    value = run([
        FFPROBE, "-v", "error", "-show_entries", "format=duration",
        "-of", "default=noprint_wrappers=1:nokey=1", str(path)
    ])
    return float(value)


def clean_chapter(text: str) -> str:
    text = re.sub(r"^\*\*Slide:\*\*.*$", "", text, flags=re.M)
    text = re.sub(r"^\*\*(?:Pause|Take answers|Ask:|Small exercise|Invite).*\*\*$", "", text, flags=re.M)
    text = re.sub(r"^\*\*Take answers.*$", "", text, flags=re.M)
    text = re.sub(r"\[([^\]]+)\]\([^)]*\)", r"\1", text)
    text = re.sub(r"[*`]", "", text)
    return re.sub(r"\n{3,}", "\n\n", text).strip()


def chapters_from_script() -> list[str]:
    script = (ROOT / "live-talk-script.md").read_text()
    body = script.split("## Script and slide cues", 1)[1].split("## Discussion branches", 1)[0]
    raw = re.split(r"^### \d+\. .*?$", body, flags=re.M)
    chapters = [clean_chapter(part) for part in raw if clean_chapter(part)]
    if len(chapters) != 7:
        raise ValueError(f"Expected seven narrated chapters, found {len(chapters)}")
    return chapters


def chunks(text: str, limit: int = 500) -> list[str]:
    sentences = re.split(r"(?<=[.!?])\s+", re.sub(r"\s+", " ", text).strip())
    result: list[str] = []
    current = ""
    for sentence in sentences:
        if len(sentence) > limit:
            raise ValueError(f"A sentence exceeds the narration chunk limit: {sentence[:90]}")
        candidate = f"{current} {sentence}".strip()
        if current and len(candidate) > limit:
            result.append(current)
            current = sentence
        else:
            current = candidate
    if current:
        result.append(current)
    return result


def synthesize(text: str, output_dir: Path, prefix: str) -> Path:
    normalized = output_dir / f"{prefix}-normalized.wav"
    if normalized.is_file() and normalized.stat().st_size > 0:
        return normalized
    for stale in output_dir.glob(f"{prefix}*.wav"):
        if stale != normalized:
            stale.unlink()
    run([
        UVX, "--from", "mlx-audio", "mlx_audio.tts.generate",
        "--model", MODEL,
        "--ref_audio", str(VOICE_REF),
        "--text", text,
        "--output_path", str(output_dir),
        "--file_prefix", prefix,
        "--join_audio",
    ])
    generated = sorted(path for path in output_dir.glob(f"{prefix}*.wav") if not path.name.endswith("-normalized.wav"))
    if len(generated) != 1:
        details = [f"{path.name} ({path.stat().st_size} bytes)" for path in generated]
        raise RuntimeError(f"Expected one WAV for {prefix}, found {len(generated)}: {details}")
    run([
        FFMPEG, "-hide_banner", "-loglevel", "error", "-y", "-i", str(generated[0]),
        "-af", "loudnorm=I=-14:TP=-1.5:LRA=11", "-c:a", "pcm_s16le",
        "-ar", "48000", "-ac", "2", str(normalized),
    ])
    return normalized


def silence(path: Path, seconds: float) -> None:
    run([
        FFMPEG, "-hide_banner", "-loglevel", "error", "-y",
        "-f", "lavfi", "-i", "anullsrc=r=48000:cl=stereo", "-t", f"{seconds:.3f}",
        "-c:a", "pcm_s16le", str(path),
    ])


def concat_audio(paths: list[Path], output: Path, work: Path) -> None:
    listing = work / f"{output.stem}-audio.ffconcat"
    listing.write_text("ffconcat version 1.0\n" + "".join(f"file '{path}'\n" for path in paths))
    run([
        FFMPEG, "-hide_banner", "-loglevel", "error", "-y", "-f", "concat", "-safe", "0",
        "-i", str(listing), "-c:a", "pcm_s16le", "-ar", "48000", "-ac", "2", str(output),
    ])


def main() -> None:
    if not VOICE_REF.is_file():
        raise FileNotFoundError(f"Configured Mike voice reference not found: {VOICE_REF}")

    OUT.parent.mkdir(parents=True, exist_ok=True)
    work = OUT.parent / ".words-that-let-us-steer-work"
    work.mkdir(mode=0o700, parents=True, exist_ok=True)
    work.chmod(0o700)
    render_succeeded = False
    try:
        chapter_audio: list[Path] = []
        chapter_durations: list[float] = []
        gap = work / "gap.wav"
        title_silence = work / "title-silence.wav"
        end_silence = work / "end-silence.wav"
        silence(gap, 0.8)
        silence(title_silence, 3.0)
        silence(end_silence, 3.0)

        for chapter_index, chapter in enumerate(chapters_from_script(), start=1):
            parts: list[Path] = []
            for part_index, text in enumerate(chunks(chapter), start=1):
                prefix = f"chapter-{chapter_index:02d}-part-{part_index:02d}"
                print(f"Synthesizing chapter {chapter_index}/7, part {part_index} ({len(text)} characters)", flush=True)
                parts.append(synthesize(text, work, prefix))

            chapter_path = work / f"chapter-{chapter_index:02d}.wav"
            concat_audio([item for pair in zip(parts, [gap] * len(parts)) for item in pair][:-1], chapter_path, work)
            chapter_audio.append(chapter_path)
            chapter_durations.append(duration(chapter_path))

        final_audio = work / "narration.wav"
        audio_sequence: list[Path] = [title_silence]
        for item in chapter_audio:
            audio_sequence.extend([item, gap])
        audio_sequence.append(end_silence)
        concat_audio(audio_sequence, final_audio, work)

        run([TYPST, "compile", "--root", str(ROOT.parent), "--ppi", "120", str(ROOT / "slides.typ"), str(work / "slide-{n}.png")])
        slides = sorted(work.glob("slide-*.png"), key=lambda item: int(item.stem.split("-")[-1]))
        if len(slides) != 9:
            raise ValueError(f"Expected nine text slides, found {len(slides)}")

        durations = [3.0, *[value + 0.8 for value in chapter_durations], 3.0]
        if len(durations) != len(slides):
            raise ValueError("Slide timing does not match narration chapters")
        slide_list = work / "slides.ffconcat"
        entries = ["ffconcat version 1.0\n"]
        for slide, seconds in zip(slides, durations):
            entries.extend([f"file '{slide}'\n", f"duration {seconds:.3f}\n"])
        entries.append(f"file '{slides[-1]}'\n")
        slide_list.write_text("".join(entries))

        run([
            FFMPEG, "-hide_banner", "-loglevel", "error", "-y",
            "-f", "concat", "-safe", "0", "-i", str(slide_list), "-i", str(final_audio),
            "-map", "0:v:0", "-map", "1:a:0", "-vf", "fps=24,format=yuv420p",
            "-shortest", "-c:v", "libx264", "-preset", "veryfast", "-crf", "19",
            "-c:a", "aac", "-b:a", "192k", "-movflags", "+faststart", str(OUT),
        ])

        render_succeeded = True
        print(f"Rendered {OUT} ({OUT.stat().st_size} bytes)")
    finally:
        if render_succeeded:
            shutil.rmtree(work, ignore_errors=True)


if __name__ == "__main__":
    main()
