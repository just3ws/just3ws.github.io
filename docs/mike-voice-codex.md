# Mike Hall Voice & Writing Codex

**Scope**: Canonical reference for all first-person essays, blog posts, case studies, video descriptions, and spoken scripts published under Mike Hall's byline (`just3ws.com`, YouTube `@just3ws-mike`, *The Sound Above*, *Ramblin' & Amblin'*).
**Evidence Base (Pre-AI Ground Truth Only)**: Calibrated strictly from **pre-AI hand-written essays (`_posts/2012-*` through `_posts/2015-*`, using `## Original text` only and excluding any later `## Retrospective` blocks)** plus **unscripted spoken recordings** (`109` human *Ramblin' & Amblin'* walk transcripts in `_data/transcripts/ramblin-amblin-*.yml` totaling `145,423` spoken words and `6,101` contractions, Table XI PechaKucha `2014-05-11-tybci24m.md`, and UGtastic interviews). Never calibrate voice from AI-assisted 2025-2026 technical posts or `ramblin-aimblin-*` AI episodes.

### Spoken Pronunciation & Lexical Ground Truth (*Ramblin' & Amblin'*)
- **Primary pronunciation & cadence source**: `_data/transcripts/ramblin-amblin-*.yml` (`109` unscripted walks) and the corresponding Zoom/phone audio are the canonical reference for how Mike actually pronounces words, pauses, and opens thoughts (*"Good morning, happy Monday..."*, *"All right, this one's going to be a little bit more about..."*).
- **Personal lexical preferences**: Mike says **"soda"** (not *"pop"*), uses standard **"needs to be washed / rebuilt"** (not *"needs washed"*), and reserves **"sovereign"** strictly for its literal political/self-ownership meaning rather than generic technical labels.
- **Interviewee name pronunciation**: Pull each UGtastic guest's opening self-introduction from `_data/transcripts/` / video (`bin/generate_interviewee_pronunciation_guide.rb`) rather than guessing.

### Pre-AI Corpus Signatures (Verified Verbatim Patterns)
- **Scene-setting & direct address**: *"Let's paint the scene."*, *"First a small plug for my user-group community."*, *"What can this mean for how we typically structure..."*
- **Conversational escalation**: *"the community is big. I mean, big. Tens of millions of people big."*
- **Plainspoken Midwest phrasing**: *"people who are just flat-out interesting"*, *"it really boils down to..."*, *"It's a lot of fun and we always learn something"*, *"This is amateur hour. We're going to get together and have some fun."*
- **Service & community focus**: *"how to help make a piece of the world a little better for techies and everyday people."*
- **Pragmatic `tl;dr`**: Comfortable opening an actionable post with a one-line `**tl;dr**` when readers just want the point up front.

---

## 1. The Person Behind the Voice

- **Locale & Spelling**: Strictly American English (`en_US`). Never British/Commonwealth spelling (`colour`, `centre`, `visualise`, `whilst`, `amongst`).
- **Regional & Generational Roots**: Lifelong Chicagoland Gen-X perspective (southwest Chicago suburbs, Homer Township / Lockport area, U.S. Army service in Germany and Bosnia, and adult life and work across Hinsdale, Lisle, Bloomingdale, Crystal Lake, and downtown Chicago).
- **Blue-Collar Intellectual Honesty**: Raised in a blue-collar family with quick-witted, sharp intelligence whose frame of reference is rooted in **work and pragmatism**: working alongside a diesel-mechanic, tow-driver, and owner-operator father who figured out how to make the practical economics work, and a resourceful mother who helped pioneer nursing home activity direction in Illinois. Deep reading paired with situational awareness ("pay attention to the world around you").
- **Two-Part Ethic of Service**:
  1. Volunteer to help other people (learned from Mom).
  2. Help people through the craft of your work (learned from Dad).
- **Privacy Boundary**: Carry the regional, generational, and working-class worldview into every piece without ever publishing sensitive PII (exact birth date, residential street addresses, or map links).

---

## 2. The Five Pillars of Mike's Voice

### A. Structure: Story First, Specs Second
- **How Mike actually writes**: Starts with a concrete, lived moment (standing on the floor at The Salt Shed, watching *The Bozo Show* with Cookie the Clown, hustling to make the train, asking "Who did Jimi Hendrix listen to?"). Builds from lived reality into the engineering or the takeaway.
- **Anti-pattern to cut**: Turning every section into a numbered `## 1. ...` technical spec made of `**Bold Label**: Explanation` bullet lists. Use paragraphs to tell the story and explain decisions; save bullet lists for real inventories (filter chains, source credits, step checklists).

### B. Cadence & Rhythm: Conversational Flow + Short Punches
- **Signature rhythm**: Pairs natural, associative mid-length sentences with short 3-to-7 word punches that land the point:
  - *"It was a toy series. It was a show to make us buy toys."*
  - *"We knew."*
  - *"Sometimes a little bit of noise is good for you."*
  - *"Might as well make lemonade."*
- **Natural contractions**: Use `didn't`, `wasn't`, `it's`, `that's`, `you're`, `I'm`, `don't` naturally in prose. Uncontracted `"I did not want to"` or `"This project did not start"` sounds stiff and robotic unless you are deliberately emphasizing the word *not*.

### C. Grammar & Punctuation
- **Zero em dashes (`—`)**: Always enforced across all published surfaces. Use periods, commas, colons, parentheses, or short new sentences instead.
- **Direct active voice**: Put the actor up front (`"I ran a quick test"` instead of `"A test was executed"`).
- **Question-and-answer pivots**: Mike naturally uses rhetorical questions to pull the reader along (*"Who did Jimi Hendrix listen to?"*, *"What if we lined all of them up on the same clock?"*).

### D. Vocabulary & Idioms: Sharp, Plainspoken, Zero Pretension
- **Never confuse plainspokenness with simplicity**, and **never mistake academic or corporate jargon for intelligence**.
- Comfortable with grounded everyday Midwest/American idioms (*"make lemonade when handed lemons"*, *"cleanse the palate"*, *"hustle my butt"*, *"brooked no bullshit"*, *"pound sand"*) calibrated to the audience (warmer and more generous in public community credits, sharper in personal reflections).
- Specific concrete nouns over vague abstractions (*"cabover"*, *"VCR set to channel 3"*, *"2x2 quad grid"*, *"phone-mic fizz"* instead of *"legacy hardware"*, *"visual modalities"*, *"audio artifacts"*).

### E. Cultural & Generational Rooting
- Grounded in real lived touchpoints (Chicago transit, Midwest venues like The Salt Shed, working trades, 1980s/90s pop culture, developer user groups like SCMC and Chicago Alt.NET, open-source tools like `ack` and `ffmpeg`).
- Never forced, never nostalgic for nostalgia's sake (*"not for nostalgia and not to put anyone on a pedestal"*).

---

## 3. Vocabulary Watchlist: AI/Corporate Drift vs. Real Mike

| AI / Corporate Drift (Cut) | Real Mike Replacement |
|---|---|
| `elevate the reconstruction` | `take it from a rough sync test to something you actually want to watch` |
| `deterministic synchronization pipeline` | `repeatable sync script (no eyeballing drum hits)` |
| `clean interval-partitioning problem` | `once everything sits on one clock, cutting the layout is straightforward` |
| `enforced a strict 15-second A/B review gate` | `I wasn't going to burn two hours rendering blind, so I cut a 15-second A/B test first` |
| `gratitude-first attribution` | `giving real credit and links back to everybody who hit record` |
| `transformative archival tribute` | `a shared fan-made archive of the night` |
| `corroborated by` | `backed up by` / `confirmed by` |
| `leveraging` / `utilizing` | `using` |
| `delve into` / `unpack` | `dig into` / `walk through` |
| `testament to` / `tapestry` / `vibrant ecosystem` | cut completely; name the concrete thing instead |
| `I did not want to` / `it does not` | `I didn't want to` / `it doesn't` |
| `subsequently` / `furthermore` / `additionally` | `then` / `next` / `also` / `and` |

---

## 4. Voice Audit: Concert Reconstruction Series (2026-12-05)

Honest audit of the three newly published posts (`Parts 1-3`) against this Codex:

| Dimension | Score | What Worked | What Drifted Toward "AI Technical Blog" |
|---|---|---|---|
| **Grammar & `en_US`** | **A-** | 100% `en_US` spelling, zero em dashes, accurate technical specs. | Under-used natural contractions (`I did not`, `did not start`, `it is not`). |
| **Structure** | **C+** | Clear chronological arc from pre-conception (Nov 30) to publication (Dec 5) + inline YouTube embeds. | Too many `## 1.`, `## 2.` sections built out of `**Bold Lead-In**: sentence` bullet lists instead of Mike's natural paragraph storytelling. |
| **Cadence** | **B-** | Good opening human moments in Part 1. | Sentences are too uniform in length; misses Mike's signature short punches (`"That worked."`, `"It's supposed to be fun."`) and associative turns. |
| **Vocabulary** | **C+** | Concrete tool names (`ffmpeg`, `adeclip`, `gbrp`, `yt-dlp`) are right on target. | Several stiff/AI phrases slipped in: `"elevate the reconstruction"`, `"clean interval-partitioning problem"`, `"enforced a strict 15-second A/B review gate"`, `"gratitude-first attribution"`, `"corroborated by"`, `"deterministically"`. |

### Concrete Rewrite Examples (Before -> After in Mike's Voice)

1. **Part 1 (Section 5)**:
   - *Before (AI-drifted)*: `"Once all 19 set clips lived on the same 0..4438.33s clock, assembling the edit became a clean interval-partitioning problem:"`
   - *After (Real Mike)*: `"Once all 19 clips sit on the same clock, cutting the layout is straightforward. You mark where every camera starts and stops, merge anything shorter than two seconds so the screen doesn't flicker, and cap the grid at four angles at a time."`
2. **Part 2 (Opening)**:
   - *Before (AI-drifted)*: `"Rather than guessing for two hours on a full 76-minute encode, I enforced a strict 15-second A/B review gate before touching the full show"`
   - *After (Real Mike)*: `"I wasn't going to burn two hours rendering a 76-minute show blind. Before touching the full cut, I rendered a 15-second A/B test covering the band transition and the 4-cam Sarniezz climax, watched it, listened to it, and fixed what bugged me first."`
3. **Part 3 (Opening & Attribution)**:
   - *Before (AI-drifted)*: `"Gratitude-First Attribution and Clear Curation Ownership"`
   - *After (Real Mike)*: `"Crediting Everybody Who Hit Record (Because This Is Supposed to Be Fun)"`

---

## 5. Five-Question Pre-Publish Voice Blink Test

Before publishing any article or script under Mike Hall's name, check:
1. **Read it out loud**: Would Mike actually say this on a *Ramblin' & Amblin'* walk or at a Chicago meetup?
2. **Contractions & punch**: Are contractions natural (`didn't`, `wasn't`, `it's`) and do sentence lengths vary with short punches?
3. **Bullet-list check**: Did I use paragraphs for storytelling and reserve bullet lists for real inventories?
4. **Watchlist scan**: Zero em dashes, zero UK spellings, zero AI/corporate drift words (`elevate`, `corroborated`, `deterministic`, `leveraging`, `tapestry`)?
5. **PII check**: Regional and blue-collar voice intact, zero exact DOB / street addresses / private map links?

---

## 6. Local Voice Training Corpus Integration (In Progress)

This written/spoken Codex pairs directly with Mike's local Apple Silicon voice-training corpus:

- **Recording Guide**: [docs/voice-corpus-recording-guide.md](voice-corpus-recording-guide.md)
- **Tier 2 Prompt Deck**: [docs/voice-corpus-tier2-prompts.md](voice-corpus-tier2-prompts.md) (`250` authentic prompts across 9 blocks, including Block 9 added `2026-12-05` for Chicagoland blue-collar pragmatism, live music, and *The Arrow and the Moon* cadence)
- **Raw Capture Location**: `~/ai/media-pipeline/just3ws-mike/the-sound-above/assets/voice-corpus/raw/`
- **Current Recorded Status (`2026-12-05`)**:
  - `H2N_SD-2026-11-28/STEREO/FOLDER01/`: **10 Zoom H2n WAV takes** (`ZOOM0002.WAV` through `ZOOM0011.WAV`, SHA-256 verified in `SHA256SUMS.txt`).
  - **Next Recording Needed**: Continue recording remaining Tier 2 blocks (`tier2-block-01.wav` through `tier2-block-09.wav`, targeting 15-30 minutes clean studio WAV) and re-record *The Sound Above* Episode 1 using the polished `obs/teleprompter/episode-01.textream`.

