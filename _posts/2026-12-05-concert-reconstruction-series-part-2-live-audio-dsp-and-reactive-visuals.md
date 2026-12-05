---
layout: post
title: "Concert Reconstruction Series, Part 2: Restoring Live-Room Audio and Layering Band-Matched Visualizations in FFmpeg"
date: 2026-12-05 08:05:00 -0600
permalink: /2026/12/05/concert-reconstruction-series-part-2-live-audio-dsp-and-reactive-visuals.html
canonical_url: https://www.just3ws.com/2026/12/05/concert-reconstruction-series-part-2-live-audio-dsp-and-reactive-visuals.html
ai_generated: false
human_led: true
source_kind: organic-practitioner-essay
robots: index,follow
sitemap: true
categories: [craftsmanship, media, engineering]
tags: [concert-reconstruction, ffmpeg, audio-dsp, visualizations, python, salt-shed, angine-de-poitrine, zouz]
description: "Part 2 of a 3-part series: using 15-second A/B review gates to restore clipped live-room phone audio in FFmpeg, layer band-matched reactive visualizations, and fix four real video-pipeline bugs."
---

*Part 2 of 3 in the Concert Reconstruction Series · [Part 1: Inspiration & Master Clock Sync](/2026/12/05/concert-reconstruction-series-part-1-inspiration-and-master-clock-sync.html) · [Part 3: Attribution, Publishing & Reusable Skills](/2026/12/05/concert-reconstruction-series-part-3-attribution-publishing-and-reusable-skills.html) · Watch the `v2` Unlisted Reconstruction: [youtu.be/JVIZdnBr6IY](https://youtu.be/JVIZdnBr6IY)*

<div class="video-embed">
  <iframe src="https://www.youtube.com/embed/JVIZdnBr6IY?start=3127" title="Angine de Poitrine - Sarniezz 4-Cam Climax with Center Lissajous and Radial FFT Ring (v2)" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" allowfullscreen loading="lazy"></iframe>
</div>

Once [Part 1](/2026/12/05/concert-reconstruction-series-part-1-inspiration-and-master-clock-sync.html) locked 19 fan-shot clips onto a single `48 kHz` clock (`v1`), the next goal was to elevate the reconstruction from a raw sync proof into something genuinely enjoyable to watch and listen to end to end.

Rather than guessing for two hours on a full 76-minute encode, I enforced a strict **15-second A/B review gate** before touching the full show: render a 15-second comparison clip covering the band transition and a 4-cam climax (`-v2-ab-preview.mp4`), watch and listen closely, iterate with strictly incremented preview versions (`-r2`), and only launch the full `-v2.mp4` render once both eyes and ears sign off.

## 1. Diagnosing and Restoring Live-Room Audio Peaks and Scratches

When I listened to the first 15-second preview (`r1`), the sync felt tight, but phone-mic overload stood out right away: sharp peaks, impulsive scratches, and harsh upper-mid fizz from loud sub-bass and cymbal hits inside The Salt Shed.

Running `ffmpeg`'s `astats` filter confirmed what my ears heard: the `zouz` opener section was peaking at **`+0.21 dB`** (inter-sample digital clipping), while *Sarniezz* hit **`-0.79 dB`** with capsule crackle.

To clean that up without crushing the live dynamics of the room, I built a six-stage `ffmpeg` DSP restoration chain and tested it immediately in preview revision `r2` (`-c:v copy` video, DSP-restored audio):

```text
highpass=f=38:p=2,
adeclip=w=55:o=75:a=8:t=8:n=1000:m=a,
adeclick=w=55:o=75:a=2:t=1.8:b=2:m=a,
equalizer=f=4800:t=q:w=1.8:g=-2.5,
equalizer=f=8500:t=q:w=1.5:g=-3.0,
lowpass=f=15500:p=2,
acompressor=threshold=-14dB:ratio=2.2:attack=12:release=140:knee=6:makeup=1,
alimiter=limit=0.84:attack=3:release=60:level=disabled,
aresample=48000
```

Each stage solves one specific live-room problem:

- **`highpass=f=38:p=2`**: Strips sub-sonic handling thumps that trigger phone-mic overload.
- **`adeclip`**: Reconstructs flat-topped clipped waveform peaks using autoregressive interpolation.
- **`adeclick`**: Detects and repairs short impulsive scratches, static pops, and capsule crackle.
- **Gentle EQ (`4.8 kHz -2.5 dB`, `8.5 kHz -3.0 dB`) + `lowpass=f=15500`**: Tames harsh phone-mic fizz while keeping microtonal guitar harmonics and natural cymbal shimmer intact.
- **Soft-knee `acompressor` (`2.2:1`) + lookahead `alimiter`**: Pulls peaks from `+0.21 dB` / `-0.79 dB` down to a clean **`-4.0 dB`** ceiling with zero clipping and consistent loudness across both bands.

## 2. Band-Matched Audio-Reactive Visualizations

Generic rainbow bars over live concert footage look out of place. Instead, every visual layer in `v2` was matched to the band on stage:

- **zouz (Noise-Rock Opener)**: A `20-100 Hz` sub-bass `showwaves` oscilloscope with `lagfun=decay=0.82` exponential trails glowing along the bottom edge, paired with 2-frame `rgbashift` accents triggered only on the top 24 strongest snare and crash hits per song.
- **Band-to-Band Interstitial**: A 2.5-second audio-reactive monochrome **polka-dot iris wipe** generated in Python with Pillow and driven by the crowd-swell RMS envelope, bridging `zouz - Seuls` into `Angine de Poitrine - Angor` while echoing Khn and Klek's polka-dot costumes.
- **Angine de Poitrine (Headliner)**: A monochrome Lissajous stereo phase scope (`avectorscope=m=lissajous`) centered inside a custom `320x320` 64-bin logarithmic radial FFT spectrum ring (instant attack, 7-frame exponential decay). On 4-cam quad grids like *Sarniezz*, the ring sits on the exact `2x2` crosshair (`960, 540`) as a shared visual pulse tying all four angles together without covering either performer, with subtle per-camera `eq` and `colorbalance` normalization across mismatched phone sensors.

## 3. Four Real Engineering Bugs Caught Along the Way

Building this on a real laptop with real disk and network constraints surfaced four sharp engineering lessons worth keeping in the playbook:

1. **The YUV Magenta `screen`-Blend Trap**: In `ffmpeg`, `blend=all_mode=screen` defaults to YUV color space where pure black (`U=0, V=0`) blends as a bright magenta rectangle. Converting both inputs to `format=gbrp` before `blend=all_mode=screen` makes black 100% transparent.
2. **Consuming a Grid Stream Twice Without `split=2`**: Cropping a `320x320` patch from a `2x2` grid and overlaying the blended patch back onto the same grid requires an explicit `format=gbrp,split=2[grid1][grid2]`. Skipping `split=2` caused the underlying quad grid to disappear behind the center ring on the first test render.
3. **`rgbashift` Expression Parser Depth**: Chaining 120 `between(t, ...)` terms into `rgbashift`'s `enable` expression tripped `AVFilterGraph` memory/depth limits (`Cannot allocate memory`). Capping to the top 24 strongest snare peaks (`>= 1.2s` apart) both fixed the parser and made the visual accents punchier.
4. **Single-Generation Encoding Saves Disk, Time, and Quality**: In `v1`, rendering 41 intermediate `10M` segments and then running a second full-video H.264 pass to burn `.ass` subtitles took twice as long and needed `11+ GiB` of peak scratch space. In `v2`, burning each segment's `.ass` overlays directly inside a single `6M` `h264_videotoolbox` pass, deleting downloaded source clips via reference counting as soon as their last segment finished, and joining all 42 segments with a 3-second lossless `-c copy` concat cut peak scratch space under `7 GiB`, shrunk the final 76-minute master from `5.50 GiB` to **`3.35 GiB`**, and eliminated a full generation of H.264 re-compression.

With `v2` looking crisp and sounding clean, the final step was publishing it thoughtfully, crediting every uploader with exact timestamps, and codifying the entire pipeline so I can reuse it on older archival shows. That is [Part 3](/2026/12/05/concert-reconstruction-series-part-3-attribution-publishing-and-reusable-skills.html).
