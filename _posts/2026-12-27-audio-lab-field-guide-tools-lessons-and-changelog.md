---
layout: post
title: "Audio Lab Field Guide: Stack, Songs, Lessons Learned, and Changelog"
date: 2026-12-27 21:00:00 -0600
permalink: /2026/12/27/audio-lab-field-guide-tools-lessons-and-changelog.html
canonical_url: https://www.just3ws.com/2026/12/27/audio-lab-field-guide-tools-lessons-and-changelog.html
ai_assisted: true
human_led: true
source_kind: ai-augmented-human-led
robots: index,follow
sitemap: true
categories: [audio-lab, craftsmanship, panoramic-view, the-sound-above]
tags: [audio-lab, openpencil, pyworld, musicgen, laws-in-a-flash, changelog, lessons-learned]
image: /assets/images/writing/2026-12-27-voice-rhythm-experiments.png
description: "Complete breakdown of the tools, signal chains, voice-capture teleprompters, music video pipeline, lyrics, nerd-hit album roadmap, and seven concrete lessons learned building a self-improving local audio lab."
---

Earlier today I posted the first audio cuts in [Experiments in Voice, Rhythm, and Learning in Public](/2026/12/27/experiments-in-voice-rhythm-and-learning-in-public.html). Since then the whole pipeline grew legs: two music videos hit YouTube, an OpenPencil design pipeline rendered deterministic visual frames, a 6-block musical voice teleprompter landed in Google Drive, and a scheduled `launchd` runner produced its third song cleanly on autopilot.

This page is the living technical field guide and lessons-learned changelog so everything built across tools, tracks, videos, and scripts stays discoverable and keeps growing cleanly.

---

## 1. Where the Material and Music Actually Come From

Nothing here uses scraped commercial stems. Every published sound rests on two layers:

- **Concepts and Stories:** The [52 Laws of Software Engineering](https://panoramicviewlabs.github.io/cards/) deck (`laws_deck.yml`), 341 indexed local developer transcripts, and lived career notes (from Approach 97 queries and working the 1990s [Red Lobster Orland Park](/2026/09/02/the-long-way-back-to-here.html) expediter window to *Ruby Fridays* and *Phalanx Duel* at [The Salt Shed](/2026/12/05/phalanx-duel-v1-6-1-khn-klek-microtonal-ladders.html)).
- **Musical Arrangement:** Symbolic chord progressions, drum grooves, Rhodes jazz voicings, horns, basslines, and guitar patterns composed deterministically via Python `pretty_midi` into `fluidsynth` (Apple CoreAudio `gs_instruments.dls`), plus two selective text-prompted instrumental beds generated locally via `facebook/musicgen-small` (`2.2 GB` safetensors isolated on an external SSD).
- **Sole-Voice Policy:** Public download packs and YouTube releases contain **only my own voice** (raw Zoom H2n stems, spoken workbench cuts, or local `chatterbox-turbo-fp16` speech conditioned strictly on my studio H2n reference). Third-party remixes used while testing stayed strictly local on disk.

---

## 2. Complete Local Stack Inventory (16 GB M4 Air)

Every dependency, model weight, `.venv`, and scratch render was kept on `/Volumes/Dock_1TB/audio-lab/` (`3.7 GB` total) so internal SSD free space stays around `20 GiB`:

| Layer | Tools Selected | Role in the Lab |
|---|---|---|
| **Audio Cleanup & Time/Pitch** | `ffmpeg-full`, `sox`, `rubberband` | 80 Hz high-pass conditioning, soft compression, `-14 LUFS` loudness normalization, pitch-preserving tempo scaling |
| **Voice Analysis & Tuning** | `pyworld` (`harvest`), `praat-parselmouth`, `librosa`, `aubio` | Continuous `f0` pitch tracking, Harmonics-to-Noise Ratio (`HNR dB`) scoring, `0 ms` chord-locked autotune, diatonic harmonies, Praat formant shifts |
| **Instrumentation & Mastering** | `pretty_midi`, `fluidsynth`, `pedalboard` | Multi-track MIDI drums/bass/keys/horns, felt-piano low-pass filtering, tape saturation, stereo chorus, dub delay, limiting |
| **Local Offline Speech & Music** | `chatterbox-turbo-fp16` (`mlx-audio`), `facebook/musicgen-small` (`mps`) | Authorized sole-voice vocal lines + short instrumental genre beds with zero cloud uploads |
| **Transcription & Indexing** | `whisper-cli` (`ggml-large-v3-turbo.bin`) | Word-level transcription, flub detection (`"retake"`), and lyric capture audits |
| **Deterministic Visuals** | `OpenPencil v0.19.0` (`@open-pencil/cli`, `.fig`), `ffmpeg showwaves` | Zero-AI-raster scene-graph slide cards, waveform posters, and 720p30 H.264 lyric videos |
| **Capture & Automation** | Musical Teleprompter HTML + `audio_lab_evolver.py` + `LaunchAgent` | Twice-daily (`09:15`, `21:15`) ingestion from Google Drive `raw/musical-inbox/`, self-upgrading TTS reference selection, staged video output |

---

## 3. Published Tracks, Lyrics & Music Videos

Two concept anthems are live on [`panoramicviewlabs.github.io/tracks/`](https://panoramicviewlabs.github.io/tracks/) and [`@just3ws-mike`](https://www.youtube.com/@just3ws-mike), pairing speaking cadence with 3-part autotune harmonies:

### Track 01: High Control Systems Always Fail (`128 BPM`, E Minor Synth-Punk)
Watch on YouTube: [`youtu.be/nQROUrJso9U`](https://youtu.be/nQROUrJso9U) · [Law #12 Card](https://panoramicviewlabs.github.io/cards/#law-12)

> **Verse 1 (Spoken-Tuned):** Lock every valve. Measure the room. Write a rule for all you assume.
> **Verse 2 (Spoken-Tuned):** Tighter the grip, smaller the view. Ashby said variety pulls you through.
> **Chorus (3-Part Autotune Choir + Cowbell):** High control systems always fail! Only variety absorbs the gale. High control systems always fail!

### Track 02: The SLO-I-A (`122 BPM`, C Major Disco Synth-Pop)
Watch on YouTube: [`youtu.be/uPcni7OYuTY`](https://youtu.be/uPcni7OYuTY) · [Law #06 Card](https://panoramicviewlabs.github.io/cards/#law-06)

> **Verse 1:** What users value is an N-F-R. S-L-I shows how things really are.
> **Verse 2:** Set the budget with an S-L-O. Contracts carry S-L-A to go.
> **Chorus (Harmonized Choir):** It is fun to measure the S-L-O-I-A! Keep synthetic probes out of S-L-O-I-A! Hollow means no data, keep the seams honest every day.
> **Spoken Tag:** Panoramic View. The map and the territory, proven.

### Track 03: POSIWID (What It Actually Does) (`106 BPM`, E Minor Blues-Funk)
Produced automatically on the first scheduled `audio_lab_evolver.py` pass and staged for review (`studio-workbench/staged/`). [Law #01 Card](https://panoramicviewlabs.github.io/cards/#law-01)

> **Verse 1:** Do not read me the spec sheet or the intent on the wall.
> **Verse 2:** Watch what packets quietly drop when Friday traffic hits the hall.
> **Chorus:** The purpose of a system is what it actually does! Never what the README promises, look at what the runtime shows!
> **Tag:** POSIWID. Count the exits, not the slogans.

---

## 4. Musical Voice Capture & Self-Improving Loop

To move beyond synthesized vocals into real held notes, vibrato, vowel synth pads, and organic percussion, Google Drive now holds a 6-block capture kit (`voice-corpus-musical-teleprompter.html`):

- **Block M1 (Sustained Vowels):** `Ahh`, `Ooh`, `Eee`, `Ohh` held 5s for `rubberband`-stretched ambient choir pads.
- **Block M2 (Percussive Syllables):** Crisp *Lock, Seam, Pair, Drop, Fail, Proof* hits sliced as rhythmic sampler chops.
- **Block M3 (Rhythmic Chants):** Dry 120-130 BPM law cadences captured cleanly without drum masking.
- **Block M4 (Sung Refrains):** Relaxed sung takes providing genuine human pitch contours instead of monotone TTS.
- **Block M5 (Harmonies & Organic Foley):** Chest hums, light falsetto, whisper doubles, snaps, claps, and desk knocks.
- **Block M6 (TTS Reference Refresh):** Clean conversational takes auto-scored by `HNR dB` and peak headroom to promote `current_best_mike_ref.wav` automatically.

---

## 5. Seven Concrete Lessons Learned Today

1. **Always listen and visually inspect before publishing.** Opening raw audio in tool playback and viewing exported PNGs caught non-Mike singers in old H2n folders (`ZOOM0008`/`ZOOM0010`), a `111 Hz` room drone in an old desk clip, transparent root frames on initial OpenPencil imports, and opaque backgrounds behind `ffmpeg showfreqs`.
2. **Sole-voice boundaries beat fair-use guesswork.** Fair use belongs strictly inside commentary episodes like [The Sound Above](/series/the-sound-above/), never standalone remix files. Replacing external guitar and podcast samples with original MIDI and MusicGen arrangements keeps public tracks clean.
3. **YouTube Data API v3 rejects `>` in titles.** Asset `#692` failed HTTP 400 (`invalidTitle`) because `"NFR -> SLI -> SLO -> SLA"` had an angle bracket. Use plain words (`to`) in upload metadata while keeping `->` on visual cards.
4. **Distorted synth drums trick speech recognizers.** Asset `#691` returned only 4 Whisper words over dense 80s synth-punk percussion, holding it in `blocked/` until explicitly cleared via `mp-review clear --mike-said-so --scope technical_quality_failure`. Capturing dry vocal stems (`Block M3`) solves this upstream.
5. **Isolate `HF_HOME` per model.** Setting `HF_HOME` globally for `musicgen-small` broke offline `chatterbox-turbo-fp16` lookups pointed at `~/.cache/huggingface`. Explicit per-subprocess `env` mapping fixed offline synthesis.
6. **Feed phonetics to TTS, canonical text to slides.** Chatterbox read `"POSIWID"` as `"Poe-see-wid"`. Passing `"Poss-ee-wid"` to TTS while keeping `"POSIWID"` on OpenPencil slides solves pronunciation cleanly.
7. **Pin caches and `.venv` outside tight root SSDs.** Isolating Python packages, `musicgen-small`, OpenPencil CLI, and rendered videos onto external SSD kept the 256 GB boot drive out of storage pressure.

---

## 6. Living Growth Changelog & Roadmap

- **`v0.5.0` (2026-12-27):** Built 6-block Musical Voice Capture Kit in Drive, scheduled `com.just3ws.audio-lab-evolve` twice daily (`09:15`, `21:15`), auto-staged Track #08 (`POSIWID`).
- **`v0.4.0` (2026-12-27):** Published `/tracks/` on PVL, uploaded `#691` (`nQROUrJso9U`) and `#692` (`uPcni7OYuTY`) to YouTube, enforced sole-voice public policy across `just3ws.com`.
- **`v0.3.0` (2026-12-27):** Adopted `@open-pencil/cli` (`v0.19.0`) for deterministic `.fig` covers and video slide plates.
- **`v0.2.0` (2026-12-27):** Audited local DSP + `musicgen-small` toolchain on 16 GB Apple Silicon under strict `< 6 GB` budget.

**Next queued album tracks & experiments waiting in the bag:**
- *Hollow Means No Data* (`116 BPM` Am minimal synthwave)
- *The Orland Park Pass Window* (`118 BPM` D Major alt-rock on Little's Law `L = λW`)
- *Parse, Don't Validate* (`130 BPM` Gm UK Garage 2-step)
- Swapping *Concert Reconstruction* Lissajous phase scopes & 64-bin FFT rings directly into OpenPencil `.lottie` video builds, plus true microtonal (`Khn` / `Klek`) `pyworld` pitch quantization and live OpenTelemetry trace sonification.

Follow along, borrow the pipeline scripts, or [send suggestions](mailto:mike@just3ws.com) for what law or groove should hit the queue next.
