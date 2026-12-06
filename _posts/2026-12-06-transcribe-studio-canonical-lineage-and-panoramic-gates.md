---
layout: post
title: "Transcribe Studio, Canonical Video Redirects, and Measurable Panoramic Gates"
date: 2026-12-06 09:20:00 -0600
permalink: /2026/12/06/transcribe-studio-canonical-lineage-and-panoramic-gates.html
canonical_url: https://www.just3ws.com/2026/12/06/transcribe-studio-canonical-lineage-and-panoramic-gates.html
ai_assisted: true
human_led: true
source_kind: ai-augmented-human-led
robots: index,follow
sitemap: true
categories: [engineering, media-pipeline, ztranscribe]
tags: [media-pipeline, ztranscribe, panoramic-view, whisper, google-drive, ffmpeg, youtube]
description: "Why I added a drop-in Transcribe Studio with pre-flight LLM tagger and Google Drive audio/video archival, a canonical Legacy/Archived/Rough Cut redirect workflow for YouTube, and a wind-safe audio preset for Ramblin' & Amblin'."
---

**tl;dr**: I wired `ztranscribe` into a new Transcribe tab in `media-pipeline` with pre-flight description fetching, LLM tag suggestions, optional Google Drive `.m4a` or `.mp4` archival, and measurable Panoramic View gates (`ztranscribe.v1`). Alongside that, I added a canonical `Legacy` / `Archived` / `Rough Cut` redirect workflow for YouTube and fixed a wind-pumping audio filter on *Ramblin' & Amblin'*.

Let's paint the scene. Three different headaches hit in the same week, and all three pointed at the same missing seams in my local media system.

First, I had a walk around Crystal Lake that published with bad wind noise and a bad AI-generated title. Second, I'm unlocking deployments for [Phalanx Duel](https://play.phalanxduel.com) again, which means tutorials go stale when the game changes and older cuts need to point cleanly to the official version instead of turning into dead links. Third, I wanted to drop an Alan Watts talk (*"Seeing Through the Net"*) into `ztranscribe`, fix mistranscribed words in the transcript, and keep just the audio on Google Drive so I can listen on my commute without filling up my Mac's SSD.

## Who, What, and Why Across the Subsystems

Before touching code, it helps to be clear about who owns what in this setup:

- **`zdots` (`~/.config/zsh`)** is the local platform root and service supervisor. It registers `ztranscribe` and `media-pipeline` in the system topology, runs the local LLM endpoints (`llama-server` on port `11500` and `apfel` on `11434`), and keeps Whisper models on Apple Silicon.
- **`ztranscribe`** is the standalone Apple Silicon transcription and speaker diarization engine. It wraps `whisper-cli`, `ffmpeg`, `yt-dlp`, and `pyannote` so transcription stays fast, local, and private.
- **`media-pipeline`** is the Rails 8 cockpit (`media-pipeline.localhost`), PostgreSQL catalog, Solid Queue worker lane, Google Drive archiver, and YouTube publisher.
- **Panoramic View** is the observability technique across those services. Every step emits structured checkpoints (`PanoramicRun` and `PanoramicObservation`) so you can see where time went and where a gate failed.

Separating those roles matters. `ztranscribe` shouldn't know anything about YouTube playlists or Rails views, and `media-pipeline` shouldn't reimplement Whisper inference. They meet at a clean CLI and Panoramic contract (`ztranscribe.v1`).

## Drop-In Transcribe Studio Without Filling Local Storage

Previously, if I wanted to transcribe a talk or an ad-hoc video that wasn't meant for my YouTube channel, I had to drop to a terminal and run `ztranscribe` by hand. Worse, `--keep-media` saved an uncompressed 16 kHz `.wav` file on my local disk, which isn't what you want to stream on a phone during a commute.

The new **Transcribe** tab in `media-pipeline` fixes that loop from the browser:

1. **Drop a file or paste a YouTube URL**, then click **Fetch Description & Suggest Tags** *before* transcription starts. `TranscriptionPreflightService` pulls the title and description via `yt-dlp` or `ffprobe`, strips out sponsor URLs and boilerplate, prepopulates the Whisper **Training Guidance** (`--prompt`), and asks the local LLM for topic tags you can edit right there.
2. **Pick your Google Drive archive mode per job**:
   - `Transcripts only`: nothing kept in Drive, local scratch deleted after Whisper finishes.
   - `Audio only (.m4a for commute)`: `GoogleDriveArchiveService` extracts a 128 kbps AAC `.m4a` file and uploads it directly to `transcriptions-archive/audio/` on Google Drive via resumable API, then deletes the local scratch copy.
   - `Video + Audio`: archives both `.mp4` and `.m4a` to `transcriptions-archive/video/` for offline study and screenshots on a phone.
3. **Fix mistranscribed words inline**: once Whisper finishes, the transcript opens in an editable text box right below the Drive links so you can clean up domain terms and save corrections back to PostgreSQL.

## Measuring `ztranscribe.v1` Panoramic View Gates

Defining a BPMN workflow in YAML (`config/panoramic_flows/ztranscribe.v1.yml`) doesn't help much if nothing emits the events. `TranscribeMediaJob` now creates a `PanoramicRun` under `ztranscribe.v1` and records nested `PanoramicObservation` checkpoints at every ingress, gateway, error offramp, and egress point:

- **Ingress**: `transcription.canonical_ingress` (URL) or `transcription.fast_ingress` (uploaded file), routed through `input_routing_gate` (`path_a_upload` vs `path_b_url`), plus `canonical_transcription.primed` when training guidance is supplied.
- **Inference**: `canonical_transcription.raw` (timed in milliseconds) into `transcription_confidence_gate`, which verifies non-empty output.
- **Lexical & Egress**: `canonical_transcription.cleaned`, `canonical_transcription.distilled` (when an AI summary is generated), `diarization_gate`, and terminal `canonical_transcription.complete`.
- **Error points**: `transcription.input_error` for missing or unreadable media, and `transcription.stt_error` if `ztranscribe` fails.

Each observation records `time_since_previous_ms` and carries the nested `gate_history` in `workflow_context`, so both the Transcribe tab and `/panoramic` show real gate timings instead of guesswork.

![Nested media-publication.v3 and ztranscribe.v1 Panoramic View diagram compiled from live PostgreSQL observations](/assets/diagrams/media-publication-v3-nested.svg)

*Compiled directly from `config/panoramic_flows/media-publication.v3.yml` and `18,120` recorded `PanoramicObservation` rows in PostgreSQL (`403` `media-publication.v3` runs), with `ztranscribe.v1` expanded inline inside `local_transcription` and `canonical_transcription`.*

![Standalone ztranscribe.v1 Panoramic View subsystem diagram](/assets/diagrams/ztranscribe-v1-live.svg)

*The isolated `ztranscribe.v1` subsystem flow (`bin/mp verify-proof` verifies 6/6 Z3 formal obligations and decision-totality across all gateways), extractable directly from `/panoramic/ztranscribe/diagram.svg` or `/panoramic/:run_id/diagram.svg`.*

## Canonical Video Redirects: Legacy, Archived, and Rough Cut

When you upgrade a product like Phalanx Duel, re-record Episode 1 of *The Sound Above*, or reprocess a windy walk video, deleting the old YouTube video breaks every link anyone shared. Hiding it as `private` does the same thing. On the other hand, leaving old rough cuts in the main public feed gives new visitors the wrong first impression.

To handle that cleanly, `MediaAsset` now tracks `superseded_by_id`, `superseded_reason`, and `canonical_slot`, backed by `CanonicalSupersedeService` and `bin/mp supersede`. Superseded videos fall into three distinct categories:

- **`[Legacy]`**: replaced because the underlying game, tool, or topic moved forward.
- **`[Archived]`**: replaced by a repaired or reprocessed cut of the same recording (for example, cleaning up wind noise).
- **`[Rough Cut]`**: an early take kept `unlisted` behind a polished canonical episode so the process stays open without becoming the front door.

Running `mp supersede` sets the old video to `unlisted` on YouTube, prepends a `Canonical version: https://www.youtube.com/watch?v=...` pointer block at the top of its description, removes it from the primary public series playlist, and resolves chains transitively so `v1 -> v2 -> v3` always points straight to `v3`. I used it right away to canonize 49 public Phalanx Duel videos, retire 5 legacy tutorials to `unlisted`, and point the windy original of my Crystal Lake walk (`-vVGVIqq8XM`) to the cleaned replacement (`EoWGpbIaDQ0`).

## Fixing the Wind-Pumping Filter on *Ramblin' & Amblin'*

Turns out the wind noise on my Crystal Lake walk wasn't just the microphone. `FieldAudioConditioningService` was already running on *Ramblin' & Amblin'* uploads, and its `broadcast_level` preset included `dynaudnorm=f=150:g=15:p=0.9:m=6`. Whenever I paused speaking outside, `dynaudnorm` boosted the quiet frames by up to 6x, pulling outdoor wind roar right up into the foreground.

I added an `outdoor_speech` preset and made it the default for `ramblin-amblin`: a cascaded 24 dB/oct 120 Hz high-pass (`highpass=f=120,highpass=f=120`), FFT noise-floor reduction (`afftdn=nf=-25:tn=1`), gentle declick, a soft compressor, and `loudnorm=I=-16:TP=-1.5:LRA=11`. Reprocessing that 37-minute Crystal Lake video brought it from `-27.9 LUFS` up to `-17.0 LUFS` with an `8.7 LU` loudness range and none of the between-sentence wind pumping.

It's a simple rule across all of it: keep raw process accessible without making it the front door, keep local disks light by offloading archives to Google Drive, and instrument every gate so you can measure what actually happened.
