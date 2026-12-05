#!/usr/bin/env python3
"""
Build and render the unified Angine de Poitrine + zouz @ The Salt Shed (2026-11-30)
multi-perspective synchronized show video:
- Pre-show stills (EXIF 19:23 / 19:34 CST) + zouz opener clips (Messie, Seuls)
- Full 74-minute Angine de Poitrine set locked to 48 kHz Opus master audio (9z3roD9s6rc)
- Dynamic 1-up, 2-up (hstack), 3-up, and 2x2 quad-cam layouts for overlapping perspectives
- Post-show departing crowd clip (EXIF 22:14:31 CST) + closing credits
- Full .ass in-video source credits + YouTube chapter/timestamp description
"""
import json
import subprocess
import sys
from pathlib import Path

import yaml

BASE_DIR = Path.home() / "ai/media-pipeline/just3ws-mike/_external_archive/angine-2026-11-30-supercut"
RAW_DIR = BASE_DIR / "raw"
BUNDLE_DIR = Path.home() / "ai/media-pipeline/just3ws-mike/_external_archive/bundles/2026-11-30-angine-de-poitrine.bundle"
SCRATCH = Path("/tmp/angine-supercut")
SEG_DIR = SCRATCH / "segments"
META_JSON = Path("/tmp/angine_playlist_meta.json")
MASTER_AUDIO = RAW_DIR / "9z3roD9s6rc.opus.webm"
OUT_VIDEO = SCRATCH / "angine-de-poitrine-zouz-salt-shed-2026-11-30-unified-show.mp4"
OUT_DESC = BASE_DIR / "supercut_description.txt"
OUT_ASS = SCRATCH / "supercut_credits.ass"
OUT_PLAN = BASE_DIR / "supercut_timeline_plan.yml"

# Verified continuous Night 2 (2026-11-30) timeline placements on 9z3roD9s6rc master clock (0..4438.33s)
# Negative start means clip starts before 9z3roD9s6rc t=0; we clamp to t>=0 or start set at t=-11.47s.
SET_CLIPS = [
    {"id": "ecrsRaqhkXQ", "song": "Angor / Yor Zarad", "start": -11.47, "end": 1024.33, "priority": 1},
    {"id": "ZcFAxR0bV_4", "song": "Angor", "start": 116.043, "end": 396.03, "priority": 2},
    {"id": "YLFwYarZUaU", "song": "Yor Zarad", "start": 648.061, "end": 706.76, "priority": 3},
    {"id": "7Bk-6LyaliU", "song": "Tamebsz", "start": 1061.446, "end": 1734.06, "priority": 1},
    {"id": "8j41YW57Z7o", "song": "Mata Zyklek", "start": 1739.742, "end": 2339.16, "priority": 1},
    {"id": "QxwpdWq8uWc", "song": "Mata Zyklek / Ababa Hotel", "start": 1818.716, "end": 2512.46, "priority": 2},
    {"id": "SrOCULQs1hs", "song": "Ababa Hotel", "start": 2345.735, "end": 2798.09, "priority": 1},
    {"id": "2k10q3jo7MA", "song": "Sarniezz", "start": 2804.29, "end": 3292.33, "priority": 1},
    {"id": "Tfq0q6DLxKI", "song": "Sarniezz", "start": 2860.326, "end": 3164.37, "priority": 2},
    {"id": "WCjw6MKPmCg", "song": "Sarniezz", "start": 2963.414, "end": 3295.62, "priority": 2},
    {"id": "lDxyMd942cc", "song": "Sarniezz", "start": 3005.72, "end": 3294.25, "priority": 2},
    {"id": "v5YybAkDXCc", "song": "Sarniezz (excerpt)", "start": 3063.20, "end": 3198.20, "clip_in": 585.0, "priority": 4},
    {"id": "PZih4CFXzaQ", "song": "Sarniezz", "start": 3153.445, "end": 3169.84, "priority": 5},
    {"id": "S5ir4QqAwbo", "song": "Fabienk", "start": 3297.493, "end": 3781.16, "priority": 1},
    {"id": "QrPxT7tdZRo", "song": "Fabienk", "start": 3311.305, "end": 3491.38, "priority": 3},
    {"id": "aZxorsRujJg", "song": "Fabienk", "start": 3315.30, "end": 3775.82, "priority": 2},
    {"id": "afASYvBms0o", "song": "Sherpa", "start": 3782.678, "end": 4346.98, "priority": 1},
    {"id": "2W1I-IrQrNQ", "song": "Sherpa (excerpt)", "start": 3910.34, "end": 4000.34, "clip_in": 495.0, "priority": 4},
    {"id": "qZRih9bds7o", "song": "Sherpa", "start": 3975.43, "end": 3994.38, "priority": 5},
]

# Song chapters on the 9z3roD9s6rc master clock
SONG_CHAPTERS = [
    (0.0, 620.0, "Angor"),
    (620.0, 1024.33, "Yor Zarad"),
    (1024.33, 1734.06, "Tamebsz"),
    (1734.06, 2339.16, "Mata Zyklek"),
    (2339.16, 2798.09, "Ababa Hotel"),
    (2798.09, 3295.62, "Sarniezz"),
    (3295.62, 3781.16, "Fabienk"),
    (3781.16, 4438.33, "Sherpa & Encore/Outro"),
]

# Pre-show & opener items (played sequentially before t=0 of master set)
PRE_SHOW = [
    {"type": "still", "path": str(BUNDLE_DIR / "8fce9eca-63fd-4d54-8842-0390293baddf.jpg"), "duration": 6.0, "label": "Pre-Show Stage (19:23 CST) · Mike Hall", "song": "Pre-Show · The Salt Shed (19:23 CST)"},
    {"type": "still", "path": str(BUNDLE_DIR / "a5585f1b-22b1-4460-8290-cb6e4b3002c1.jpg"), "duration": 6.0, "label": "Pre-Show Crowd (19:34 CST) · Mike Hall", "song": "Pre-Show · The Salt Shed (19:34 CST)"},
    {"type": "video", "id": "mEpnyVjZMUg", "duration": 55.38, "label": "The Meeker · Zouz - Messie", "song": "zouz (Opener) · Messie"},
    {"type": "video", "id": "9v0HH7gVtSo", "duration": 53.48, "label": "The Meeker · Zouz - Seuls", "song": "zouz (Opener) · Seuls"},
]

POST_SHOW = [
    {"type": "video_path", "path": str(BUNDLE_DIR / "73a99847-f06d-45ad-a428-073f594f2b08.mp4"), "duration": 12.63, "label": "Departing Crowd (22:14 CST) · Mike Hall", "song": "Post-Show · Departing The Salt Shed (22:14 CST)"},
    {"type": "still", "path": str(BUNDLE_DIR / "f8fc80f8-f6c6-48c2-a7e8-d96203f34ac8.jpg"), "duration": 8.0, "label": "Where's Mike? Crowd Frame · Mike Hall", "song": "Post-Show · Credits & Source Archive"},
]


def fmt_ts(sec: float) -> str:
    s = max(0, int(round(sec)))
    h, rem = divmod(s, 3600)
    m, sec_i = divmod(rem, 60)
    return f"{h}:{m:02d}:{sec_i:02d}" if h > 0 else f"{m:02d}:{sec_i:02d}"


def song_at(t: float) -> str:
    for s, e, name in SONG_CHAPTERS:
        if s <= t < e:
            return name
    return "Angine de Poitrine"


def ass_ts(sec: float) -> str:
    cs = max(0, int(round(sec * 100)))
    h, rem = divmod(cs, 360000)
    m, rem = divmod(rem, 6000)
    s, c = divmod(rem, 100)
    return f"{h}:{m:02d}:{s:02d}.{c:02d}"


def build_segments(meta_map: dict) -> tuple[list[dict], list[dict]]:
    # Partition [0.0, 4438.33] at every clip boundary (clamped >= 0.0)
    master_dur = 4438.33
    pts = {0.0, master_dur}
    for c in SET_CLIPS:
        s = max(0.0, c["start"])
        e = min(master_dur, c["end"])
        if e - s > 0.5:
            pts.add(round(s, 3))
            pts.add(round(e, 3))
    sorted_pts = sorted(pts)

    # Merge tiny < 2.0s slivers into adjacent segments so cuts aren't jarring
    clean_pts = [sorted_pts[0]]
    for p in sorted_pts[1:-1]:
        if p - clean_pts[-1] >= 2.0:
            clean_pts.append(p)
    clean_pts.append(sorted_pts[-1])

    set_segments = []
    for i in range(len(clean_pts) - 1):
        s, e = clean_pts[i], clean_pts[i + 1]
        mid = (s + e) / 2.0
        active = []
        for c in SET_CLIPS:
            if c["start"] <= mid <= c["end"]:
                clip_in = c.get("clip_in", 0.0) + (s - c["start"])
                info = meta_map.get(c["id"], {})
                active.append({
                    "id": c["id"],
                    "channel": info.get("channel", c["id"]),
                    "title": info.get("title", c["id"]),
                    "priority": c["priority"],
                    "clip_in": round(max(0.0, clip_in), 3),
                })
        # Cap at 4 simultaneous tiles (2x2) sorted by priority
        active.sort(key=lambda x: (x["priority"], x["id"]))
        active = active[:4]
        set_segments.append({
            "kind": "set",
            "master_start": s,
            "master_end": e,
            "duration": round(e - s, 3),
            "song": song_at(mid),
            "cams": active,
        })
    return set_segments, []


def tile_filter(idx: int, n: int, w: int, h: int, x: int, y: int, seg_dur: float, clip_in: float) -> tuple[str, str]:
    # Scale to fit (w, h) with dark pad, 30fps, yuv420p
    tag = f"v{idx}"
    chain = (
        f"[{idx}:v]trim=start={clip_in}:duration={seg_dur},setpts=PTS-STARTPTS,"
        f"fps=30,scale={w}:{h}:force_original_aspect_ratio=decrease,"
        f"pad={w}:{h}:(ow-iw)/2:(oh-ih)/2:color=#0f172a,setsar=1[{tag}]"
    )
    return chain, tag


def clip_path(cid: str) -> Path:
    p = RAW_DIR / f"{cid}.mp4"
    if p.exists():
        return p
    return SCRATCH / "src" / f"{cid}.mp4"


def render_set_segment(seg: dict, idx: int) -> Path:
    out = SEG_DIR / f"set_{idx:03d}.mp4"
    if out.exists() and out.stat().st_size > 1000:
        return out

    dur = seg["duration"]
    m_start = seg["master_start"]
    cams = seg["cams"]

    if not cams:
        # Audio-only gap fallback (e.g., final 90s applause/outro after Sherpa ends at 4347s):
        # Use 9z3roD9s6rc video or pre/post crowd still
        cmd = [
            "ffmpeg", "-y", "-loglevel", "error",
            "-ss", str(m_start), "-t", str(dur), "-i", str(RAW_DIR / "9z3roD9s6rc.mp4"),
            "-ss", str(m_start), "-t", str(dur), "-i", str(MASTER_AUDIO),
            "-filter_complex",
            "[0:v]fps=30,scale=1920:1080:force_original_aspect_ratio=decrease,pad=1920:1080:(ow-iw)/2:(oh-ih)/2:color=#0f172a,setsar=1[v];"
            "[1:a]highpass=f=35,aresample=48000[a]",
            "-map", "[v]", "-map", "[a]",
            "-c:v", "h264_videotoolbox", "-b:v", "10M", "-pix_fmt", "yuv420p",
            "-c:a", "aac", "-b:a", "320k", "-ar", "48000", "-ac", "2",
            str(out),
        ]
        subprocess.run(cmd, check=True)
        return out

    inputs = []
    for c in cams:
        inputs.extend(["-ss", str(c["clip_in"]), "-t", str(dur + 0.5), "-i", str(clip_path(c["id"]))])
    audio_idx = len(cams)
    inputs.extend(["-ss", str(m_start), "-t", str(dur), "-i", str(MASTER_AUDIO)])

    n = len(cams)
    filters = []
    if n == 1:
        filters.append(
            f"[0:v]fps=30,scale=1920:1080:force_original_aspect_ratio=decrease,"
            f"pad=1920:1080:(ow-iw)/2:(oh-ih)/2:color=#0f172a,setsar=1[v]"
        )
    elif n == 2:
        for i in range(2):
            filters.append(
                f"[{i}:v]fps=30,scale=960:1080:force_original_aspect_ratio=decrease,"
                f"pad=960:1080:(ow-iw)/2:(oh-ih)/2:color=#0f172a,setsar=1[t{i}]"
            )
        filters.append("[t0][t1]hstack=inputs=2[v]")
    elif n == 3:
        # 1 primary left (1280x1080) + 2 stacked right (640x540 each)
        filters.append(
            "[0:v]fps=30,scale=1280:1080:force_original_aspect_ratio=decrease,"
            "pad=1280:1080:(ow-iw)/2:(oh-ih)/2:color=#0f172a,setsar=1[t0]"
        )
        for i in (1, 2):
            filters.append(
                f"[{i}:v]fps=30,scale=640:540:force_original_aspect_ratio=decrease,"
                f"pad=640:540:(ow-iw)/2:(oh-ih)/2:color=#0f172a,setsar=1[t{i}]"
            )
        filters.append("[t1][t2]vstack=inputs=2[right];[t0][right]hstack=inputs=2[v]")
    else:
        # 2x2 quad-cam grid (960x540 each)
        for i in range(4):
            filters.append(
                f"[{i}:v]fps=30,scale=960:540:force_original_aspect_ratio=decrease,"
                f"pad=960:540:(ow-iw)/2:(oh-ih)/2:color=#0f172a,setsar=1[t{i}]"
            )
        filters.append("[t0][t1]hstack=inputs=2[top];[t2][t3]hstack=inputs=2[bot];[top][bot]vstack=inputs=2[v]")

    filters.append(f"[{audio_idx}:a]highpass=f=35,aresample=48000[a]")
    cmd = [
        "ffmpeg", "-y", "-loglevel", "error",
        *inputs,
        "-filter_complex", ";".join(filters),
        "-map", "[v]", "-map", "[a]",
        "-t", str(dur),
        "-c:v", "h264_videotoolbox", "-b:v", "10M", "-pix_fmt", "yuv420p",
        "-c:a", "aac", "-b:a", "320k", "-ar", "48000", "-ac", "2",
        str(out),
    ]
    subprocess.run(cmd, check=True)
    return out


def render_pre_post_item(item: dict, prefix: str, idx: int) -> Path:
    out = SEG_DIR / f"{prefix}_{idx:02d}.mp4"
    if out.exists() and out.stat().st_size > 1000:
        return out
    dur = item["duration"]
    if item["type"] == "still":
        cmd = [
            "ffmpeg", "-y", "-loglevel", "error",
            "-loop", "1", "-t", str(dur), "-i", item["path"],
            "-f", "lavfi", "-t", str(dur), "-i", "anullsrc=channel_layout=stereo:sample_rate=48000",
            "-filter_complex",
            "[0:v]fps=30,scale=1920:1080:force_original_aspect_ratio=decrease,"
            "pad=1920:1080:(ow-iw)/2:(oh-ih)/2:color=#0f172a,setsar=1[v]",
            "-map", "[v]", "-map", "1:a",
            "-c:v", "h264_videotoolbox", "-b:v", "8M", "-pix_fmt", "yuv420p",
            "-c:a", "aac", "-b:a", "320k", "-ar", "48000", "-ac", "2",
            str(out),
        ]
    else:
        src = item.get("path") or str(RAW_DIR / f"{item['id']}.mp4")
        cmd = [
            "ffmpeg", "-y", "-loglevel", "error",
            "-i", src,
            "-filter_complex",
            "[0:v]fps=30,scale=1920:1080:force_original_aspect_ratio=decrease,"
            "pad=1920:1080:(ow-iw)/2:(oh-ih)/2:color=#0f172a,setsar=1[v];"
            "[0:a]highpass=f=35,aresample=48000[a]",
            "-map", "[v]", "-map", "[a]",
            "-c:v", "h264_videotoolbox", "-b:v", "10M", "-pix_fmt", "yuv420p",
            "-c:a", "aac", "-b:a", "320k", "-ar", "48000", "-ac", "2",
            str(out),
        ]
    subprocess.run(cmd, check=True)
    return out


def generate_ass_and_description(timeline_entries: list[dict], meta_map: dict) -> None:
    ass_lines = [
        "[Script Info]",
        "ScriptType: v4.00+",
        "PlayResX: 1920",
        "PlayResY: 1080",
        "",
        "[V4+ Styles]",
        "Format: Name, Fontname, Fontsize, PrimaryColour, SecondaryColour, OutlineColour, BackColour, Bold, Italic, Underline, StrikeOut, ScaleX, ScaleY, Spacing, Angle, BorderStyle, Outline, Shadow, Alignment, MarginL, MarginR, MarginV, Encoding",
        "Style: SongHeader,Helvetica Neue,28,&H00F8FAFC,&H000000FF,&H000F172A,&HA00F172A,1,0,0,0,100,100,0,0,3,2,0,7,28,28,22,1",
        "Style: CamCredit,Helvetica Neue,22,&H00E2E8F0,&H000000FF,&H000F172A,&HA00F172A,0,0,0,0,100,100,0,0,3,2,0,1,28,28,24,1",
        "Style: TileTag,Helvetica Neue,20,&H00F8FAFC,&H000000FF,&H000F172A,&HA00F172A,1,0,0,0,100,100,0,0,3,2,0,7,0,0,0,1",
        "",
        "[Events]",
        "Format: Layer, Start, End, Style, Name, MarginL, MarginR, MarginV, Effect, Text",
    ]

    desc_chapters = []
    source_credits = {}
    t_cursor = 0.0

    # Tile corner tag positions (x, y, short_tag) for multi-cam layouts
    tile_layouts = {
        2: [(28, 68, "L"), (976, 18, "R")],
        3: [(28, 68, "L"), (1296, 18, "TR"), (1296, 558, "BR")],
        4: [(28, 68, "TL"), (976, 18, "TR"), (28, 558, "BL"), (976, 558, "BR")],
    }

    for entry in timeline_entries:
        dur = entry["duration"]
        start_s = t_cursor
        end_s = t_cursor + dur
        t_cursor = end_s

        song = entry["song"]
        cams_desc = entry["credit_label"]
        ass_lines.append(f"Dialogue: 0,{ass_ts(start_s)},{ass_ts(end_s)},SongHeader,,0,0,0,,{song}")
        ass_lines.append(f"Dialogue: 0,{ass_ts(start_s)},{ass_ts(end_s)},CamCredit,,0,0,0,,{cams_desc}")

        cams = entry.get("cams", [])
        if len(cams) in tile_layouts:
            for (tx, ty, pos_tag), cam in zip(tile_layouts[len(cams)], cams):
                ass_lines.append(
                    f"Dialogue: 1,{ass_ts(start_s)},{ass_ts(end_s)},TileTag,,0,0,0,,"
                    f"{{\\an7\\pos({tx},{ty})}}{pos_tag} · {cam['channel']}"
                )

        desc_chapters.append(f"{fmt_ts(start_s)} {song} ({fmt_ts(dur)}) | {cams_desc}")
        for cid in entry.get("source_ids", []):
            info = meta_map.get(cid, {})
            source_credits[cid] = {
                "channel": info.get("channel", cid),
                "title": info.get("title", cid),
                "url": f"https://youtu.be/{cid}",
            }

    OUT_ASS.write_text("\n".join(ass_lines) + "\n")

    desc = [
        "Angine de Poitrine with zouz at The Salt Shed (Chicago, IL) - November 30, 2026 [Unified Multi-Perspective Sync]",
        "",
        "Synchronized fan-shot multi-camera supercut locked to Choose Joy with CJ's unbroken full-set audio timeline (9z3roD9s6rc), paired with EXIF-anchored pre-show stills (19:23 & 19:34 CST), zouz opener clips, and departing crowd footage (22:14 CST).",
        "",
        "Companion Playlist: https://www.youtube.com/playlist?list=PLaoHNywA8owE",
        "Ramblin' & Amblin' Companion Episode: https://youtu.be/C33erPK8u-c",
        "",
        "TIMESTAMPS & CAMERA ANGLES (Start | Section (Duration) | Active Perspectives):",
        *desc_chapters,
        "",
        "FULL SOURCE CREDITS:",
    ]
    for cid, info in source_credits.items():
        desc.append(f"- {info['channel']} | {info['title']} | {info['url']}")
    desc.append("- Choose Joy with CJ (Master Audio Timeline) | Angine de Poitrine live show, full audio with pictures at the Salt Shed in Chicago N2 11-30-2026 | https://youtu.be/9z3roD9s6rc")
    desc.append("- Mike Hall | Pre-show stills (19:23, 19:34 CST) & departing crowd clip (22:14 CST) | https://youtu.be/C33erPK8u-c")
    OUT_DESC.write_text("\n".join(desc) + "\n")


def main() -> None:
    SEG_DIR.mkdir(parents=True, exist_ok=True)
    meta_map = json.loads(META_JSON.read_text()) if META_JSON.exists() else {}
    set_segments, _ = build_segments(meta_map)

    plan_only = "--plan-only" in sys.argv
    timeline_entries = []
    seg_files = []

    for i, item in enumerate(PRE_SHOW):
        timeline_entries.append({
            "duration": item["duration"],
            "song": item["song"],
            "credit_label": item["label"],
            "source_ids": [item["id"]] if "id" in item else [],
        })
        if not plan_only:
            seg_files.append(render_pre_post_item(item, "pre", i))

    pos_tags_map = {
        2: ["L", "R"],
        3: ["L", "TR", "BR"],
        4: ["TL", "TR", "BL", "BR"],
    }
    for i, seg in enumerate(set_segments):
        cams = seg["cams"]
        if not cams:
            label = "Choose Joy with CJ (Master Audio)"
        elif len(cams) in pos_tags_map:
            label = " + ".join(f"{tag}: {c['channel']}" for tag, c in zip(pos_tags_map[len(cams)], cams))
        else:
            label = cams[0]["channel"]
        timeline_entries.append({
            "duration": seg["duration"],
            "song": f"Angine de Poitrine · {seg['song']} ({len(cams)} cam{'s' if len(cams) != 1 else ''})",
            "credit_label": label,
            "source_ids": [c["id"] for c in cams],
            "cams": [{"id": c["id"], "channel": c["channel"]} for c in cams],
        })
        if not plan_only:
            print(f"[{i+1:02d}/{len(set_segments):02d}] {fmt_ts(seg['master_start'])}..{fmt_ts(seg['master_end'])} ({seg['duration']:5.1f}s) | {len(cams)} cams | {seg['song']} | {label}", flush=True)
            seg_files.append(render_set_segment(seg, i))

    for i, item in enumerate(POST_SHOW):
        timeline_entries.append({
            "duration": item["duration"],
            "song": item["song"],
            "credit_label": item["label"],
            "source_ids": [],
        })
        if not plan_only:
            seg_files.append(render_pre_post_item(item, "post", i))

    generate_ass_and_description(timeline_entries, meta_map)
    OUT_PLAN.write_text(yaml.safe_dump({"segments": timeline_entries}, sort_keys=False))
    print(f"Generated {OUT_DESC} and {OUT_ASS} ({len(timeline_entries)} total timeline segments)", flush=True)

    if plan_only:
        return

    # Free temporary downloaded source clips before final .ass burn-in pass
    src_dir = SCRATCH / "src"
    if src_dir.exists():
        import shutil
        shutil.rmtree(src_dir, ignore_errors=True)

    concat_txt = SEG_DIR / "concat.txt"
    concat_txt.write_text("".join(f"file '{p}'\n" for p in seg_files))
    print("Concatenating segments, burning in-video .ass credits & writing final master...", flush=True)
    subprocess.run(
        [
            "ffmpeg", "-y", "-loglevel", "error",
            "-f", "concat", "-safe", "0", "-i", str(concat_txt),
            "-vf", f"ass={OUT_ASS}",
            "-c:v", "h264_videotoolbox", "-b:v", "10M", "-pix_fmt", "yuv420p",
            "-c:a", "copy",
            "-movflags", "+faststart",
            str(OUT_VIDEO),
        ],
        check=True,
    )
    print(f"DONE: {OUT_VIDEO}", flush=True)


if __name__ == "__main__":
    main()
