---
layout: post
title: "Phalanx Duel Series, Part 5: Turning Live Gameplay into a 33-Episode Video Curriculum with Media Pipeline"
date: 2026-11-26 07:49:00 -0600
permalink: /2026/11/26/phalanx-duel-series-part-5-automated-video-curriculum-and-media-pipeline.html
canonical_url: https://www.just3ws.com/2026/11/26/phalanx-duel-series-part-5-automated-video-curriculum-and-media-pipeline.html
ai_generated: false
human_led: true
source_kind: organic-practitioner-essay
robots: index,follow
sitemap: true
categories: [craftsmanship, automation, media]
tags: [phalanx-duel, media-pipeline, playwright, video-automation, youtube, tutorials]
description: "Part 5 of the Phalanx Duel series (Canonical): how Playwright gameplay capture, engine rule-ID checks, editorial review, and media-pipeline move a 33-episode tutorial series from recording to publication."
---

*Canonical edition on `just3ws.com` · Companion index on [phalanxduel.com/articles/video-curriculum-and-media-pipeline/](https://phalanxduel.com/articles/video-curriculum-and-media-pipeline/) · Engine `v1.6.0`*

Manual tutorial videos age faster than architecture diagrams. One CSS layout shift, one renamed button, or one rules refinement and your entire video library contradicts the product.

For Phalanx Duel `v1.6.0`, I treated the **33-episode, 8-season video curriculum** like an integration suite: **executable, deterministic, and checked against live engine telemetry**. All 33 episodes now have published entries in the [Phalanx Duel playlist](https://www.youtube.com/playlist?list=PLHenvAZhJjHo). Publication does not replace a lesson-by-lesson review of what viewers can actually see.

## 1. Scripted Live Capture (`scripts/tutorials/record-episode.ts`)

Every episode - 16 vertical `9:16` Shorts and 17 widescreen `16:9` Deep Dives - runs against the real local server and React client through Playwright. The harness creates matches, performs deployments and attacks, captures voiceover-paced cues, and checks dark-mode luminance (`YAVG`). The scenario and narration must agree about the action and result shown in each cue.

## 2. Proving What Was Actually Recorded

A subtle trap in automated video generation is assuming a clip shows a rule just because the script *tried* to trigger it. To close that loop, we added `requiredRuleIds` telemetry assertions and phase-safe turn search to the recorder:

- Each episode inspects the live match transaction log after capture.
- If a Clubs overflow or Hearts life-point shield episode did not trigger its expected engine rule ID, the run fails instead of silently treating the intended action as proof.
- Review the exported video at its intended size as well. A matching rule ID cannot prove that the correct card, lane, or defense is legible on screen while the narration describes it.

## 3. Syndication Through `media-pipeline`

After capture and review, `scripts/tutorials/stage-episode.ts --stage` packages the MP4, `.vtt` captions, thumbnail, transcript, and metadata in the media-pipeline `staged/` directory. That directory is an operator hold; staging alone does not publish. For a complete, rendered series, `--stage-all --sync-site` also regenerates the Phalanx tutorial catalog while preserving its known YouTube IDs. It does not upload videos or update the separate just3ws archive. The operator reviews each package and moves approved media into the series' `pending/` intake. The pipeline then verifies and processes it before the publication queue can select it under its normal guards and quota limits.

After publication, the YouTube ID and transcript are synchronized to `_data/tutorials.yml` on **[phalanxduel.com/learn/tutorials/](https://phalanxduel.com/learn/tutorials/)** and the video receipt is synchronized to `_data/video_assets.yml` on **[just3ws.com](https://www.just3ws.com/)**. Those catalog records should be checked against the live playlist; a queued or staged item is not a published episode.

## Featured Published Episodes (`@just3ws-mike`)

- [Spades: Double Damage That Reaches Life Points](https://youtu.be/HwG-Rc9etxo) (Ep. 24)
- [Clubs: Double Overflow Between Cards](https://youtu.be/1QyU4BRa3Ps) (Ep. 25)
- [Diamonds: Shield the Card Behind You](https://youtu.be/6cHN8lkjDqc) (Ep. 26)
- [Hearts: Protect Your Life Points](https://youtu.be/R4IJDiA1brM) (Ep. 27)

Explore all 8 seasons and 33 episodes on **[phalanxduel.com/learn/tutorials/](https://phalanxduel.com/learn/tutorials/)** or watch the **[YouTube Playlist](https://www.youtube.com/playlist?list=PLHenvAZhJjHo)**.

## Canonical Sources & Attribution

- **Video Hub:** [phalanxduel.com/learn/tutorials/](https://phalanxduel.com/learn/tutorials/)
- **Companion Summary:** [phalanxduel.com/articles/video-curriculum-and-media-pipeline/](https://phalanxduel.com/articles/video-curriculum-and-media-pipeline/)
- **Recording Harness:** [`scripts/tutorials/`](https://github.com/phalanxduel/phalanxduel/tree/main/scripts/tutorials) in `phalanxduel/phalanxduel`

## Series Navigation

- [← Part 4: The Engineering Process & Multi-Client Platform](/2026/11/26/phalanx-duel-series-part-4-engineering-process-and-multi-client-platform.html)
- **Part 5 (Current):** Automated Video Curriculum & Media Pipeline
- [Series Index on phalanxduel.com →](https://phalanxduel.com/articles/)
