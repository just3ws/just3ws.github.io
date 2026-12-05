---
layout: post
title: "Concert Reconstruction Series, Part 3: Crediting Everybody Who Hit Record, Publishing Unlisted, and Codifying the Pipeline"
date: 2026-12-05 08:10:00 -0600
permalink: /2026/12/05/concert-reconstruction-series-part-3-attribution-publishing-and-reusable-skills.html
canonical_url: https://www.just3ws.com/2026/12/05/concert-reconstruction-series-part-3-attribution-publishing-and-reusable-skills.html
ai_assisted: true
human_led: true
source_kind: ai-augmented-human-led
robots: index,follow
sitemap: true
categories: [craftsmanship, media, automation]
tags: [concert-reconstruction, youtube, media-pipeline, agent-skills, attribution, salt-shed, angine-de-poitrine, zouz]
description: "Part 3 of a 3-part series: giving real credit and exact start-stop windows to every uploader, solving YouTube's 5,000-character description limit, publishing unlisted via media-pipeline, codifying reusable skills for older shows, and the v3 spatial roadmap."
---

*Part 3 of 7 in the Concert Reconstruction Series · [Part 1: Pre-Conception & Sync](/2026/12/05/concert-reconstruction-series-part-1-inspiration-and-master-clock-sync.html) · [Part 2: Audio DSP & Visuals](/2026/12/05/concert-reconstruction-series-part-2-live-audio-dsp-and-reactive-visuals.html) · [Part 4: Shoestring Toolchain](/2026/12/05/concert-reconstruction-series-part-4-shoestring-toolchain-and-surveillance-reality.html) · [Part 5: The Real Receipt](/2026/12/05/concert-reconstruction-series-part-5-total-cost-and-token-audit.html) · [Part 6: Generation vs. Creation](/2026/12/05/concert-reconstruction-series-part-6-dont-mistake-generation-for-creation.html) · [Part 7: The Arrow and the Moon](/2026/12/05/concert-reconstruction-series-part-7-the-arrow-and-the-moon.html) · Watch `v2` (Unlisted): [youtu.be/JVIZdnBr6IY](https://youtu.be/JVIZdnBr6IY)*

<div class="video-embed">
  <iframe src="https://www.youtube.com/embed/JVIZdnBr6IY" title="Angine de Poitrine with zouz at The Salt Shed (2026-11-30) [v2 Synchronized Multi-Perspective Reconstruction]" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" allowfullscreen loading="lazy"></iframe>
</div>

This is supposed to be fun. The whole reason to pull scattered fan recordings together is to celebrate the bands, the venue crew, and the people who were in the room with you.

In [Part 1](/2026/12/05/concert-reconstruction-series-part-1-inspiration-and-master-clock-sync.html) and [Part 2](/2026/12/05/concert-reconstruction-series-part-2-live-audio-dsp-and-reactive-visuals.html), I walked through the sync math, the live-room audio cleanup, and the band-matched visual layers. Here's how I handled credits, YouTube publishing, local storage safety, and packaging the whole thing so I can run it again on an older show from years ago.

## Crediting Everybody Who Hit Record

Every person who held a phone up on Night 2 at The Salt Shed captured a piece of the room. Instead of burying their names in tiny text at the end, `v2` puts credit right in front of the viewer the whole way through.

Every multi-cam tile carries its position and uploader name in the corner (`L`, `R`, `TL`, `TR`, `BL`, `BR`), with `BR` nudged over to `(1136, 558)` on 4-cam grids so it clears the center radial ring. The bottom-left bar tracks the active song and angles live, and a subtle semi-transparent watermark in the bottom-right (`just3ws.com · Mike Hall · Synchronized Multi-Perspective Reconstruction`) marks the edit and curation without getting in the way of the stage.

In the description, every single uploader gets their merged appearance window (`Appears: 52:07-56:56`, and so on) and a direct `https://youtu.be/<id>` link back to their original upload.

### Working Around YouTube's 5,000-Character Limit

The full 42-segment archival manifest (`supercut_description_v2.txt`) came in at `9,118` characters. YouTube's Data API rejects anything over `5,000` characters with an HTTP 400.

Rather than dropping any uploaders, I split it into two files: the full `9,118`-character archive manifest stays in Google Drive, and a `4,583`-character YouTube description (`supercut_description_v2_youtube.txt`) keeps the full thank-you note, clickable song chapters (`00:00` through `1:16:02`), and **all 22 source credits** with their exact `Appears: start-stop` windows and links.

Huge thanks again to **Angine de Poitrine** (Khn and Klek), **zouz**, **The Salt Shed** sound and lighting crew, **Choose Joy with CJ** for the unbroken audio backbone, and every fan who filmed and shared their angle: **bk rokkit**, **The Meeker**, **Scott Brinkman**, **Mark Martinelli**, **elen**, **Tim Scott**, **Midwest Lawn Dude**, **Ken Braxton**, **Retro Top 40 Radio**, **roma**, and **Tex Dixigas**.

## Publishing Unlisted Through `media-pipeline`

Once `v2` passed `ffprobe` (`1920x1080`, `48 kHz` stereo AAC, `1:16:23`, `3.35 GiB`) and visual spot-checks across opener, transition, 3-cam, and 4-cam frames, I pushed it through my local `media-pipeline` Rails app (`YoutubeClient#upload_video` and `add_playlist_item`) under `caffeinate -i`:

- **Live Unlisted Video**: [https://youtu.be/JVIZdnBr6IY](https://youtu.be/JVIZdnBr6IY) (`privacyStatus: unlisted`, Category `10` Music)
- **Companion Playlist**: Added straight into [PLaoHNywA8owE](https://www.youtube.com/playlist?list=PLaoHNywA8owE)
- **Companion Restored Audio**: Stream-copied `174.8 MB` `.m4a` (`-v2-audio.m4a`) for commute listening.

Uploading `unlisted` first is just good common sense for live concert edits. It lets you check HD processing and review any automated Content ID notices before deciding how widely to share it.

## Version Discipline and Not Starving Your Laptop

Two simple habits kept a multi-day video project from turning into a mess on a single Mac:

1. **Always increment versions**: `v1` (`5.50 GiB`), `v2` (`3.35 GiB`), both `.m4a` audio tracks, and both 15-second A/B previews (`r1`, `r2`) live side by side in Google Drive alongside a `session-archive/` folder holding every script, diff plan, and log. Nothing gets overwritten.
2. **Respect Google Drive FileProvider**: Never evict local storage on a Google Drive file until `fileproviderctl evaluate` confirms `isUploaded = 1` and `isUploading = 0`, and never write big temporary render files inside Google Drive. Keep scratch work in `/tmp` and wipe it the second the master moves out.

## Codifying It So the Next Archival Show Is Easy

One-off scripts rot fast. Because I have another show from years ago that I want to merge together the same way, I packaged the whole workflow right into this repo:

- **Skill**: `.agents/skills/concert-multicam-supercut/SKILL.md` (with `agents/openai.yaml` and all five `v1`/`v2`/`v3` Python scripts), including explicit fallbacks for older archival footage (mixed `4:3` SD, `720p`, vertical, and variable-frame-rate rips, plus stitched song-by-song master audio when nobody captured a single unbroken set).
- **Specialist Agent**: `docs/agents/concert-reconstruction-archivist.md`, spelling out the five-phase workflow and hard safety gates.

## From Pre-Conception to Live (Nov 30 to Dec 5)

| Date | What Happened | What Came Out |
|---|---|---|
| **Nov 30** | Stood dead center at The Salt Shed for Night 2; kept phone pocketed during both sets | Pre-show stills (`19:23`, `19:34 CST`), departing crowd clip (`22:14 CST`) |
| **Dec 1** | Built public Night 2 playlist (`PLaoHNywA8owE`), strictly excluding Night 1 | Curated playlist + follow-up sweep reminder |
| **Dec 2** | Recorded *Ramblin' & Amblin'* walk (`C33erPK8u-c`), spotted myself in the panoramic crowd sweep, pitched the multi-cam sync idea | Episode bundle + `Where's Mike?` frame + multi-cam concept |
| **Dec 3-4** | Fresh sweep (27 items), pulled duplicate `xFf58_Ac7TQ`, two-stage onset + GCC-PHAT sync | `v1` baseline (`1:16:20`, `5.50 GiB`) + commute `.m4a` |
| **Dec 4** | 15s A/B test (`r1` -> `r2` DSP cleanup), band-matched `gbrp` visuals, single-gen `6M` encode, unlisted upload | `v2` master (`1:16:23`, `3.35 GiB`), `-v2-audio.m4a`, [youtu.be/JVIZdnBr6IY](https://youtu.be/JVIZdnBr6IY) in `PLaoHNywA8owE` |
| **Dec 5** | Packaged reusable skill + specialist agent for older shows; published this 3-part series | `.agents/skills/concert-multicam-supercut/`, `concert-reconstruction-archivist.md`, `just3ws.com` series |

## Letting `v2` Rest (With `v3` Ready Whenever I Want It)

I'm really happy with where `v2` landed, and I'm going to let it rest here and enjoy the show. Whenever I feel like tinkering again, `V3-SPATIAL-SYMMETRY-PLAN.md` is already waiting: anchoring all 11 camera operators around my fixed dead-center floor spot (`house_x = 0.0`, backed up by that top-down panoramic sweep of the crowd) so the `2x2` grid mirrors the actual room around the center axis, tested in an A/B/C preview with and without a tiny monochrome stage minimap.

---

*Watch the `v2` Multi-Cam Reconstruction (Unlisted): [youtu.be/JVIZdnBr6IY](https://youtu.be/JVIZdnBr6IY) · Companion Playlist: [PLaoHNywA8owE](https://www.youtube.com/playlist?list=PLaoHNywA8owE) · Ramblin' & Amblin' Companion Episode: [youtu.be/C33erPK8u-c](https://youtu.be/C33erPK8u-c)*
