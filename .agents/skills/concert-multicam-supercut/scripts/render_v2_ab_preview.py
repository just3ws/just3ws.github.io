#!/usr/bin/env python3
"""
Render a 15-second A/B comparison preview for the Concert Multicam Supercut v2 upgrades:
  0:00.0 - 0:03.5 : zouz - Seuls with 20-100 Hz sub-bass oscilloscope + 90th-pct snare rgbashift
  0:03.5 - 0:06.0 : Audio-reactive monochrome polka-dot iris wipe into Angine de Poitrine - Angor
  0:06.0 - 0:07.5 : Angor opening with Lissajous stereo scope + radial FFT spectrum ring
  0:07.5 - 0:11.0 : BEFORE (v1) 4-cam Sarniezz climax (master t=3030.0..3033.5)
  0:11.0 - 0:15.0 : AFTER  (v2) exact same 4-cam Sarniezz climax (master t=3030.0..3034.0) with:
                    - 30s windowed scipy.signal.correlate drift check & setpts micro-correction
                    - Per-camera color/contrast cohesion (eq + colorbalance)
                    - Staggered progressive loop-grid tile reveal
                    - Center-crosshair monochrome Lissajous + radial FFT spectrum ring (screen blend)
                    - Sidechained -18 dB room ambience keyed to master audio
"""
import math
import subprocess
from pathlib import Path

import numpy as np
import yaml
from PIL import Image, ImageDraw
from scipy import signal

BASE_DIR = Path.home() / "ai/media-pipeline/just3ws-mike/_external_archive/angine-2026-11-30-supercut"
RAW_DIR = BASE_DIR / "raw"
V1_VIDEO = BASE_DIR / "angine-de-poitrine-zouz-salt-shed-2026-11-30-unified-show.mp4"
V1_AUDIO = BASE_DIR / "angine-de-poitrine-zouz-salt-shed-2026-11-30-unified-show-audio.m4a"
V1_PRE_OFFSET = 120.86  # 6 + 6 + 55.38 + 53.48s pre-show before Angine t=0
MASTER_AUDIO = V1_AUDIO
WORK = Path("/tmp/angine-v2-preview")
SRC_DIR = WORK / "src"
ZOUZ_SEULS = SRC_DIR / "9v0HH7gVtSo.mp4" if (SRC_DIR / "9v0HH7gVtSo.mp4").exists() else RAW_DIR / "9v0HH7gVtSo.mp4"
OUT_PREVIEW = BASE_DIR / "angine-de-poitrine-zouz-salt-shed-2026-11-30-v2-ab-preview.mp4"
DRIFT_YML = BASE_DIR / "supercut_drift_v2.yml"

FPS = 30

# Sarniezz 4-cam climax placement on master clock (9z3roD9s6rc)
SARNIEZZ_T = 3030.0
SARNIEZZ_CAMS = [
    {"id": "2k10q3jo7MA", "channel": "bk rokkit", "start": 2804.29, "slice_start": 225.0, "tag": "TL",
     "grade": "eq=contrast=1.04:brightness=0.00:saturation=1.02"},
    {"id": "Tfq0q6DLxKI", "channel": "Mark Martinelli", "start": 2860.326, "slice_start": 169.0, "tag": "TR",
     "grade": "eq=contrast=1.10:brightness=-0.02:saturation=0.92,colorbalance=rs=-0.04:bs=0.03"},
    {"id": "WCjw6MKPmCg", "channel": "elen", "start": 2963.414, "slice_start": 66.0, "tag": "BL",
     "grade": "eq=contrast=1.08:brightness=-0.02:saturation=0.95,colorbalance=rs=-0.02:gs=-0.01:bs=0.02"},
    {"id": "lDxyMd942cc", "channel": "Tim Scott", "start": 3005.72, "slice_start": 24.0, "tag": "BR",
     "grade": "eq=contrast=1.06:brightness=-0.01:saturation=0.96,colorbalance=rs=-0.03:bs=0.02"},
]
ANGOR_SLICE_START = 10.0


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


def measure_windowed_drift(clip_path: Path, master_start: float, clip_dur: float = 180.0) -> dict:
    """Measure 30s-windowed clock drift against MASTER_AUDIO via scipy.signal.correlate."""
    sr = 8000
    win = 30.0
    probe_dur = float(
        subprocess.check_output(
            ["ffprobe", "-v", "error", "-show_entries", "format=duration",
             "-of", "default=noprint_wrappers=1:nokey=1", str(clip_path)]
        ).decode().strip()
    )
    usable = min(probe_dur - 5.0, clip_dur)
    if usable < 65.0:
        return {"windows": [], "drift_ms": 0.0, "pts_scale": 1.0, "corrected": False}

    offsets = []
    centers = []
    for t_rel in np.arange(10.0, usable - win, win):
        c_pcm = load_pcm(clip_path, float(t_rel), win, sr=sr, channels=1)
        m_pcm = load_pcm(MASTER_AUDIO, master_start + float(t_rel), win, sr=sr, channels=1)
        n = min(len(c_pcm), len(m_pcm))
        if n < sr * 10:
            continue
        c_bp = bandpass(c_pcm[:n], sr, 150.0, 3000.0)
        m_bp = bandpass(m_pcm[:n], sr, 150.0, 3000.0)
        # Normalize and cross-correlate around +/- 0.25s lag
        c_bp = (c_bp - c_bp.mean()) / (c_bp.std() + 1e-8)
        m_bp = (m_bp - m_bp.mean()) / (m_bp.std() + 1e-8)
        max_lag = int(0.25 * sr)
        corr = signal.correlate(m_bp, c_bp, mode="full", method="fft")
        mid = len(c_bp) - 1
        sl = corr[mid - max_lag : mid + max_lag + 1]
        lag_samples = int(np.argmax(sl)) - max_lag
        lag_ms = (lag_samples / sr) * 1000.0
        centers.append(float(t_rel + win / 2.0))
        offsets.append(round(lag_ms, 2))

    if len(centers) < 2:
        return {"windows": offsets, "drift_ms": 0.0, "pts_scale": 1.0, "corrected": False}

    slope_ms_per_s, _ = np.polyfit(centers, offsets, 1)
    total_drift_ms = float(slope_ms_per_s * usable)
    corrected = abs(total_drift_ms) > 12.0 and abs(total_drift_ms) < 200.0
    pts_scale = 1.0 + (slope_ms_per_s / 1000.0) if corrected else 1.0
    return {
        "windows_ms": offsets,
        "slope_ms_per_s": round(float(slope_ms_per_s), 4),
        "total_drift_ms": round(total_drift_ms, 2),
        "pts_scale": round(float(pts_scale), 7),
        "corrected": corrected,
    }


def detect_snare_peaks(audio_path: Path, start: float, duration: float) -> list[float]:
    """Return relative timestamps of >90th-percentile high-band snare/cymbal transients."""
    sr = 22050
    pcm = load_pcm(audio_path, start, duration, sr=sr, channels=1)
    hi = bandpass(pcm, sr, 2000.0, 8000.0)
    hop = sr // FPS
    env = np.array([np.sqrt(np.mean(hi[i : i + hop] ** 2)) for i in range(0, len(hi) - hop, hop)])
    diff = np.maximum(0.0, np.diff(env, prepend=env[0]))
    thresh = float(np.percentile(diff, 90))
    peaks, _ = signal.find_peaks(diff, height=thresh, distance=int(FPS * 0.25))
    return [round(float(p) / FPS, 3) for p in peaks]


def render_radial_ring_video(audio_path: Path, start: float, duration: float, out_path: Path, size: int = 320) -> None:
    """Render a crisp 320x320 monochrome radial FFT spectrum ring with 6-8 frame exponential decay."""
    sr = 24000
    pcm = load_pcm(audio_path, start, duration, sr=sr, channels=1)
    n_frames = int(round(duration * FPS))
    n_bins = 64
    fft_size = 2048
    window = np.hanning(fft_size)
    freqs = np.fft.rfftfreq(fft_size, 1.0 / sr)
    edges = np.geomspace(45.0, 10000.0, n_bins + 1)

    # Pre-compute log-spaced bin magnitudes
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

    # Asymmetric exponential decay (instant snap-in, ~7 frame decay at 0.78)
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
        # Subtle inner reference ring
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
        raise RuntimeError("Radial ring ffmpeg failed")


def render_polka_dot_wipe(dur: float, audio_path: Path, audio_start: float, out_matte: Path) -> None:
    """Render a 1920x1080 30fps audio-reactive geometric polka-dot iris wipe matte (black -> white)."""
    w, h = 1920, 1080
    n_frames = int(round(dur * FPS))
    sr = 16000
    pcm = load_pcm(audio_path, audio_start, dur, sr=sr, channels=1)
    hop = max(1, len(pcm) // max(1, n_frames))
    rms = np.array([np.sqrt(np.mean(pcm[i * hop : (i + 1) * hop] ** 2)) for i in range(n_frames)])
    rms = rms / (np.max(rms) + 1e-6)

    cmd = [
        "ffmpeg", "-y", "-loglevel", "error",
        "-f", "rawvideo", "-vcodec", "rawvideo", "-pix_fmt", "gray",
        "-s", f"{w}x{h}", "-r", str(FPS), "-i", "pipe:0",
        "-c:v", "h264_videotoolbox", "-b:v", "6M", "-pix_fmt", "yuv420p",
        str(out_matte),
    ]
    proc = subprocess.Popen(cmd, stdin=subprocess.PIPE)
    spacing = 120
    max_r = spacing * 0.80
    smooth_rms = 0.0

    for f in range(n_frames):
        prog = f / max(1, n_frames - 1)
        # Smooth ease-in-out progress boosted gently by crowd swell RMS
        eased = prog * prog * (3.0 - 2.0 * prog)
        smooth_rms = max(float(rms[f]), smooth_rms * 0.82)
        img = Image.new("L", (w, h), 0)
        draw = ImageDraw.Draw(img)
        for row_idx, y in enumerate(range(spacing // 2, h + spacing, spacing)):
            x_off = (spacing // 2) if (row_idx % 2 == 1) else 0
            for x in range(x_off, w + spacing, spacing):
                # Radial wave from screen center so dots bloom outward like an iris
                dist = math.hypot((x - w / 2) / (w / 2), (y - h / 2) / (h / 2)) / 1.42
                local_p = np.clip((eased * 1.45) - dist * 0.45 + smooth_rms * 0.08 * math.sin(prog * math.pi), 0.0, 1.0)
                r = local_p * max_r
                if r >= 1.0:
                    draw.ellipse((x - r, y - r, x + r, y + r), fill=255)
        proc.stdin.write(img.tobytes())

    proc.stdin.close()
    proc.wait()
    if proc.returncode != 0:
        raise RuntimeError("Polka dot wipe ffmpeg failed")


def main() -> None:
    WORK.mkdir(parents=True, exist_ok=True)
    print("=== Step 1: 30s Windowed Clock-Drift Audit (scipy.signal.correlate) ===", flush=True)
    drift_report = {}
    for cam in SARNIEZZ_CAMS:
        cp = SRC_DIR / f"{cam['id']}.mp4"
        res = measure_windowed_drift(cp, cam["start"])
        drift_report[cam["id"]] = {"channel": cam["channel"], **res}
        print(f"  {cam['channel']:16s} ({cam['id']}): drift={res.get('total_drift_ms', 0.0):+6.2f} ms | scale={res['pts_scale']} | corrected={res['corrected']}", flush=True)
    DRIFT_YML.write_text(yaml.safe_dump(drift_report, sort_keys=False))

    # --- PART 1A: zouz - Seuls (3.5s) with sub-bass oscilloscope + 90th-pct snare rgbashift ---
    print("=== Step 2: Rendering Part 1A (zouz sub-bass scope + snare rgbashift) ===", flush=True)
    zouz_start = 47.0
    zouz_dur = 3.5
    peaks = detect_snare_peaks(ZOUZ_SEULS, zouz_start, zouz_dur)
    print(f"  zouz snare/cymbal >90th pct peaks: {peaks}", flush=True)
    rgb_enable = "+".join(f"between(t,{p:.3f},{p+0.066:.3f})" for p in peaks) if peaks else "0"
    p1a = WORK / "part1a_zouz.mp4"
    subprocess.run([
        "ffmpeg", "-y", "-loglevel", "error",
        "-ss", str(zouz_start), "-t", str(zouz_dur), "-i", str(ZOUZ_SEULS),
        "-filter_complex",
        f"[0:v]fps={FPS},scale=1920:1080:force_original_aspect_ratio=decrease,"
        f"pad=1920:1080:(ow-iw)/2:(oh-ih)/2:color=#0a0a0c,setsar=1,"
        f"rgbashift=rh=8:bh=-8:rv=-2:bv=2:enable='{rgb_enable}',format=rgb24,split=2[b1][b2];"
        f"[0:a]asplit=2[aout][awave];"
        f"[awave]highpass=f=20,lowpass=f=100,"
        f"showwaves=s=1920x150:mode=cline:rate={FPS}:colors=0xF8FAFC:scale=sqrt,"
        f"format=rgb24,lagfun=decay=0.82[wave];"
        f"[b1]crop=1920:150:0:930[bot];"
        f"[bot][wave]blend=all_mode=screen:all_opacity=0.92[bot_viz];"
        f"[b2][bot_viz]overlay=0:930,scale=1920:1080,setsar=1,format=yuv420p[v];"
        f"[aout]highpass=f=35,aresample=48000[a]",
        "-map", "[v]", "-map", "[a]",
        "-t", str(zouz_dur),
        "-c:v", "h264_videotoolbox", "-b:v", "10M", "-pix_fmt", "yuv420p",
        "-c:a", "aac", "-b:a", "320k", "-ar", "48000", "-ac", "2",
        str(p1a),
    ], check=True)

    # --- PART 1B: 2.5s Polka-Dot Iris Wipe (zouz tail -> Angor opening) ---
    print("=== Step 3: Rendering Part 1B (2.5s geometric polka-dot iris wipe) ===", flush=True)
    wipe_dur = 2.5
    matte = WORK / "polka_matte.mp4"
    render_polka_dot_wipe(wipe_dur, MASTER_AUDIO, V1_PRE_OFFSET + 0.0, matte)
    p1b = WORK / "part1b_wipe.mp4"
    subprocess.run([
        "ffmpeg", "-y", "-loglevel", "error",
        "-ss", str(zouz_start + zouz_dur), "-t", str(wipe_dur), "-i", str(ZOUZ_SEULS),
        "-ss", f"{11.47 - ANGOR_SLICE_START:.3f}", "-t", str(wipe_dur), "-i", str(SRC_DIR / "ecrsRaqhkXQ.mp4"),
        "-i", str(matte),
        "-ss", f"{V1_PRE_OFFSET + 0.0:.3f}", "-t", str(wipe_dur), "-i", str(MASTER_AUDIO),
        "-filter_complex",
        f"[0:v]fps={FPS},scale=1920:1080:force_original_aspect_ratio=decrease,"
        f"pad=1920:1080:(ow-iw)/2:(oh-ih)/2:color=#0a0a0c,setsar=1,format=yuv420p[va];"
        f"[1:v]fps={FPS},scale=1920:1080:force_original_aspect_ratio=decrease,"
        f"pad=1920:1080:(ow-iw)/2:(oh-ih)/2:color=#0a0a0c,setsar=1,format=yuv420p[vb];"
        f"[2:v]fps={FPS},format=yuv420p[m];"
        f"[va][vb][m]maskedmerge[v];"
        f"[0:a]aresample=48000[aa];[3:a]highpass=f=35,aresample=48000[ab];"
        f"[aa][ab]acrossfade=d={wipe_dur}:c1=tri:c2=tri[a]",
        "-map", "[v]", "-map", "[a]",
        "-t", str(wipe_dur),
        "-c:v", "h264_videotoolbox", "-b:v", "10M", "-pix_fmt", "yuv420p",
        "-c:a", "aac", "-b:a", "320k", "-ar", "48000", "-ac", "2",
        str(p1b),
    ], check=True)

    # --- PART 1C: 1.5s Angor opening with monochrome Lissajous + radial spectrum ring ---
    print("=== Step 4: Rendering Part 1C (Angor opening + Lissajous + radial ring) ===", flush=True)
    p1c_dur = 1.5
    ring_1c = WORK / "ring_1c.mp4"
    render_radial_ring_video(MASTER_AUDIO, V1_PRE_OFFSET + wipe_dur, p1c_dur, ring_1c, size=320)
    p1c = WORK / "part1c_angor.mp4"
    subprocess.run([
        "ffmpeg", "-y", "-loglevel", "error",
        "-ss", f"{11.47 - ANGOR_SLICE_START + wipe_dur:.3f}", "-t", str(p1c_dur), "-i", str(SRC_DIR / "ecrsRaqhkXQ.mp4"),
        "-ss", f"{V1_PRE_OFFSET + wipe_dur:.3f}", "-t", str(p1c_dur), "-i", str(MASTER_AUDIO),
        "-i", str(ring_1c),
        "-filter_complex",
        f"[0:v]fps={FPS},scale=1920:1080:force_original_aspect_ratio=decrease,"
        f"pad=1920:1080:(ow-iw)/2:(oh-ih)/2:color=#0a0a0c,setsar=1,format=gbrp,split=2[b1][b2];"
        f"[1:a]asplit=2[aout][aviz];"
        f"[aviz]adelay=0|2.5,avectorscope=s=220x220:r={FPS}:m=lissajous:draw=line:scale=sqrt:"
        f"rc=245:gc=245:bc=245:rf=18:gf=18:bf=18,pad=320:320:50:50:color=black,format=gbrp[liss];"
        f"[2:v]fps={FPS},format=gbrp[ring];"
        f"[ring][liss]blend=all_mode=screen[viz];"
        f"[b1]crop=320:320:1564:36[patch];"
        f"[patch][viz]blend=all_mode=screen:all_opacity=0.92[pv];"
        f"[b2][pv]overlay=1564:36,format=yuv420p[v];"
        f"[aout]highpass=f=35,aresample=48000[a]",
        "-map", "[v]", "-map", "[a]",
        "-t", str(p1c_dur),
        "-c:v", "h264_videotoolbox", "-b:v", "10M", "-pix_fmt", "yuv420p",
        "-c:a", "aac", "-b:a", "320k", "-ar", "48000", "-ac", "2",
        str(p1c),
    ], check=True)

    # --- PART 2A: BEFORE (v1) 4-cam Sarniezz climax (3.5s) ---
    print("=== Step 5: Slicing Part 2A (BEFORE v1 Sarniezz 4-cam climax) ===", flush=True)
    # Pre-show duration in v1 is 6 + 6 + 55.38 + 53.48 = 120.86s
    v1_sarniezz_start = 120.86 + SARNIEZZ_T
    p2a_dur = 3.5
    p2a = WORK / "part2a_before_v1.mp4"
    subprocess.run([
        "ffmpeg", "-y", "-loglevel", "error",
        "-ss", f"{v1_sarniezz_start:.3f}", "-t", str(p2a_dur), "-i", str(V1_VIDEO),
        "-c:v", "h264_videotoolbox", "-b:v", "10M", "-pix_fmt", "yuv420p",
        "-c:a", "aac", "-b:a", "320k", "-ar", "48000", "-ac", "2",
        str(p2a),
    ], check=True)

    # --- PART 2B: AFTER (v2) exact same 4-cam Sarniezz climax (4.0s) ---
    print("=== Step 6: Rendering Part 2B (AFTER v2 Sarniezz 4-cam climax) ===", flush=True)
    p2b_dur = 4.0
    ring_2b = WORK / "ring_2b.mp4"
    render_radial_ring_video(MASTER_AUDIO, V1_PRE_OFFSET + SARNIEZZ_T, p2b_dur, ring_2b, size=320)
    p2b = WORK / "part2b_after_v2.mp4"

    inputs = []
    for cam in SARNIEZZ_CAMS:
        clip_in = max(0.0, (SARNIEZZ_T - cam["start"]) - cam["slice_start"])
        inputs.extend(["-ss", f"{clip_in:.3f}", "-t", f"{p2b_dur + 0.5:.3f}", "-i", str(SRC_DIR / f"{cam['id']}.mp4")])
    # Input 4: master audio, Input 5: radial ring
    inputs.extend(["-ss", f"{V1_PRE_OFFSET + SARNIEZZ_T:.3f}", "-t", f"{p2b_dur:.3f}", "-i", str(MASTER_AUDIO)])
    inputs.extend(["-i", str(ring_2b)])

    fc = []
    # Apply drift setpts + color cohesion to each tile
    for i, cam in enumerate(SARNIEZZ_CAMS):
        pts_scale = drift_report[cam["id"]]["pts_scale"]
        fc.append(
            f"[{i}:v]setpts=(PTS-STARTPTS)*{pts_scale:.7f},fps={FPS},"
            f"scale=960:540:force_original_aspect_ratio=decrease,"
            f"pad=960:540:(ow-iw)/2:(oh-ih)/2:color=#0a0a0c,setsar=1,"
            f"{cam['grade']},format=rgb24[t{i}]"
        )

    # Staggered progressive loop-grid reveal over first 0.6s (TL -> TR -> BL -> BR)
    fc.append(
        f"color=c=#0a0a0c:s=1920x1080:r={FPS}:d={p2b_dur},format=rgb24[canvas];"
        f"[canvas][t0]overlay=x=0:y=0[g0];"
        f"[g0][t1]overlay=x='if(lt(t,0.12),1920,if(lt(t,0.42),960+960*pow(1-(t-0.12)/0.30,3),960))':y=0[g1];"
        f"[g1][t2]overlay=x='if(lt(t,0.24),-960,if(lt(t,0.54),-960*pow(1-(t-0.24)/0.30,3),0))':y=540[g2];"
        f"[g2][t3]overlay=x='if(lt(t,0.36),1920,if(lt(t,0.66),960+960*pow(1-(t-0.36)/0.30,3),960))':y=540,"
        f"format=gbrp,split=2[grid1][grid2];"
        # Lissajous + radial ring at exact 2x2 center crosshair (800, 380)
        f"[4:a]asplit=3[amaster][asc][aviz];"
        f"[aviz]adelay=0|2.5,avectorscope=s=210x210:r={FPS}:m=lissajous:draw=line:scale=sqrt:"
        f"rc=245:gc=245:bc=245:rf=18:gf=18:bf=18,pad=320:320:55:55:color=black,format=gbrp[liss];"
        f"[5:v]fps={FPS},format=gbrp[ring];"
        f"[ring][liss]blend=all_mode=screen[viz];"
        f"[grid1]crop=320:320:800:380[center];"
        f"[center][viz]blend=all_mode=screen:all_opacity=0.92[cviz];"
        f"[grid2][cviz]overlay=800:380,format=yuv420p[v];"
        # Sidechained -18 dB secondary room mic (bk rokkit [0:a]) keyed to master [asc]
        f"[0:a]highpass=f=80,aresample=48000,volume=-18dB[room];"
        f"[amaster]highpass=f=35,aresample=48000[mclean];"
        f"[asc]highpass=f=35,aresample=48000[sckey];"
        f"[room][sckey]sidechaincompress=threshold=0.05:ratio=6:attack=15:release=350[room_duck];"
        f"[mclean][room_duck]amix=inputs=2:duration=first:normalize=0[a]"
    )

    subprocess.run([
        "ffmpeg", "-y", "-loglevel", "error",
        *inputs,
        "-filter_complex", ";".join(fc),
        "-map", "[v]", "-map", "[a]",
        "-t", str(p2b_dur),
        "-c:v", "h264_videotoolbox", "-b:v", "10M", "-pix_fmt", "yuv420p",
        "-c:a", "aac", "-b:a", "320k", "-ar", "48000", "-ac", "2",
        str(p2b),
    ], check=True)

    # --- Burn crisp A/B badges & corner tags across the 15s preview ---
    print("=== Step 7: Concatenating & burning A/B review badges ===", flush=True)
    ass_path = WORK / "ab_preview.ass"
    ass_path.write_text("\n".join([
        "[Script Info]",
        "ScriptType: v4.00+",
        "PlayResX: 1920",
        "PlayResY: 1080",
        "",
        "[V4+ Styles]",
        "Format: Name, Fontname, Fontsize, PrimaryColour, SecondaryColour, OutlineColour, BackColour, Bold, Italic, Underline, StrikeOut, ScaleX, ScaleY, Spacing, Angle, BorderStyle, Outline, Shadow, Alignment, MarginL, MarginR, MarginV, Encoding",
        "Style: Badge,Helvetica Neue,28,&H00F8FAFC,&H000000FF,&H000F172A,&HC00F172A,1,0,0,0,100,100,0,0,3,3,0,9,28,28,22,1",
        "Style: SongHeader,Helvetica Neue,28,&H00F8FAFC,&H000000FF,&H000F172A,&HA00F172A,1,0,0,0,100,100,0,0,3,2,0,7,28,28,22,1",
        "Style: TileTag,Helvetica Neue,20,&H00F8FAFC,&H000000FF,&H000F172A,&HA00F172A,1,0,0,0,100,100,0,0,3,2,0,7,0,0,0,1",
        "",
        "[Events]",
        "Format: Layer, Start, End, Style, Name, MarginL, MarginR, MarginV, Effect, Text",
        "Dialogue: 0,0:00:00.00,0:00:03.50,SongHeader,,0,0,0,,zouz · Seuls (v2 Sub-Bass Scope + Snare RGB Shift)",
        "Dialogue: 0,0:00:00.00,0:00:03.50,Badge,,0,0,0,,v2 PREVIEW · OPENER",
        "Dialogue: 0,0:00:03.50,0:00:06.00,Badge,,0,0,0,,v2 PREVIEW · POLKA-DOT IRIS WIPE",
        "Dialogue: 0,0:00:06.00,0:00:07.50,SongHeader,,0,0,0,,Angine de Poitrine · Angor (Lissajous + Radial Ring)",
        "Dialogue: 0,0:00:07.50,0:00:11.00,Badge,,0,0,0,,BEFORE (v1)",
        "Dialogue: 0,0:00:11.00,0:00:15.00,SongHeader,,0,0,0,,Angine de Poitrine · Sarniezz (4 cams · v2 Enhanced)",
        "Dialogue: 0,0:00:11.00,0:00:15.00,Badge,,0,0,0,,AFTER (v2)",
        "Dialogue: 1,0:00:11.00,0:00:15.00,TileTag,,0,0,0,,{\\an7\\pos(28,68)}TL · bk rokkit",
        "Dialogue: 1,0:00:11.00,0:00:15.00,TileTag,,0,0,0,,{\\an7\\pos(976,18)}TR · Mark Martinelli",
        "Dialogue: 1,0:00:11.00,0:00:15.00,TileTag,,0,0,0,,{\\an7\\pos(28,558)}BL · elen",
        "Dialogue: 1,0:00:11.00,0:00:15.00,TileTag,,0,0,0,,{\\an7\\pos(1136,558)}BR · Tim Scott",
    ]) + "\n")

    local_out = WORK / "preview.mp4"
    subprocess.run([
        "ffmpeg", "-y", "-loglevel", "error",
        "-i", str(p1a), "-i", str(p1b), "-i", str(p1c), "-i", str(p2a), "-i", str(p2b),
        "-filter_complex",
        f"[0:v][0:a][1:v][1:a][2:v][2:a][3:v][3:a][4:v][4:a]concat=n=5:v=1:a=1[cv][ca];"
        f"[cv]ass={ass_path}[v]",
        "-map", "[v]", "-map", "[ca]",
        "-c:v", "h264_videotoolbox", "-b:v", "10M", "-pix_fmt", "yuv420p",
        "-c:a", "aac", "-b:a", "320k", "-ar", "48000", "-ac", "2",
        "-movflags", "+faststart",
        str(local_out),
    ], check=True)
    subprocess.run(["mv", str(local_out), str(OUT_PREVIEW)], check=True)
    print(f"DONE: {OUT_PREVIEW}", flush=True)


if __name__ == "__main__":
    main()
