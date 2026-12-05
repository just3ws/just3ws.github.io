---
name: concert-multicam-supercut
description: Curate, synchronize, restore, render, and publish multi-perspective fan-shot concert reconstructions locked to a continuous master audio timeline with full source credits, audio-reactive visualizations, and Google Drive persistence. Use when building a unified show video from a YouTube playlist or archival clips, syncing multi-camera live recordings (recent or legacy), restoring live-room audio peaks/scratches, or publishing unlisted reconstructions to YouTube.
---

# Concert Multicam Supercut

Repeatable, versioned workflow for turning discrete fan-shot concert clips (recent or archival) and personal bundle media into a unified, time-locked, fully credited multi-perspective concert reconstruction persisted on Google Drive and publishable via `media-pipeline`.

Companion specialist agent contract: `docs/agents/concert-reconstruction-archivist.md`.

---

## Non-Negotiable Contracts

1. **Rights, Gratitude & Privacy**:
   - Keep rendered reconstructions `unlisted` or `private` on YouTube until automated Content ID checks are reviewed and Mike decides on visibility.
   - Credit every source channel, video title, URL, and exact active `start - stop` window both on-screen (per-tile `.ass` tags + bottom credit bar) and in the YouTube description.
   - Stamp subtle ownership curation watermark in the bottom-right corner (`just3ws.com · Mike Hall · Synchronized Multi-Perspective Reconstruction`).
   - Keep tone warm, celebratory, and gratitude-forward toward the bands, venue crew, master-audio taper, and every fan who shared footage.
2. **Strict Version Incrementing (Never Overwrite Prior Iterations)**:
   - Never overwrite or delete a completed render when iterating. Always increment version tags between runs (`-v1.mp4`, `-v2.mp4`, `-v3.mp4` for masters; `-v2-ab-preview-r1.mp4`, `-v2-ab-preview-r2.mp4` for preview revisions).
3. **Storage, Single-Generation Encoding & FileProvider Safety**:
   - Persist final masters, companion `.m4a` audio tracks, and manifests in Google Drive (`~/ai/media-pipeline/just3ws-mike/_external_archive/<show-slug>/`).
   - Stage temporary downloads and intermediate segments in `/tmp/<show-slug>-v<N>/` (never write large scratch intermediates inside Google Drive FileProvider).
   - Use **single-generation encoding**: burn per-segment `.ass` overlays directly inside each segment's single `h264_videotoolbox` (`6M`) pass and join all segments with a lossless `-c copy` concat. Delete downloaded source clips with reference-counted cleanup as soon as their last segment finishes, keeping peak `/tmp` usage under `7 GiB`.
   - Always pass `--socket-timeout 20 --retries 5 --fragment-retries 5` to `yt-dlp` and download clips sequentially (never heavy parallel downloads that trigger YouTube throttling).
   - **Eviction Guard**: Before releasing local primary storage for a Google Drive file, verify `fileproviderctl evaluate "<path>"` reports `isUploaded = 1` and `isUploading = 0`. Never evict an in-flight upload. Once confirmed uploaded, run `~/github.com/just3ws/media-pipeline/bin/mp-drive evict` (which scans `_external_archive/` with the same `isUploaded = 1 && isUploading = 0` guard via `FileManager.default.evictUbiquitousItem`).
4. **Zero Em Dashes & Sole Authorship**:
   - Use plain hyphens or colons in all titles, descriptions, scripts, and docs. Never include AI attribution.

---

## Phase 1: Intake, Night Verification & Archival Normalization (`v1` Baseline)

Reference implementation: `scripts/sync_timeline_v1.py`, `scripts/render_supercut_v1.py`.

1. **Playlist & Source Audit**:
   - Audit the show's YouTube playlist (`YoutubeClient#get_playlist_items` in `media-pipeline`) or local archival clip folder.
   - Filter out wrong-night / wrong-tour uploads (verify upload dates, stage lighting/dress, and setlist order).
   - Detect and exclude visual duplicate re-uploads before rendering.
2. **Master Audio Backbone Selection**:
   - **Preferred**: Longest unbroken full-set recording (`yt-dlp -f 251/bestaudio` `48 kHz` Opus WebM, staged locally in `/tmp` to avoid FileProvider read timeouts).
   - **Archival / Older-Show Fallback** (when no single full-set recording exists): Stitch per-song highest-fidelity audience/taper audio tracks into a continuous song-chaptered master spine with clean 1.5s room-tone crossfades, and sync all alternate angles per song.
   - Extract EXIF `DateTimeOriginal` / QuickTime creation timestamps (`exiftool`) from personal stills and clips for pre-show/post-show bookends when available.
3. **Two-Stage Audio Sync**:
   - Stage 1: Coarse offset via `100 Hz` onset-envelope cross-correlation against the master timeline.
   - Stage 2: Fine offset via GCC-PHAT cross-correlation; persist verified placements in `supercut_sync.yml`.
4. **Legacy & Mixed-Format Normalization**:
   - Older shows often mix `4:3` SD (`480p`), `720p`, `1080p`, vertical phone clips, and variable-frame-rate (VFR) captures.
   - Normalize every input inside ffmpeg with `fps=30,scale=<tile_w>:<tile_h>:force_original_aspect_ratio=decrease,pad=<tile_w>:<tile_h>:(ow-iw)/2:(oh-ih)/2:color=#0f172a,setsar=1`.
5. **Multi-Cam Partitioning**:
   - Partition the master clock at clip boundaries (merging slivers `< 2.0s` to prevent jarring cuts), capping simultaneous tiles at 4:
     - `1 cam`: `1920x1080`
     - `2 cams`: `hstack` (`960x1080` each) -> tags `L`, `R`
     - `3 cams`: primary left `1280x1080` + stacked right `640x540` each -> tags `L`, `TR`, `BR`
     - `4 cams`: `2x2` quad grid (`960x540` each) -> tags `TL`, `TR`, `BL`, `BR`

---

## Phase 2: Iterative Audio DSP & Band-Matched Visual Polish (`v2`)

Reference implementations: `scripts/render_v2_ab_preview.py`, `scripts/render_supercut_v2.py`, [V2-DIFF-PLAN.md](V2-DIFF-PLAN.md).

1. **Micro-Sync & Clock-Drift Audit**:
   - Windowed 30-second `scipy.signal.correlate` drift check against master audio (`supercut_drift_v2.yml`); apply linear `setpts` micro-scaling when drift exceeds `12 ms`.
2. **Live-Room Audio DSP Restoration (Verified `r2` Chain)**:
   - Measure raw peaks and clipping via `ffmpeg -af "astats=..."`.
   - Apply the 6-stage restoration chain before AAC `320k` `48 kHz` encoding:
     ```text
     highpass=f=38:p=2,
     adeclip=w=55:o=75:a=8:t=8:n=1000:m=a,
     adeclick=w=55:o=75:a=2:t=1.8:b=2:m=a,
     equalizer=f=4800:t=q:w=1.8:g=-2.5,
     equalizer=f=8500:t=q:w=1.5:g=-3.0,
     lowpass=f=15500:p=2,
     acompressor=threshold=-14dB:ratio=2.2:attack=12:release=140:knee=6:makeup=1,
     alimiter=limit=0.84:attack=3:release=60:level=disabled,
     aresample=48000
     ```
   - Export a stream-copied companion audio track (`-vn -c:a copy`, `-v2-audio.m4a`) for mobile listening.
3. **Aesthetic-Matched Audio Visualizations & FFmpeg Filter Pitfalls**:
   - **Always convert to `format=gbrp` before `blend=all_mode=screen`** (default YUV turns black backgrounds into magenta boxes).
   - **Always `split=2[grid1][grid2]`** before cropping a patch for `screen` blending and overlaying back onto the full frame.
   - **Cap `rgbashift` `enable` expressions to <= 24 peaks** per clip (`distance >= 1.2s`, sorted by peak height) so ffmpeg's expression parser never hits memory/depth limits.
   - **Clear corner tags**: On 4-cam quad grids with a center `320x320` ring at `(800, 380)`, shift the `BR` corner tag to `(1136, 558)` so it never overlaps the ring.
4. **Mandatory 15-Second A/B Review Gate**:
   - Render a 15-second `v1 vs v2` preview (`-v2-ab-preview-r1.mp4`, incrementing `-r2` for DSP/visual tweaks), visually inspect extracted frames, and get explicit user sign-off before launching the full master render.

---

## Phase 3: Verification, Attribution & Unlisted YouTube Publishing

1. **Verification Gate**:
   - Run `ffprobe` on both final `.mp4` and companion `.m4a` (codec, resolution, duration, sample rate, size).
   - Extract and visually inspect representative frames across opener, transition, 3-cam, and 4-cam moments (verifying sync, color cohesion, tag legibility, watermark placement, and transparent visualization blending), then delete temporary frame JPEGs.
2. **YouTube Description Compliance (`<= 5,000` chars)**:
   - Save the complete segment-by-segment manifest as `supercut_description_v2.txt`.
   - Generate `supercut_description_v2_youtube.txt` strictly `<= 4,950` chars containing: gratitude-forward intro, clickable song-level YouTube chapters (`00:00`, ...), and **every source uploader** with exact merged `Appears: start-stop` windows and `https://youtu.be/<id>` links.
3. **Unlisted Upload & Playlist Insertion (`media-pipeline`)**:
   - Run under `caffeinate -i` using `YoutubeClient#upload_video` (`privacyStatus: "unlisted"`, `categoryId: "10"`, `selfDeclaredMadeForKids: false`) followed by `YoutubeClient#add_playlist_item(playlist_id, video_id)`.
   - Confirm `video_id`, `youtu.be` URL, and `playlist_item_id`, and archive all scripts, manifests, and logs alongside the media in `session-archive/`.

---

## Phase 4: Experimental Roadmap (`v3` Spatial Room-Geometry Arrangement)

See [V3-SPATIAL-SYMMETRY-PLAN.md](V3-SPATIAL-SYMMETRY-PLAN.md) and `scripts/build_v3_contact_sheet.py`:
- **Fixed Center Anchor (`house_x = 0.0`)**: Anchor room geometry on a verified stationary floor position (corroborated by pre/post stills and top-down panoramic crowd footage).
- **11-Operator Calibration**: Generate a `4x3` contact sheet (`v3_camera_contact_sheet.jpg`) to assign `(house_x, depth_y, elevation, sees_mike, sees_cameras, adjacent_to)` in `supercut_spatial_v3.yml`.
- **Symmetric Grid & A/B/C Preview**: Order `L/R` and `TL/TR/BL/BR` tiles to mirror actual room geometry and test clean spatial tiles vs spatial tiles + subtle monochrome `150x95` stage minimap in `-v3-ab-preview-r1.mp4`.
