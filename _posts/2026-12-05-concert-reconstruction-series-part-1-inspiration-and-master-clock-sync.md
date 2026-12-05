---
layout: post
title: "Concert Reconstruction Series, Part 1: From Keeping My Phone Pocketed to a Time-Locked Multi-Cam Room"
date: 2026-12-05 08:00:00 -0600
permalink: /2026/12/05/concert-reconstruction-series-part-1-inspiration-and-master-clock-sync.html
canonical_url: https://www.just3ws.com/2026/12/05/concert-reconstruction-series-part-1-inspiration-and-master-clock-sync.html
ai_generated: false
human_led: true
source_kind: organic-practitioner-essay
robots: index,follow
sitemap: true
categories: [craftsmanship, media, engineering]
tags: [concert-reconstruction, video-engineering, audio-sync, live-music, salt-shed, angine-de-poitrine, zouz]
description: "Part 1 of a 3-part series: the full story from pre-conception at The Salt Shed (keeping my phone pocketed, curating a Night 2 playlist, recording a Ramblin' & Amblin' episode) to synchronizing 19 fan-shot clips onto a single 48 kHz master audio clock."
---

*Part 1 of 3 in the Concert Reconstruction Series · [Part 2: Live-Room Audio DSP & Reactive Visuals](/2026/12/05/concert-reconstruction-series-part-2-live-audio-dsp-and-reactive-visuals.html) · [Part 3: Attribution, Publishing & Reusable Skills](/2026/12/05/concert-reconstruction-series-part-3-attribution-publishing-and-reusable-skills.html) · Watch the `v2` Unlisted Reconstruction: [youtu.be/JVIZdnBr6IY](https://youtu.be/JVIZdnBr6IY)*

<div class="video-embed">
  <iframe src="https://www.youtube.com/embed/JVIZdnBr6IY" title="Angine de Poitrine with zouz at The Salt Shed (2026-11-30) [v2 Synchronized Multi-Perspective Reconstruction]" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" allowfullscreen loading="lazy"></iframe>
</div>

## 1. Pre-Conception: Standing Dead Center and Keeping My Phone Pocketed

On November 30, 2026, I stood dead center on the floor at The Salt Shed in Chicago for Night 2 of **Angine de Poitrine** with opener **zouz**. I stayed planted in that exact spot from before the house lights went down through the final encore and the walk out into the hall. The stage lights were centered, the PA stereo image was centered, and I stayed centered in the middle of the room taking it all in.

I deliberately kept my camera in my pocket for the entire performance. I snapped two pre-show stills (`19:23` and `19:34 CST`) and recorded one 12-second clip of the crowd departing after Angine de Poitrine left the stage (`22:14 CST`). During the music itself, I did not want to watch the show through a screen, especially when dozens of phones were already held up between the crowd and the stage.

Anyone who goes to packed shows today knows that trade-off: all those raised phones block sightlines and diminish the view for the people behind them. Still, standing there, I remember thinking: all of these people are recording the show from every angle in the room, probably better than I could from my pocket. Might as well make lemonade when handed lemons.

## 2. How the Idea Actually Started (Dec 1 to Dec 2)

This project did not start as a grand video-engineering spec. It grew step by step over four days, starting purely for fun:

1. **Night-2 Playlist Curation (December 1, 18:15 CST)**: The evening after the show, I created a public YouTube playlist (`Angine de Poitrine with zouz - 2026-11-30`, [PLaoHNywA8owE](https://www.youtube.com/playlist?list=PLaoHNywA8owE)) and ran a deep search strictly for **November 30th Night 2** recordings, filtering out November 29th Night 1 and other tour stops. Because concertgoers often take a couple of days to upload, I also scheduled a follow-up sweep to catch late arrivals.
2. **The Morning Walk & Asset Bundle (December 2, 07:17 CST)**: The next morning, I recorded a [Ramblin' & Amblin' companion episode](https://youtu.be/C33erPK8u-c) talking about the show, why I kept my phone pocketed during the set, and how I was gathering everyone else's perspectives into one playlist. I bundled my pre-show stills, the departing crowd clip, and a screenshot I extracted from a fan's top-down panoramic sweep of the audience where I spotted myself standing dead center (`Where's Mike? Crowd Frame`) into an episode asset bundle.
3. **The Spark (December 2, 19:13 CST)**: That evening, while brainstorming what else my local media tooling could do, the real idea clicked: once all the Night 2 fan recordings finished landing on YouTube, what if I aligned every clip to the exact set timeline and overlaid them into one continuous, time-locked multi-perspective show?

Just like being in the audience, every isolated two-minute phone clip becomes part of something much bigger when you experience them locked to the exact same moment in time.

## 3. Ground Truth: Night Verification and Deduplication

A multi-cam concert composite only works if every clip genuinely belongs to the same performance. Concert playlists routinely mix Night 1 and Night 2 uploads, mislabel songs, or include duplicate re-uploads from the same phone.

After a fresh December 3 sweep brought the verified Night 2 playlist to 27 items, the first engineering pass audited every candidate before touching an encoder:

1. **Date, Venue, and Setlist Verification**: Confirmed Night 2 (`2026-11-30`) against stage lighting, costumes, upload timestamps, and setlist order (*Angor*, *Yor Zarad*, *Tamebsz*, *Mata Zyklek*, *Ababa Hotel*, *Sarniezz*, *Fabienk*, *Sherpa*).
2. **Duplicate Detection**: Caught and removed a visual duplicate re-upload (`xFf58_Ac7TQ`) during *Sherpa* so no multi-cam grid ever mirrored the same angle twice.
3. **Verified Source Pool**: 19 synced performance clips across 11 fan camera operators, plus **The Meeker**'s two **zouz** opener clips (*Messie* and *Seuls*) and my own EXIF-anchored pre-show and post-show media.

## 4. Locking the Room to One Unbroken Master Audio Clock

Phone clocks drift, clips start mid-song, and lining up 19 recordings by eye across a 74-minute set is a recipe for drift and out-of-sync drum hits.

The backbone for the entire reconstruction was **Choose Joy with CJ**'s unbroken full-set recording (`9z3roD9s6rc`). Pulling its `48 kHz` Opus audio stream gave me a continuous `4438.33`-second master clock for the entire Angine de Poitrine set. Every fan video clip was treated as a visual camera angle locked to that single continuous audio spine.

To align every clip deterministically without manual guesswork, `sync_timeline_v1.py` ran a two-stage audio correlation pipeline:

1. **Coarse Alignment (`100 Hz` Onset Envelopes)**: Compute onset-strength envelopes for both the master audio and the candidate clip, then cross-correlate to land inside the right song and measure within a fraction of a second.
2. **Fine Alignment (GCC-PHAT Cross-Correlation)**: Run Generalized Cross-Correlation with Phase Transform (GCC-PHAT) around the coarse offset to lock each clip to millisecond accuracy, persisting every verified start and end placement into `supercut_sync.yml`.
3. **EXIF Wall-Clock Bookends**: Extracted `DateTimeOriginal` and QuickTime creation timestamps (`exiftool`) from my pre-show stills (`19:23` and `19:34 CST`) and departing crowd clip (`22:14 CST`) to frame the show cleanly from lights-down to walk-out.

## 5. Dynamic Multi-Cam Partitioning (`v1` Baseline)

Once all 19 set clips lived on the same `0..4438.33s` clock, assembling the edit became a clean interval-partitioning problem:

- Collect every clip start and end boundary on the master timeline.
- Merge slivers shorter than `2.0` seconds into adjacent intervals so layouts never flicker on a brief overlap.
- Cap simultaneous perspectives at 4 tiles, mapping each count to a clean 1080p layout:
  - **1 cam**: Full-frame `1920x1080`
  - **2 cams**: Side-by-side `hstack` (`960x1080` each, tagged `L` and `R`)
  - **3 cams**: Primary left (`1280x1080`) + two stacked right (`640x540` each, tagged `L`, `TR`, `BR`)
  - **4 cams**: `2x2` quad grid (`960x540` each, tagged `TL`, `TR`, `BL`, `BR`)

That `v1` baseline rendered a clean `1:16:20` unified show (`41` timeline segments) with per-tile corner tags, song headers, and a companion stream-copied `.m4a` audio track for commute listening. It proved the synchronization math worked.

Then I watched and listened back closely, and realized we could restore the clipped live-room phone audio and layer band-matched visual pulses that tie every quadrant together. That became `v2`, covered in [Part 2](/2026/12/05/concert-reconstruction-series-part-2-live-audio-dsp-and-reactive-visuals.html).
