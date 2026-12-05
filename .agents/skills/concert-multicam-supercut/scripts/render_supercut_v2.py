#!/usr/bin/env python3
"""
Build and render the v2 enhanced unified Angine de Poitrine + zouz @ The Salt Shed (2026-11-30)
multi-perspective synchronized concert reconstruction:
- Preserves v1 completely untouched; outputs strictly incremented -v2 artifacts
- Single-generation 6M H.264 encode (burns .ass per-segment, lossless -c copy final concat)
  for sharper video, 2x faster render, ~3.4 GiB final size, and safe peak disk usage (< 7 GiB)
- Reference-counted sequential yt-dlp downloads into /tmp/angine-supercut-v2/src/
- Approved r2 live-concert DSP audio restoration (adeclip, adeclick, fizz cuts, soft-knee glue, limiter)
- Opener (zouz): 20-100 Hz sub-bass oscilloscope (lagfun decay) + >90th-pct snare rgbashift
- Band-to-band 2.5s audio-reactive monochrome polka-dot iris wipe into Angine de Poitrine
- Headliner (Angine de Poitrine): per-camera color cohesion, monochrome Lissajous + 320x320 radial FFT
  spectrum ring (gbrp screen blend) at negative space / 2x2 center crosshair (BR tag clear at 1136,558)
- Persistent bottom-right ownership watermark (just3ws.com) + full start-stop source credits
"""
import math
import shutil
import subprocess
import sys
from pathlib import Path

import numpy as np
import yaml
from PIL import Image, ImageDraw
from scipy import signal

BASE_DIR = Path.home() / "ai/media-pipeline/just3ws-mike/_external_archive/angine-2026-11-30-supercut"
RAW_DIR = BASE_DIR / "raw"
BUNDLE_DIR = Path.home() / "ai/media-pipeline/just3ws-mike/_external_archive/bundles/2026-11-30-angine-de-poitrine.bundle"
SCRATCH = Path("/tmp/angine-supercut-v2")
SEG_DIR = SCRATCH / "segments"
SRC_DIR = SCRATCH / "src"
RING_DIR = SCRATCH / "rings"
ASS_DIR = SCRATCH / "ass"

V1_AUDIO = BASE_DIR / "angine-de-poitrine-zouz-salt-shed-2026-11-30-unified-show-audio.m4a"
V1_PRE_OFFSET = 120.86
RAW_OPUS = RAW_DIR / "9z3roD9s6rc.opus.webm"

OUT_VIDEO_TMP = SCRATCH / "angine-de-poitrine-zouz-salt-shed-2026-11-30-unified-show-v2.mp4"
OUT_VIDEO_FINAL = BASE_DIR / "angine-de-poitrine-zouz-salt-shed-2026-11-30-unified-show-v2.mp4"
OUT_AUDIO_FINAL = BASE_DIR / "angine-de-poitrine-zouz-salt-shed-2026-11-30-unified-show-v2-audio.m4a"
OUT_DESC = BASE_DIR / "supercut_description_v2.txt"
OUT_PLAN = BASE_DIR / "supercut_timeline_plan_v2.yml"
DRIFT_YML = BASE_DIR / "supercut_drift_v2.yml"

FPS = 30
VIDEO_BITRATE = "6M"
MIN_FREE_GIB = 6.5
IRIS_DUR = 2.5

# Approved r2 live-concert DSP restoration chain (removes clipping peaks, scratches, and phone-mic fizz)
AUDIO_DSP_V2 = (
    "highpass=f=38:p=2,"
    "adeclip=w=55:o=75:a=8:t=8:n=1000:m=a,"
    "adeclick=w=55:o=75:a=2:t=1.8:b=2:m=a,"
    "equalizer=f=4800:t=q:w=1.8:g=-2.5,"
    "equalizer=f=8500:t=q:w=1.5:g=-3.0,"
    "lowpass=f=15500:p=2,"
    "acompressor=threshold=-14dB:ratio=2.2:attack=12:release=140:knee=6:makeup=1,"
    "alimiter=limit=0.84:attack=3:release=60:level=disabled,"
    "aresample=48000"
)

# Canonical Night 2 (2026-11-30) source metadata
SOURCE_META = {
    "mEpnyVjZMUg": {"channel": "The Meeker", "title": "Zouz -Messie Salt Shed Chicago 11-30-26"},
    "9v0HH7gVtSo": {"channel": "The Meeker", "title": "Zouz -Seuls Salt Shed Chicago 11-30-26"},
    "ecrsRaqhkXQ": {"channel": "bk rokkit", "title": "Angor/ Yor Zarad @ The Salt Shed Chicago Night Two 11/30 - Angine de Poitrine"},
    "ZcFAxR0bV_4": {"channel": "The Meeker", "title": "Angine De Poitrine - Angor, Salt Shed Chicago 11-30-26"},
    "YLFwYarZUaU": {"channel": "The Meeker", "title": "Angine De Poitrine -Yor Zarad Salt Shed Chicago 11-30-26"},
    "7Bk-6LyaliU": {"channel": "bk rokkit", "title": "Tamebsz @ The Salt Shed Chicago Night Two 11/30 - Angine de Poitrine"},
    "8j41YW57Z7o": {"channel": "bk rokkit", "title": "Mata Zyklek @ The Salt Shed Chicago Night Two 11/30 - Angine de Poitrine"},
    "QxwpdWq8uWc": {"channel": "Scott Brinkman", "title": "November 30, 2026"},
    "SrOCULQs1hs": {"channel": "bk rokkit", "title": "Ababa Hotel @ The Salt Shed Chicago Night Two 11/30 - Angine de Poitrine"},
    "2k10q3jo7MA": {"channel": "bk rokkit", "title": "Sarniezz @ The Salt Shed Chicago Night Two 11/30 - Angine de Poitrine"},
    "Tfq0q6DLxKI": {"channel": "Mark Martinelli", "title": "Angine de Poitrine at Salt Shed 11/30/26"},
    "WCjw6MKPmCg": {"channel": "elen", "title": "Angine de Poitrine - Sarniezz (Salt Shed, Chicago 11/30/2026)"},
    "lDxyMd942cc": {"channel": "Tim Scott", "title": "Sarniezz Live - Angine de Poitrine - Salt Shed Chicago Nov 30th, 2026"},
    "v5YybAkDXCc": {"channel": "Midwest Lawn Dude", "title": "Angine de Poitrine chicago 2026 @ the Salt Shed"},
    "PZih4CFXzaQ": {"channel": "PZih4CFXzaQ", "title": "Angine de Poitrine - Sarniezz @ The Salt Shed 11/30/26"},
    "S5ir4QqAwbo": {"channel": "bk rokkit", "title": "Fabienk @ The Salt Shed Chicago Night Two 11/30 - Angine de Poitrine"},
    "QrPxT7tdZRo": {"channel": "Ken Braxton", "title": "Angine de Poitrine 11/30/26 @ The Salt Shed- Chicago, IL"},
    "aZxorsRujJg": {"channel": "Retro Top 40 Radio", "title": "Angine de Poitrine - Fabienk (LIVE) | The Salt Shed, Chicago | November 30, 2026"},
    "afASYvBms0o": {"channel": "bk rokkit", "title": "Sherpa @ The Salt Shed Chicago Night Two 11/30 - Angine de Poitrine"},
    "2W1I-IrQrNQ": {"channel": "roma", "title": "angine de poitrine"},
    "qZRih9bds7o": {"channel": "Tex Dixigas", "title": "Angine de Poitrine live at The Salt Shed Chicago 30th nov 26 pt2 vid: special agent Frank"},
}

CAM_GRADE = {
    "ecrsRaqhkXQ": "eq=contrast=1.04:brightness=0.00:saturation=1.02",
    "7Bk-6LyaliU": "eq=contrast=1.04:brightness=0.00:saturation=1.02",
    "8j41YW57Z7o": "eq=contrast=1.04:brightness=0.00:saturation=1.02",
    "SrOCULQs1hs": "eq=contrast=1.04:brightness=0.00:saturation=1.02",
    "2k10q3jo7MA": "eq=contrast=1.04:brightness=0.00:saturation=1.02",
    "S5ir4QqAwbo": "eq=contrast=1.04:brightness=0.00:saturation=1.02",
    "afASYvBms0o": "eq=contrast=1.04:brightness=0.00:saturation=1.02",
    "Tfq0q6DLxKI": "eq=contrast=1.10:brightness=-0.02:saturation=0.92,colorbalance=rs=-0.04:bs=0.03",
    "WCjw6MKPmCg": "eq=contrast=1.08:brightness=-0.02:saturation=0.95,colorbalance=rs=-0.02:gs=-0.01:bs=0.02",
    "lDxyMd942cc": "eq=contrast=1.06:brightness=-0.01:saturation=0.96,colorbalance=rs=-0.03:bs=0.02",
    "v5YybAkDXCc": "eq=contrast=1.07:brightness=-0.01:saturation=0.95",
    "QxwpdWq8uWc": "eq=contrast=1.06:brightness=-0.01:saturation=0.96",
    "ZcFAxR0bV_4": "eq=contrast=1.06:brightness=-0.01:saturation=0.96",
    "YLFwYarZUaU": "eq=contrast=1.06:brightness=-0.01:saturation=0.96",
    "QrPxT7tdZRo": "eq=contrast=1.07:brightness=-0.01:saturation=0.95",
    "aZxorsRujJg": "eq=contrast=1.06:brightness=-0.01:saturation=0.96",
    "2W1I-IrQrNQ": "eq=contrast=1.07:brightness=-0.01:saturation=0.95",
    "qZRih9bds7o": "eq=contrast=1.07:brightness=-0.01:saturation=0.95",
}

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

PRE_SHOW = [
    {"type": "still", "path": str(BUNDLE_DIR / "8fce9eca-63fd-4d54-8842-0390293baddf.jpg"), "duration": 6.0, "label": "Pre-Show Stage (19:23 CST) · Mike Hall", "song": "Pre-Show · The Salt Shed (19:23 CST)"},
    {"type": "still", "path": str(BUNDLE_DIR / "a5585f1b-22b1-4460-8290-cb6e4b3002c1.jpg"), "duration": 6.0, "label": "Pre-Show Crowd (19:34 CST) · Mike Hall", "song": "Pre-Show · The Salt Shed (19:34 CST)"},
    {"type": "zouz", "id": "mEpnyVjZMUg", "duration": 55.38, "label": "The Meeker · Zouz - Messie", "song": "zouz (Opener) · Messie"},
    {"type": "zouz", "id": "9v0HH7gVtSo", "duration": 53.48, "label": "The Meeker · Zouz - Seuls", "song": "zouz (Opener) · Seuls"},
]

POST_SHOW = [
    {"type": "video_path", "path": str(BUNDLE_DIR / "73a99847-f06d-45ad-a428-073f594f2b08.mp4"), "duration": 12.63, "label": "Departing Crowd (22:14 CST) · Mike Hall", "song": "Post-Show · Departing The Salt Shed (22:14 CST)"},
    {"type": "still", "path": str(BUNDLE_DIR / "f8fc80f8-f6c6-48c2-a7e8-d96203f34ac8.jpg"), "duration": 8.0, "label": "Where's Mike? Crowd Frame · Mike Hall", "song": "Post-Show · Credits & Source Archive"},
]

VIZ_POS = {
    1: (1560, 36),
    2: (800, 12),
    3: (1120, 380),
    4: (800, 380),
}

TILE_LAYOUTS = {
    2: [(28, 68, "L"), (976, 18, "R")],
    3: [(28, 68, "L"), (1296, 18, "TR"), (1296, 558, "BR")],
    4: [(28, 68, "TL"), (976, 18, "TR"), (28, 558, "BL"), (1136, 558, "BR")],
}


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


def write_segment_ass(seg_key: str, dur: float, song: str, credit_label: str, cams: list[dict] | None = None) -> Path:
    ASS_DIR.mkdir(parents=True, exist_ok=True)
    ass_path = ASS_DIR / f"{seg_key}.ass"
    end_t = ass_ts(dur + 0.5)
    lines = [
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
        "Style: Watermark,Helvetica Neue,19,&H55F8FAFC,&H000000FF,&H700F172A,&HB00F172A,1,0,0,0,100,100,0,0,1,1.5,0,3,28,28,24,1",
        "",
        "[Events]",
        "Format: Layer, Start, End, Style, Name, MarginL, MarginR, MarginV, Effect, Text",
        f"Dialogue: 0,0:00:00.00,{end_t},SongHeader,,0,0,0,,{song}",
        f"Dialogue: 0,0:00:00.00,{end_t},CamCredit,,0,0,0,,{credit_label}",
        f"Dialogue: 2,0:00:00.00,{end_t},Watermark,,0,0,0,,just3ws.com · Mike Hall · Synchronized Multi-Perspective Reconstruction",
    ]
    if cams and len(cams) in TILE_LAYOUTS:
        for (tx, ty, pos_tag), cam in zip(TILE_LAYOUTS[len(cams)], cams):
            lines.append(
                f"Dialogue: 1,0:00:00.00,{end_t},TileTag,,0,0,0,,"
                f"{{\\an7\\pos({tx},{ty})}}{pos_tag} · {cam['channel']}"
            )
    ass_path.write_text("\n".join(lines) + "\n")
    return ass_path


def resolve_master_audio() -> tuple[Path, float]:
    local_opus = SRC_DIR / "9z3roD9s6rc.opus.webm"
    if local_opus.exists() and local_opus.stat().st_size > 1_000_000:
        return local_opus, 0.0
    SRC_DIR.mkdir(parents=True, exist_ok=True)
    print(f"  [yt-dlp] Fetching 48 kHz Opus master audio 9z3roD9s6rc -> {local_opus}", flush=True)
    subprocess.run(
        [
            "yt-dlp", "-q", "--no-warnings",
            "--socket-timeout", "20", "--retries", "5", "--fragment-retries", "5",
            "-f", "251/bestaudio",
            "-o", str(local_opus),
            "https://youtu.be/9z3roD9s6rc",
        ],
        check=True,
    )
    return local_opus, 0.0


def ensure_clip(cid: str) -> Path:
    local_tmp = SRC_DIR / f"{cid}.mp4"
    if local_tmp.exists() and local_tmp.stat().st_size > 10_000:
        return local_tmp
    SRC_DIR.mkdir(parents=True, exist_ok=True)
    # Use video-only stream for Angine set clips (audio comes from master); include audio for zouz
    fmt = (
        "bv*[height<=1080][ext=mp4]+ba[ext=m4a]/b[height<=1080][ext=mp4]/b[ext=mp4]"
        if cid in ("mEpnyVjZMUg", "9v0HH7gVtSo")
        else "bv*[height<=1080][ext=mp4]/b[height<=1080][ext=mp4]/b[ext=mp4]"
    )
    print(f"  [yt-dlp] Fetching {cid} -> {local_tmp}", flush=True)
    subprocess.run(
        [
            "yt-dlp", "-q", "--no-warnings",
            "--socket-timeout", "20", "--retries", "5", "--fragment-retries", "5",
            "-f", fmt,
            "--merge-output-format", "mp4",
            "-o", str(local_tmp),
            f"https://youtu.be/{cid}",
        ],
        check=True,
    )
    return local_tmp


def load_pcm(path: Path, start: float, duration: float, sr: int = 8000, channels: int = 1) -> np.ndarray:
    cmd = [
        "ffmpeg", "-v", "error",
        "-ss", f"{start:.3f}", "-t", f"{duration:.3f}", "-i", str(path),
        "-ac", str(channels), "-ar", str(sr), "-f", "f32le", "pipe:1",
    ]
    raw = subprocess.check_output(cmd)
    arr = np.frombuffer(raw, dtype=np.float32)
    if channels == 2:
        arr = arr.reshape(-1, 2)
    return arr


def bandpass(x: np.ndarray, sr: int, lo: float, hi: float) -> np.ndarray:
    sos = signal.butter(4, [lo, hi], btype="bandpass", fs=sr, output="sos")
    return signal.sosfiltfilt(sos, x)


def detect_snare_peaks(audio_path: Path, start: float, duration: float, max_peaks: int = 24) -> list[float]:
    sr = 22050
    pcm = load_pcm(audio_path, start, duration, sr=sr, channels=1)
    if len(pcm) < sr:
        return []
    hi = bandpass(pcm, sr, 2000.0, 8000.0)
    hop = sr // FPS
    env = np.array([np.sqrt(np.mean(hi[i : i + hop] ** 2)) for i in range(0, len(hi) - hop, hop)])
    diff = np.maximum(0.0, np.diff(env, prepend=env[0]))
    thresh = float(np.percentile(diff, 92))
    peaks, props = signal.find_peaks(diff, height=thresh, distance=int(FPS * 1.2))
    if len(peaks) > max_peaks:
        top_idx = np.argsort(props["peak_heights"])[-max_peaks:]
        peaks = np.sort(peaks[top_idx])
    return [round(float(p) / FPS, 3) for p in peaks]


def render_radial_ring_video(audio_path: Path, start: float, duration: float, out_path: Path, size: int = 320) -> None:
    if out_path.exists() and out_path.stat().st_size > 1000:
        return
    sr = 24000
    pcm = load_pcm(audio_path, start, duration, sr=sr, channels=1)
    n_frames = max(1, int(round(duration * FPS)))
    n_bins = 64
    fft_size = 2048
    window = np.hanning(fft_size)
    freqs = np.fft.rfftfreq(fft_size, 1.0 / sr)
    edges = np.geomspace(45.0, 10000.0, n_bins + 1)

    raw_mags = np.zeros((n_frames, n_bins), dtype=np.float32)
    hop = sr / FPS
    for f in range(n_frames):
        idx = int(f * hop)
        chunk = pcm[idx : idx + fft_size]
        if len(chunk) < fft_size:
            chunk = np.pad(chunk, (0, fft_size - len(chunk)))
        spec = np.abs(np.fft.rfft(chunk * window))
        for b in range(n_bins):
            mask = (freqs >= edges[b]) & (freqs < edges[b + 1])
            if np.any(mask):
                raw_mags[f, b] = float(np.mean(spec[mask]))

    norm = np.percentile(raw_mags, 97) + 1e-6
    raw_mags = np.clip(raw_mags / norm, 0.0, 1.35)

    smooth = np.zeros_like(raw_mags)
    cur = np.zeros(n_bins, dtype=np.float32)
    for f in range(n_frames):
        cur = np.maximum(raw_mags[f], cur * 0.78)
        smooth[f] = cur

    cmd = [
        "ffmpeg", "-y", "-loglevel", "error",
        "-f", "rawvideo", "-vcodec", "rawvideo", "-pix_fmt", "rgb24",
        "-s", f"{size}x{size}", "-r", str(FPS), "-i", "pipe:0",
        "-c:v", "h264_videotoolbox", "-b:v", "4M", "-pix_fmt", "yuv420p",
        str(out_path),
    ]
    proc = subprocess.Popen(cmd, stdin=subprocess.PIPE)
    cx = cy = size // 2
    r_base = int(size * 0.34)
    r_max_add = int(size * 0.14)

    for f in range(n_frames):
        img = Image.new("RGB", (size, size), (0, 0, 0))
        draw = ImageDraw.Draw(img)
        draw.ellipse((cx - r_base, cy - r_base, cx + r_base, cy + r_base), outline=(75, 80, 90), width=1)
        pts = []
        for b in range(n_bins):
            ang = (2.0 * math.pi * b) / n_bins - math.pi / 2.0
            val = float(smooth[f, b])
            r_out = r_base + val * r_max_add
            x0 = cx + math.cos(ang) * r_base
            y0 = cy + math.sin(ang) * r_base
            x1 = cx + math.cos(ang) * r_out
            y1 = cy + math.sin(ang) * r_out
            shade = int(min(255, 130 + val * 125))
            draw.line((x0, y0, x1, y1), fill=(shade, shade, shade), width=2)
            pts.append((x1, y1))
        if len(pts) > 2:
            draw.polygon(pts, outline=(225, 228, 235))
        proc.stdin.write(img.tobytes())

    proc.stdin.close()
    proc.wait()
    if proc.returncode != 0:
        raise RuntimeError(f"Radial ring ffmpeg failed for {out_path}")


def render_polka_dot_iris(zouz_tail_src: Path, angor_head_src: Path, audio_path: Path, audio_offset: float, out_path: Path, seg_ass: Path) -> Path:
    if out_path.exists() and out_path.stat().st_size > 1000:
        return out_path
    RING_DIR.mkdir(parents=True, exist_ok=True)
    matte = RING_DIR / "polka_dot_matte.mp4"
    w, h = 1920, 1080
    n_frames = int(round(IRIS_DUR * FPS))
    pcm = load_pcm(audio_path, audio_offset, IRIS_DUR, sr=16000, channels=1)
    hop = max(1, len(pcm) // max(1, n_frames))
    rms = np.array([np.sqrt(np.mean(pcm[i * hop : (i + 1) * hop] ** 2)) for i in range(n_frames)])
    rms = rms / (np.max(rms) + 1e-6)

    proc = subprocess.Popen(
        [
            "ffmpeg", "-y", "-loglevel", "error",
            "-f", "rawvideo", "-vcodec", "rawvideo", "-pix_fmt", "gray",
            "-s", f"{w}x{h}", "-r", str(FPS), "-i", "pipe:0",
            "-c:v", "h264_videotoolbox", "-b:v", "6M", "-pix_fmt", "yuv420p",
            str(matte),
        ],
        stdin=subprocess.PIPE,
    )
    spacing = 120
    max_r = spacing * 0.80
    smooth_rms = 0.0
    for f in range(n_frames):
        prog = f / max(1, n_frames - 1)
        eased = prog * prog * (3.0 - 2.0 * prog)
        smooth_rms = max(float(rms[f]), smooth_rms * 0.82)
        img = Image.new("L", (w, h), 0)
        draw = ImageDraw.Draw(img)
        for row_idx, y in enumerate(range(spacing // 2, h + spacing, spacing)):
            x_off = (spacing // 2) if (row_idx % 2 == 1) else 0
            for x in range(x_off, w + spacing, spacing):
                dist = math.hypot((x - w / 2) / (w / 2), (y - h / 2) / (h / 2)) / 1.42
                local_p = np.clip((eased * 1.45) - dist * 0.45 + smooth_rms * 0.08 * math.sin(prog * math.pi), 0.0, 1.0)
                r = local_p * max_r
                if r >= 1.0:
                    draw.ellipse((x - r, y - r, x + r, y + r), fill=255)
        proc.stdin.write(img.tobytes())
    proc.stdin.close()
    proc.wait()

    subprocess.run(
        [
            "ffmpeg", "-y", "-loglevel", "error",
            "-sseof", f"-{IRIS_DUR:.2f}", "-t", str(IRIS_DUR), "-i", str(zouz_tail_src),
            "-ss", "9.0", "-t", str(IRIS_DUR), "-i", str(angor_head_src),
            "-i", str(matte),
            "-ss", f"{audio_offset:.3f}", "-t", str(IRIS_DUR), "-i", str(audio_path),
            "-filter_complex",
            "[0:v]fps=30,scale=1920:1080:force_original_aspect_ratio=decrease,pad=1920:1080:(ow-iw)/2:(oh-ih)/2:color=#0f172a,setsar=1,format=yuv420p[va];"
            "[1:v]fps=30,scale=1920:1080:force_original_aspect_ratio=decrease,pad=1920:1080:(ow-iw)/2:(oh-ih)/2:color=#0f172a,setsar=1,format=yuv420p[vb];"
            "[2:v]fps=30,format=yuv420p[m];"
            f"[va][vb][m]maskedmerge,ass={seg_ass}[v];"
            f"[3:a]{AUDIO_DSP_V2},afade=t=in:st=0:d=0.6[a]",
            "-map", "[v]", "-map", "[a]",
            "-t", str(IRIS_DUR),
            "-c:v", "h264_videotoolbox", "-b:v", VIDEO_BITRATE, "-pix_fmt", "yuv420p",
            "-c:a", "aac", "-b:a", "320k", "-ar", "48000", "-ac", "2",
            str(out_path),
        ],
        check=True,
    )
    matte.unlink(missing_ok=True)
    return out_path


def render_zouz_segment(item: dict, idx: int, seg_ass: Path) -> Path:
    out = SEG_DIR / f"pre_{idx:02d}.mp4"
    if out.exists() and out.stat().st_size > 1000:
        return out
    src = ensure_clip(item["id"])
    dur = item["duration"]
    peaks = detect_snare_peaks(src, 0.0, dur, max_peaks=24)
    enable_expr = "+".join(f"between(t,{p:.3f},{p+0.066:.3f})" for p in peaks) or "0"

    filt = (
        "[0:v]fps=30,scale=1920:1080:force_original_aspect_ratio=decrease,"
        "pad=1920:1080:(ow-iw)/2:(oh-ih)/2:color=#0f172a,setsar=1,"
        f"rgbashift=rh=7:bh=-7:rv=-2:bv=2:enable='{enable_expr}',format=gbrp,split=2[b1][b2];"
        "[0:a]asplit=2[aout][awave];"
        "[awave]highpass=f=20,lowpass=f=100,showwaves=s=1920x140:mode=cline:rate=30:colors=0xF8FAFC:scale=sqrt,"
        "format=rgba,lagfun=decay=0.82,format=gbrp[wave];"
        "[b1]crop=1920:140:0:930[band];"
        "[band][wave]blend=all_mode=screen[band_viz];"
        f"[b2][band_viz]overlay=0:930,format=yuv420p,ass={seg_ass}[v];"
        f"[aout]{AUDIO_DSP_V2}[a]"
    )
    subprocess.run(
        [
            "ffmpeg", "-y", "-loglevel", "error",
            "-i", str(src),
            "-filter_complex", filt,
            "-map", "[v]", "-map", "[a]",
            "-c:v", "h264_videotoolbox", "-b:v", VIDEO_BITRATE, "-pix_fmt", "yuv420p",
            "-c:a", "aac", "-b:a", "320k", "-ar", "48000", "-ac", "2",
            str(out),
        ],
        check=True,
    )
    return out


def build_segments() -> list[dict]:
    master_dur = 4438.33
    pts = {0.0, master_dur}
    for c in SET_CLIPS:
        s = max(0.0, c["start"])
        e = min(master_dur, c["end"])
        if e - s > 0.5:
            pts.add(round(s, 3))
            pts.add(round(e, 3))
    sorted_pts = sorted(pts)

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
                info = SOURCE_META.get(c["id"], {})
                active.append({
                    "id": c["id"],
                    "channel": info.get("channel", c["id"]),
                    "title": info.get("title", c["id"]),
                    "priority": c["priority"],
                    "clip_in": round(max(0.0, clip_in), 3),
                })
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
    return set_segments


def render_set_segment_v2(seg: dict, idx: int, drift_map: dict, audio_path: Path, audio_base_off: float, seg_ass: Path) -> Path:
    out = SEG_DIR / f"set_{idx:03d}.mp4"
    if out.exists() and out.stat().st_size > 1000:
        return out

    dur = seg["duration"]
    m_start = seg["master_start"]
    a_start = audio_base_off + m_start
    cams = seg["cams"]

    if not cams:
        src_v = ensure_clip("9z3roD9s6rc")
        subprocess.run(
            [
                "ffmpeg", "-y", "-loglevel", "error",
                "-ss", str(m_start), "-t", str(dur), "-i", str(src_v),
                "-ss", str(a_start), "-t", str(dur), "-i", str(audio_path),
                "-filter_complex",
                "[0:v]fps=30,scale=1920:1080:force_original_aspect_ratio=decrease,"
                f"pad=1920:1080:(ow-iw)/2:(oh-ih)/2:color=#0f172a,setsar=1,ass={seg_ass}[v];"
                f"[1:a]{AUDIO_DSP_V2}[a]",
                "-map", "[v]", "-map", "[a]",
                "-c:v", "h264_videotoolbox", "-b:v", VIDEO_BITRATE, "-pix_fmt", "yuv420p",
                "-c:a", "aac", "-b:a", "320k", "-ar", "48000", "-ac", "2",
                str(out),
            ],
            check=True,
        )
        return out

    RING_DIR.mkdir(parents=True, exist_ok=True)
    ring_mp4 = RING_DIR / f"ring_{idx:03d}.mp4"
    render_radial_ring_video(audio_path, a_start, dur, ring_mp4, size=320)

    inputs = []
    for c in cams:
        inputs.extend(["-ss", str(c["clip_in"]), "-t", str(dur + 0.5), "-i", str(ensure_clip(c["id"]))])
    audio_idx = len(cams)
    ring_idx = len(cams) + 1
    inputs.extend(["-ss", str(a_start), "-t", str(dur), "-i", str(audio_path)])
    inputs.extend(["-i", str(ring_mp4)])

    n = len(cams)
    filters = []

    def cam_prefix(i: int, cid: str) -> str:
        pts_scale = drift_map.get(cid, {}).get("pts_scale", 1.0)
        pts_f = f"setpts=(PTS-STARTPTS)*{pts_scale:.7f}," if abs(pts_scale - 1.0) > 1e-6 else ""
        grade = CAM_GRADE.get(cid, "")
        grade_f = f",{grade}" if grade else ""
        return f"[{i}:v]{pts_f}fps=30{grade_f}"

    if n == 1:
        filters.append(
            f"{cam_prefix(0, cams[0]['id'])},scale=1920:1080:force_original_aspect_ratio=decrease,"
            "pad=1920:1080:(ow-iw)/2:(oh-ih)/2:color=#0f172a,setsar=1,format=gbrp,split=2[grid1][grid2]"
        )
    elif n == 2:
        for i in range(2):
            filters.append(
                f"{cam_prefix(i, cams[i]['id'])},scale=960:1080:force_original_aspect_ratio=decrease,"
                f"pad=960:1080:(ow-iw)/2:(oh-ih)/2:color=#0f172a,setsar=1[t{i}]"
            )
        filters.append("[t0][t1]hstack=inputs=2,format=gbrp,split=2[grid1][grid2]")
    elif n == 3:
        filters.append(
            f"{cam_prefix(0, cams[0]['id'])},scale=1280:1080:force_original_aspect_ratio=decrease,"
            "pad=1280:1080:(ow-iw)/2:(oh-ih)/2:color=#0f172a,setsar=1[t0]"
        )
        for i in (1, 2):
            filters.append(
                f"{cam_prefix(i, cams[i]['id'])},scale=640:540:force_original_aspect_ratio=decrease,"
                f"pad=640:540:(ow-iw)/2:(oh-ih)/2:color=#0f172a,setsar=1[t{i}]"
            )
        filters.append("[t1][t2]vstack=inputs=2[right];[t0][right]hstack=inputs=2,format=gbrp,split=2[grid1][grid2]")
    else:
        for i in range(4):
            filters.append(
                f"{cam_prefix(i, cams[i]['id'])},scale=960:540:force_original_aspect_ratio=decrease,"
                f"pad=960:540:(ow-iw)/2:(oh-ih)/2:color=#0f172a,setsar=1[t{i}]"
            )
        filters.append(
            "[t0][t1]hstack=inputs=2[top];[t2][t3]hstack=inputs=2[bot];"
            "[top][bot]vstack=inputs=2,format=gbrp,split=2[grid1][grid2]"
        )

    vx, vy = VIZ_POS[n]
    filters.append(
        f"[{audio_idx}:a]asplit=2[aout][aviz];"
        "[aviz]adelay=0|2.5,avectorscope=s=280x280:r=30:m=lissajous:draw=line:scale=sqrt:"
        "rc=245:gc=245:bc=245:rf=18:gf=18:bf=18,pad=320:320:20:20:color=black,format=gbrp[liss];"
        f"[{ring_idx}:v]fps=30,format=gbrp[ring];"
        "[ring][liss]blend=all_mode=screen[viz];"
        f"[grid1]crop=320:320:{vx}:{vy}[bg_patch];"
        "[bg_patch][viz]blend=all_mode=screen[patch_viz];"
        f"[grid2][patch_viz]overlay={vx}:{vy},format=yuv420p,ass={seg_ass}[v];"
        f"[aout]{AUDIO_DSP_V2}[a]"
    )

    subprocess.run(
        [
            "ffmpeg", "-y", "-loglevel", "error",
            *inputs,
            "-filter_complex", ";".join(filters),
            "-map", "[v]", "-map", "[a]",
            "-t", str(dur),
            "-c:v", "h264_videotoolbox", "-b:v", VIDEO_BITRATE, "-pix_fmt", "yuv420p",
            "-c:a", "aac", "-b:a", "320k", "-ar", "48000", "-ac", "2",
            str(out),
        ],
        check=True,
    )
    ring_mp4.unlink(missing_ok=True)
    return out


def render_still_or_post(item: dict, prefix: str, idx: int, seg_ass: Path) -> Path:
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
            f"pad=1920:1080:(ow-iw)/2:(oh-ih)/2:color=#0f172a,setsar=1,ass={seg_ass}[v]",
            "-map", "[v]", "-map", "1:a",
            "-c:v", "h264_videotoolbox", "-b:v", VIDEO_BITRATE, "-pix_fmt", "yuv420p",
            "-c:a", "aac", "-b:a", "320k", "-ar", "48000", "-ac", "2",
            str(out),
        ]
    else:
        cmd = [
            "ffmpeg", "-y", "-loglevel", "error",
            "-i", item["path"],
            "-filter_complex",
            "[0:v]fps=30,scale=1920:1080:force_original_aspect_ratio=decrease,"
            f"pad=1920:1080:(ow-iw)/2:(oh-ih)/2:color=#0f172a,setsar=1,ass={seg_ass}[v];"
            "[0:a]highpass=f=35,aresample=48000[a]",
            "-map", "[v]", "-map", "[a]",
            "-c:v", "h264_videotoolbox", "-b:v", VIDEO_BITRATE, "-pix_fmt", "yuv420p",
            "-c:a", "aac", "-b:a", "320k", "-ar", "48000", "-ac", "2",
            str(out),
        ]
    subprocess.run(cmd, check=True)
    return out


def write_description(timeline_entries: list[dict]) -> None:
    desc_chapters = []
    source_credits = {}
    t_cursor = 0.0

    for entry in timeline_entries:
        dur = entry["duration"]
        start_s = t_cursor
        end_s = t_cursor + dur
        t_cursor = end_s
        desc_chapters.append(f"{fmt_ts(start_s)} - {fmt_ts(end_s)} | {entry['song']} ({fmt_ts(dur)}) | {entry['credit_label']}")
        for cid in entry.get("source_ids", []):
            info = SOURCE_META.get(cid, {})
            if cid not in source_credits:
                source_credits[cid] = {
                    "channel": info.get("channel", cid),
                    "title": info.get("title", cid),
                    "url": f"https://youtu.be/{cid}",
                    "windows": [],
                }
            source_credits[cid]["windows"].append((start_s, end_s))

    for info in source_credits.values():
        merged = []
        for s_w, e_w in sorted(info["windows"]):
            if merged and abs(s_w - merged[-1][1]) < 0.25:
                merged[-1] = (merged[-1][0], e_w)
            else:
                merged.append((s_w, e_w))
        info["windows"] = merged

    desc = [
        "Angine de Poitrine with zouz at The Salt Shed (Chicago, IL) - November 30, 2026 [v2 Synchronized Multi-Perspective Reconstruction]",
        "",
        "What a night in Chicago. If you were in the room at The Salt Shed for Night 2, you felt how special that energy was: zouz tearing the roof off the opening slot and Angine de Poitrine locking the whole floor into a hypnotic, joyous groove.",
        "",
        "This synchronized multi-perspective reconstruction brings together the many fan-shot angles captured across the room and locks every single clip to the exact same moment in time on Choose Joy with CJ's unbroken 48 kHz audio recording (9z3roD9s6rc). Just like being part of a live crowd, every individual perspective becomes part of something bigger when experienced together.",
        "",
        "Huge thanks and deep gratitude to:",
        "- Angine de Poitrine (Khn & Klek) and zouz for an unforgettable Night 2 performance.",
        "- The Salt Shed crew, sound engineers, and lighting team for an incredible room.",
        "- Choose Joy with CJ for capturing the continuous full-set audio backbone that makes synchronization possible.",
        "- Every fan and videographer listed below who hit record and shared their perspective on YouTube so the whole community could relive the night from every angle.",
        "",
        "Technical notes (v2): Windowed clock-drift alignment, live-room DSP peak and scratch restoration, audio-reactive sub-bass oscilloscope on zouz, monochrome polka-dot iris transition, per-camera color cohesion, and a center-crosshair monochrome Lissajous + radial FFT ring on Angine de Poitrine. Curated and edited by Mike Hall (just3ws.com) as a non-commercial, transformative archival tribute. Please click through and support every original channel linked below.",
        "",
        "Companion Playlist: https://www.youtube.com/playlist?list=PLaoHNywA8owE",
        "Ramblin' & Amblin' Companion Episode: https://youtu.be/C33erPK8u-c",
        "Project Archive & Engineering Writeup: https://just3ws.com",
        "",
        "TIMESTAMPS & CAMERA ANGLES (Start - Stop | Section (Duration) | Active Perspectives):",
        *desc_chapters,
        "",
        "FULL SOURCE CREDITS & APPEARANCE WINDOWS (ORIGINAL UPLOADERS & LINKS):",
    ]
    for cid, info in source_credits.items():
        win_str = ", ".join(f"{fmt_ts(s_w)}-{fmt_ts(e_w)}" for s_w, e_w in info["windows"])
        desc.append(f"- {info['channel']} | {info['title']} | Appears: {win_str} | {info['url']}")
    desc.append("- Choose Joy with CJ (Master Audio Backbone) | Angine de Poitrine live show, full audio with pictures at the Salt Shed in Chicago N2 11-30-2026 | Appears: 02:03-1:16:02 | https://youtu.be/9z3roD9s6rc")
    desc.append("- Mike Hall (Curator & Bookends) | Pre-show stills (19:23, 19:34 CST) & departing crowd clip (22:14 CST) | Appears: 00:00-00:12, 1:16:02-1:16:22 | https://youtu.be/C33erPK8u-c")
    OUT_DESC.write_text("\n".join(desc) + "\n")


def check_disk_guard(force: bool) -> None:
    usage = shutil.disk_usage("/")
    free_gib = usage.free / (1024 ** 3)
    print(f"[preflight] Free disk on /: {free_gib:.2f} GiB (minimum required: {MIN_FREE_GIB:.1f} GiB)", flush=True)
    if free_gib < MIN_FREE_GIB and not force:
        raise SystemExit(f"ABORTED: Only {free_gib:.2f} GiB free on / (need >= {MIN_FREE_GIB:.1f} GiB). Pass --force to override.")


def main() -> None:
    plan_only = "--plan-only" in sys.argv
    force = "--force" in sys.argv
    if not plan_only:
        check_disk_guard(force)

    SEG_DIR.mkdir(parents=True, exist_ok=True)
    drift_map = {}
    if DRIFT_YML.exists():
        try:
            loaded = yaml.safe_load(DRIFT_YML.read_text())
            if isinstance(loaded, dict):
                drift_map = loaded
        except OSError:
            print("[warn] Could not read supercut_drift_v2.yml (Drive paused/evicted); proceeding with empty drift map", flush=True)

    set_segments = build_segments()
    audio_path, audio_base_off = resolve_master_audio()

    # Track last segment index where each set clip is needed so we can delete it immediately after
    last_use: dict[str, int] = {}
    for idx, seg in enumerate(set_segments):
        for c in seg["cams"]:
            last_use[c["id"]] = idx
        if not seg["cams"]:
            last_use["9z3roD9s6rc"] = idx

    timeline_entries = []
    seg_files = []

    for i, item in enumerate(PRE_SHOW):
        entry = {
            "duration": item["duration"],
            "song": item["song"],
            "credit_label": item["label"],
            "source_ids": [item["id"]] if "id" in item else [],
        }
        timeline_entries.append(entry)
        if not plan_only:
            seg_ass = write_segment_ass(f"pre_{i:02d}", item["duration"], item["song"], item["label"])
            if item["type"] == "zouz":
                seg_files.append(render_zouz_segment(item, i, seg_ass))
                if item["id"] == "mEpnyVjZMUg":
                    (SRC_DIR / "mEpnyVjZMUg.mp4").unlink(missing_ok=True)
            else:
                seg_files.append(render_still_or_post(item, "pre", i, seg_ass))

    # 2.5s monochrome polka-dot iris wipe between zouz and Angine de Poitrine
    iris_entry = {
        "duration": IRIS_DUR,
        "song": "Transition · zouz -> Angine de Poitrine",
        "credit_label": "Monochrome Polka-Dot Iris Wipe (v2)",
        "source_ids": [],
    }
    timeline_entries.append(iris_entry)
    if not plan_only:
        iris_out = SEG_DIR / "trans_iris.mp4"
        if iris_out.exists() and iris_out.stat().st_size > 1000:
            seg_files.append(iris_out)
        else:
            iris_ass = write_segment_ass("trans_iris", IRIS_DUR, iris_entry["song"], iris_entry["credit_label"])
            seg_files.append(
                render_polka_dot_iris(
                    ensure_clip("9v0HH7gVtSo"),
                    ensure_clip("ecrsRaqhkXQ"),
                    audio_path,
                    audio_base_off,
                    iris_out,
                    iris_ass,
                )
            )
            (SRC_DIR / "9v0HH7gVtSo.mp4").unlink(missing_ok=True)

    pos_tags_map = {2: ["L", "R"], 3: ["L", "TR", "BR"], 4: ["TL", "TR", "BL", "BR"]}
    for i, seg in enumerate(set_segments):
        cams = seg["cams"]
        if not cams:
            label = "Choose Joy with CJ (Master Audio)"
        elif len(cams) in pos_tags_map:
            label = " + ".join(f"{tag}: {c['channel']}" for tag, c in zip(pos_tags_map[len(cams)], cams))
        else:
            label = cams[0]["channel"]
        song_title = f"Angine de Poitrine · {seg['song']} ({len(cams)} cam{'s' if len(cams) != 1 else ''})"
        entry = {
            "duration": seg["duration"],
            "song": song_title,
            "credit_label": label,
            "source_ids": [c["id"] for c in cams],
            "cams": [{"id": c["id"], "channel": c["channel"]} for c in cams],
        }
        timeline_entries.append(entry)
        if not plan_only:
            print(f"[{i+1:02d}/{len(set_segments):02d}] {fmt_ts(seg['master_start'])}..{fmt_ts(seg['master_end'])} ({seg['duration']:5.1f}s) | {len(cams)} cams | {seg['song']}", flush=True)
            seg_ass = write_segment_ass(f"set_{i:03d}", seg["duration"], song_title, label, cams)
            seg_files.append(render_set_segment_v2(seg, i, drift_map, audio_path, audio_base_off, seg_ass))
            # Reference-counted cleanup of downloaded source clips
            for cid, end_idx in list(last_use.items()):
                if end_idx == i:
                    (SRC_DIR / f"{cid}.mp4").unlink(missing_ok=True)

    for i, item in enumerate(POST_SHOW):
        entry = {
            "duration": item["duration"],
            "song": item["song"],
            "credit_label": item["label"],
            "source_ids": [],
        }
        timeline_entries.append(entry)
        if not plan_only:
            seg_ass = write_segment_ass(f"post_{i:02d}", item["duration"], item["song"], item["label"])
            seg_files.append(render_still_or_post(item, "post", i, seg_ass))

    write_description(timeline_entries)
    OUT_PLAN.write_text(yaml.safe_dump({"segments": timeline_entries}, sort_keys=False))

    if plan_only:
        total_dur = sum(e["duration"] for e in timeline_entries)
        print(f"[plan-only] Validated {len(timeline_entries)} v2 segments, total duration {fmt_ts(total_dur)} ({total_dur:.2f}s)")
        return

    shutil.rmtree(SRC_DIR, ignore_errors=True)
    shutil.rmtree(RING_DIR, ignore_errors=True)
    shutil.rmtree(ASS_DIR, ignore_errors=True)

    concat_txt = SEG_DIR / "concat.txt"
    concat_txt.write_text("".join(f"file '{p}'\n" for p in seg_files))
    print("Lossless -c copy concat of all 42 v2 segments into final master...", flush=True)
    subprocess.run(
        [
            "ffmpeg", "-y", "-loglevel", "error",
            "-f", "concat", "-safe", "0", "-i", str(concat_txt),
            "-c", "copy",
            "-movflags", "+faststart",
            str(OUT_VIDEO_TMP),
        ],
        check=True,
    )
    shutil.move(str(OUT_VIDEO_TMP), str(OUT_VIDEO_FINAL))

    # Export companion DSP-restored audio-only M4A for mobile listening
    subprocess.run(
        [
            "ffmpeg", "-y", "-loglevel", "error",
            "-i", str(OUT_VIDEO_FINAL),
            "-vn", "-c:a", "copy",
            "-metadata", "title=Angine de Poitrine + zouz @ The Salt Shed (2026-11-30) [v2 Restored]",
            "-metadata", "artist=Angine de Poitrine & zouz (Curated by Mike Hall / just3ws.com)",
            "-metadata", "album=The Salt Shed Night 2 (2026-11-30)",
            "-movflags", "+faststart",
            str(OUT_AUDIO_FINAL),
        ],
        check=True,
    )
    shutil.rmtree(SCRATCH, ignore_errors=True)
    print(f"DONE (v2): {OUT_VIDEO_FINAL} + {OUT_AUDIO_FINAL}", flush=True)


if __name__ == "__main__":
    main()
