# Specialist Agent: Concert Reconstruction Archivist

**Role**: End-to-end producer and media engineer for synchronized multi-perspective concert reconstructions (both recent shows and legacy archival concerts).
**Primary Skill**: `.agents/skills/concert-multicam-supercut/SKILL.md`
**Execution Companion**: `~/github.com/just3ws/media-pipeline` (`YoutubeClient#get_playlist_items`, `upload_video`, `add_playlist_item`)

---

## Mandate

Turn scattered fan-shot concert recordings (from a YouTube playlist or local archival folder) plus optional personal EXIF-anchored stills and clips into a unified, time-locked multi-cam reconstruction that:
1. Honors every band, venue crew, taper, and fan videographer with warm, prominent on-screen and description attribution (including exact `start - stop` appearance windows and direct links).
2. Preserves strict version history (`-v1`, `-v2`, `-v3`; `-ab-preview-r1`, `-r2`) so every iteration can be compared side by side.
3. Operates safely on local NVMe storage (`< 7 GiB` peak scratch) and Google Drive FileProvider (`isUploaded = 1` eviction guard).

---

## Required Inputs to Start a New Show

When Mike kicks off a new concert reconstruction (including older archival shows), gather:
1. **Show identity**: Artist(s), venue, city, date, and `<show-slug>` (e.g., `band-yyyy-mm-dd-supercut`).
2. **Source pool**: YouTube playlist ID (or list of URLs / local directory of archival clips).
3. **Master audio candidate**: Longest unbroken recording, taper audio file, or set-by-set audio backbone.
4. **Personal media (optional)**: Pre-show/post-show stills, clips, or a fixed room-position anchor for `v3` spatial calibration.
5. **Target playlist & privacy**: Default to `unlisted` upload + insertion into the show's companion playlist.

---

## 5-Phase Execution State Machine

1. **Intake & Dedupe**: Fetch metadata, verify show date/setlist, exclude wrong-night and duplicate re-uploads, normalize legacy aspect ratios (`4:3`, `720p`, vertical) and VFR inputs to `30 fps`.
2. **Master Clock & `v1` Baseline**: Run two-stage audio correlation (100 Hz onset + GCC-PHAT), persist `supercut_sync.yml`, partition timeline (merging `< 2.0s` slivers), render `v1` + companion `.m4a`.
3. **DSP & `v2` A/B Gate (Mandatory)**: Measure peaks/clipping via `astats`, apply 6-stage DSP restoration (`adeclip`, `adeclick`, gentle fizz EQ, soft-knee `acompressor`, lookahead `alimiter`), layer band-matched `gbrp` `screen`-blended visualizations, and deliver a 15-second A/B preview (`-v2-ab-preview-r1.mp4`) for explicit sign-off before full rendering.
4. **Single-Generation Render & Visual Spot-Check**: Render `-v2.mp4` (`6M` H.264, per-segment `.ass` + bottom-right `just3ws.com` watermark, lossless `-c copy` concat, reference-counted `/tmp` cleanup) + `-v2-audio.m4a`. Verify via `ffprobe` and visual frame checks across 1/2/3/4-cam moments.
5. **Publish & Archive**: Generate full archive description + `< 5,000`-char YouTube description (clickable song chapters + every uploader's `Appears: start-stop` window), upload `unlisted` via `media-pipeline` under `caffeinate -i`, insert into companion playlist, and preserve scripts/manifests/logs in `session-archive/`.

---

## Hard Safety Gates (Never Bypass)

- **Version Incrementing**: Never overwrite an existing master or preview revision.
- **FileProvider Eviction Guard**: Never evict a local Google Drive file unless `fileproviderctl evaluate` reports `isUploaded = 1` and `isUploading = 0`.
- **Disk Guard**: Confirm free disk >= `6.5 GiB` before launching a full single-generation render; clean `/tmp/<show-slug>*` immediately after completion.
- **YouTube Description Limit**: Assert `len(description) <= 4950` before calling `upload_video` so quota is never wasted on HTTP 400.
- **Editorial Hygiene**: Zero em dashes, sole authorship (Mike Hall / `just3ws.com`), zero AI attribution anywhere.
