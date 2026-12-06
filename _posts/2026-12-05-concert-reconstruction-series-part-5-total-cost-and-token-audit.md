---
layout: post
title: "Concert Reconstruction Series, Part 5: The Real Receipt (Exact Tokens, Models, Quota, and Dollars)"
date: 2026-12-05 08:20:00 -0600
permalink: /2026/12/05/concert-reconstruction-series-part-5-total-cost-and-token-audit.html
canonical_url: https://www.just3ws.com/2026/12/05/concert-reconstruction-series-part-5-total-cost-and-token-audit.html
ai_assisted: true
human_led: true
source_kind: ai-augmented-human-led
robots: index,follow
sitemap: true
categories: [craftsmanship, media, engineering, economics]
tags: [concert-reconstruction, antigravity, gemini, token-audit, economics, ffmpeg, media-pipeline, mermaid]
description: "Part 5 of a 7-part series: an exact, receipt-backed audit of the models, tokens, prompt-cache hit rates, tool calls, weekly quota, and real-world dollar cost required to build and publish a 76-minute multi-cam concert reconstruction on a MacBook Air."
---

*Part 5 of 7 in the Concert Reconstruction Series · [Part 1: Pre-Conception & Sync](/2026/12/05/concert-reconstruction-series-part-1-inspiration-and-master-clock-sync.html) · [Part 2: Audio DSP & Visuals](/2026/12/05/concert-reconstruction-series-part-2-live-audio-dsp-and-reactive-visuals.html) · [Part 3: Attribution & Skills](/2026/12/05/concert-reconstruction-series-part-3-attribution-publishing-and-reusable-skills.html) · [Part 4: Shoestring Toolchain](/2026/12/05/concert-reconstruction-series-part-4-shoestring-toolchain-and-surveillance-reality.html) · [Part 6: Generation vs. Creation](/2026/12/05/concert-reconstruction-series-part-6-dont-mistake-generation-for-creation.html) · [Part 7: The Arrow and the Moon](/2026/12/05/concert-reconstruction-series-part-7-the-arrow-and-the-moon.html) · Watch `v2` (Unlisted): [youtu.be/JVIZdnBr6IY](https://youtu.be/JVIZdnBr6IY)*

<div class="video-embed">
  <iframe src="https://www.youtube.com/embed/JVIZdnBr6IY" title="Angine de Poitrine with zouz at The Salt Shed (2026-11-30) [v2 Synchronized Multi-Perspective Reconstruction]" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" allowfullscreen loading="lazy"></iframe>
</div>

Growing up around a diesel shop and an owner-operator trucking business teaches you one habit early: talk is cheap, show me the receipt.

In [Part 4](/2026/12/05/concert-reconstruction-series-part-4-shoestring-toolchain-and-surveillance-reality.html), I walked through the MacBook Air hardware and the local open-source stack. Now I want to open the actual harness logs from **Google Antigravity CLI (`agy`)** and lay out every real number behind this five-day effort: which models ran, how many turns and tool calls it took, the exact token counts, how much of my weekly quota got burned, and what the whole thing actually cost in dollars.

No hand-waving and no guessed numbers. Every figure below was parsed directly out of the local `transcript_full.jsonl` session logs (`59f4e50c` and `926148d9`) covering December 1 through December 5, 2026.

## Exact Model and Token Audit (From Harness Logs)

I started this effort on **Gemini 4 Hydrogen (`gemini-4-hydrogen-medium`)** on December 1 (playlist curation, *Ramblin' & Amblin'* bundling, and the initial `v1` baseline) and switched mid-stream to **Gemini 4 Neon (`gemini-4-neon-medium`)** during the `v2` DSP/visual polish, unlisted YouTube publish, skill codification, and article series.

Filtering the harness logs strictly to the concert-effort timestamps (December 1 `18:15 CST` onward in `59f4e50c`, and December 3 `20:21 CST` onward in `926148d9`), here is the exact ledger:

| Session & Model | User Prompts | Model Turns | Fresh Input Tokens | Prompt-Cached Tokens (`cache_read`) | Output Tokens |
|---|---:|---:|---:|---:|---:|
| `59f4e50c` · `gemini-4-hydrogen-medium` (Dec 1–3: playlist, bundle, early planning) | 67 | 300 | 11,164,578 | 81,001,762 | 157,471 |
| `926148d9` · `gemini-4-hydrogen-medium` (Dec 3–4: sweep, sync, `v1` baseline) | (part of 69) | 94 | 707,230 | 9,196,168 | 69,162 |
| `926148d9` · `gemini-4-neon-medium` (Dec 4–5: `v2` DSP/visuals, upload, skills, articles) | (part of 69) | 287 | 2,156,705 | 50,630,613 | 262,554 |
| **Combined Concert Effort Total** | **136** | **681** | **14,038,781** | **141,738,990** | **500,820** |

Two numbers jump right off that table:

1. **91.0% Prompt-Cache Hit Rate (`95.5%` in the main `v2` session)**: Out of `155.78M` total prompt tokens read across 681 model turns, **`141.74M` came from prompt cache**. Only `14.04M` were uncached fresh input tokens. Keeping work inside long, focused sessions with clean `/compact` checkpoints kept token burn way lower than starting cold every time.
2. **Only `500.8K` Output Tokens Total**: Half a million output tokens produced the whole synchronization pipeline, two full 76-minute renders (`v1` and `v2`), and two DSP-restored audio tracks. It also covered two 15-second A/B previews, a reusable skill and specialist contract, a Voice Codex, and this seven-part article series.

### High Burn vs. Slow Burn: Daily Peaks and Valleys

Token burn wasn't flat across the five days. Exploratory search and setup burned the most fresh input tokens. Once the scripts were running locally on the MacBook Air, fresh token burn dropped by **87%** while local CPU and network I/O did the heavy lifting:

| UTC Date | Phase | Turns | Tool Calls | Fresh Input | Cached Input | Output Tokens | What Was Actually Running |
|---|---|---:|---:|---:|---:|---:|---|
| **2026-12-02** | **Peak 1: Discovery & Bundle** | 246 | 329 | 7,993,992 | 62,176,359 | 132,968 | YouTube search, Night 2 filtering, *Ramblin' & Amblin'* asset bundle |
| **2026-12-03** | **Valley: Waiting on Uploads** | 54 | 43 | 3,174,662 | 19,335,538 | 28,905 | Slow burn while giving Night 2 concertgoers time to upload clips |
| **2026-12-04** | **Peak 2: `v1` + `v2` Build** | 242 | 273 | 1,839,440 | 25,798,590 | 236,957 | Highest output day (sync, `v1`, `v2` A/B `r1`/`r2`, bug fixes); **0 AI tokens** during 3h FFmpeg + 3h YouTube upload |
| **2026-12-05** | **Peak 3: Codify & Publish** | 146 | 166 | 1,050,905 | 36,953,419 | 113,187 | **97.2% cache hit rate** while writing skills, Voice Codex, and Parts 1–5 |

```mermaid
xychart-beta
    title "Daily Fresh Input Burn (Millions of Tokens) vs. Output (Thousands)"
    x-axis ["Dec 2 (Discovery)", "Dec 3 (Wait)", "Dec 4 (v1+v2 Build)", "Dec 5 (Codify+Publish)"]
    y-axis "Fresh Input Tokens (Millions)" 0 --> 9
    bar [7.99, 3.17, 1.84, 1.05]
```

Notice the quiet valleys that don't show up in token counts at all: while `ffmpeg` spent hours chewing through 42 segments on Apple Silicon, or while `YoutubeClient` streamed `3.35 GiB` up to YouTube for three hours straight, **AI token burn dropped to zero** except for brief 30-minute health pings.

## Where the Work Actually Went: 799 Local Tool Calls

This wasn't a chatbot writing paragraphs in a browser window. The agent spent most of its turns running real local tools on my MacBook Air:

```mermaid
xychart-beta
    title "Concert Effort Tool Calls by Type (799 Total)"
    x-axis ["run_command", "update_steps", "read_file", "edit_file", "manage_task", "write_file", "search_web", "other"]
    y-axis "Invocations" 0 --> 420
    bar [397, 100, 99, 85, 50, 44, 20, 4]
```

Nearly **half of all 799 tool calls (`397`) were `run_command`** invocations driving `ffmpeg`, `ffprobe`, `yt-dlp`, `scipy`, `exiftool`, `fileproviderctl`, `jekyll`, `git`, and my local `media-pipeline` Rails runner. Another `99` were `read_file` calls inspecting source code, logs, and extracted video frames for visual spot-checks. Only `20` were `search_web` calls verifying Night 2 concert dates and uploads.

## Account Quota Snapshot: Not Even Half a Week's Allowance

Right after finishing Part 4, with **zero weekly quota refreshes** since I started this video effort on December 1, here is the exact meter on my Google Antigravity CLI account (`GEMINI MODELS` group: Gemini 4 Neon, Carbon, Hydrogen, and Orchestrators):

```text
Weekly Limit Remaining: 46.96%  (Refreshes in 3d 8h 56m)
Weekly Limit Consumed:  53.04%  (Across ALL of my repos and tasks this week)
```

Read that again. That `53.04%` consumed figure includes **everything else** I worked on across my repos during the same week, not just the concert reconstruction. The whole concert pipeline, both renders, audio DSP, YouTube upload, reusable skills, and the article series fit inside **less than half of one weekly consumer allowance**. That still left `46.96%` on the table with over three days before refresh.

## Storage, Bandwidth, and Local CPU Ledger

### Storage Footprint: Google Drive vs. Local MacBook Air SSD

- **Google Drive Archive (`angine-2026-11-30-supercut/`)**: **`69` files, `9.664 GiB` total**
  - Root renders & manifests (`v1` `5.50 GiB`, `v2` `3.35 GiB`, both `.m4a` tracks `349.5 MiB`, both A/B previews `37.2 MiB`, descriptions/plans): **13 files · `9.229 GiB`**
  - `raw/` cached source clips & audio: **39 files · `0.429 GiB`**
  - `session-archive/` (scripts, skill, diff plans, full JSONL conversation logs): **17 files · `0.006 GiB`**
- **Local MacBook Air SSD (`228 GiB` APFS container)**:
  - **Before `v2`**: `7.5` to `8.6 GiB` free
  - **Peak during `v2` encode**: dipped to **`5.2 GiB` free** (`~3.4 GiB` in `/tmp/angine-supercut-v2/segments/`)
  - **After completion** (`/tmp` wiped, `v1` auto-evicted `isDownloaded = 0`, `v2` uploaded `isUploaded = 1`): **`12.0 GiB` free** (net `+3.4` to `+4.5 GiB` *more* free local space than when we started).

### Bandwidth Ledger (Bytes Down vs. Bytes Up)

- **Downloaded (`~3.4` to `4.0 GiB` total)**: 19 YouTube video clips + `48 kHz` Opus master across `v1` (`~1.8 GiB`) and `v2` (`~1.6 GiB` video-only `<=1080p` streams, including `~50 MB` pulled at `33 KB/s` on a cellular hotspot before pausing to save quota).
- **Uploaded (`~12.6` to `15.0 GiB` total)**: `v1` (`5.50 GiB`, including one Google Drive `canceled_uploads` recovery retry), `v2` (`3.35 GiB`), both `.m4a` tracks + previews + logs (`~0.4 GiB`) to Google Drive, plus the **`3.35 GiB` resumable upload** to YouTube (`JVIZdnBr6IY`) sharing cable upstream at `~2.7 MB/s`, plus 9 small `git push` commits (`< 1 MB`) to GitHub.
- **Total round-trip transfer**: **`~16` to `19 GiB`**.

### Local Tool Duration and CPU Utilization

- **`ffmpeg 9.1` (`h264_videotoolbox` + 6-stage audio DSP + `gbrp` screen blend)**: Ran at **`190%` to `381%` CPU** (roughly 2 to 4 of the Apple M4's 10 cores) across **~`2.5` to `3.5` hours** of active local encoding across `v1`, `v2`, and the 15-second A/B previews.
- **`scipy` two-stage audio sync (100 Hz onset + GCC-PHAT)**: ~`2` to `3` minutes of local CPU.
- **`YoutubeClient` resumable upload (`3.35 GiB`)**: **3 hours 7 minutes wall clock** (`20:45` to `23:52 CST` on cable sharing upstream with Google Drive), consuming just **`0.4%` CPU** (`1m 23s` total CPU time).
- **`jekyll build` + pre-push validation gates** (531 Markdown files, 391 transcripts, 223 posts): ~`10.5` seconds per build.

## Iterations, Out-of-Pocket Cost, and Knowing When to Ship

From the first Night 2 playlist search on December 1 to the live series on December 5, this took **5 concrete media iterations** and **7 editorial passes**. On the media side, we moved from `v1` initial, to the duplicate-free `v1` re-render, to `v2-ab-preview` `r1` visual fixes and `r2` audio DSP, and finally to the `v2` single-gen master and unlisted publish. On the writing side, it grew from a standalone draft into a 3-part series, then added pre-conception logs, inline YouTube embeds, a Voice Codex rewrite, `ai-augmented-human-led` metadata, and the rest of the 7-part arc.

Could we keep going? Of course. `v3` spatial room geometry is already specced out in `V3-SPATIAL-SYMMETRY-PLAN.md`, and there's always another transition or camera grade you could tighten. That's the oldest rule in shipping anything: **you have to know when to call it good, publish it, and let people enjoy the show.**

### The Total Out-of-Pocket Receipt

| Cost Category | Actual Usage | Incremental Out-of-Pocket Cost |
|---|---|---|
| **Local Compute Electricity** | MacBook Air M4 (~15–20W under `h264_videotoolbox` load for ~3.5 active hours ≈ `0.07 kWh`) | **~$0.01** (Illinois residential power) |
| **Open-Source Toolchain** | `ffmpeg 9.1`, `yt-dlp`, `uv`, `numpy`, `scipy`, `Pillow`, `exiftool`, `ruby`, `jekyll` | **$0.00** |
| **YouTube Data API v3** | Playlist audit, 1 resumable `3.35 GiB` upload, 1 playlist insert (well inside free 10,000-unit daily quota) | **$0.00** |
| **Google Drive Archival Storage** | ~`9.3 GiB` total (`v1` `5.50 GiB`, `v2` `3.35 GiB`, audio/previews/logs `~0.45 GiB`) on existing account | **$0.00 incremental** |
| **AI Coding Subscription** | Portion of one weekly consumer allowance (`46.96%` still remaining before refresh) | **Covered inside existing consumer plan** |

```mermaid
flowchart LR
    IN["Inputs: 136 Human Prompts + 1 Fanless MacBook Air + ~$0.01 Power + <50% Weekly Consumer Quota"] --> PIPE["799 Local Tool Calls (397 Shell Commands, 91% Prompt-Cache Hit Rate)"]
    PIPE --> OUT1["v1 (5.50 GiB) + v2 (3.35 GiB) + 2 Restored .m4a Tracks"]
    PIPE --> OUT2["Unlisted YouTube Master (JVIZdnBr6IY) in PLaoHNywA8owE"]
    PIPE --> OUT3["Reusable Skill + Agent + Voice Codex + 7-Part Series"]
```

## Why Publishing the Receipt Matters

If you only show the finished video, people assume it took either a film studio or a magic black-box video generator. Showing the actual receipt cuts through both myths.

It took **136 human-directed prompts**, **799 local tool calls**, **a 91% prompt-cache hit rate**, **one penny of electricity**, and **less than half a week of a consumer AI subscription** on a fanless laptop with 8 GB of free disk space.

That's the real takeaway of this whole seven-part series. On the bright side, an individual fan can build a respectful, fully credited, time-locked archive of a great night of live music during a train commute. Codifying it means the next show takes a fraction of the effort. On the sobering side, the cost floor for multi-camera synchronization, audio analysis, and crowd-level indexing just dropped to essentially zero.

Know the numbers. Understand the tools. Keep your eyes up.

---

*Series Index: [Part 1: Pre-Conception & Sync](/2026/12/05/concert-reconstruction-series-part-1-inspiration-and-master-clock-sync.html) · [Part 2: Audio DSP & Visuals](/2026/12/05/concert-reconstruction-series-part-2-live-audio-dsp-and-reactive-visuals.html) · [Part 3: Attribution & Skills](/2026/12/05/concert-reconstruction-series-part-3-attribution-publishing-and-reusable-skills.html) · [Part 4: Shoestring Toolchain](/2026/12/05/concert-reconstruction-series-part-4-shoestring-toolchain-and-surveillance-reality.html) · **Part 5: The Real Receipt** · [Part 6: Generation vs. Creation](/2026/12/05/concert-reconstruction-series-part-6-dont-mistake-generation-for-creation.html) · [Part 7: The Arrow and the Moon](/2026/12/05/concert-reconstruction-series-part-7-the-arrow-and-the-moon.html) · Watch `v2` (Unlisted): [youtu.be/JVIZdnBr6IY](https://youtu.be/JVIZdnBr6IY)*
