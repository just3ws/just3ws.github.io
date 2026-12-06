---
layout: post
title: "Concert Reconstruction Series, Part 6: From Fixing Power-Line Hum to Keeping Our Wits (Don't Mistake Generation for Creation)"
date: 2026-12-05 08:25:00 -0600
permalink: /2026/12/05/concert-reconstruction-series-part-6-dont-mistake-generation-for-creation.html
canonical_url: https://www.just3ws.com/2026/12/05/concert-reconstruction-series-part-6-dont-mistake-generation-for-creation.html
ai_assisted: true
human_led: true
source_kind: ai-augmented-human-led
robots: index,follow
sitemap: true
categories: [craftsmanship, media, engineering, philosophy]
tags: [concert-reconstruction, ffmpeg, audio-dsp, ai-literacy, craftsmanship, dehum, perspective]
description: "Part 6 of a 7-part series: how an earlier FFmpeg power-line dehum project inspired the Salt Shed concert reconstruction, why AI capability can feel like competence without being mastery, and why you should never mistake generation for creation."
---

*Part 6 of 7 in the Concert Reconstruction Series · [Part 1: Pre-Conception & Sync](/2026/12/05/concert-reconstruction-series-part-1-inspiration-and-master-clock-sync.html) · [Part 2: Audio DSP & Visuals](/2026/12/05/concert-reconstruction-series-part-2-live-audio-dsp-and-reactive-visuals.html) · [Part 3: Attribution & Skills](/2026/12/05/concert-reconstruction-series-part-3-attribution-publishing-and-reusable-skills.html) · [Part 4: Shoestring Toolchain](/2026/12/05/concert-reconstruction-series-part-4-shoestring-toolchain-and-surveillance-reality.html) · [Part 5: The Real Receipt](/2026/12/05/concert-reconstruction-series-part-5-total-cost-and-token-audit.html) · [Part 7: The Arrow and the Moon](/2026/12/05/concert-reconstruction-series-part-7-the-arrow-and-the-moon.html) · Watch `v2` (Unlisted): [youtu.be/JVIZdnBr6IY](https://youtu.be/JVIZdnBr6IY)*

<div class="video-embed">
  <iframe src="https://www.youtube.com/embed/JVIZdnBr6IY" title="Angine de Poitrine with zouz at The Salt Shed (2026-11-30) [v2 Synchronized Multi-Perspective Reconstruction]" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" allowfullscreen loading="lazy"></iframe>
</div>

Before the Salt Shed concert ever happened, another small terminal project planted the seed for all of this.

## How Fixing Power-Line Hum Sparked the Whole Idea

A while back, I had outdoor recordings ruined by electromagnetic interference from 345kV high-voltage transmission lines: 60 Hz hum, electrical corona arcing crackle, and audio/video sync drift. Instead of throwing the footage away or paying for some black-box cleanup service, I built a local skill (`video-audio-dehum-sync`) around `ffmpeg`, `ffprobe`, and `bc`. I documented that work in [Under the High-Tension Wires](/ai/2026/10/12/under-the-high-tension-wires-building-deterministic-tools-from-nondeterministic-systems/) and [The Mirage of Competence: Sovereign Verification, Field Re-Tests, and the Meters vs Yards Trap](/ai/2026/10/20/the-mirage-of-competence-sovereign-verification-and-the-meters-vs-yards-trap/).

That little project taught me three habits that carried straight into the Angine de Poitrine reconstruction:

1. **Copy the video bit-for-bit (`-c:v copy`) whenever you don't have to re-encode it.** That same discipline gave us the two-second `r2` audio preview and the single-generation lossless `-c copy` concat in `v2`.
2. **Targeted, staged DSP beats heavy-handed presets.** Stripping 60 Hz harmonics (`bandreject`), corona impulses (`adeclick`), and handling rumble (`highpass`) in `video-audio-dehum-sync` led directly to our six-stage live-room restoration chain (`highpass`, `adeclip`, `adeclick`, gentle fizz EQ, soft-knee `acompressor`, lookahead `alimiter`).
3. **Beware the Clock-Drift Trap.** In the dehum work, I learned never to assume a container duration mismatch means crystal clock drift without checking actual sync first. That same skepticism drove our 30-second windowed `scipy` drift check on the concert clips.

Once you realize what `ffmpeg` and a bit of signal math can actually do on a laptop, your brain starts looking at other problems differently. That is how a pocketed phone at The Salt Shed turned into a 76-minute synchronized 4-cam show.

## The Mirage of Competence: Capability Can Feel Like Mastery

This is where the Salt Shed concert reconstruction ties directly back into my [Mirage of Competence](/ai/2026/10/20/the-mirage-of-competence-sovereign-verification-and-the-meters-vs-yards-trap/) articles.

These AI coding tools can do an astonishing amount of work in a short time. They bring capabilities that can **feel like competence**. Watching a terminal spit out GCC-PHAT cross-correlation scripts, 64-bin logarithmic FFT radial rings, `gbrp` screen-blended `ffmpeg` filtergraphs, and resumable YouTube uploads makes it dangerously easy to start believing you are suddenly a mastering engineer, a film editor, or a DSP scientist.

You aren't. And neither am I.

What you actually are, when you use these tools well, is someone who can **work within the limitations of a system to plumb its capabilities and possibilities**. You still have to keep your wits and perspective about you. You still have to notice when `blend=all_mode=screen` turns black into a bright magenta square and hear when `zouz` is clipping at `+0.21 dB`. You still have to stop a `1 MB/min` hotspot download before it burns your data cap, catch a `9,118`-character YouTube description before it bounces off the API, and call out a frontmatter tag when it misrepresents how a post was written.

## The Car Maintenance Test

Here is the blue-collar truth about generated code and generated pipelines:

**When the plug is pulled, all you have left is what you generated. And you better be able to understand it.**

Otherwise, it's like being handed a car you have to maintain when you don't know a single thing about vehicle maintenance. You might feel great driving it off the lot, but it won't be long before you're broken down on the side of the road staring at a hood you don't know how to open.

I grew up working alongside a diesel mechanic and tow-truck owner-operator. I know what happens when somebody runs a rig they don't understand and never learned how to inspect. Having an AI agent write 900 lines of Python and `ffmpeg` glue for you is a huge lever, **if** you read what it built, test it with your own eyes and ears, and know how to fix it when a socket hangs or a codec misbehaves.

## Real Tools Built by Real People with Real Depth

Having these AI tools must not be mistaken for mastery of them.

They are powerful, yes, **and every ounce of their power depends on real tools built by real people with real skills and real depth**:

- **The FFmpeg maintainers**, who spent decades building codecs, `adeclip`, `adeclick`, `avectorscope`, and hardware encoder bindings so a fanless laptop can composite four 1080p streams cleanly.
- **The SciPy, NumPy, Pillow, `yt-dlp`, `exiftool`, Ruby, Rails, and Jekyll communities**, whose real engineering did every heavy lift in this pipeline.
- **The musicians and crew**, Angine de Poitrine (Khn and Klek), zouz, and the sound and lighting folks at The Salt Shed, who actually created the art in the room.
- **Choose Joy with CJ and the 11 fans** who stood there, hit record, and shared their angles so the rest of us could relive the night together.

An LLM didn't play a single note, solder a single cable, write `libavfilter`, or stand dead center on the floor at The Salt Shed.

Angine de Poitrine and zouz were amazing that night **because they actually mastered their craft**. They didn't sit down and prompt, *"Write me a song that's heavy while also light and fun."* They put in the real hours to master the guitar, the drums, the pedals, and everything Khn is hopping around and juggling live on stage, including a double-neck bass and microtonal guitar. And look over at Klek on drums: I can see that his setup is just as sophisticated and bespoke, contributing just as much to that unmistakable sound, even though I don't have the drumming background to name everything that makes it work. Recognizing that gap is part of the same lesson: understanding the limits of your own ability to comprehend. Their sound, their lockstep timing, and their entire look are products of human effort and human ingenuity.

These AI tools are powerful, and they are only meaningful if you bring your own creativity, judgment, and imagination to them. Use them, push them, and learn what they can and can't do. Respect the real craft underneath them.

Just don't confuse them for true mastery. Don't mistake generation for creation.

---

*Series Index: [Part 1: Pre-Conception & Sync](/2026/12/05/concert-reconstruction-series-part-1-inspiration-and-master-clock-sync.html) · [Part 2: Audio DSP & Visuals](/2026/12/05/concert-reconstruction-series-part-2-live-audio-dsp-and-reactive-visuals.html) · [Part 3: Attribution & Skills](/2026/12/05/concert-reconstruction-series-part-3-attribution-publishing-and-reusable-skills.html) · [Part 4: Shoestring Toolchain](/2026/12/05/concert-reconstruction-series-part-4-shoestring-toolchain-and-surveillance-reality.html) · [Part 5: The Real Receipt](/2026/12/05/concert-reconstruction-series-part-5-total-cost-and-token-audit.html) · **Part 6: Don't Mistake Generation for Creation** · [Part 7: The Arrow and the Moon](/2026/12/05/concert-reconstruction-series-part-7-the-arrow-and-the-moon.html) · Watch `v2` (Unlisted): [youtu.be/JVIZdnBr6IY](https://youtu.be/JVIZdnBr6IY)*
