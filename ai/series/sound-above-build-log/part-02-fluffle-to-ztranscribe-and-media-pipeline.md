---
layout: minimal
title: "Part 2: From Five Raspberry Pis (Fluffle) to ztranscribe and Media Pipeline"
description: "How the 2023 Fluffle Raspberry Pi cluster led directly to ztranscribe on Apple Silicon and the Maildir-backed media-pipeline."
permalink: /ai/series/sound-above-build-log/part-02-fluffle-to-ztranscribe-and-media-pipeline/
date: 2026-12-10
ai_generated: true
source_kind: ai-generated-research-synthesis
robots: noindex,follow
sitemap: false
---

<article class="page">
  {% include breadcrumbs.html %}

  <header class="home-header" style="margin-bottom: 1.5rem;">
    <div style="display: inline-block; font-size: 0.8rem; font-weight: 800; text-transform: uppercase; color: #e6c384; letter-spacing: 0.05em; background: rgba(230, 195, 132, 0.12); padding: 0.25rem 0.6rem; border-radius: 4px; margin-bottom: 0.5rem;">
      The Sound Above Build Log · Part 2 of 5 · Tier 3 AI Synthesis
    </div>
    <h1 style="margin-top: 0.25rem;">From Five Raspberry Pis (Fluffle) to ztranscribe and Media Pipeline</h1>
  </header>

  <div style="background: var(--color-bg-card, #2a2a37); border-left: 5px solid #e6c384; padding: 1.15rem; border-radius: 0 8px 8px 0; margin-bottom: 2rem;">
    <strong>Provenance Notice:</strong> AI-assisted synthesis grounded in <code>_posts/2026-10-16-the-fluffle-precursor-distributed-whisper-and-the-dead-rabbit-cluster.md</code>, <code>docs/podcast-transcription-and-media-pipeline-guide.md</code>, and <code>docs/panoramic-view-3d-4d-spatial-cartography-rfc.md</code>. Quarantined under <code>/ai/</code>.
  </div>

  <h2>1. Fluffle: Proving Local Transcription Works (2023)</h2>
  <p>In April 2023, Mike spun up <strong>Fluffle</strong> (<code>just3ws/fluffle</code>): five Raspberry Pi 4s running DietPi and <code>whisper.cpp</code> across 79 commits to transcribe 1,017 episodes of <em>Dead Rabbit Radio</em>. Fluffle solved two problems that never went away:</p>
  <ul>
    <li><strong>Explicit state transitions on disk:</strong> Fluffle tracked each episode with dotfile markers (<code>.downloading</code>, <code>.downloaded</code>, <code>.converted</code>, <code>.distributed</code>, <code>.failed</code>) so a crashed node never corrupted or double-processed a file.</li>
    <li><strong>Normalized audio input:</strong> Every recording was transcoded to 16kHz mono PCM WAV before hitting Whisper.</li>
  </ul>

  <h2>2. ztranscribe: Apple Silicon Metal Replaces the Pi Rack</h2>
  <p>When Apple Silicon unified memory and Metal GPU acceleration made a single Mac faster than five Raspberry Pis, the Fluffle workflow moved into <strong><code>ztranscribe</code></strong> (part of the <code>zdots</code> platform at <code>~/.config/zsh/bin/ztranscribe</code>). Instead of distributing chunks over SSH, <code>ztranscribe</code> runs a fast local pipeline:</p>
  <ol>
    <li><strong>Ingress and format routing:</strong> Accepts local video/audio or podcast feeds (handling Simplecast/Megaphone/Libsyn/Podtrac delivery quirks).</li>
    <li><strong>16kHz WAV + Metal GPU Whisper STT:</strong> Runs <code>ffmpeg</code> normalization and <code>whisper-cli</code> on Metal.</li>
    <li><strong>Lexical cleansing, diarization, and persistence:</strong> Cleans transcript boundaries, aligns speakers, and feeds structured YAML/JSON into the site catalog and search index.</li>
  </ol>

  <h2>3. media-pipeline and YouTube Automation</h2>
  <p>Transcribing old UGtastic videos was only half the job. Recording new walks (<em>Ramblin' &amp; Amblin'</em>), deep dives (<em>Errata</em>), and rewatches (<em>The Sound Above</em>) meant moving multi-gigabyte video files from mobile phones and OBS into YouTube without filling up local NVMe storage.</p>
  <p>That became <strong><code>media-pipeline</code></strong>, driven through <code>bin/pipeline media ...</code> and backed by the exact same state-machine DNA as Fluffle:</p>
  <ul>
    <li><strong>Maildir-style lifecycle queues:</strong> Instead of dotfile flags, files move atomically through <code>staged/</code>, <code>pending/</code>, <code>processing/</code>, <code>processed/</code>, <code>failed/</code>, <code>corrupt/</code>, and <code>blocked/</code> under <code>~/ai/media-pipeline/just3ws-mike/&lt;series_slug&gt;/</code> (with Google Drive staging in <code>My Drive/ai/media-pipeline/just3ws-mike/&lt;target&gt;/staged/</code>).</li>
    <li><strong>Concurrency locks and FIFO ordering:</strong> Prevents two workers from encoding or uploading the same recording at once.</li>
    <li><strong>Zero-disk-waste catalog sync:</strong> After YouTube publication, descriptions, titles, dates, and playlist links sync back into <code>_data/video_assets.yml</code> and the interview catalog, while intermediate heavy media can be pruned.</li>
  </ul>

  <p><a href="/ai/series/sound-above-build-log/part-01-lineage-from-2007-to-2026/">&larr; Part 1</a> · <a href="/ai/series/sound-above-build-log/">Series Index</a> · <a href="/ai/series/sound-above-build-log/part-03-chicago-code-camp-and-wayback-mining/">Next: Part 3 (Chicago Code Camp &amp; Wayback Mining) &rarr;</a></p>
</article>
