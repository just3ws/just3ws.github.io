---
layout: post
title: "Experiments in Voice, Rhythm, and Learning in Public"
date: 2026-12-27 15:10:00 -0600
permalink: /2026/12/27/experiments-in-voice-rhythm-and-learning-in-public.html
canonical_url: https://www.just3ws.com/2026/12/27/experiments-in-voice-rhythm-and-learning-in-public.html
ai_assisted: true
human_led: true
source_kind: ai-augmented-human-led
robots: index,follow
sitemap: true
categories: [audio-lab, craftsmanship, panoramic-view, the-sound-above]
tags: [the-sound-above, laws-in-a-flash, musicgen, openpencil, ffmpeg, fair-use, observability]
image: /assets/images/writing/2026-12-27-voice-rhythm-experiments.png
description: "Testing what a raw microphone, local DSP pitch synthesis, one small music model, and deterministic visuals can build when you respect artists' rights and ship experiments in the open."
---

<figure>
  <img src="/assets/images/writing/2026-12-27-voice-rhythm-experiments.png" alt="Deterministic OpenPencil cover card displaying seven sole-voice audio tracks and their RMS waveform profiles.">
</figure>

Earlier today I kept pulling on a thread from [my Ruby Fridays note](/2026/12/27/from-ruby-fridays-to-laws-in-a-flash.html). John Boswell's *A Glorious Dawn* stuck with me because locking ordinary spoken sentences onto a groove changes how ideas land. You remember a hook long after a slide deck fades.

So I emptied a few short clips out of my own workbench and Zoom H2n archives onto a beat to see what my machine could actually build in an afternoon.

The goal wasn't a polished album. It was to find the rhythm hiding inside spoken notes, and to figure out where the edges sit when AI tooling meets creative work.

## Respecting Artists' Rights First, No Gray Zones

One boundary settled quickly before publishing a single file: **every public track here uses only my own voice.**

While testing locally, I experimented with stems from external podcasts and friends' recordings to hear how pitch-locking and dub delays behave across different voices. Leaving those experiments on my local drive is easy. Putting them on a public web page isn't.

Fair use (`17 U.S.C. 107`) has real teeth when tied directly to commentary inside an episode like [The Sound Above](/series/the-sound-above/). Turning someone else's voice or guitar take into a standalone downloadable track, especially in an era where AI models blur provenance, crosses a line I refuse to blur. I only have unconditional rights to my own recordings, so only tracks where my voice is the sole voice heard leave my drive.

## Why I Stopped Hiding AI-Assisted Experiments

For months, I treated AI-generated drafts and experiments like radioactive waste: locked behind `noindex` gates, wrapped in stiff apologies, waiting until everything felt "finished" before anyone could hear or read it.

That posture was backwards. Calling an experiment an experiment is simpler, and much more honest. When I use a local model (`facebook/musicgen-small` for an instrumental bed, or `chatterbox-turbo-fp16` conditioned on my own studio H2n reference to sing software engineering laws), I'll tell you what tool produced which layer. No fake authorship, no hidden prompts, and zero AI-generated diffusion images anywhere in the visuals. Every graphic card and waveform video is deterministic HTML, CSS, OpenPencil (`.fig`), and `ffmpeg` math.

## Listen for the Rhythm: Seven Open Experiments

Each clip below runs 13 to 16 seconds (`-14 LUFS`, 192 kbps MP3) straight out of `/Volumes/Dock_1TB/audio-lab` on a 16 GB MacBook Air. None of these are meant as final masters; listen for the timing, pocket, and phrasing.

### Part 1: The Sound Above (Dry H2n Stem Takes)

Three bumper and bed tests built strictly from my `dataset-v2` Zoom H2n takes over original MIDI/DSP and one `musicgen-small` post-rock bed:

<div style="display: grid; gap: 1rem; margin: 1.25rem 0;">
  <div>
    <strong>01. Can / Motorik Krautrock Pulse (126 BPM, D Mixolydian)</strong>
    <p style="margin: 0.2rem 0 0.45rem; font-size: 0.92rem;">A nod to Jaki Liebezeit's motorik drive and Holger Czukay's tape splicing from the <em>Can</em> series behind The Sound Above.</p>
    <audio controls preload="none" src="/assets/audio/the-sound-above/tsa-01-can-motorik-sole.mp3" style="width: 100%;"></audio>
  </div>
  <div>
    <strong>02. The Sound Above Lo-Fi Vinyl Bumper (90 BPM, Dmaj7 / Bm9)</strong>
    <p style="margin: 0.2rem 0 0.45rem; font-size: 0.92rem;">Swung Rhodes chords, acoustic fingerpick MIDI, and dusty crackle framing calm H2n intro lines.</p>
    <audio controls preload="none" src="/assets/audio/the-sound-above/tsa-02-lofi-bumper-sole.mp3" style="width: 100%;"></audio>
  </div>
  <div>
    <strong>03. Post-Rock Documentary Opener (110 BPM, D Major)</strong>
    <p style="margin: 0.2rem 0 0.45rem; font-size: 0.92rem;">Clean shimmering guitar bed generated locally with <code>facebook/musicgen-small</code>, pocket-ducked under dry show bumpers.</p>
    <audio controls preload="none" src="/assets/audio/the-sound-above/tsa-03-musicgen-postrock-sole.mp3" style="width: 100%;"></audio>
  </div>
</div>

### Part 2: From Spoken Prose to Hard-Tuned Hooks

Four contrasting DSP experiments testing how pitch quantization (`pyworld`), formant shifting (`praat-parselmouth`), and arrangement change the exact same speaking cadence:

<div style="display: grid; gap: 1rem; margin: 1.25rem 0;">
  <div>
    <strong>04. The Shortcuts &amp; The Seams (118 BPM, Melodysheep-Style Choir)</strong>
    <p style="margin: 0.2rem 0 0.45rem; font-size: 0.92rem;">Zero-millisecond pitch quantization locking spoken prose about legacy deadlines onto an ascending Am-F-C-G choir progression.</p>
    <audio controls preload="none" src="/assets/audio/voice-experiments/exp-01-glorious-dawn-synth-choir.mp3" style="width: 100%;"></audio>
  </div>
  <div>
    <strong>05. Take Your Time With the System (84 BPM, Felt Folk)</strong>
    <p style="margin: 0.2rem 0 0.45rem; font-size: 0.92rem;">Soft 40% pitch centering keeping natural breath and baritone warmth over a low-passed felt piano and nylon guitar.</p>
    <audio controls preload="none" src="/assets/audio/voice-experiments/exp-02-raw-intimate-felt-folk.mp3" style="width: 100%;"></audio>
  </div>
  <div>
    <strong>06. Gear Ratios (142 BPM, Hyper-Pop Glitch Chop)</strong>
    <p style="margin: 0.2rem 0 0.45rem; font-size: 0.92rem;">Upward Praat formant shift (+3.2 semitones), stereo octave stack, and 16th-note syllable stutters over saturated 808s.</p>
    <audio controls preload="none" src="/assets/audio/voice-experiments/exp-03-hyperpop-formant-chop.mp3" style="width: 100%;"></audio>
  </div>
  <div>
    <strong>07. Build Rooms Together (108 BPM, 80s Synthwave)</strong>
    <p style="margin: 0.2rem 0 0.45rem; font-size: 0.92rem;">C-minor pitch-locked vocal over a gated-snare synthwave backing track generated locally via <code>musicgen-small</code>.</p>
    <audio controls preload="none" src="/assets/audio/voice-experiments/exp-04-musicgen-synthwave.mp3" style="width: 100%;"></audio>
  </div>
</div>

## Teaching Engineering Laws as Anthems (and Videos)

Once the DSP pipeline worked on spoken clips, the next step was testing full mnemonic songs for the [52 Laws of Software Engineering](https://panoramicviewlabs.github.io/cards/) deck.

Those two tracks now live on [Panoramic View Labs: Audio Tracks](https://panoramicviewlabs.github.io/tracks/):

- **High Control Systems Always Fail** (`128 BPM`, E Minor) turns Ashby's Law of Requisite Variety and Goodhart's Law into 80s synth-punk.
- **The SLO-I-A** (`122 BPM`, C Major) sets `NFR -> SLI -> SLO -> SLA`, synthetic cohort isolation, and honest `NO DATA` calibration to a celebratory synth-pop horn hook.

Both also have matching 720p music videos staged locally using deterministic OpenPencil slides and `ffmpeg showwaves` oscilloscope overlays, queued for [@just3ws-mike on YouTube](https://www.youtube.com/@just3ws-mike). Next in line from the deck: blues-funk for **POSIWID**, a 1990s [Red Lobster Orland Park](/2026/09/02/the-long-way-back-to-here.html) pass-window groove for **Little's Law (`L = λW`)**, and UK Garage for **Parse, Don't Validate**.

## Tell Me What Else Might Work

These are early, messy experiments. I don't pretend to know the ceiling of what's possible here yet: only that treating voice recordings as musical material cracks open engineering ideas that stay flat on a whiteboard.

If you hear a pocket that works, an arrangement mistake I should fix, a rhythm worth pushing into a full Verse-Chorus track, or an engineering law begging for its own chorus, [drop me a line](mailto:mike@just3ws.com) or reply wherever you read this. I'm all ears.
