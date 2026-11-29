# Mike Hall Voice, Speech Pattern & Prosody Profile

Empirical voice profile mined from **11,235 spoken Mike Hall (`M1`) sentences across 341 local transcripts** (67 *Ramblin' & Amblin'* unscripted monologues + 274 *UGtastic* interviews and presentations), cross-referenced against `_posts/` (2008-2026), repository commit history, and live working conversations.

Use this profile for **two jobs**:
1. **TTS & voice-clone direction** (choosing reference clips, writing scripts that sound like Mike, and building fine-tuning corpora).
2. **Mike's own studio voice training** (keeping recorded delivery grounded in natural conversational energy rather than stiff script-reading).

---

## 1. Measurable Spoken Fingerprint

- **Sentence length:** Median **9 words**, mean **11.4 words**, 90th percentile **21 words**. Spoken Mike favors short, direct clauses chained with natural connectors rather than long literary paragraphs.
- **Heavy, natural contractions:** Among the highest-frequency words in spoken transcripts are `that's` (440), `there's` (419), `don't` (394), `you're` (331), `they're` (204), `we're` (162), `didn't` (144), `you've` (118), `let's` (107), and `doesn't` (100). Writing uncontracted prose (`That is`, `I am`, `do not`, `we are`) immediately makes scripts feel stiffer and slower than Mike's real voice.
- **Natural spoken openers & transitions:** `So` (866), `And` (1,603), `But` (432), `Well` (185), `Hi` (152), `Yeah` (100), `You know` (710 total), `I mean` (92), `Thank you` (266 total), `Now` (72), `Okay` (47), `I think` (44), `Actually`, `Hold on`, `One thing`.
- **Conversational warmth & tag checks:** Frequent use of `kind of` (338), `a lot of` (309), `a little bit` (207), `going to` (895), and soft check-ins (`...right?`, `...okay?`) that invite the listener in instead of lecturing at them.
- **Dry, grounded humor & candor:** Direct, practical phrasing (`Mount it, seat the bead, and put it back into service.`, `The shell doesn't care about persuasive arguments; it either runs or aborts.`, `Hmm, that's not good.`).

---

## 2. The Four Authentic Prosodic Registers

Instead of one flat "narrator" tone, Mike naturally shifts across four registers. Both zero-shot TTS reference selection and Tier 2 fine-tuning should represent all four:

| Register | Where Mike uses it | Energy & cadence | Target reference file |
|---|---|---|---|
| **1. Field-Walk Conversational** | *Ramblin' & Amblin'*, candid reflections, working chat | Warm, wry, unguarded, natural contractions, forward momentum | `ref-01-conversational.wav` |
| **2. Interviewer Warmth & Curiosity** | *UGtastic* interviews, *The Sound Above* intros/outros | Welcoming, smiling slightly, leaning in, open-ended questions, genuine gratitude | `ref-02-interviewer.wav` |
| **3. Practitioner & Workbench** | *Studio Workbench*, *Phalanx Duel*, *Panoramic View*, architecture talks | Crisp consonants, steady practical pace, concrete nouns, dry humor | `ref-03-workbench.wav` |
| **4. Reflective Archivist** | *The Sound Above* synthesis, *Marginalia*, historical context | Grounded, thoughtful, deliberate pauses, **warm without sounding solemn or heavy** | `ref-04-archivist.wav` |

---

## 3. Canonical Spoken Lexicon (TTS & Studio Reference)

Always verify these exact spoken forms in TTS prompts and `media-pipeline/config/episode_pronunciations.yml`:

| Written Term | Spoken Form | Notes |
|---|---|---|
| `UGtastic` | `Yoogtastic` | Long `oo` + hard `g` ("YOOG-tastic", one smooth word; never "U G tastic", "Yoo-gay-tastic", or "Yog-tastic"). Verified against video `#76` (`vOSHjrBgwFk`) and Suzi Lindner's 2013 jingle. |
| `just3ws` / `just3ws.com` | `just three W's` / `just three W's dot com` | Literally three of the letter W (`WWW`). |
| `SCMC` | `S C M C` | Strictly **Software Craftsmanship McHenry County**. |
| `SCNA` | `S C N A` | Software Craftsmanship North America. |
| `CDG` | `C D G` | Cloud Developers Group. |
| `Carolina Hidalgo` | `Caroleena Eedahlgo` | Spanish pronunciation (never North Carolina). |
| `Ogilvie` | `Oh-gull-vee` | Chicago commuter rail station. |
| `PVL` / `Pavel` | `P V L` / `Pavel` | Panoramic View Labs / specialist agent. |
| `zdots` / `adots` / `vdots` | `zee-dots` / `ay-dots` / `vee-dots` | Core personal OS dotfiles repos. |
| `PostgreSQL` / `pgvector` | `Post-gres-Q-L` / `P G vector` | Local hybrid search database. |
| `NHibernate` / `NHaml` | `N-Hibernate` / `N-Hammel` | .NET ORM and view engine from 2008 Alt.NET era. |
| `ffmpeg` / `ffprobe` / `yt-dlp` | `F F em-peg` / `F F probe` / `Y T D L P` | Local media DSP and archival tools. |
| `LUFS` / `dBTP` | `luffs` / `D B T P` | Broadcast loudness and true-peak units. |
| `YAGNI` / `SOLID` / `CQRS` | `yag-nee` / `solid` / `C Q R S` | Spoken-word vs spelled-letter engineering acronyms. |
| `Vyacheslav Egorov` | `Vyah-ches-lahv Yeh-gor-ov` | GOTO 2015 interviewee (JavaScript benchmarking). |
| `Attila Szegedi` | `Ah-tee-lah Seh-geh-dee` | GOTO interviewee (JVM / Nashorn). |
| `Dmitriy Setrakyan` | `Dmee-tree Seh-trahk-yahn` | GOTO 2015 interviewee (Apache Ignite). |
| `Amitai Schlair` | `Ah-mee-tie Shlair` | UGtastic interviewee (NetBSD Foundation). |
| `Yehuda Katz` | `Yeh-hoo-dah Katz` | RailsConf 2014 interviewee (Ember.js). |
| `Sandro Mancuso` | `Sahn-droh Mahn-koo-soh` | London Software Craftsmanship Community. |
| `Karlheinz Stockhausen` | `Karl-hynz Shtock-how-zen` | Avant-garde composer referenced in Can series. |
| `Holger Czukay` | `Hohl-ger Choo-kye` | Founding bassist of Can. |

---

## 4. Anti-Patterns (Never-Say List for Scripts & Prompts)

Never put these into Mike's voice-training prompts or spoken scripts:

- **AI-ish filler & theatrical metaphors:** `a few quiet minutes`, `quiet moment`, `delve`, `tapestry`, `crucible`, `prison break`, `insurgent`, `unlock the power of`, `in today's fast-paced world`, `it's not just X, it's Y`.
- **Overly formal uncontracted prose:** Avoid stacking `That is`, `I am`, `do not`, `cannot`, `we are` when Mike would naturally say `That's`, `I'm`, `don't`, `can't`, `we're`.
- **Eulogy / depressed pacing:** Never record a reference clip in a hushed, slow, flat voice unless you want every generated sentence to sound solemn. Picture talking to a friend across a coffee table, smiling slightly, with warm forward momentum.
- **Unicode em dashes:** Zero em dashes anywhere in scripts, docs, or TTS input. Use periods, commas, colons, or a line break for a breath.
