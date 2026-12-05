#!/usr/bin/env python3
"""
Generate a 4x3 calibration contact sheet (v3_camera_contact_sheet.jpg) containing:
  - Tile 0: Mike Hall's Pre-Show Stage frame (19:23 CST) as the dead-center anchor (x = 0.0)
  - Tiles 1-11: One representative frame from each of the 11 Night 2 fan camera operators

Also emits a starter supercut_spatial_v3.yml coordinate template if it does not already exist.
Downloads only tiny 2-second slices into /tmp/v3-calibrate/ when a clip is not locally cached.
"""
import shutil
import subprocess
from pathlib import Path

import yaml
from PIL import Image, ImageDraw, ImageFont

BASE_DIR = Path.home() / "ai/media-pipeline/just3ws-mike/_external_archive/angine-2026-11-30-supercut"
RAW_DIR = BASE_DIR / "raw"
BUNDLE_DIR = Path.home() / "ai/media-pipeline/just3ws-mike/_external_archive/bundles/2026-11-30-angine-de-poitrine.bundle"
WORK = Path("/tmp/v3-calibrate")
OUT_SHEET = WORK / "v3_camera_contact_sheet.jpg"
OUT_SPATIAL_YML = BASE_DIR / "supercut_spatial_v3.yml"

OPERATORS = [
    {"idx": 0, "channel": "Mike Hall (ANCHOR x=0)", "id": "anchor", "song": "Pre-Show 19:23 CST",
     "still": BUNDLE_DIR / "8fce9eca-63fd-4d54-8842-0390293baddf.jpg"},
    {"idx": 1, "channel": "bk rokkit", "id": "2k10q3jo7MA", "song": "Sarniezz", "t": 225.0},
    {"idx": 2, "channel": "The Meeker", "id": "ZcFAxR0bV_4", "song": "Angor", "t": 30.0},
    {"idx": 3, "channel": "Scott Brinkman", "id": "QxwpdWq8uWc", "song": "Mata Zyklek", "t": 45.0},
    {"idx": 4, "channel": "Mark Martinelli", "id": "Tfq0q6DLxKI", "song": "Sarniezz", "t": 169.0},
    {"idx": 5, "channel": "elen", "id": "WCjw6MKPmCg", "song": "Sarniezz", "t": 66.0},
    {"idx": 6, "channel": "Tim Scott", "id": "lDxyMd942cc", "song": "Sarniezz", "t": 24.0},
    {"idx": 7, "channel": "Midwest Lawn Dude", "id": "v5YybAkDXCc", "song": "Sarniezz", "t": 595.0},
    {"idx": 8, "channel": "Ken Braxton", "id": "QrPxT7tdZRo", "song": "Fabienk", "t": 30.0},
    {"idx": 9, "channel": "Retro Top 40 Radio", "id": "aZxorsRujJg", "song": "Fabienk", "t": 45.0},
    {"idx": 10, "channel": "roma", "id": "2W1I-IrQrNQ", "song": "Sherpa", "t": 510.0},
    {"idx": 11, "channel": "Tex Dixigas", "id": "qZRih9bds7o", "song": "Sherpa", "t": 8.0},
]


def grab_frame(op: dict) -> Path:
    frame_jpg = WORK / f"op_{op['idx']:02d}_{op['id']}.jpg"
    if frame_jpg.exists():
        return frame_jpg
    if "still" in op:
        shutil.copy2(op["still"], frame_jpg)
        return frame_jpg

    cid = op["id"]
    t = op["t"]
    local_clip = WORK / f"{cid}.mp4"
    if not local_clip.exists():
        # Fetch only a tiny 3-second section sequentially to avoid YouTube throttling or disk bloat
        sec_spec = f"*{int(t)}-{int(t)+3}"
        subprocess.run(
            [
                "yt-dlp", "-q", "--no-warnings",
                "--download-sections", sec_spec,
                "-f", "bv*[height<=720][ext=mp4]/b[height<=720][ext=mp4]/b[ext=mp4]",
                "-o", str(local_clip),
                f"https://youtu.be/{cid}",
            ],
            check=True,
        )
    subprocess.run(
        [
            "ffmpeg", "-y", "-loglevel", "error",
            "-ss", "1.0", "-i", str(local_clip),
            "-frames:v", "1", "-q:v", "3",
            str(frame_jpg),
        ],
        check=True,
    )
    local_clip.unlink(missing_ok=True)
    return frame_jpg


def build_sheet() -> None:
    WORK.mkdir(parents=True, exist_ok=True)
    cols, rows = 4, 3
    tw, th = 480, 360
    canvas = Image.new("RGB", (cols * tw, rows * th), (15, 23, 42))
    draw = ImageDraw.Draw(canvas)

    try:
        font = ImageFont.truetype("/System/Library/Fonts/Helvetica.ttc", 20)
    except Exception:
        font = ImageFont.load_default()

    for op in OPERATORS:
        print(f"[{op['idx']:02d}/11] Capturing {op['channel']} ({op['id']})...", flush=True)
        fp = grab_frame(op)
        img = Image.open(fp).convert("RGB")
        img.thumbnail((tw, th - 34))
        col = op["idx"] % cols
        row = op["idx"] // cols
        ox = col * tw + (tw - img.width) // 2
        oy = row * th + 34 + ((th - 34) - img.height) // 2
        canvas.paste(img, (ox, oy))
        draw.rectangle((col * tw, row * th, (col + 1) * tw, row * th + 34), fill=(15, 23, 42))
        label = f"{op['idx']:02d} | {op['channel']} ({op['song']})"
        draw.text((col * tw + 10, row * th + 7), label, fill=(248, 250, 252), font=font)

    canvas.save(OUT_SHEET, quality=92)
    print(f"Saved contact sheet: {OUT_SHEET}")


def write_spatial_template() -> None:
    if OUT_SPATIAL_YML.exists():
        print(f"Preserving existing {OUT_SPATIAL_YML}")
        return
    data = {
        "venue": {
            "name": "The Salt Shed (Chicago, IL)",
            "date": "2026-11-30",
            "center_anchor": {
                "label": "Mike Hall (Fixed Center Pillar)",
                "house_x": 0.0,
                "depth_y": 0.5,
                "elevation": "floor",
            },
        },
        "cameras": [
            {
                "channel": op["channel"],
                "sample_id": op["id"],
                "house_x": None,
                "depth_y": None,
                "elevation": None,
                "sees_mike": False,
                "sees_cameras": [],
                "adjacent_to": [],
                "notes": "",
            }
            for op in OPERATORS[1:]
        ],
    }
    OUT_SPATIAL_YML.write_text(yaml.safe_dump(data, sort_keys=False))
    print(f"Wrote spatial template: {OUT_SPATIAL_YML}")


if __name__ == "__main__":
    build_sheet()
    write_spatial_template()
