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
description: "Part 5 of a 5-part series: an exact, receipt-backed audit of the models, tokens, prompt-cache hit rates, tool calls, weekly quota, and real-world dollar cost required to build and publish a 76-minute multi-cam concert reconstruction on a MacBook Air."
---

*Part 5 of 5 in the Concert Reconstruction Series · [Part 1: Pre-Conception & Sync](/2026/12/05/concert-reconstruction-series-part-1-inspiration-and-master-clock-sync.html) · [Part 2: Audio DSP & Visuals](/2026/12/05/concert-reconstruction-series-part-2-live-audio-dsp-and-reactive-visuals.html) · [Part 3: Attribution & Skills](/2026/12/05/concert-reconstruction-series-part-3-attribution-publishing-and-reusable-skills.html) · [Part 4: Shoestring Toolchain & Camera-Age Reality](/2026/12/05/concert-reconstruction-series-part-4-shoestring-toolchain-and-surveillance-reality.html) · Watch `v2` (Unlisted): [youtu.be/JVIZdnBr6IY](https://youtu.be/JVIZdnBr6IY)*

<div class="video-embed">
  <iframe src="https://www.youtube.com/embed/JVIZdnBr6IY" title="Angine de Poitrine with zouz at The Salt Shed (2026-11-30) [v2 Synchronized Multi-Perspective Reconstruction]" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" allowfullscreen loading="lazy"></iframe>
</div>

Growing up around a diesel shop and an owner-operator trucking business teaches you one habit early: talk is cheap, show me the receipt.

In [Part 4](/2026/12/05/concert-reconstruction-series-part-4-shoestring-toolchain-and-surveillance-reality.html), I walked through the MacBook Air hardware and the local open-source stack. Now I want to open the actual harness logs from **Google Antigravity CLI (`agy`)** and lay out every real number behind this five-day effort: which models ran, how many turns and tool calls it took, the exact token counts, how much of my weekly quota got burned, and what the whole thing actually cost in dollars.

No hand-waving and no guessed numbers. Every figure below was parsed directly out of the local `transcript_full.jsonl` session logs (`59f4e50c` and `926148d9`) covering December 1 through December 5, 2026.

## 1. Exact Model and Token Audit (From Harness Logs)

I started this effort on **Gemini 4 Hydrogen (`gemini-4-hydrogen-medium`)** on December 1 (playlist curation, *Ramblin' & Amblin'* bundling, and the initial `v1` baseline) and switched mid-stream to **Gemini 4 Neon (`gemini-4-neon-medium`)** during the `v2` DSP/visual polish, unlisted YouTube publish, skill codification, and article series.

Filtering the harness logs strictly to the concert-effort timestamps (December 1 `18:15 CST` onward in `59f4e50c`, and December 3 `20:21 CST` onward in `926148d9`), here is the exact ledger:

| Session & Model | User Prompts | Model Turns | Fresh Input Tokens | Prompt-Cached Tokens (`cache_read`) | Output Tokens |
|---|---:|---:|---:|---:|---:|
| `59f4e50c` · `gemini-4-hydrogen-medium` (Dec 1–3: playlist, bundle, early planning) | 67 | 300 | 11,164,578 | 81,001,762 | 157,471 |
| `926148d9` · `gemini-4-hydrogen-medium` (Dec 3–4: sweep, sync, `v1` baseline) | (part of 69) | 94 | 707,230 | 9,196,168 | 69,162 |
| `926148d9` · `gemini-4-neon-medium` (Dec 4–5: `v2` DSP/visuals, upload, skills, articles) | (part of 69) | 287 | 2,156,705 | 50,630,613 | 262,554 |
| **Combined Concert Effort Total** | **136** | **681** | **14,038,781** | **141,738,990** | **500,820** |

Two numbers jump right off that table:

1. **91.0% Prompt-Cache Hit Rate (`95.5%` in the main `v2` session)**: Out of `155.78M` total prompt tokens read across 681 model turns, **`141.74M` were served from prompt cache** and only `14.04M` were uncached fresh input tokens. Keeping work inside long, focused sessions with clean `/compact` checkpoints kept token burn dramatically lower than starting cold every time.
2. **Only `500.8K` Output Tokens Total**: Half a million output tokens produced the entire synchronization pipeline, two full 76-minute renders (`v1` and `v2`), two DSP-restored audio tracks, two 15-second A/B previews, a reusable agent skill and specialist contract, a Voice Codex, and this five-part article series.

## 2. Where the Work Actually Went: 799 Local Tool Calls

This wasn't a chatbot writing paragraphs in a browser window. The agent spent most of its turns running real local tools on my MacBook Air:

```mermaid
xychart-beta
    title "Concert Effort Tool Calls by Type (799 Total)"
    x-axis ["run_command", "update_steps", "read_file", "edit_file", "manage_task", "write_file", "search_web", "other"]
    y-axis "Invocations" 0 --> 420
    bar [397, 100, 99, 85, 50, 44, 20, 4]
```

Nearly **half of all 799 tool calls (`397`) were `run_command`** invocations driving `ffmpeg`, `ffprobe`, `yt-dlp`, `scipy`, `exiftool`, `fileproviderctl`, `jekyll`, `git`, and my local `media-pipeline` Rails runner. Another `99` were `read_file` calls inspecting source code, logs, and extracted video frames for visual spot-checks. Only `20` were `search_web` calls verifying Night 2 concert dates and uploads.

## 3. Account Quota Snapshot: Not Even Half a Week's Allowance

Right after finishing Part 4, with **zero weekly quota refreshes** since I started this video effort on December 1, here is the exact meter on my Google Antigravity CLI account (`GEMINI MODELS` group: Gemini 4 Neon, Carbon, Hydrogen, and Orchestrators):

```text
Weekly Limit Remaining: 46.96%  (Refreshes in 3d 8h 56m)
Weekly Limit Consumed:  53.04%  (Across ALL of my repos and tasks this week)
```

Read that again. That `53.04%` consumed figure includes **everything else** I worked on across my repositories during the same week (not just the concert reconstruction). The entire concert pipeline, `v1` + `v2` renders, audio DSP, YouTube upload, reusable skills, and five articles fit comfortably inside **less than half of one weekly consumer allowance**, with `46.96%` still sitting on the table and more than three days left before refresh.

## 4. The Total Out-of-Pocket Receipt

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
    PIPE --> OUT3["Reusable Skill + Agent + Voice Codex + 5-Part Series"]
```

## 5. Why Publishing the Receipt Matters

If you only show the finished video, people assume it took either a film studio or a magic black-box video generator. Showing the actual receipt cuts through both myths.

It took **136 human-directed prompts**, **799 local tool calls**, **a 91% prompt-cache hit rate**, **one penny of electricity**, and **less than half a week of a consumer AI subscription** on a fanless laptop with 8 GB of free disk space.

That is the real takeaway of this whole five-part series. On the bright side, an individual fan can now build a respectful, fully credited, time-locked archive of a great night of live music during their train commute and codify it so the next show takes a fraction of the effort. On the sobering side, the cost floor for multi-camera synchronization, audio analysis, and crowd-level indexing just dropped to essentially zero.

Know the numbers. Understand the tools. Keep your eyes up.

---

*Complete Series: [Part 1: Pre-Conception & Sync](/2026/12/05/concert-reconstruction-series-part-1-inspiration-and-master-clock-sync.html) · [Part 2: Audio DSP & Visuals](/2026/12/05/concert-reconstruction-series-part-2-live-audio-dsp-and-reactive-visuals.html) · [Part 3: Attribution & Skills](/2026/12/05/concert-reconstruction-series-part-3-attribution-publishing-and-reusable-skills.html) · [Part 4: Shoestring Toolchain & Camera-Age Reality](/2026/12/05/concert-reconstruction-series-part-4-shoestring-toolchain-and-surveillance-reality.html) · **Part 5: The Real Receipt (Tokens, Quota & Cost)** · Watch `v2` (Unlisted): [youtu.be/JVIZdnBr6IY](https://youtu.be/JVIZdnBr6IY)*
