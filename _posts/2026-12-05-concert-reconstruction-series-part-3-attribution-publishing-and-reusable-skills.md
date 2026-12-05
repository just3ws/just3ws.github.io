---
layout: post
title: "Concert Reconstruction Series, Part 3: Gratitude-First Attribution, Unlisted Publishing, and Codifying the Pipeline for Future Shows"
date: 2026-12-05 08:10:00 -0600
permalink: /2026/12/05/concert-reconstruction-series-part-3-attribution-publishing-and-reusable-skills.html
canonical_url: https://www.just3ws.com/2026/12/05/concert-reconstruction-series-part-3-attribution-publishing-and-reusable-skills.html
ai_generated: false
human_led: true
source_kind: organic-practitioner-essay
robots: index,follow
sitemap: true
categories: [craftsmanship, media, automation]
tags: [concert-reconstruction, youtube, media-pipeline, agent-skills, attribution, salt-shed, angine-de-poitrine, zouz]
description: "Part 3 of a 3-part series: gratitude-first attribution, staying under YouTube's 5,000-character description limit with exact start-stop windows, unlisted publishing via media-pipeline, codifying reusable skills and agents, and the v3 spatial symmetry roadmap."
---

*Part 3 of 3 in the Concert Reconstruction Series · [Part 1: Inspiration & Master Clock Sync](/2026/12/05/concert-reconstruction-series-part-1-inspiration-and-master-clock-sync.html) · [Part 2: Live-Room Audio DSP & Reactive Visuals](/2026/12/05/concert-reconstruction-series-part-2-live-audio-dsp-and-reactive-visuals.html) · Watch the `v2` Unlisted Reconstruction: [youtu.be/JVIZdnBr6IY](https://youtu.be/JVIZdnBr6IY)*

<div class="video-embed">
  <iframe src="https://www.youtube.com/embed/JVIZdnBr6IY" title="Angine de Poitrine with zouz at The Salt Shed (2026-11-30) [v2 Synchronized Multi-Perspective Reconstruction]" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" allowfullscreen loading="lazy"></iframe>
</div>

A community concert reconstruction is supposed to be fun. The whole point of pulling scattered fan videos together is to celebrate the bands, the venue, and the people who were in the room with you.

In [Part 1](/2026/12/05/concert-reconstruction-series-part-1-inspiration-and-master-clock-sync.html) and [Part 2](/2026/12/05/concert-reconstruction-series-part-2-live-audio-dsp-and-reactive-visuals.html), I covered synchronization, audio restoration, and band-matched visual layers. This final part covers how I handled attribution, YouTube publishing, archive safety, and codifying the workflow into reusable agent skills so I can run it again on an older archival show from years ago.

## 1. Gratitude-First Attribution and Clear Curation Ownership

Every person who hit record on Night 2 at The Salt Shed contributed a piece of the room. Rather than burying credits at the very end, `v2` makes attribution visible at every layer:

- **Per-Tile Corner Tags**: Every multi-cam tile carries its position and channel name (`L`, `R`, `TL`, `TR`, `BL`, `BR`), with `BR` shifted to `(1136, 558)` on 4-cam grids so it clears the center radial ring cleanly.
- **Bottom-Left Active Credit Bar**: Displays the active song and perspectives continuously as angles enter and leave.
- **Bottom-Right Ownership Watermark**: A subtle, semi-transparent `just3ws.com · Mike Hall · Synchronized Multi-Perspective Reconstruction` stamp identifies the transformative edit and curation without competing with the stage or the source credits.
- **Full Outbound Credits with Exact `Start - Stop` Windows**: Every single uploader is listed in the description with their merged appearance window (`Appears: 52:07-56:56`, etc.) and a direct `https://youtu.be/<id>` link.

### Solving YouTube's 5,000-Character Description Limit

My full 42-segment archival manifest (`supercut_description_v2.txt`) came out to `9,118` characters, which YouTube's Data API rejects with HTTP 400 (the hard ceiling is `5,000` characters).

Instead of dropping uploaders, I split the output into two files:

1. **Full Archival Manifest (`supercut_description_v2.txt`)**: Preserves every segment boundary and camera combination in Google Drive.
2. **YouTube Description (`supercut_description_v2_youtube.txt`, `4,583` chars)**: Keeps the full gratitude message, clickable song-level YouTube chapters (`00:00` through `1:16:02`), and **all 22 source credits** with their exact `Appears: start-stop` windows and URLs.

Huge thanks again to **Angine de Poitrine** (Khn and Klek), **zouz**, **The Salt Shed** crew, **Choose Joy with CJ** (master audio backbone), and every fan videographer who shared their angle: **bk rokkit**, **The Meeker**, **Scott Brinkman**, **Mark Martinelli**, **elen**, **Tim Scott**, **Midwest Lawn Dude**, **Ken Braxton**, **Retro Top 40 Radio**, **roma**, and **Tex Dixigas**.

## 2. Unlisted Resumable Publishing via `media-pipeline`

With `v2` verified via `ffprobe` (`1920x1080`, `48 kHz` stereo AAC, `1:16:23`, `3.35 GiB`) and visual spot-checks across opener, transition, 3-cam, and 4-cam frames, I published it through my local `media-pipeline` Rails service (`YoutubeClient#upload_video` + `YoutubeClient#add_playlist_item`) under `caffeinate -i`:

- **Live Unlisted Video**: [https://youtu.be/JVIZdnBr6IY](https://youtu.be/JVIZdnBr6IY) (`privacyStatus: unlisted`, Category `10` Music)
- **Companion Playlist**: Automatically inserted into [PLaoHNywA8owE](https://www.youtube.com/playlist?list=PLaoHNywA8owE)
- **Companion Restored Audio**: Exported as a stream-copied `174.8 MB` `.m4a` (`-v2-audio.m4a`) for mobile commute listening.

Starting `unlisted` is a practical habit for live concert edits: it lets you check YouTube's HD processing and review any automated Content ID notices before deciding whether to share more widely.

## 3. Strict Version Incrementing and Cloud-Storage Hygiene

Two operational rules kept this multi-day effort safe on a single laptop:

1. **Never Overwrite Prior Iterations**: `v1` (`5.50 GiB`), `v2` (`3.35 GiB`), both `.m4a` audio tracks, and both 15-second A/B previews (`r1`, `r2`) live side by side in Google Drive along with a `session-archive/` folder holding every script, diff plan, and transcript log.
2. **FileProvider Eviction Guard**: Never evict local storage for a Google Drive file until `fileproviderctl evaluate` confirms `isUploaded = 1` and `isUploading = 0`. Never write large temporary scratch files inside Google Drive FileProvider; keep `/tmp` lean and clean it immediately after moving finished masters.

## 4. Codifying the Effort into Reusable Skills and Agents

One-off pipelines rot fast if you only leave them in scratch scripts. Because I have another concert from years ago that I want to reconstruct the same way, I codified the entire workflow directly into this repository:

- **Repeatable Skill**: `.agents/skills/concert-multicam-supercut/SKILL.md` (with `agents/openai.yaml`, `scripts/sync_timeline_v1.py`, `scripts/render_supercut_v1.py`, `scripts/render_v2_ab_preview.py`, `scripts/render_supercut_v2.py`, and `scripts/build_v3_contact_sheet.py`). Includes explicit fallbacks for older archival shows (mixed `4:3` SD / `720p` / vertical / VFR captures and stitched song-by-song master audio when no single continuous recording exists).
- **Specialist Agent Contract**: `docs/agents/concert-reconstruction-archivist.md`, defining the 5-phase state machine (`Intake & Dedupe -> Master Clock & v1 Baseline -> DSP & v2 A/B Gate -> Single-Gen Render & Spot-Check -> Publish & Archive`) and every hard safety gate.

## 5. End-to-End Timeline: Pre-Conception to Publication (Nov 30 to Dec 5)

| Date | Milestone | Output |
|---|---|---|
| **Nov 30** | Attended Night 2 dead center at The Salt Shed; kept phone pocketed during both sets | Pre-show stills (`19:23`, `19:34 CST`), departing crowd clip (`22:14 CST`) |
| **Dec 1** | Created public Night 2 playlist (`PLaoHNywA8owE`), strictly excluding Night 1 | Initial curated playlist + scheduled follow-up sweep |
| **Dec 2** | Recorded *Ramblin' & Amblin'* walk (`C33erPK8u-c`), spotted cameo in panoramic crowd sweep, sparked the multi-cam sync idea | Episode asset bundle + `Where's Mike?` frame + multi-cam concept |
| **Dec 3-4** | Fresh playlist sweep (27 items), removed duplicate `xFf58_Ac7TQ`, two-stage onset + GCC-PHAT sync | `v1` baseline (`1:16:20`, `5.50 GiB`) + commute `.m4a` |
| **Dec 4** | 15s A/B preview gate (`r1` -> `r2` audio DSP restoration), band-matched `gbrp` visualizations, single-gen `6M` encode, unlisted YouTube publish | `v2` master (`1:16:23`, `3.35 GiB`), `-v2-audio.m4a`, [youtu.be/JVIZdnBr6IY](https://youtu.be/JVIZdnBr6IY) in `PLaoHNywA8owE` |
| **Dec 5** | Codified reusable skill + specialist agent for future archival shows; published 3-part series | `.agents/skills/concert-multicam-supercut/`, `concert-reconstruction-archivist.md`, `just3ws.com` series |

## 6. Resting Here, with `v3` Spatial Symmetry Ready When Inspiration Strikes

I am happy letting `v2` rest here and enjoying the show. Whenever I decide to run the `v3` experiment, the blueprint is already waiting in `V3-SPATIAL-SYMMETRY-PLAN.md`: using my fixed dead-center floor position (`house_x = 0.0`, corroborated by pre/post stills and a top-down panoramic sweep of the crowd) to calibrate all 11 camera operators to real venue coordinates (`house_x`, `depth_y`, `elevation`) so the `2x2` grid mirrors the actual room around the center axis, tested in an A/B/C preview both with and without a subtle monochrome stage minimap.

---

*Watch the `v2` Multi-Cam Reconstruction (Unlisted): [youtu.be/JVIZdnBr6IY](https://youtu.be/JVIZdnBr6IY) · Companion Playlist: [PLaoHNywA8owE](https://www.youtube.com/playlist?list=PLaoHNywA8owE) · Ramblin' & Amblin' Companion Episode: [youtu.be/C33erPK8u-c](https://youtu.be/C33erPK8u-c)*
