#!/usr/bin/env python3
"""Build the 2026 Supercut of Supercuts (1080p 30fps, 48kHz stereo AAC, -16 LUFS).

Uses /Volumes/Dock_1TB/retrospective-2026-supercut/ for all scratch downloads and
intermediate renders to keep internal NVMe storage free.
"""

from __future__ import annotations

import json
import subprocess
from dataclasses import dataclass
from pathlib import Path

ROOT = Path(__file__).resolve().parent
WORK = Path("/Volumes/Dock_1TB/retrospective-2026-supercut")
CARDS_DIR = WORK / "cards"
RAW_DIR = WORK / "raw"
OVERLAYS_DIR = WORK / "overlays"
SEGS_DIR = WORK / "segments"
OUT_VIDEO = WORK / "2026-supercut-of-supercuts.mp4"
CHAPTERS_TXT = WORK / "chapters.txt"
MONTAGES = Path("/Users/mike/github.com/just3ws/media-pipeline/storage/clip_montages")


@dataclass
class CardItem:
    card_num: int
    duration: float
    chapter_title: str


@dataclass
class ClipItem:
    slug: str
    source_kind: str  # "local" or "youtube"
    source: str       # relative path under MONTAGES or YouTube ID
    start: str | None
    end: str | None
    badge_kicker: str
    badge_title: str
    side_notes: str
    chapter_title: str | None = None


TIMELINE: list[CardItem | ClipItem] = [
    CardItem(1, 6.0, "2026 Supercut of Supercuts: Overview"),

    CardItem(2, 5.5, "Ch 1: zdots, just3ws.github.io, Resume & Retired wwworkremote"),
    ClipItem(
        "01_duckdb_sqlite_local", "local",
        "duckdb-sqlite-local-20261126/duckdb-sqlite-local-20261126.mp4", None, None,
        "Ramblin' & Amblin' · Nov 26, 2026",
        "Local Data Lake with DuckDB & SQLite",
        "zdots (2,210 commits) + just3ws.github.io (2,360 commits) form the local-first data and resume foundation.",
    ),
    ClipItem(
        "02_system_handoffs", "local",
        "system-handoffs-20261126/system-handoffs-20261126.mp4", None, None,
        "Ramblin' & Amblin' · Nov 26, 2026",
        "System Handoffs & Local Control Planes",
        "Cross-repo CareerOS sync and lessons from retiring wwworkremote (6 repos, Rails 8 + pgvector + 16 ATS adapters).",
    ),

    CardItem(3, 5.5, "Ch 2: Arcade Tokens & Learning With AI Across 67 Repos"),
    ClipItem(
        "03_mirage_of_competence", "local",
        "mirage-of-competence-vulnerability/mirage-of-competence-vulnerability.mp4", None, None,
        "Ramblin' & Amblin' · Oct 22, 2026",
        "The Mirage of Competence as a Vulnerability",
        "Apr 4 Sound of Tokens -> testing AI claims against instruments instead of trusting fluent explanations.",
    ),
    ClipItem(
        "04_ai_never_asks_questions", "local",
        "ai-never-asks-questions/ai-never-asks-questions.mp4", None, None,
        "Ramblin' & Amblin' · Dec 2026",
        "AI Never Asks Questions",
        "Why human domain framing, Ponytail pruning, and adversarial review remain non-negotiable.",
    ),

    CardItem(4, 5.5, "Ch 3: UGtastic Recovery, Doing It Scared & The Sound Above"),
    ClipItem(
        "05_sound_above_ep1", "youtube",
        "Bas-XfgvnPU", "00:00:00", "00:00:52",
        "The Sound Above Ep 1 · Nov 22, 2026 · Bas-XfgvnPU",
        "Sergio Pereira & Chicago Alt.NET (200+ Buried Interviews)",
        "Consolidating 16 years of brand umbrellas into just3ws.com and reopening 207 oral-history interviews.",
    ),
    ClipItem(
        "06_fever_dream_woods", "youtube",
        "eGXG7Qu4G1E", "00:00:59", "00:01:54",
        "Studio Workbench · Dec 13, 2026 · eGXG7Qu4G1E",
        "A Fever Dream in the Woods: Recovering 12 Years of Lost Video",
        "Connecting AI tooling with recovering 12 years of buried developer community footage.",
    ),

    CardItem(5, 5.5, "Ch 4: Chicago Code Camp Recovery (2012 -> Apple Silicon)"),
    ClipItem(
        "07_code_camp_time_capsule", "youtube",
        "OuLfNhOCxxc", "00:00:00", "00:00:44",
        "Chicago Code Camp Recovery · Nov 24, 2026 · OuLfNhOCxxc",
        "The Time Capsule: Booting 2012 Rails 3 on Apple Silicon",
        "796 commits across 3 May conferences matched 1:1 against Wayback Machine captures.",
    ),
    ClipItem(
        "08_code_camp_reflection", "youtube",
        "Awi9l22ILAk", "00:00:00", "00:00:34",
        "Ramblin' & Amblin' · Nov 3, 2026 · Awi9l22ILAk",
        "Reflecting on Chicago Code Camp, CDG & SCMC",
        "Nothing is built alone: honoring Chicago user-group stewardship and Software Craftsmanship McHenry County.",
    ),

    CardItem(6, 5.5, "Ch 5: Phalanx Duel (Card Table With Conrad -> 4D & Z3)"),
    ClipItem(
        "09_phalanx_conrad_intro", "youtube",
        "CdYwA0SG34M", "00:00:00", "00:00:26",
        "Phalanx Duel · Oct 21, 2026 · CdYwA0SG34M",
        "Early Version Walkthrough with Conrad Hall",
        "Where 2,232 commits and 56 videos began: a deterministic 4x2 tactical card game built with Conrad.",
    ),
    ClipItem(
        "10_phalanx_4d_z3", "youtube",
        "n--8w0A4YdY", "00:00:00", "00:00:23",
        "Phalanx Duel · Dec 15, 2026 · n--8w0A4YdY",
        "Phalanx Duel in 4D: Deterministic Engine, Ledger & Z3 Proofs",
        "Pure TypeScript rules engine, cryptographic hash-chain ledger, and Z3 proofs feeding real test suites.",
    ),

    CardItem(7, 5.5, "Ch 6: Local Media Stack (dehum, ztranscribe & media-pipeline)"),
    ClipItem(
        "11_media_pipeline_ui_to_4d", "youtube",
        "lE7j7jJDIls", "00:00:00", "00:00:39",
        "Panoramic View Walkthrough · Dec 15, 2026 · lE7j7jJDIls",
        "Media Pipeline UI to 4D Map and Back",
        "465 commits, 706 tracked assets: Rails 8 + Solid Queue + OTel zero-disk-waste cloud intake.",
    ),
    ClipItem(
        "12_ztranscribe_traceparent", "youtube",
        "ovaIDAxZgO0", "00:00:00", "00:00:24",
        "Panoramic View Walkthrough · Dec 15, 2026 · ovaIDAxZgO0",
        "ztranscribe Subprocess Across Traceparent",
        "38 commits wrapping local Apple Silicon whisper.cpp cleanly across BPMN subprocess boundaries.",
    ),

    CardItem(8, 5.5, "Ch 7: Ramblin' & Amblin' (162) + Ramblin' & AImblin' (11)"),
    ClipItem(
        "13_strangler_fig_woods", "local",
        "strangler-fig-in-the-woods/strangler-fig-in-the-woods.mp4", None, None,
        "Ramblin' & Amblin' · Dec 2026",
        "Strangler Fig in the Woods",
        "Unscripted Northern Illinois field walks shaping authentic practitioner metaphors and voice codex.",
    ),
    ClipItem(
        "14_good_news_flag", "local",
        "good-news-flag-asked/good-news-flag-asked.mp4", None, None,
        "Ramblin' & Amblin' · Dec 31, 2026 · GSZYmzjXthg",
        "Good News: The Flag Was Back Up, and I'm Glad I Asked",
        "Closed-loop observation in Crystal Lake: noticing details, asking respectfully, and verifying outcomes.",
    ),
    ClipItem(
        "15_dashboard_couldnt_hear", "youtube",
        "f9bJCB_ToYk", "00:00:31", "00:01:00",
        "Ramblin' & AImblin' (AI-Assisted) · Nov 19, 2026 · f9bJCB_ToYk",
        "The Dashboard That Couldn't Hear",
        "A trace can be measured; a conversation has to be heard by someone. That gap is the episode.",
    ),

    CardItem(9, 6.0, "Ch 8: KEXP Catalysts (Litronix, Angine de Poitrine & Audio Lab)"),
    ClipItem(
        "15b_salt_shed_cameras", "local",
        "when-cameras-joined-the-light-show/when-cameras-joined-the-light-show.mp4", None, None,
        "Angine de Poitrine @ The Salt Shed · Dec 17, 2026 · R3AO0YVA5_c",
        "When Cameras Joined the Light Show",
        "KEXP discovery of Litronix (Electric Panoramic) & Angine de Poitrine -> 7-part GCC-PHAT multi-cam supercut & microtonal Phalanx Duel.",
    ),
    ClipItem(
        "15c_audio_lab_high_control", "youtube",
        "nQROUrJso9U", "00:00:00", "00:00:26",
        "Laws in a Flash Audio Lab · Dec 27, 2026 · nQROUrJso9U",
        "High Control Systems Always Fail (Sole-Voice DSP)",
        "Sole-voice DSP pitch synthesis (pyworld + musicgen-small) with strict artist-rights boundaries and deterministic visuals.",
    ),

    CardItem(10, 5.5, "Ch 9: Panoramic View (4% Drops, Words That Steer & Ontology)"),
    ClipItem(
        "16_catching_silent_4pct", "youtube",
        "8f9sP3Lqa3E", "00:00:00", "00:00:48",
        "Panoramic View Labs · Dec 23, 2026 · 8f9sP3Lqa3E",
        "Catching Silent 4% Drops (Live Stack Demo)",
        "From Aug 30 Rails cookie overflow to Dec 22 open OTel semconv, 4-stage proof lab, and 94 flashcards.",
    ),
    ClipItem(
        "17_words_that_steer", "youtube",
        "teAyPfVm3KM", "00:00:00", "00:00:36",
        "Studio Workbench · Dec 28, 2026 · teAyPfVm3KM",
        "Words That Let Us Steer: Software Craftsmanship with AI",
        "Code now moves faster than shared understanding unless craft questions and shared words anchor the team.",
    ),
    ClipItem(
        "18_dec31_honest_open", "youtube",
        "NsLPOy8A46s", "00:00:00", "00:00:44",
        "Studio Workbench Live · Dec 31, 2026 · NsLPOy8A46s",
        "Pushing Past Intuition: Naming the Concepts Underneath",
        "Admitting live where earlier demos jumped past foundational vocabulary and disentangling the concepts.",
    ),
    ClipItem(
        "19_dec31_rolling_ollie", "youtube",
        "NsLPOy8A46s", "00:28:19", "00:29:04",
        "Studio Workbench Live · Dec 31, 2026 · NsLPOy8A46s",
        "Rolling Ollie Actor Journeys & Decision Intersections",
        "Static slices miss motion: follow live Actor Journeys across Decision Intersections and Negative Space.",
    ),

    CardItem(11, 6.5, "Ch 10: Across the 2026 Lake of Possibilities"),
    CardItem(12, 7.0, "Ch 11: Recursive Year in Review (Stratigraphy & Quiet Valleys)"),
    CardItem(13, 8.0, "Living 2027 Baseline Seed (Next Cycle Input)"),
]


def run(cmd: list[str]) -> str:
    res = subprocess.run(cmd, check=True, text=True, capture_output=True)
    return res.stdout


def probe(path: Path) -> dict:
    out = run([
        "ffprobe", "-v", "error",
        "-show_entries", "format=duration:stream=codec_type,width,height,sample_rate",
        "-of", "json", str(path),
    ])
    return json.loads(out)


def typst_escape(text: str) -> str:
    return text.replace("\\", "\\\\").replace("#", "\\#").replace("[", "\\[").replace("]", "\\]")


def make_landscape_badge(slug: str, kicker: str, title: str) -> Path:
    typ_path = OVERLAYS_DIR / f"{slug}_badge.typ"
    png_path = OVERLAYS_DIR / f"{slug}_badge.png"
    typ_src = f"""
#set page(width: 16in, height: 9in, margin: 0pt, fill: none)
#set text(font: ("Inter", "Avenir Next", "Helvetica Neue", "Arial"))
#place(bottom + left, dx: 0.45in, dy: -0.35in)[
  #box(
    fill: rgb(30, 35, 42, 232),
    stroke: (left: 4pt + rgb("#0f766e"), rest: 1pt + rgb("#39414d")),
    radius: 4pt,
    inset: (x: 14pt, y: 9pt),
  )[
    #text(font: ("FiraCode Nerd Font Mono", "Menlo"), size: 11pt, weight: "bold", fill: rgb("#2dd4bf"))[{typst_escape(kicker)}]
    #linebreak()
    #text(font: ("Charter", "Georgia"), size: 15.5pt, weight: "bold", fill: rgb("#faf8f5"))[{typst_escape(title)}]
  ]
]
"""
    typ_path.write_text(typ_src, encoding="utf-8")
    subprocess.run(["typst", "compile", str(typ_path), str(png_path), "--format", "png", "--ppi", "120"], check=True)
    return png_path


def make_portrait_canvas(slug: str, kicker: str, title: str, notes: str) -> Path:
    typ_path = OVERLAYS_DIR / f"{slug}_canvas.typ"
    png_path = OVERLAYS_DIR / f"{slug}_canvas.png"
    typ_src = f"""
#set page(width: 16in, height: 9in, margin: 0pt, fill: rgb("#1e232a"))
#set text(font: ("Inter", "Avenir Next", "Helvetica Neue", "Arial"), fill: rgb("#faf8f5"))
#place(top + left, dx: 6.9in, dy: 1.0in)[
  #box(width: 8.3in)[
    #text(font: ("FiraCode Nerd Font Mono", "Menlo"), size: 12pt, weight: "bold", fill: rgb("#2dd4bf"), tracking: 0.08em)[{typst_escape(kicker.upper())}]
    #v(0.2in)
    #text(font: ("Charter", "Georgia"), size: 35pt, weight: "bold", fill: rgb("#faf8f5"))[{typst_escape(title)}]
    #v(0.2in)
    #line(length: 100%, stroke: 1.5pt + rgb("#39414d"))
    #v(0.26in)
    #box(
      width: 100%,
      fill: rgb("#262c35"),
      stroke: (top: 3pt + rgb("#d97706"), rest: 1pt + rgb("#39414d")),
      radius: 4pt,
      inset: 18pt,
    )[
      #text(font: ("FiraCode Nerd Font Mono", "Menlo"), size: 12pt, weight: "bold", fill: rgb("#d97706"))[2026 RECURSIVE ARCHIVE CONTEXT]
      #v(8pt)
      #text(size: 19pt, fill: rgb("#faf8f5"))[{typst_escape(notes)}]
    ]
    #v(0.35in)
    #text(font: ("FiraCode Nerd Font Mono", "Menlo"), size: 11.5pt, fill: rgb("#b4bbc6"))[Original 2026 field clip · Unmodified voice · just3ws.com/series/studio-workbench/2026-retrospective/]
  ]
]
"""
    typ_path.write_text(typ_src, encoding="utf-8")
    subprocess.run(["typst", "compile", str(typ_path), str(png_path), "--format", "png", "--ppi", "120"], check=True)
    return png_path


def fetch_source(item: ClipItem) -> Path:
    if item.source_kind == "local":
        p = MONTAGES / item.source
        if not p.exists():
            raise FileNotFoundError(f"Missing local montage: {p}")
        return p

    out_mp4 = RAW_DIR / f"{item.slug}.mp4"
    if out_mp4.exists() and out_mp4.stat().st_size > 10_000:
        return out_mp4

    cmd = [
        "yt-dlp",
        "-f", "bv*[height<=1080][ext=mp4]+ba[ext=m4a]/b[height<=1080][ext=mp4]/b",
        "--merge-output-format", "mp4",
        "-o", str(RAW_DIR / f"{item.slug}.%(ext)s"),
    ]
    if item.start and item.end:
        cmd += ["--download-sections", f"*{item.start}-{item.end}", "--force-keyframes-at-cuts"]
    cmd.append(f"https://www.youtube.com/watch?v={item.source}")
    subprocess.run(cmd, check=True)
    candidates = sorted(RAW_DIR.glob(f"{item.slug}.*"))
    if not candidates:
        raise FileNotFoundError(f"yt-dlp produced no file for {item.slug}")
    return candidates[0]


def render_card_segment(idx: int, item: CardItem) -> Path:
    png = CARDS_DIR / f"card-{item.card_num:02d}.png"
    seg = SEGS_DIR / f"seg_{idx:02d}_card_{item.card_num:02d}.mp4"
    fade_out = max(0.2, item.duration - 0.35)
    subprocess.run([
        "ffmpeg", "-y", "-v", "error",
        "-loop", "1", "-framerate", "30", "-i", str(png),
        "-f", "lavfi", "-i", "anullsrc=channel_layout=stereo:sample_rate=48000",
        "-t", f"{item.duration:.2f}",
        "-vf", f"scale=1920:1080,format=yuv420p,fade=t=in:st=0:d=0.35,fade=t=out:st={fade_out:.2f}:d=0.35",
        "-c:v", "libx264", "-preset", "fast", "-crf", "20", "-r", "30", "-pix_fmt", "yuv420p",
        "-c:a", "aac", "-b:a", "192k", "-ar", "48000", "-ac", "2",
        "-shortest", str(seg),
    ], check=True)
    return seg


def render_clip_segment(idx: int, item: ClipItem) -> Path:
    cached = sorted(SEGS_DIR.glob(f"seg_*_{item.slug}.mp4"))
    if cached and cached[0].stat().st_size > 50_000:
        return cached[0]
    src = fetch_source(item)
    info = probe(src)
    vstream = next(s for s in info["streams"] if s["codec_type"] == "video")
    w, h = int(vstream["width"]), int(vstream["height"])
    dur = float(info["format"]["duration"])
    fade_out = max(0.2, dur - 0.25)
    seg = SEGS_DIR / f"seg_{idx:02d}_{item.slug}.mp4"

    af = (
        f"aresample=48000,aformat=channel_layouts=stereo,"
        f"loudnorm=I=-16:TP=-1.5:LRA=11,"
        f"afade=t=in:st=0:d=0.18,afade=t=out:st={fade_out:.2f}:d=0.22"
    )

    if h > w:
        canvas = make_portrait_canvas(item.slug, item.badge_kicker, item.badge_title, item.side_notes)
        fc = (
            f"[0:v]scale=-2:1020,setsar=1[fg];"
            f"[1:v][fg]overlay=x=90:y=30:shortest=1,"
            f"fade=t=in:st=0:d=0.25,fade=t=out:st={fade_out:.2f}:d=0.25,format=yuv420p[vout];"
            f"[0:a:0]{af}[aout]"
        )
        subprocess.run([
            "ffmpeg", "-y", "-v", "error",
            "-i", str(src),
            "-loop", "1", "-framerate", "30", "-i", str(canvas),
            "-filter_complex", fc,
            "-map", "[vout]", "-map", "[aout]",
            "-c:v", "libx264", "-preset", "fast", "-crf", "20", "-r", "30", "-pix_fmt", "yuv420p",
            "-c:a", "aac", "-b:a", "192k", "-ar", "48000", "-ac", "2",
            "-shortest", str(seg),
        ], check=True)
    else:
        badge = make_landscape_badge(item.slug, item.badge_kicker, item.badge_title)
        fc = (
            f"[0:v]scale=1920:1080:force_original_aspect_ratio=decrease,"
            f"pad=1920:1080:(ow-iw)/2:(oh-ih)/2:color=#1e232a,setsar=1[base];"
            f"[base][1:v]overlay=0:0:shortest=1,"
            f"fade=t=in:st=0:d=0.25,fade=t=out:st={fade_out:.2f}:d=0.25,format=yuv420p[vout];"
            f"[0:a:0]{af}[aout]"
        )
        subprocess.run([
            "ffmpeg", "-y", "-v", "error",
            "-i", str(src),
            "-loop", "1", "-framerate", "30", "-i", str(badge),
            "-filter_complex", fc,
            "-map", "[vout]", "-map", "[aout]",
            "-c:v", "libx264", "-preset", "fast", "-crf", "20", "-r", "30", "-pix_fmt", "yuv420p",
            "-c:a", "aac", "-b:a", "192k", "-ar", "48000", "-ac", "2",
            "-shortest", str(seg),
        ], check=True)
    return seg


def fmt_ts(seconds: float) -> str:
    total = int(round(seconds))
    mins, secs = divmod(total, 60)
    return f"{mins:02d}:{secs:02d}"


def main() -> None:
    for d in (CARDS_DIR, RAW_DIR, OVERLAYS_DIR, SEGS_DIR):
        d.mkdir(parents=True, exist_ok=True)

    print("1/4 Compiling Typst chapter cards...")
    for old in CARDS_DIR.glob("card-*.png"):
        old.unlink()
    subprocess.run([
        "typst", "compile", "--root", str(ROOT.parent), str(ROOT / "cards.typ"),
        str(CARDS_DIR / "card-{0p}.png"), "--format", "png", "--ppi", "120",
    ], check=True)

    print(f"2/4 Extracting & normalizing {len(TIMELINE)} segments onto Dock_1TB...")
    concat_entries: list[str] = []
    chapters: list[str] = []
    cursor = 0.0

    for idx, item in enumerate(TIMELINE, start=1):
        if isinstance(item, CardItem):
            print(f"  [{idx:02d}/{len(TIMELINE)}] Card {item.card_num:02d}: {item.chapter_title}")
            chapters.append(f"{fmt_ts(cursor)} {item.chapter_title}")
            seg = render_card_segment(idx, item)
        else:
            print(f"  [{idx:02d}/{len(TIMELINE)}] Clip {item.slug}: {item.badge_title}")
            seg = render_clip_segment(idx, item)
        dur = float(probe(seg)["format"]["duration"])
        cursor += dur
        concat_entries.append(f"file '{seg.resolve()}'")

    concat_file = WORK / "concat.txt"
    concat_file.write_text("\n".join(concat_entries) + "\n", encoding="utf-8")
    CHAPTERS_TXT.write_text("\n".join(chapters) + "\n", encoding="utf-8")

    print("3/4 Concatenating final 1080p Supercut of Supercuts with faststart...")
    subprocess.run([
        "ffmpeg", "-y", "-v", "error",
        "-f", "concat", "-safe", "0", "-i", str(concat_file),
        "-c", "copy", "-movflags", "+faststart",
        str(OUT_VIDEO),
    ], check=True)

    print("4/4 Final container & chapter audit:")
    print(json.dumps(probe(OUT_VIDEO), indent=2))
    print("\n--- YOUTUBE CHAPTERS ---")
    print(CHAPTERS_TXT.read_text(encoding="utf-8"))


if __name__ == "__main__":
    main()
