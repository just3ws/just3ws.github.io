# Voice Reference & Local Training Corpus Guide

This guide defines how to record clean, consistent studio voice samples on your
Mac for both:

1. **Tier 1 (Zero-Shot Reference Library):** 4 short clips (~90 seconds total)
   used immediately by local MLX models (`mlx-audio` Chatterbox Turbo) with no
   training run.
2. **Tier 2 (Full Fine-Tuning / LoRA Corpus):** 15 to 30 minutes (~150-200
   sentences) for training a dedicated local voice adapter on Apple Silicon
   (zero cloud upload).

---

## 1. Recording Hygiene (What Makes a Corpus Clean and Usable)

A synthesizer learns **everything** in your audio, including room echo, mic
bumps, and rushed pacing. Clean capture matters more than total minutes.

- **Room:** Quiet indoor space. Turn off HVAC/fans if possible, silence phone
  and desktop notifications, and record 5 seconds of pure room silence at the
  start (useful for noise profiling if needed).
- **Microphone & distance:** Use the same studio mic you use for *The Sound
  Above*, 6 to 8 inches away, slightly off-axis (15-20 degrees) with a pop
  filter to avoid harsh P/B plosives. Keep your posture consistent across takes.
- **Audio format:** Uncompressed **WAV, 48 kHz, 24-bit, mono** (or 48 kHz
  stereo if recording in OBS; we downmix and resample to 24 kHz mono during
  prep). Peak levels around `-12 dB` to `-6 dB` (never clipping).
- **Minimal processing during capture:** Do **not** apply heavy noise gates,
  aggressive de-essing, or heavy compression while recording. Harsh noise gates
  chop off soft breaths and word endings, which creates robotic artifacts in
  synthesized speech.
- **Vocal energy & mood (critical):** Synthesizers mirror the exact mood of your
  reference clip. Avoid reading solemnly, slowly, or flatly ("eulogy voice").
  Picture talking to a friend across a coffee table, smiling slightly, with warm
  forward momentum and natural breaths.
- **Pacing & silence:** Speak at your real conversational pace (grounded, not
  rushed and not heavy). Leave **1.5 to 2 seconds of clean silence** between
  numbered prompts so automated slicing splits every clip cleanly.
- **Handling stumbles:** Do not stop recording. Pause 2 seconds, take a breath,
  and re-read the entire line cleanly from the start. We keep the clean take
  during slicing.

### Where to save raw recordings
Drop raw WAV/MOV recordings into:

`~/ai/media-pipeline/just3ws-mike/the-sound-above/assets/voice-corpus/raw/`

---

## 1b. Physical, Vocal & Mental Preparation (Before You Hit Record)

Recording a voice corpus is closer to athletic endurance than acting on a stage. A 60-minute marathon fatigues your voice and shifts your timbre halfway through; short, warmed-up blocks keep your tone consistent from line 1 to line 337.

### 1. Hydration & Throat Care (The 24-Hour Rule)
- **Hydrate the day before and morning of**: Water you sip at the mic wets your mouth, not your vocal folds (systemic hydration takes hours). Drink water steadily the day before and morning of a session.
- **Avoid right before recording**: Dairy (thickens mucus), heavy caffeine/alcohol (drying), and hard throat-clearing (slams vocal folds together). If you feel a tickle, swallow hard, sip room-temperature water, or do a gentle airy "huff" like fogging a mirror.

### 2. 5-Minute Vocal Warmup (SOVT & Breath)
- **Release tension (60s)**: Roll your shoulders back, loosen your jaw, and stand or sit upright with feet flat so your diaphragm isn't compressed.
- **Diaphragmatic breathing (60s)**: Hand on your belly, inhale quietly through your nose for 4 counts (belly expands, shoulders stay still), hold 4, exhale steadily for 6 to 8 counts.
- **SOVT straw phonation (2-3 minutes)**: Hum or glide gently from low to high pitch through a narrow drinking straw (or with the tip 1-2 inches into a cup of water, blowing steady bubbles). Semi-occluded vocal tract (SOVT) exercises are the gold standard in voice therapy because back-pressure massages your vocal folds and clears morning rasp with zero strain.
- **Lip trills / gentle hums (60s)**: Blow relaxed "brrrr" motorboat trills or soft "hmmmm" glides before reading line 1.

### 3. Mindset & Where to Inflect ("Neutral-Expressive")
- **The TTS sweet spot**: Theatrical audiobook drama makes a model sound erratic; flat monotone makes it sound dead. Aim for **neutral-expressive**: talking to a neighbor over coffee, smiling slightly, with steady forward energy.
- **Where to inflect**:
  - **Periods**: Let your pitch settle gently downward at the end of a statement so the model learns clean sentence closure.
  - **Commas & lists**: Give a light, natural lift before a comma so mid-sentence clauses stay connected instead of sounding chopped.
  - **Questions**: Lift naturally at the end of yes/no questions (*"...right?"*, *"Did you...?"*) and lean slightly into wh-words (*"What"*, *"Why"*, *"How"*).
  - **Contrast & emphasis**: Stress the one or two words that carry the point (*"not this, **that**"*), and keep your breath anchored low so you don't run out of air on the last three words of a sentence.
- **Mood lines (`Block 0`, `G23-G36`)**: Front-load these right after your warmup while your voice is fresh. Read each line **once** in its single `[MOOD]` pill; don't push volume with your throat, let the Zoom H2n capture the nuance.
- **Stamina & pacing**: Record **one block per file** (`tier2-block-00.wav` .. `tier2-block-10.wav`, ~2 to 5 minutes each), take 3 to 5 minutes of quiet voice rest between every couple of blocks, and if your voice starts feeling tight or gravelly, stop and finish the remaining blocks tomorrow.

---

## 2. Tier 1 Starter Session (~2 minutes total, ready today)

Record these four numbered clips in one sitting at your natural, deliberate
cadence. Pause 2 full seconds between clips.

### Clip 1: `01-calm-reflective.wav` (target ~20-25s, main Sound Above tone)

> Take your time with a system, and it starts to tell you its history.
>
> The shortcuts people had to take under deadline.
>
> The seams they left open for the next engineer.
>
> When we slow down and listen to the people who built these rooms, we stop
> repeating the same mistakes in louder tools.

### Clip 2: `02-warm-closing.wav` (target ~15-20s, warm grounded outro tone)

> Thank you for spending this time with me.
>
> If you were in those hallways, or if you remember those meetups, I would
> genuinely love to hear your side of the story.
>
> Take care of each other, and keep making room to learn.

### Clip 3: `03-measured-technical.wav` (target ~20-25s, crisp articulation & numbers)

> Between 2009 and 2015, local user groups met in suburban libraries, diner
> booths, and office basements across the Chicago area.
>
> We compared Ruby on Rails, C sharp, automated tests, and legacy seams.
>
> Every transcript and recovered code repository is verified against primary
> archival snapshots before publication.

### Clip 4: `04-proper-nouns.wav` (target ~15-20s, exact pronunciations)

> Yougtastic.
>
> Just three W's dot com.
>
> Software Craftsmanship McHenry County, or S C M C.
>
> Software Craftsmanship North America, S C N A.
>
> Chicago Alt dot NET, the Wayback Machine, Marcus Parks, Carolina Hidalgo,
> and Suzi Lindner.

---

## 2b. Optional Personal Likeness & Consent Master (~2 minutes, on camera)

If you are recording video at the same time (1080p/4K at 30fps, steady framing,
clean even key light), capture these three short clips right after Clip 4 so
you own the full visual + consent master in one sitting:

### Clip 5: `05-silent-base-loop.mov` (60 seconds, silent)
Sit naturally looking at the lens: relaxed breathing, natural blinks, subtle
nods, gentle resting smile, shoulders relaxed. Do not speak. (Used as the base
loop for local lip-sync models like MuseTalk or LivePortrait.)

### Clip 6: `06-multi-angle-head-turn.mov` (30 seconds, silent)
Slowly turn your head left, back to center, right, back to center, then slight
tilt up and down. Hold a neutral expression, a warm smile, and a thoughtful
expression for a few seconds each. (Used for Flux LoRA stills and future 3D
head avatars.)

### Clip 7: `07-likeness-consent.mov` (15 seconds, spoken on camera)

> I am Mike Hall.
>
> Today is [say today's date].
>
> I am recording this master voice and likeness corpus for my own local
> archival and creative use.

Store this clip alongside a SHA-256 manifest next to your raw master so your
ownership and consent remain cryptographically provable.

---

## 3. Four-Register Structure (TTS Routing + Your Own Voice Training)

This corpus is built around the empirical speech profile in
[mike-hall-voice-profile.md](mike-hall-voice-profile.md) (11,235 spoken `M1`
sentences across 341 transcripts). Use the **same four registers** for both
local TTS synthesis and your own studio voice training:

1. **Register 1 (`ref-01-conversational.wav`):** *Ramblin' & Amblin'* candor,
   natural contractions (`that's`, `there's`, `don't`), wry forward momentum.
2. **Register 2 (`ref-02-interviewer.wav`):** *UGtastic* / *The Sound Above*
   host warmth, smiling slightly, curious questions, genuine gratitude.
3. **Register 3 (`ref-03-workbench.wav`):** *Studio Workbench* / *Phalanx Duel*
   crisp consonants, numbers, concrete systems precision.
4. **Register 4 (`ref-04-archivist.wav`):** *The Sound Above* / *Marginalia*
   grounded archival reflection (warm, never solemn or flat).

### Leveraging the Corpus for TTS (Zero-Shot + Fine-Tuning)
- **Zero-shot routing (today, `mlx-audio` Chatterbox Turbo):** Pick the
  reference WAV that matches the target register instead of forcing one solemn
  reference onto every script. Always run TTS text through the canonical spoken
  lexicon (`Yoogtastic`, `just three W's`, `Caroleena Eedahlgo`, `S C M C`,
  `S C N A`, `C D G`).
- **Tier 2 local fine-tuning (15-30 min corpus):** Record the 5 blocks in
  [voice-corpus-tier2-prompts.md](voice-corpus-tier2-prompts.md) (~4-5 min per
  block) and combine them with existing clean Zoom H2n takes (`dataset-v1`,
  102 clips / 12.2 min).
- **Local pipeline (zero cloud upload):**
  1. **Auto-slice & align:** Split on 1.5-2s pauses, trim handling noise, apply
     70 Hz high-pass, resample to 24 kHz mono WAV (`-16 LUFS`), and pair with
     exact transcripts + register tags in `metadata.csv` (Whisper-verified).
  2. **Train locally on Apple Silicon:** Fine-tune a lightweight speaker/LoRA
     adapter (Qwen3-TTS / Chatterbox / Piper VITS) in an isolated `uv` venv.
  3. **Evaluate:** Run the "Next-to-Marcus" A/B test at `-14 LUFS` plus a
     pronunciation check (`Yoogtastic`, `just three W's`, `Caroleena Eedahlgo`)
     before promoting to production bumpers.

### Leveraging the Corpus for Your Own Studio Voice Training
- **Warm up with Block 1 or Block 2** for 2 minutes before recording an episode
  to drop stiff "script-reading voice" and settle into coffee-table energy.
- **Use contractions naturally** when reading aloud; if a drafted line says
  `That is` or `do not` and your mouth wants `That's` or `don't`, say it your
  way.
- **Grow the corpus organically (RSI loop):** Every clean studio episode or
  self-interview adds real, emotionally varied speech back into `dataset-v*`,
  improving both your live mic comfort and your local voice model over time.
