---
layout: post
title: "\"A Fever Dream in the Woods\": Recovering 12 Years of Lost Video"
date: 2026-12-13 00:45:00 -0600
permalink: /2026/12/13/a-fever-dream-in-the-woods-recovering-12-years-of-lost-video.html
canonical_url: https://www.just3ws.com/2026/12/13/a-fever-dream-in-the-woods-recovering-12-years-of-lost-video.html
ai_assisted: true
human_led: true
source_kind: ai-augmented-human-led
robots: index,follow
sitemap: true
categories: [engineering, studio-workbench, media-pipeline]
tags: [studio-workbench, media-pipeline, ztranscribe, pgvector, panoramic-view, opentelemetry, ugtastic, digital-ephemerality]
description: "A 98-minute Studio Workbench walkthrough tracing how building ownable local-first tools (ztranscribe, pgvector, Digital Ephemerality, and Panoramic View + OpenTelemetry) turned 12 years of archived UGtastic interviews into a searchable, living system."
---

**tl;dr**: I sat down for a 98-minute open workstation walkthrough to show how a bunch of separate local experiments (`ztranscribe`, `media-pipeline`, `pgvector` search, Digital Ephemerality, and Panoramic View with OpenTelemetry) actually connect into one system built to recover 12 years of archived UGtastic interviews without renting out my data or my workflow.

<div class="video-embed">
  <iframe src="https://www.youtube.com/embed/eGXG7Qu4G1E" title="&quot;A Fever Dream in the Woods&quot;: Recovering 12 Years of Lost Video | Studio Workbench" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" allowfullscreen loading="lazy"></iframe>
</div>

*Watch on YouTube: [youtube.com/live/eGXG7Qu4G1E](https://youtube.com/live/eGXG7Qu4G1E) · [Studio Workbench Playlist](https://www.youtube.com/playlist?list=PLHsdpV47tSqk)*

All of this has been one big experiment, and it's finally starting to connect. Lately, a lot of developers and YouTubers are showing off context engines and media pipelines built with AI, and most of the demos look slick until you ask what happens when a hosted API changes its terms, raises its prices, or buries the original files in someone else's cloud.

For me, this wasn't an abstract demo. Twelve years ago, I recorded roughly 200 technical interviews for the UGtastic archive (and community user groups like Software Craftsmanship McHenry County and Chicago Alt.NET). For years, recovering, transcribing, and actually making those conversations searchable felt out of reach unless you wanted to pay per-minute cloud transcription fees and hand the whole archive over to third-party platforms. Building the pieces to do it locally turned into what I called on stream a "fever dream in the woods": months of late-night experiments that finally started connecting and reaching real people.

## Why Ownable Local-First Tools Matter

The goal across all of these projects isn't to build a flashy wrapper around an LLM. It really boils down to two things:

1. **Own the pipeline and the artifacts.** Every transcript, audio master, embedding, and metadata record lives on hardware I control (`zdots` and local Apple Silicon) with cloud storage used strictly as an archive, not a lock-in trap.
2. **Make old community work usable again.** Nearly 200 unindexed interviews are basically invisible unless you can search what someone actually said, jump to the timestamp, and connect it to the people and conferences around it.

## How the Pieces Fit Together on This System

In the walkthrough, I opened up the workstation itself (terminal, SwiftBar telemetry, VimR, and the local web dashboards) to show how each subsystem stays focused on one job and hands off cleanly to the next:

- **`zdots` (Local Platform Root):** The foundation that supervises local services, local LLM endpoints, and environment contracts across the machine so nothing depends on mystery cloud state.
- **`ztranscribe` (Local Speech-to-Text & Diarization):** Wraps `whisper.cpp`, `ffmpeg`, `yt-dlp`, and speaker diarization on Apple Silicon. Running this locally meant I could generate diarized, timestamped transcripts across 190+ archived videos without sending the corpus out to a SaaS meter.
- **`media-pipeline` & `pgvector` Search:** The Rails 8 intake and publishing engine (`media-pipeline.localhost`) backed by PostgreSQL, Solid Queue, and `pgvector`. Once `ztranscribe` produces transcripts, `pgvector` and full-text indexing let you trace topics and quotes chronologically across years of recordings instead of guessing which video a conversation happened in.
- **Digital Ephemerality:** A rolling visibility policy for new working-session videos (like a 3-day rolling window unless explicitly promoted). Instead of worrying forever about every casual experiment sitting public, or having to remember manual cleanup steps later, the policy handles expiration automatically.
- **Panoramic View & OpenTelemetry:** Panoramic View is the system-cartography technique across these boundaries, backed by OpenTelemetry traces and structured checkpoints. When a step slows down, fails a gate, or needs a clip extracted, you can inspect the exact run and timing instead of guessing what a background worker did.
- **`just3ws.github.io` (Public Archive & Knowledge Graph):** The static Jekyll site that receives the finished transcripts, `video_assets.yml` entries, and knowledge graph links so visitors can browse, search, and jump straight to moments in the interviews.

## What Comes Next

Seeing the pipeline run end-to-end and getting real responses back from people watching those recovered conversations is the payoff. The system isn't finished (none of these ever are), and the next stretch is keeping the feedback loops tight: surfacing more of the UGtastic rewatch episodes in *The Sound Above*, cleaning up legacy embed permissions across the older YouTube uploads, and continuing to document the desk work out in the open on *Studio Workbench*.
