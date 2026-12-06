---
layout: post
title: "Concert Reconstruction Series, Part 4: Built on a MacBook Air on the Train, and What That Means for the Camera Age"
date: 2026-12-05 08:15:00 -0600
permalink: /2026/12/05/concert-reconstruction-series-part-4-shoestring-toolchain-and-surveillance-reality.html
canonical_url: https://www.just3ws.com/2026/12/05/concert-reconstruction-series-part-4-shoestring-toolchain-and-surveillance-reality.html
ai_assisted: true
human_led: true
source_kind: ai-augmented-human-led
robots: index,follow
sitemap: true
categories: [craftsmanship, media, engineering, privacy]
tags: [concert-reconstruction, ffmpeg, apple-silicon, antigravity, media-pipeline, mermaid, privacy, surveillance, ai-literacy]
description: "Part 4 of a 7-part series: the full hardware, toolchain, and constraint audit behind building a 76-minute multi-cam concert reconstruction on a fanless MacBook Air during train commutes, plus why understanding these tools matters in an age of ubiquitous cameras."
---

*Part 4 of 7 in the Concert Reconstruction Series · [Part 1: Pre-Conception & Sync](/2026/12/05/concert-reconstruction-series-part-1-inspiration-and-master-clock-sync.html) · [Part 2: Audio DSP & Visuals](/2026/12/05/concert-reconstruction-series-part-2-live-audio-dsp-and-reactive-visuals.html) · [Part 3: Attribution & Skills](/2026/12/05/concert-reconstruction-series-part-3-attribution-publishing-and-reusable-skills.html) · [Part 5: The Real Receipt](/2026/12/05/concert-reconstruction-series-part-5-total-cost-and-token-audit.html) · [Part 6: Generation vs. Creation](/2026/12/05/concert-reconstruction-series-part-6-dont-mistake-generation-for-creation.html) · [Part 7: The Arrow and the Moon](/2026/12/05/concert-reconstruction-series-part-7-the-arrow-and-the-moon.html) · Watch `v2` (Unlisted): [youtu.be/JVIZdnBr6IY](https://youtu.be/JVIZdnBr6IY)*

<div class="video-embed">
  <iframe src="https://www.youtube.com/embed/JVIZdnBr6IY" title="Angine de Poitrine with zouz at The Salt Shed (2026-11-30) [v2 Synchronized Multi-Perspective Reconstruction]" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" allowfullscreen loading="lazy"></iframe>
</div>

When people see a 76-minute synchronized 4-cam concert reconstruction with audio-reactive visuals, they usually assume one of two things. Either I spent a week cutting it by hand in Premiere, or I dropped a bunch of clips into some cloud AI video generator like Sora and hit Go.

Neither is true.

Not a single frame of this concert was AI-generated. Every pixel came from real people holding real phones at The Salt Shed on November 30, 2026. The entire thing was built in a terminal on a fanless MacBook Air, mostly in commute-sized chunks on the train to and from work, using local open-source tools orchestrated through **Google Antigravity CLI (`agy`)**.

I want to lay out the exact hardware, the exact toolchain, the real limits we bumped into, and then zoom out to the bigger reason this matters. Because if one guy on a shoestring budget can pull this off on a laptop while commuting, you ought to stop and think about what is possible when somebody owns the building, controls the security cameras, and isn't working on a shoestring.

## How Modest the Setup Actually Was

No GPU rack. No studio render farm. No enterprise cloud pipeline. Here is the exact machine and software stack that produced both `v1` and `v2`:

| Layer | Exact Tool / Spec | Role in the Build |
|---|---|---|
| **Laptop** | MacBook Air (`Mac16,12`), Apple M4 (10-core), 16 GB RAM, 256 GB SSD (`228 GiB` APFS) | Entire encode, audio sync, DSP, and publishing host |
| **Disk Headroom** | **`5.2` to `8.6 GiB` free** during active `v2` rendering | Forced single-generation `6M` encoding and reference-counted `/tmp` cleanup |
| **Cloud Storage** | Google Drive (macOS FileProvider + `fileproviderctl`) | Offloaded `v1` (`5.50 GiB`) and `v2` (`3.35 GiB`) masters once `isUploaded = 1` |
| **AI Orchestration** | Google Antigravity CLI (`agy`) running Gemini models on a consumer Google subscription | Wrote and debugged Python/FFmpeg/Ruby glue, ran audits, tracked state across 3 logged sessions (~`3.4 MB` of JSONL transcripts) |
| **Video & Audio DSP** | `ffmpeg 9.1` (`h264_videotoolbox`, `adeclip`, `adeclick`, `avectorscope`, `showwaves`, `gbrp` screen blend, `.ass`) | All video compositing, audio restoration, and lossless `-c copy` concat |
| **Signal & Graphics** | `uv 0.13.10` + Python (`numpy`, `scipy`, `Pillow`, `pyyaml`) | 2-stage onset + GCC-PHAT sync, 64-bin radial FFT ring, monochrome polka-dot iris matte |
| **Acquisition & Metadata** | `yt-dlp 2026.11.23`, `exiftool 13.55`, macOS `caffeinate -i` | Sequential clip downloads with socket timeouts, EXIF timestamps, sleep prevention |
| **Publishing & Search** | Local `media-pipeline` Rails app (`ruby 4.0.9`, `YoutubeClient`) | YouTube playlist search/audit, resumable `unlisted` upload (`3,429 MB`), playlist insert |

Notice what the AI actually did and didn't do. It didn't hallucinate video. It acted like a tireless terminal pair-programmer: searching YouTube for Night 2 uploads, writing Python cross-correlation scripts, and diagnosing why `blend=all_mode=screen` turned black into magenta in YUV. It also inspected extracted spot-check frames, caught a `9,118`-character YouTube description before wasting API quota, and recovered a canceled `5.50 GiB` Google Drive upload out of DriveFS's `canceled_uploads/` directory.

## Toolchain Architecture and Dataflow

Every heavy computation stayed local on Apple Silicon. Google Drive only touched finished masters, and YouTube only received the final verified MP4:

```mermaid
flowchart LR
    YT["YouTube Search & Playlist (PLaoHNywA8owE)"] --> MP["media-pipeline (Ruby 4.0.9 / YoutubeClient)"]
    MP -->|"Verified 27-item Night 2 list"| YTDLP["yt-dlp (Sequential, 20s Socket Timeout)"]
    EXIF["Personal Stills & Clip (exiftool EXIF)"] --> SYNC
    YTDLP -->|"/tmp/angine-supercut-v2/src/"| SYNC["Python + SciPy (100 Hz Onset + GCC-PHAT)"]
    SYNC -->|"supercut_sync.yml"| DSP["FFmpeg 9.1 (6-Stage Audio DSP + gbrp Screen Blend + .ass)"]
    SYNC -->|"Audio FFT & RMS"| PIL["Python + Pillow (Radial Ring & Polka-Dot Iris)"]
    PIL --> DSP
    DSP -->|"42 Single-Gen 6M Segments"| CONCAT["FFmpeg Lossless -c copy Concat"]
    CONCAT -->|"3.35 GiB v2 MP4 + 174.8 MB M4A"| GDRIVE["Google Drive FileProvider (isUploaded=1 Guard)"]
    GDRIVE -->|"Resumable Upload + Chapters"| MP
    MP -->|"Unlisted JVIZdnBr6IY + Playlist Insert"| PUB["YouTube + just3ws.com 7-Part Series"]
```

## Real-World Constraints and Failure Recovery

Building on a real laptop while commuting means real friction. None of this happened in a clean lab. Over five days (Nov 30 through Dec 5), the pipeline hit every messy edge case you'd expect:

- **Tiny SSD headroom**: With only `5.2` to `8.6 GiB` free on a 256 GB MacBook Air, `v1`'s two-pass `10M` workflow nearly ran out of room. In `v2`, I switched to single-generation `6M` encoding with per-segment `.ass` burn-in, reference-counted `/tmp` clip deletion, and a 3-second lossless `-c copy` concat. That kept peak scratch space under `7 GiB`.
- **Google Drive FileProvider timeouts**: When DriveFS was uploading `v1` (`5.50 GiB`) or paused on a cellular hotspot, reading cloud-evicted files from Google Drive threw `Operation timed out`. Staging `48 kHz` Opus master audio directly in `/tmp` removed the FileProvider bottleneck completely.
- **Hotspot reality**: On the train or away from cable, cellular hotspot bandwidth dropped to ~`1 MB/min` (`33 KB/s`). Every segment was cached in `/tmp/angine-supercut-v2/segments/`. I paused the job on hotspot, kept all 34 completed segments intact, and resumed back on cable internet to finish the last 8 segments in two minutes.
- **Hung sockets and Mac sleep**: One YouTube download hung on a dropped socket (`0% CPU` for 40 minutes) until I added `--socket-timeout 20 --retries 5`. On top of that, macOS idle sleep paused an encode until I wrapped the run in `caffeinate -i`.

Here is the actual statechart of the workflow, including the real failure-recovery loops we codified into `concert-reconstruction-archivist.md`:

```mermaid
stateDiagram-v2
    [*] --> IntakeAudit: Playlist or archival clip folder
    IntakeAudit --> MasterSync: Night verified & duplicates removed
    MasterSync --> V1Baseline: 2-stage onset + GCC-PHAT sync
    V1Baseline --> ABPreview: 15s v1-vs-v2 preview (r1)
    ABPreview --> ABPreview: Ear/eye tweaks (r2 DSP cleanup)
    ABPreview --> SingleGenRender: Explicit human sign-off
    SingleGenRender --> PauseResume: Hotspot throttle or socket hang
    PauseResume --> SingleGenRender: Resume from cached segments
    SingleGenRender --> SpotCheck: Lossless -c copy concat + M4A
    SpotCheck --> PublishUnlisted: ffprobe + visual frames pass
    PublishUnlisted --> ArchiveRest: YouTube unlisted + playlist + Drive isUploaded=1
    ArchiveRest --> [*]: Codified skill ready for next show
```

## Now Zoom Out: What We're Actually Dealing With

Here is the part I want you to sit with after the fun of the concert wears off.

Look at what it took to build this:

- One fanless consumer laptop with 16 GB of RAM and less than 9 GB of free disk space.
- Public, shaky, handheld phone clips uploaded by strangers from random spots in a dark room.
- Free open-source command-line tools (`ffmpeg`, `scipy`, `yt-dlp`, `Pillow`) stitched together by a consumer AI coding agent during train commutes.

With just *that*, we aligned 19 independent cameras to millisecond precision on one master clock and stripped out clipping and scratches. We isolated individual drum hits to drive visual triggers, spotted a single person (me) in a packed floor crowd sweep, and laid the math (`v3`) to map every camera's exact `(x, y)` coordinates in the room.

Now scale that thought up one notch.

```mermaid
flowchart TD
    A["One Fan on a Train (MacBook Air, 8 GiB Free, Public Phone Clips)"] --> B["Millisecond Multi-Cam Sync + Audio Cleanup + Crowd Cameo Location"]
    B --> C["Now Imagine: Venue Owners, Fixed 4K Security Cameras, Soundboard Audio, Cloud GPUs"]
    C --> D["Near Real-Time Spatial Tracking, Cross-Camera Re-Identification, Automated Indexing"]
    D --> E["Why Hands-On Literacy Matters: Understand the Mechanics Before Assuming You Are Anonymous"]
```

Imagine what is already possible for organizations that **own the venue**, control fixed high-resolution security cameras with known geometry, pull clean feeds straight off the soundboard, and aren't limited to one laptop on a shoestring budget.

If a consumer CLI agent and open-source math can reconstruct a live room from strangers' shaky phone uploads between train stops, near-real-time tracking on a real budget isn't science fiction. It's commodity plumbing.

My parents taught me to read deeply, *and* to keep my head up and pay attention to the world around me. That is why I build these projects in the open and write down how they actually work. For better or for worse, this concert reconstruction is a concrete, hands-on example of what AI tooling can already put together in a couple of evenings.

Yes, it is a blast to make lemonade out of a room full of raised phones and relive a great show at The Salt Shed. And at the exact same time, learning how these tools actually work under the hood is how we stay clear-eyed about what we are dealing with in an age of ubiquitous cameras and cheap AI analysis.

---

*Series Index: [Part 1: Pre-Conception & Sync](/2026/12/05/concert-reconstruction-series-part-1-inspiration-and-master-clock-sync.html) · [Part 2: Audio DSP & Visuals](/2026/12/05/concert-reconstruction-series-part-2-live-audio-dsp-and-reactive-visuals.html) · [Part 3: Attribution & Skills](/2026/12/05/concert-reconstruction-series-part-3-attribution-publishing-and-reusable-skills.html) · **Part 4: Shoestring Toolchain** · [Part 5: The Real Receipt](/2026/12/05/concert-reconstruction-series-part-5-total-cost-and-token-audit.html) · [Part 6: Generation vs. Creation](/2026/12/05/concert-reconstruction-series-part-6-dont-mistake-generation-for-creation.html) · [Part 7: The Arrow and the Moon](/2026/12/05/concert-reconstruction-series-part-7-the-arrow-and-the-moon.html) · Watch `v2` (Unlisted): [youtu.be/JVIZdnBr6IY](https://youtu.be/JVIZdnBr6IY)*
