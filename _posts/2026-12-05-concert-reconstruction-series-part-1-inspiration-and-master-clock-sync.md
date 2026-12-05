---
layout: post
title: "Concert Reconstruction Series, Part 1: From Keeping My Phone Pocketed to a Time-Locked Multi-Cam Room"
date: 2026-12-05 08:00:00 -0600
permalink: /2026/12/05/concert-reconstruction-series-part-1-inspiration-and-master-clock-sync.html
canonical_url: https://www.just3ws.com/2026/12/05/concert-reconstruction-series-part-1-inspiration-and-master-clock-sync.html
ai_assisted: true
human_led: true
source_kind: ai-augmented-human-led
robots: index,follow
sitemap: true
categories: [craftsmanship, media, engineering]
tags: [concert-reconstruction, video-engineering, audio-sync, live-music, salt-shed, angine-de-poitrine, zouz]
description: "Part 1 of a 3-part series: the full story from pre-conception at The Salt Shed (keeping my phone pocketed, curating a Night 2 playlist, recording a Ramblin' & Amblin' episode) to synchronizing 19 fan-shot clips onto a single 48 kHz master audio clock."
---

*Part 1 of 7 in the Concert Reconstruction Series · [Part 2: Audio DSP & Visuals](/2026/12/05/concert-reconstruction-series-part-2-live-audio-dsp-and-reactive-visuals.html) · [Part 3: Attribution & Skills](/2026/12/05/concert-reconstruction-series-part-3-attribution-publishing-and-reusable-skills.html) · [Part 4: Shoestring Toolchain](/2026/12/05/concert-reconstruction-series-part-4-shoestring-toolchain-and-surveillance-reality.html) · [Part 5: The Real Receipt](/2026/12/05/concert-reconstruction-series-part-5-total-cost-and-token-audit.html) · [Part 6: Generation vs. Creation](/2026/12/05/concert-reconstruction-series-part-6-dont-mistake-generation-for-creation.html) · [Part 7: The Arrow and the Moon](/2026/12/05/concert-reconstruction-series-part-7-the-arrow-and-the-moon.html) · Watch `v2` (Unlisted): [youtu.be/JVIZdnBr6IY](https://youtu.be/JVIZdnBr6IY)*

<div class="video-embed">
  <iframe src="https://www.youtube.com/embed/JVIZdnBr6IY" title="Angine de Poitrine with zouz at The Salt Shed (2026-11-30) [v2 Synchronized Multi-Perspective Reconstruction]" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" allowfullscreen loading="lazy"></iframe>
</div>

## Standing Dead Center, Phone in My Pocket

On November 30, 2026, I stood dead center on the floor at The Salt Shed in Chicago for Night 2 of **Angine de Poitrine** with **zouz** opening. I stayed planted in that exact spot from before the house lights went down all the way through the encore and the walk out into the hall. The lights were centered, the PA sound was centered, and I stayed centered right in the middle of the room taking it all in.

I kept my phone in my pocket for both sets. I snapped two quick pre-show stills (`19:23` and `19:34 CST`) and shot one 12-second clip of the crowd heading out after Angine de Poitrine left the stage (`22:14 CST`). During the music itself, I didn't want to watch the show through a screen, especially when dozens of phones were already held up between the crowd and the stage.

If you go to packed shows these days, you know the deal. All those raised phones block sightlines and take a bite out of the room for everybody behind them. Standing there, though, I started seeing all those glowing screens as a kaleidoscope of the show. All these people were filming from every angle in the building, probably getting better shots than I'd get from my pocket. Might as well make lemonade when handed lemons and build a kaleidoscope of a video out of it.

## How This Actually Started (Dec 1 and Dec 2)

This didn't start as a big engineering plan. It grew piece by piece over four days, purely for fun.

The evening after the show (December 1, around 6:15 PM), I spun up a public YouTube playlist (`Angine de Poitrine with zouz - 2026-11-30`, [PLaoHNywA8owE](https://www.youtube.com/playlist?list=PLaoHNywA8owE)) and went hunting specifically for **November 30th Night 2** recordings. I wasn't interested in Night 1 (November 29th) or other tour stops, just the room I was actually in. Because folks usually take a day or two to upload concert clips, I also set a reminder to sweep YouTube again a couple of days later.

The next morning (December 2), I recorded a [Ramblin' & Amblin' episode](https://youtu.be/C33erPK8u-c) talking about seeing the show, why I kept my phone put away, and how I was gathering everyone else's angles into one playlist. I bundled my pre-show stills, the departing crowd clip, and a screenshot I pulled from a fan's top-down panoramic sweep of the audience where I actually spotted myself standing dead center (`Where's Mike? Crowd Frame`).

Then that night, kicking around ideas for what else my local media tools could handle, the real spark hit: once all those Night 2 clips finish landing on YouTube, what if I lined every single one of them up to the exact set timeline and stacked them into one continuous show?

Just like being in the crowd, every isolated two-minute phone clip becomes part of something bigger when you experience it together.

## Checking the Footage Before Touching an Encoder

A multi-cam cut falls apart fast if the source clips are sloppy. Concert playlists mix up nights, mislabel songs, or pull in duplicate re-uploads from the same phone.

After a fresh sweep on December 3 brought the Night 2 playlist up to 27 videos, I checked every single clip against the actual show before writing any render code. I verified the Night 2 setlist (*Angor*, *Yor Zarad*, *Tamebsz*, *Mata Zyklek*, *Ababa Hotel*, *Sarniezz*, *Fabienk*, *Sherpa*), stage visuals, and upload dates. That check caught a visual duplicate re-upload (`xFf58_Ac7TQ`) during *Sherpa*, so I pulled it out before any quad grid could show the same angle twice.

That left 19 verified performance clips across 11 fan camera operators, plus **The Meeker**'s two **zouz** opener clips (*Messie* and *Seuls*) and my own pre-show and post-show bookends.

## Locking Everything to One Unbroken Audio Clock

Phone clocks drift, clips start halfway through a chorus, and trying to eyeball 19 clips across a 74-minute set is a great way to end up with sloppy, out-of-sync drum hits.

What made this whole project possible was **Choose Joy with CJ**'s unbroken full-set recording (`9z3roD9s6rc`). Pulling its `48 kHz` Opus audio gave me one continuous `4438.33`-second master clock for the entire Angine de Poitrine set. Every fan video became a camera angle locked to that single audio backbone.

No guesswork, no eyeballing. `sync_timeline_v1.py` aligned each clip in two passes:

1. **Coarse pass (`100 Hz` onset envelopes)**: Cross-correlate the beat onsets against the master audio to land in the right song and measure within a fraction of a second.
2. **Fine pass (GCC-PHAT cross-correlation)**: Tighten that coarse offset down to millisecond accuracy and save every verified start and end time in `supercut_sync.yml`.
3. **EXIF timestamps for bookends**: Pulled `DateTimeOriginal` and QuickTime timestamps (`exiftool`) off my pre-show stills (`19:23` and `19:34 CST`) and walk-out clip (`22:14 CST`) to frame the night from lights-down to lights-up.

## Cutting the `v1` Multi-Cam Baseline

Once all 19 clips sit on the same clock, cutting the layout is straightforward. You mark where every camera starts and stops, merge any sliver shorter than `2.0` seconds so the screen doesn't flicker on a quick overlap, and cap the screen at four angles at a time:

- **1 cam**: Full-frame `1920x1080`
- **2 cams**: Side-by-side `hstack` (`960x1080` each, tagged `L` and `R`)
- **3 cams**: Primary left (`1280x1080`) + two stacked right (`640x540` each, tagged `L`, `TR`, `BR`)
- **4 cams**: `2x2` quad grid (`960x540` each, tagged `TL`, `TR`, `BL`, `BR`)

That `v1` baseline came out to `1:16:20` across 41 segments, complete with corner tags, song headers, and a stream-copied `.m4a` audio track I could listen to on the go.

The sync worked. Every drum hit landed in lockstep. Then I actually sat down, watched it, and listened closely, and two things jumped right out: clipped phone-mic peaks and scratches in the audio, and mismatched camera colors with nothing tying the four tiles together visually. That became `v2`, which I walk through in [Part 2](/2026/12/05/concert-reconstruction-series-part-2-live-audio-dsp-and-reactive-visuals.html).
