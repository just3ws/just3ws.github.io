# Concert Multicam Supercut: v2 Iterative Diff Plan

Target baseline: `scripts/render_supercut_v1.py` (Angine de Poitrine + zouz at The Salt Shed, 2026-11-30).
Output convention: Preserve `v1` (`angine-de-poitrine-zouz-salt-shed-2026-11-30-unified-show.mp4`) untouched in Google Drive; write all `v2` artifacts with `-v2` suffixes.

---

## 1. Exact Diff Plan (v1 -> v2)

### A. Micro-Sync & Clock-Drift Polish
- **New analysis step (`analyze_drift.py` / function in `render_supercut_v2.py`)**:
  - For each multi-cam clip longer than 60s, compute 30-second windowed `scipy.signal.correlate` offsets against `9z3roD9s6rc.opus.webm` (downsampled to `8 kHz` mono bandpass `150-3000 Hz`).
  - Fit a linear drift slope (`ms/s`). If total drift across the clip exceeds `12 ms`, compute `pts_scale = 1.0 + drift_slope` and inject `setpts=(PTS-STARTPTS)*{pts_scale:.7f}` into that camera's video filter chain.
  - Persist measured drift values into `supercut_drift_v2.yml` for reproducibility.

### B. Layered, Aesthetic-Matched Audio Visualizations
- **zouz (Opener segments `mEpnyVjZMUg`, `9v0HH7gVtSo`)**:
  - Sub-bass oscilloscope branch:
    `[0:a]highpass=f=20,lowpass=f=100,showwaves=s=1920x140:mode=cline:rate=30:colors=0xF8FAFC:scale=sqrt,format=rgba,lagfun=decay=0.82[wave]`
    composited on the bottom edge (`y=H-150`) with `screen` blending (`blend=all_mode=screen` over the bottom band or `overlay` with luma-to-alpha).
  - Transient `rgbashift`:
    Pre-compute `2-8 kHz` bandpass onset strength envelope at `30 Hz` in Python; select local peaks above the **90th percentile** (minimum 0.25s spacing); build an ffmpeg `enable='between(t,t0,t0+0.066)+...'` expression driving `rgbashift=rh=7:bh=-7:rv=-2:bv=2`.
- **Angine de Poitrine (Headliner set segments)**:
  - **Lissajous stereo phase scope (`280x280`)**:
    Feed master audio through a visualization-only mild stereo decorrelator (`asplit` -> left untouched, right delayed `2.5 ms` via `adelay=0|2.5` only if stereo correlation > 0.92, never touching the output audio bus) into:
    `avectorscope=s=280x280:r=30:m=lissajous:draw=line:scale=sqrt:rc=245:gc=245:bc=245:rf=18:gf=18:bf=18`
  - **Radial FFT spectrum ring (`320x320`)**:
    Generate a `320x320` 30fps monochrome ring video in Python (`numpy` Hann-windowed FFT across 64 log-spaced bins from `40 Hz` to `12 kHz`, with asymmetric envelope smoothing: instant attack, exponential decay `0.78` per frame ~6-8 frames) rendered with Pillow anti-aliased radial strokes on pure black, piped or written as a tiny temporary `.mp4` (~8 MB for 15s, ~150 MB for full set).
  - **Composite & Placement**:
    Combine Lissajous (`280x280`) centered inside the radial ring (`320x320`) via `screen` blend, then composite onto the main 1080p frame via `screen` blend at:
    - `1-cam`: top-right negative space (`x=1560, y=36`)
    - `2-cam`: centered in top letterbox margin (`x=800, y=12`)
    - `3-cam`: bottom-left negative space above credits or right-column intersection (`x=1120, y=380`)
    - `4-cam` (2x2): exact center crosshair (`x=800, y=380`) so it dances at the grid intersection without covering Khn or Klek.

### C. Dynamic Pacing & Interstitial Choreography
- **Band-to-Band Interstitial (`zouz` -> `Angine de Poitrine`)**:
  - Insert a 2.5-second audio-reactive monochrome geometric **polka-dot iris wipe** between the end of `zouz - Seuls` and the opening of `Angine de Poitrine - Angor`.
  - Generated in Python (Pillow) as a `1920x1080` 30fps matte driven by the crowd-swell RMS envelope: white polka dots expand on a black field (echoing Angine de Poitrine's polka-dot costumes) while crossfading into `Angor`'s opening frame.
- **Progressive Loop Grids (Downbeat Tile Reveals)**:
  - On segments where camera count increases (e.g., `2 -> 3` or `3 -> 4`), animate the newly added tile's entrance over `0.5s` (`15` frames) using a smooth cubic ease-out `overlay` slide/crop reveal synced to the nearest detected downbeat.
- **Energy-Adaptive Cutting**:
  - In long 2-cam blocks (such as *Mata Zyklek* `520.4s`), compute 4-second sliding RMS energy; hold full-frame primary (`bk rokkit`) during quiet valleys (< 35th percentile RMS) and expand to 2-cam split during energetic passages.

### D. Camera Cohesion & Live Room Depth
- **Per-Camera Color & Contrast Normalization**:
  - Add a `CAM_GRADE` dict mapping each source channel/ID to subtle `eq` + `colorbalance` parameters (normalizing black floor, saturation, and warm stage-wash tint across mismatched phone sensors so 2x2 grids look cohesive).
- **Sidechained Crowd Ambience**:
  - Key a `sidechaincompress` filter (`threshold=0.05:ratio=6:attack=15:release=350`) on a secondary clean audience mic (`-18 dB`) driven by the master audio (`9z3roD9s6rc`), letting applause breathe naturally in song gaps while ducking cleanly during instrumentation.

---

## 2. 15-Second A/B Review Preview Spec (Step Before Full v2 Render)

Render `angine-de-poitrine-zouz-salt-shed-2026-11-30-v2-ab-preview.mp4` (`1920x1080`, `30 fps`, `48 kHz` AAC) structured as:
1. **`0:00 - 0:07.5` (Band Transition + Opener Viz)**:
   - Final 3.5s of `zouz - Seuls` (`9v0HH7gVtSo`) with sub-bass `showwaves` + 90th-percentile snare `rgbashift`, followed by the 2.5s audio-reactive polka-dot iris wipe into the opening 1.5s of `Angine de Poitrine - Angor` (`ecrsRaqhkXQ`) with the Lissajous + radial ring overlay.
2. **`0:07.5 - 0:15.0` (4-Cam *Sarniezz* Climax A/B)**:
   - First 3.5s: **v1 Baseline** (`BEFORE (v1)` badge) of the 4-cam *Sarniezz* climax (`t=3030..3033.5` on master clock: `bk rokkit`, `Mark Martinelli`, `elen`, `Tim Scott`).
   - Next 4.0s: **v2 Enhanced** (`AFTER (v2)` badge) of the exact same *Sarniezz* climax (`t=3033.5..3037.5`) with per-cam color cohesion, staggered tile entrance, and center-crosshair monochrome Lissajous + radial spectrum ring.

---

## 3. Storage & Eviction Gate Checklist (Before Full v2 Render)
1. Confirm `v1` MP4 and M4A both report `isUploaded = 1` and `isUploading = 0` via `fileproviderctl evaluate`.
2. Evict local cached copy of `v1` MP4 (freeing `5.50 GiB` on `/System/Volumes/Data` while keeping `v1` intact in Google Drive).
3. Render `v2` master to `/tmp/angine-supercut-v2/` and move to Google Drive as `angine-de-poitrine-zouz-salt-shed-2026-11-30-unified-show-v2.mp4`.
