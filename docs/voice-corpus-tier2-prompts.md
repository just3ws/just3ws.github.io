# Tier 2 Voice Training Corpus: 337 Authentic Mike Hall Prompts (v6)

Built directly from your own **341 transcripts** (*Ramblin' & Amblin'* monologues + *UGtastic* interviewer turns), `_posts/` (2008-2026), archive interviewees, and working technical stack, calibrated to your real speech profile ([mike-hall-voice-profile.md](mike-hall-voice-profile.md)): natural contractions, 9-to-21-word cadence, all four prosodic registers, and comprehensive coverage of difficult names, jargon, tools, acronyms, and general English articulation.

Record **one block per file** (`tier2-block-00.wav` through `tier2-block-10.wav`, ~2-5 minutes each) so your voice stays fresh and each file processes in seconds. Leave **1.5 to 2 seconds of clean silence** between lines. If you stumble or don't like a take, pause half a second, say **"retake"** (or **"scratch that, retake"**), pause **2 full seconds**, and re-read the line cleanly without stopping the recorder.

- **Do NOT read out loud:** block titles, section headers, line IDs (`G01`, `001`), or `[MOOD]` tags. Only read the prompt text.
- **Format:** 48 kHz / 24-bit WAV (Zoom H2n), no heavy noise gate.
- **Vocal energy:** Picture talking to a friend across a coffee table, smiling slightly, with warm forward momentum. Do not read solemnly or flatly. For `G23-G36`, read each line **once** in the single `[MOOD]` shown.
- **Upload folder:** `My Drive/ai/media-pipeline/just3ws-mike/the-sound-above/assets/voice-corpus/raw/`
- **Naming suggestion:** `tier2-block-00.wav` through `tier2-block-10.wav`.

---

## Block 0: Identity, Greetings, Repeated Phrases & Sentiment Tones (Lines G01-G36)

Added `2026-12-06` at the front of the deck so the model locks onto your name, greetings, signature phrases, and explicit sentiment/tone shifts right away. (Existing `001-300` line numbers stay unchanged so `dataset-v1` mappings remain valid.)

### Name, Show Intros & Handles (Lines G01-G08)

- **G01:** Hi, I'm Mike Hall.
- **G02:** Hey everybody, Mike Hall here, coming to you from Chicagoland.
- **G03:** This is Mike Hall, and you're listening to The Sound Above.
- **G04:** Welcome back to Ramblin' and Amblin' with Mike Hall.
- **G05:** You can find everything over at just3ws dot com, that's j-u-s-t-3-w-s.
- **G06:** I'm Mike Hall, and years ago I started a developer interview project called UGtastic.
- **G07:** Back in 2009, we kicked off Software Craftsmanship McHenry County out in the northwest burbs.
- **G08:** Mike Hall, just3ws, working out of Crystal Lake, Illinois.

### Everyday Greetings & Sign-Offs (Lines G09-G14)

- **G09:** Hey, good morning. Hope your week's off to a solid start.
- **G10:** Hey folks, thanks for stopping by and hanging out for a few minutes.
- **G11:** Good to see you again. Pull up a chair and let's get into it.
- **G12:** Alright, that's all I've got for today. Appreciate you spending a little time with me.
- **G13:** Thanks for watching, click through to the folks who made it, and go build something real.
- **G14:** Take care of yourselves, stay curious, and I'll catch you on the next one.

### Most Commonly Repeated Phrases (Lines G15-G22)

- **G15:** Let's paint the scene.
- **G16:** It really boils down to keeping things simple enough that you can actually maintain them.
- **G17:** Yeah, no, I hear you, and that's fair.
- **G18:** Wait a second, let's actually check before we guess.
- **G19:** Might as well make lemonade when you're handed lemons.
- **G20:** Here's the catch.
- **G21:** Right, so let's take it one piece at a time.
- **G22:** This is supposed to be fun, and we always learn something.

### Sentiment & Tone Mapping Pairs (Lines G23-G36)

Read each line **once** in the single `[MOOD]` shown (do not speak the `[MOOD]` tag out loud).

- **G23:** `[WARM]` It's genuinely good to sit down and talk through how you built this.
- **G24:** `[EXCITED]` No way, that actually worked on the very first pass!
- **G25:** `[DEADPAN]` Well, that broke in about four seconds flat.
- **G26:** `[CURIOUS]` Wait, what made you decide to rip out the whole queue and start over?
- **G27:** `[CALM]` When you look back ten years later, the tech changes, but the people are what stick with you.
- **G28:** `[SKEPTICAL]` Are we sure that's actually fixed, or did the error just move downstream?
- **G29:** `[BLUNT]` Look, nobody wants to wake up at three in the morning because someone skipped a basic check.
- **G30:** `[PROUD]` Every single person who stood in that room and shared their work made this possible.
- **G31:** `[TIRED]` Long day, cold train ride home, and I'm just glad the build is finally green.
- **G32:** `[URGENT]` Hold on, stop right there before you run that command against production.
- **G33:** `[PLAYFUL]` Sure, you can put ketchup on a hot dog, just don't expect anyone around here to stay quiet about it.
- **G34:** `[ENCOURAGING]` Don't sweat getting it perfect on day one; just ship something small and learn from it.
- **G35:** `[SERIOUS]` When the plug gets pulled, all you have left is what you actually understand how to fix.
- **G36:** `[RELIEVED]` Alright, everything's backed up, the tests are passing, and we can finally shut the laptop.

---

## Block 1: Field-Walk Conversational (Lines 001-030)

Register 1 (*Ramblin' & Amblin'* cadence). Candid, wry, natural contractions, conversational flow.

- **001:** Let's see if I can keep myself in frame for this one.
- **002:** One thing I've learned in professional life is that when a project changes names right as it looks successful, that's a big tell, okay?
- **003:** You know, if you give people too much stuff all at once, it's overwhelming.
- **004:** So every single thing that we deal with is run through a filter of our own experiences.
- **005:** It's the same thing in the industry, or really in anything else you work on.
- **006:** So, you know, do with that what you will.
- **007:** They didn't understand that there was real work happening, and it was hard.
- **008:** No person can keep up with that kind of volume on their own.
- **009:** And they're all terrified to make a change, yet somehow AI is going to make it okay to make that change.
- **010:** It was a skeleton team of relatively junior developers responsible for a relatively large system.
- **011:** Look, if it's just about physical proof, well, that's easy enough to get with basic sensors.
- **012:** As you can see, I didn't get the job because it's not on my resume.
- **013:** I mean, I coordinate people and I do stuff and they do stuff, so I'm leading it by staying in the work.
- **014:** At the same time, I'm just trying to stay aware of what the total situation actually is.
- **015:** There's a command called whois, and it goes out and tells you who owns the domain.
- **016:** For example, a real common thing for me to do is I'll start with a simple list.
- **017:** One sec, hold that thought, because there's another angle here we shouldn't skip.
- **018:** Fantastic. This is a very iterative process, and now I know I can record as needed.
- **019:** I'm almost giddy with nerves that the project is finally at this point.
- **020:** That's the part I'm trying to get my arms around, and it's been eluding me for a long time.
- **021:** Right, so if we fix the root cause once, we don't have to keep patching around it every week.
- **022:** Wait a second, let's check the actual file before we guess what's inside it.
- **023:** Honestly, the playlists are a mess right now, so let's map the whole channel first.
- **024:** That's a big tell that things aren't going quite as smoothly as they'd like you to believe.
- **025:** The clip had zero production value, no intro bumper, and no grand distribution strategy.
- **026:** Mount it, seat the bead, and put it back into service.
- **027:** Too many important things stacked up, and each one was asking for priority at the same time.
- **028:** Hiding behind an umbrella brand or a community banner felt a lot safer back then.
- **029:** I didn't start with a business plan or a grand theory of community operations.
- **030:** Okay, that works. Let's give it a listen and iterate from there.

---

## Block 2: Interviewer Warmth & Curiosity (Lines 031-060)

Register 2 (*UGtastic* / *The Sound Above* host voice). Welcoming, curious, smiling slightly, genuine appreciation.

- **031:** Hi, this is Mike Hall sitting down with Sergio Pereira at S C N A 2011.
- **032:** He runs the Chicago Alt dot NET user group, and I'm just going to ask him a few questions about his group.
- **033:** We'll start off with, well, what is Chicago Alt dot NET?
- **034:** So, your talk, what was the gist of your talk today?
- **035:** Can you tell us a little bit about the group, its origins, and kind of where it is today?
- **036:** How did you first get involved with that community?
- **037:** So how many meetings do you typically have in a month?
- **038:** Just back to the meeting format for a second, do you usually meet once a month?
- **039:** So when you're working with these folks, how does that actually work in practice?
- **040:** How do you stay ahead of the pack in terms of what's news and what's happening?
- **041:** So is it a traditional user group, or has it turned into something else?
- **042:** What was the process that took it from an external Ruby gem into the standard library?
- **043:** How did that lead to you getting involved on the data side of things?
- **044:** What do you look for when you're picking a conference location, you know?
- **045:** So just to kind of bring us to the tail end, you've written a few books as well.
- **046:** I'm standing here with Obie Fernandez, who just led a panel on the future of Rails jobs.
- **047:** That's a great point, and it connects right back to what we were hearing in the hallway earlier.
- **048:** Well, thank you very much for taking the time to sit down with me.
- **049:** Thank you for taking the time to talk, I really appreciate it.
- **050:** Thank you for spending this time with me, and thank you to everyone who sat down in front of my camera all those years ago.
- **051:** If you were in those rooms, I'd love to hear your story. Leave it in the comments.
- **052:** What were we arguing about? What held up? What did we lose?
- **053:** Why did a room of twenty-five developers keep showing up on the second Wednesday of every month?
- **054:** Can a new engineer discover the behavior without tracing invisible magic?
- **055:** What behavior cuts across more than one business boundary?
- **056:** Which operations should receive it, and which ones must not?
- **057:** The practical question is always the same: where's the seam, what crosses it, and who owns the behavior there?
- **058:** What changed between 2012 and 2026, and what stayed stubbornly the same?
- **059:** Before you rewrite the monolith, do you actually know what it does on a Tuesday morning?
- **060:** Take care of each other, and keep reaching for the sound above.

---

## Block 3: Practitioner & Workbench (Lines 061-090)

Register 3 (*Studio Workbench*, *Phalanx Duel*, *Panoramic View*, technical writing). Crisp consonants, calm authority, dry precision.

- **061:** The superpower wasn't having a machine think instead of me.
- **062:** It maps a living conversation without pretending that the map is the territory.
- **063:** The shell doesn't care about persuasive arguments; it either runs or aborts.
- **064:** The Strangler Fig pattern replaces a legacy capability in small, verifiable increments.
- **065:** Every boundary where data crosses from an untrusted client to internal logic needs an unambiguous contract.
- **066:** Here's why the document model failed under load, and how we pulled off a zero-downtime relational migration.
- **067:** Forking gave us complete memory isolation; if a worker leaked or crashed, the parent process survived.
- **068:** Speaker diarization is a separate problem involving speech segments, speaker labels, overlaps, and turn boundaries.
- **069:** By the time the background worker picks up the job, the database state may have already changed.
- **070:** A system that only measures when it's running hot misses the period when it's running unexpectedly cold.
- **071:** A system changes while we're trying to understand it, so the map we return to is never quite the map we left.
- **072:** Before proposing a target architecture, map the interaction surface, lateral state, and runtime topology.
- **073:** In production, a small wrapper can become a useful harness around a risky system intersection.
- **074:** We traced how RSpec executes test hooks so teams could write clearer, faster test setups.
- **075:** I traced the defect to oversized Rails session cookies, added a middleware seam, and moved sessions to DynamoDB.
- **076:** Growth squads can build against a stable facade without touching radioactive legacy code.
- **077:** If tests are flaky or deployment gates are ambiguous, Enablement treats it as a Sev-1 platform outage.
- **078:** There's a significant cost to pay when you're querying against unindexed expressions.
- **079:** You don't even need a screen to play Phalanx Duel.
- **080:** The front card of every column faces the enemy, and as you can see, it's a two-by-four grid.
- **081:** In early 2023, I rebuilt Phalanx Duel from the ground up as a server-authoritative TypeScript monorepo.
- **082:** Every episode boots against the real local server and React client via Playwright.
- **083:** Zero permanent local disk footprint means raw masters live in Google Drive and get evicted locally after publish.
- **084:** Every transcript is indexed locally in PostgreSQL with pgvector hybrid search and timestamped YouTube jump links.
- **085:** The Ponytail Principle keeps speculative abstractions out of single-operator local systems.
- **086:** Michael Feathers taught us to find legacy seams and pin working behavior with characterization tests first.
- **087:** Kent Beck's four rules of simple design keep the codebase readable, honest, and small.
- **088:** Does the test fail when the contract breaks, and pass when the fix lands?
- **089:** Short feedback loops, clear seams, and honest receipts.
- **090:** Read the code, check the logs, and verify the assumption before touching production.

---

## Block 4: Archive, Community & Exact Pronunciations (Lines 091-120)

Register 4 (*The Sound Above* / *Marginalia*). Warm archival presence + exact pronunciation of every proper noun, year, and URL.

- **091:** Welcome to The Sound Above. I'm Mike Hall.
- **092:** That project was called Yoogtastic.
- **093:** Yoogtastic means user groups, fantastic, and you can find the archive at just three W's dot com.
- **094:** My handle is just three W's, spelled J, U, S, T, 3, W, S, literally three of the letter W.
- **095:** You can back this work directly at patreon dot com slash just three W's, or see all the ways to support at just three W's dot com slash support.
- **096:** On the music history show No Dogs in Space, Marcus Parks and Caroleena Eedahlgo spent four episodes breaking down the German band Can.
- **097:** Here's Marcus explaining an idea that stayed with me.
- **098:** The closing acoustic guitar comes from the original 2013 Yoogtastic jingle created by Suzi Lindner.
- **099:** Software Craftsmanship McHenry County wasn't abandoned because the work stopped mattering.
- **100:** We co-founded Software Craftsmanship McHenry County, or S C M C, in late 2009 at Follett Software Company in McHenry, Illinois.
- **101:** Cloud Developers Group, or C D G, started in McHenry County libraries, Panera Bread, and Duke's Alehouse.
- **102:** Software Craftsmanship North America, or S C N A, brought working practitioners together in Chicago every autumn.
- **103:** On August 13, 2008, I rode the Metra train from Crystal Lake to my first Chicago Alt dot NET meeting at Redpoint Technologies in the Sears Tower.
- **104:** On November 19, 2011, at S C N A 2011, I recorded my very first Yoogtastic interview with Sergio Pereira.
- **105:** Sergio contributed twenty-four commits to the Ruby on Rails codebase that ran Chicago Code Camp from 2010 through 2012.
- **106:** The recordings held, even when the curation infrastructure didn't.
- **107:** It was also an early lesson in the difference between starting a community and making one durable.
- **108:** Midwest developers had living proof that you didn't have to grovel on Sand Hill Road.
- **109:** This was the Battle Vest era of community laptop stickers.
- **110:** Panoramic View is the system-cartography technique; Panoramic View Labs, or P V L, is the initiative built on zdots.
- **111:** Ramblin' and Amblin' captures unscripted field walks, while Errata digs into corrections and deep dives.
- **112:** Studio Workbench walks through real engineering tools, audio forensics, and local Apple Silicon pipelines.
- **113:** Marginalia preserves historical channel updates, pronunciation notes, and behind-the-scenes community artifacts.
- **114:** That 2015 Zoom H2n test sat untouched for eleven years on a two-gigabyte FAT16 SD card.
- **115:** The Wayback Machine captures from 2008, 2009, 2010, 2011, 2012, 2013, 2014, and 2015 verify the original links.
- **116:** Look at 2016 through 2026: the tools changed fast, yet the core engineering habits still carry the load.
- **117:** We recorded over two hundred working developers at RailsConf 2014, GOTO 2014, GOTO 2015, and S C N A.
- **118:** James Edward Gray the Second, Sandro Mancuso, Ron Jeffries, Chet Hendrickson, and Sarah Allen all sat down in front of the camera.
- **119:** Andy Lester, Scott Seely, Evan Phoenix, Gil Tene, and Yehuda Katz shared how they built communities and tools.
- **120:** Transcribing every recording, finding the old websites in the Wayback Machine, and tracking down the code people were talking about.

---

## Block 5: Phonetic Balance (Lines 121-150)

Harvard-style phonetically balanced sentences covering every English consonant cluster and vowel glide so the voice generalizes cleanly to any future script.

- **121:** The birch canoe slid on the smooth planks.
- **122:** Glue the sheet to the dark blue background.
- **123:** It's easy to tell the depth of a well.
- **124:** These days a chicken leg is a rare dish.
- **125:** Rice is often served in round bowls.
- **126:** The juice of lemons makes fine punch.
- **127:** The box was thrown beside the parked truck.
- **128:** The hogs were fed chopped corn and garbage.
- **129:** Four hours of steady work faced us.
- **130:** A large size in stockings is hard to sell.
- **131:** The boy was there when the sun rose.
- **132:** A rod is used to catch pink salmon.
- **133:** The source of the huge river is the clear spring.
- **134:** Kick the ball straight and follow through.
- **135:** Help the woman get back to her feet.
- **136:** A pot of tea helps to pass the evening.
- **137:** Smoky fires lack flame and heat.
- **138:** The soft cushion broke the man's fall.
- **139:** The salt breeze came across from the sea.
- **140:** The girl at the booth sold fifty bonds.
- **141:** The small pup gnawed a hole in the sock.
- **142:** The fish twisted and turned on the bent hook.
- **143:** Press the pants and sew a button on the vest.
- **144:** The swan dive was far short of perfect.
- **145:** The beauty of the view stunned the young boy.
- **146:** Two blue fish swam in the tank.
- **147:** Her purse was full of useless trash.
- **148:** The colt reared and threw the tall rider.
- **149:** It snowed, rained, and hailed the same morning.
- **150:** Read verse out loud for pleasure.

---

## Block 6: People's Names, Surnames, Companies & Venues (Lines 151-180)

Real interviewees, collaborators, music references, companies, and Chicago/McHenry venues that TTS engines routinely mispronounce.

- **151:** At GOTO 2015, I sat down with Vyacheslav Egorov to talk about benchmarking JavaScript performance.
- **152:** Attila Szegedi walked through JVM internals and Nashorn design trade-offs at GOTO.
- **153:** Dmitriy Setrakyan explained how Apache Ignite moved beyond a simple in-memory data grid.
- **154:** Amitai Schlair shared his work on the NetBSD Foundation board and software craftsmanship.
- **155:** Igor Polevoy built ActiveWeb and ActiveJDBC to keep Java web development lean and testable.
- **156:** Andrea Magnorsky talked about GameCraft, game jams, and building welcoming developer communities.
- **157:** Adrian Cockcroft spoke about cloud architecture, resilience, and conference presentation craft.
- **158:** Ola Bini shared practical habits for technical speaking and language design.
- **159:** Yehuda Katz and Tom Dale broke down Ember.js and frontend architecture at RailsConf 2014.
- **160:** Sandro Mancuso and Tom Brand grew the London Software Craftsmanship Community from the ground up.
- **161:** Jen Lindner and Milan Dobrota talked about Tribune Tech and hosting local community meetups.
- **162:** Avdi Grimm, Noel Rappin, and Chad Fowler each brought a distinct craft perspective to Ruby.
- **163:** Greg Baugues, Hadi Hariri, and Rafael Franca shared candid stories from developer advocacy and open source.
- **164:** Michael Ficarra dug into CoffeeScript Redux and compiler architecture.
- **165:** Max De Marzi, Pat Paasch, Clark Sell, and Eric MacAdie all helped anchor regional developer events.
- **166:** Kevin Zolkiewiecz, Alex Rutkowski, John Jarosz, and Kumar McMillan each sat down for the archive.
- **167:** Ryan Gerry, Jim Suchy, and Steve Kim were right there in the early McHenry County rooms.
- **168:** Matt Deiters from ThoughtWorks and Adam Tybor on Spark helped shape my early Chicago Alt dot NET talks.
- **169:** Michael T. Nygard wrote Release It, and Michael Feathers wrote Working Effectively with Legacy Code.
- **170:** Sarah Allen, Desi McAdam, Angelique Martin, and Mandi Walls built workshops that brought new developers in.
- **171:** Daniel X. O'Neil, Charles Oliver Nutter, Richard Schneeman, and Ray Hightower all showed up for community stewardship.
- **172:** Joel Turnbull, Joel Clermont, Dustin Updyke, Andy Maleh, and Aaron Holbrook round out those conference hallways.
- **173:** Billy Whited, Ralph Iden, Larry Ullman, and Zach Dennis each brought practical engineering lessons to the tape.
- **174:** Marcus Parks and Carolina Hidalgo traced how Holger Czukay and Irmin Schmidt left Karlheinz Stockhausen's academy to form Can.
- **175:** Suzi Lindner recorded the original 2013 Yoogtastic jingle on acoustic guitar.
- **176:** We hosted meetings at Follett Software Company in McHenry, and at Redpoint Technologies in the Sears Tower.
- **177:** Commuting through Ogilvie Station from Crystal Lake and walking past Veteran Acres are part of the story.
- **178:** Early Cloud Developers Group sessions bounced between McHenry County libraries, Panera Bread, and Duke's Alehouse.
- **179:** At OneMain Financial, SME working groups proved how calm principal engineering scales across teams.
- **180:** PechaKucha 2013, Chicago Code Camp, WindyCityRails, WebVisions, ChicagoWebConf, RailsConf, RubyConf, and GOTO Chicago all shaped that decade.

---

## Block 7: Tools, Frameworks, Databases, Media DSP & Aliases (Lines 181-210)

Specialized software tools, libraries, dotfiles aliases, and local Apple Silicon media-pipeline components.

- **181:** My personal OS runs across three core dotfiles repos: zdots for zsh, adots for home, and vdots for Neovim.
- **182:** zdots-ctx manages the local knowledge layer, while Panoramic View Labs, or P V L, is pronounced Pavel.
- **183:** Pavel is the Panoramic View specialist agent, and all P V L capabilities live inside zdots.
- **184:** PostgreSQL with pgvector powers hybrid lexical and semantic transcript search alongside SQLite FTS5 and DuckDB.
- **185:** Rails with ActiveRecord, Solid Queue, RSpec, RuboCop, and Brakeman runs the local media-pipeline control plane.
- **186:** Earlier in my career I worked heavily with C sharp, NHibernate, NHaml, Spark, Cruise CI, and Alt dot NET.
- **187:** We compared Rubinius, JRuby, Puma, Sidekiq, Clojure, CoffeeScript, and TypeScript across different eras.
- **188:** Static site builds run on Jekyll, Liquid templates, SCSS, html-proofer, and Playwright smoke checks.
- **189:** Docs-as-code exports use D2 topology diagrams, Graphviz DOT lineage, Typst PDFs, Pandoc EPUB3, and Markmap mind maps.
- **190:** Formal verification checks pipeline invariants with Z3 and SMT-LIB2 proofs in CI.
- **191:** OpenTelemetry, OTel collectors, Jaeger, Prometheus, and Grafana give us real traces instead of guesswork.
- **192:** Audio and video restoration leans on ffmpeg, ffprobe, yt-dlp, loudness normalization, and lossless stream copies.
- **193:** Local Apple Silicon synthesis and transcription run through uv, Python, MLX, mlx-audio, Chatterbox Turbo, and Whisper.
- **194:** System utilities include Homebrew, mise, launchd, SwiftBar, rsync, 1Password SSH signing, and GitHub Actions.
- **195:** Codebase mapping uses Graphify, Groma, AnnotateRb, Rails ERD, and Hister for local search.
- **196:** Cloud and archival integrations connect Google Drive, NotebookLM, Patreon, SoundCloud, YouTube Data API v3, and the Wayback Machine.
- **197:** CareerOS synchronizes just3ws dot localhost with wwworkremote dot localhost through PeerMutex.
- **198:** Backlog dot md tracks structured milestones, acceptance criteria, and operator handoffs across repos.
- **199:** Docker, Kubernetes, KubeCon talks, DynamoDB, and Apache Ignite all sit in the broader systems toolbox.
- **200:** OBS Studio scenes handle Starting Soon, Monologue Full Camera, and Outro Closing Credits with WebVTT captions.
- **201:** I captured my studio voice corpus on a Zoom H2n in 48 kilohertz, 24-bit uncompressed PCM WAV.
- **202:** The 2011 Sergio Pereira interview was recorded in Photo Booth on a 15-inch unibody MacBook Pro.
- **203:** Fluffle started as a five-Raspberry-Pi transcription cluster before Apple Silicon unified memory changed the math.
- **204:** Look at WebMCP, Scrapling, MuseTalk, LatentSync, LivePortrait, and Flux LoRAs as local-first experiments.
- **205:** Use adots-git instead of raw git whenever you touch tracked dotfiles under the home directory.
- **206:** Run bin slash mp inquire overview, bin slash mp drive sync, and bin slash mp playlists move with dry-run first.
- **207:** Never bypass 1Password SSH signing, Brakeman audits, or pre-commit static analysis checks.
- **208:** Store raw video masters in My Drive slash ai slash media-pipeline slash just3ws-mike, never permanently on local NVMe.
- **209:** Each series target has its own lifecycle queues: staged, hydrating, pending, processing, enriched, blocked, failed, and processed.
- **210:** When a FileProvider block settles, mp drive evict reclaims local SSD space cleanly.

---

## Block 8: Acronyms, Abbreviations, Shorthands & Technical Jargon (Lines 211-240)

Dense real-world acronyms, abbreviations, units, and practitioner shorthands. Say each one the way you naturally say it: spell out spaced letters like T D D, D S P, and S C M C, and say word-style ones like REST, JSON, YAML, TOML, SQL, and WAV as words.

- **211:** S C M C is strictly Software Craftsmanship McHenry County, never meetup, movement, or midwest.
- **212:** Distinguish T D D, B D D, D D D, A O P, and C Q R S without slurring the letters together.
- **213:** SOLID design covers Single Responsibility, Open-Closed, Liskov Substitution, Interface Segregation, and Dependency Inversion.
- **214:** YAGNI, DRY, KISS, and the Ponytail Principle all fight speculative abstractions and premature technical debt.
- **215:** Track S L O, S L I, and S L A targets alongside B P M N workflows and R A C I ownership matrices.
- **216:** Single-worker serial concurrency enforces a 1-item W I P limit with strict F I F O queue discipline.
- **217:** Real-time cockpit telemetry streams over S S E, while queries run across R E S T, GraphQL, and M C P stdio servers.
- **218:** Serialize structured data cleanly across J S O N, J S O N-L D, Y A M L, T O M L, T S V, C S V, and S Q L.
- **219:** Parse A S T nodes cleanly in C L I, T U I, and G U I tooling without fragile regex scraping.
- **220:** Separate L L M, N L P, R A G, T T S, and S T T stages so every boundary is inspectable and testable.
- **221:** Master broadcast audio to minus 14 L U F S integrated loudness with minus 1.5 d B T P true peak ceiling.
- **222:** Compare P C M W A V, A A C, M P 3, M O V, H.264, WebVTT, and S R T sidecars across the D S P chain.
- **223:** Verify archival provenance with S H A-256 checksums, M S-D O S F A T 16 media notes, and U T F-8 encoding.
- **224:** Guard OAuth scopes, S S H keys, T L S certs, C O R S headers, and C S R F tokens in every service boundary.
- **225:** Never leak P I I, P H I, or T M I onto public surfaces; run public-surface and T M I audits before release.
- **226:** Benchmark A T S parseability, S E O schema markup, C R O conversion paths, and Core Web Vitals like L C P and I N P.
- **227:** Check D A G acyclicity and F S M state transitions before promoting a pipeline change to C I / C D.
- **228:** When a Sev-1 outage hits production, stop guessing about quarterly E B I T D A and read the stack trace.
- **229:** Open a P R with characterization tests, keep F/OSS licenses intact, and respect P O S I X file permissions like 0600 and 0700.
- **230:** Apple Silicon M4 unified memory handles M P S and M L X inference without discrete V R A M transfers.
- **231:** Local LoRA fine-tuning keeps biometric voice weights on N V M e S S D storage under your own control.
- **232:** Picture-in-picture, or P i P, host framing avoids full-screen uncanny-valley artifacts next to archival video.
- **233:** Fair use under 17 U.S.C. 107 protects brief transformative excerpts used for commentary, criticism, and education.
- **234:** Creative Commons C C B Y-N C-S A tags differ from full commercial rights purchased directly from the artist.
- **235:** Check quota_exhausted, remaining_units, and video_insert_calls_remaining before the 02:00 C T / 00:00 P T reset.
- **236:** An R S I loop only avoids model collapse when real human recordings remain the sole ground truth for weight updates.
- **237:** Always keep O R M queries indexed and verify explain-analyze plans before shipping schema migrations.
- **238:** Confirm H T T P 200 O K health checks on loopback 127.0.0.1 port 32000 after every launchd restart.
- **239:** Zero A I attribution means no Co-Authored-By trailers, no generated-with badges, and zero Unicode em dashes.
- **240:** That's the full vocabulary baseline: clean seams, honest receipts, and real human craft.

---

## Block 9: Blue-Collar Pragmatism, Live Music & Generation vs. Creation (Lines 241-250)

Added `2026-12-05` to align the Tier 2 local voice corpus with [mike-voice-codex.md](mike-voice-codex.md) (Chicagoland Gen-X cadence, contractions, short punches, and natural spoken rhythm).

- **241:** My mom taught me to volunteer to help other people, and my dad taught me how to help people through my work.
- **242:** When the plug is pulled, all you have left is what you generated, and you better know how to maintain it.
- **243:** It's like being handed a car when you don't know anything about vehicle maintenance; it won't be long before you're broken down.
- **244:** At The Salt Shed that night, I started seeing all those raised phones as a kaleidoscope of the show.
- **245:** Might as well make lemonade when handed lemons and build a kaleidoscope of a video out of it.
- **246:** I can drive fifty-five miles an hour in a car, but that doesn't mean I can walk that fast.
- **247:** I can fly in a plane, and that doesn't mean I'm going to hop up into the clouds.
- **248:** These are enabling tools, and like the arrow pointing at the moon, they are not the moon.
- **249:** Humans are real, AI is a tool created by humans, and true creation still requires mastery.
- **250:** Don't mistake generation for creation, and I hope everyone had fun.

---

## Block 10: General Prose, Articulation & Prosody Coverage (Lines 251-300)

Added `2026-12-06` to fill general-English phoneme, prosody, number, question, and everyday-speech gaps so local voice models generalize beyond technical topics.

### Questions & Rising Inflection (Lines 251-260)

- **251:** Did you happen to catch which exit they closed off on ninety?
- **252:** Wait, how long has that squeak been coming from the front wheel?
- **253:** Are you grabbing coffee before we head down, or are we already running late?
- **254:** You've been out to that place over by the lake before, right?
- **255:** Why would anyone put a pull tab on a soup can that snaps right off?
- **256:** Should we take the train into the Loop, or just drive and deal with parking?
- **257:** What did she say when you told her the whole basement flooded overnight?
- **258:** Is it actually supposed to snow tonight, or is the radar just bluffing again?
- **259:** Who left the garage door wide open in the middle of January?
- **260:** Could you hand me that three-eighths wrench sitting on the corner of the bench?

### Numbers, Dates, Times, Prices & Measurements (Lines 261-270)

- **261:** The train pulls out at 6:42 AM sharp, and the express gets downtown by 7:38.
- **262:** Two Italian beefs dipped with hot giardiniera and two cans of soda came to twenty-four dollars and seventy-five cents.
- **263:** Between November 29th and December 5th, 2026, the temperature swung from forty-eight degrees down to eleven.
- **264:** Measure three and five-eighths inches from the edge, then drill a quarter-inch pilot hole.
- **265:** Route 14 runs northwest through Crystal Lake for roughly eighteen and a half miles before hitting the county line.
- **266:** That little space heater draws fifteen hundred watts on high, or about twelve and a half amps at one-twenty volts.
- **267:** We ended up with ninety-one point four percent of the files verified on the first pass, leaving thirty-seven to recheck.
- **268:** My dad's old cabover had four hundred eighty-two thousand miles on the odometer before the transmission needed to be rebuilt.
- **269:** Check gate B-17 at 4:15 PM, because they already moved the flight twice since noon.
- **270:** A gallon of milk was three eighty-nine last Tuesday, and yesterday it jumped to four twenty-nine.

### Consonant Clusters, Fricatives & Crisp Articulation (Lines 271-280)

- **271:** Through thick winter fog, those three brothers thought they heard the fifth freight train whistle twice.
- **272:** She casually measured the azure treasure chest while fresh snowflakes drifted past the sash window.
- **273:** Six crisp strips of thin-crust tavern-style pizza sat on the scratched stainless-steel tray.
- **274:** Both sixths and twelfths sound tricky when you rush past the final consonants in a noisy room.
- **275:** Bright copper kettles, purple plastic buckets, and battered leather gloves cluttered the back porch steps.
- **276:** He gripped the slippery wrench tightly, twisted the rusted bolt free, and wiped grease off his knuckles.
- **277:** Judge whether that quiet wooden bridge can weather another harsh Midwestern spring thaw.
- **278:** Freshly brewed black coffee smells sharper than yesterday's lukewarm dregs in a chipped ceramic mug.
- **279:** Quickly packing five dozen heavy boxes into a cramped trunk takes patience and strong shoulders.
- **280:** Their strengths really showed during the twelfth month of that stretched-out winter project.

### Everyday Non-Tech Prose & Storytelling (Lines 281-290)

- **281:** The lawn mower still needs to be washed, the snowblower needs fresh gas, and the leaves are piling up on the parkway.
- **282:** Every Saturday morning, my neighbor walks his old beagle down by the creek with a thermos in his coat pocket.
- **283:** You can always tell when a storm is rolling in off Lake Michigan because the wind drops dead cold in five minutes.
- **284:** Never put ketchup on a Chicago hot dog unless you feel like starting an argument with half the counter.
- **285:** The hardware store guy didn't even look up from the register; he just pointed straight to aisle seven, bottom shelf.
- **286:** After a long week, nothing beats a quiet evening on the back deck listening to crickets and distant trains.
- **287:** I laced up my old gym shoes, grabbed a canvas bag off the hook, and walked six blocks to the corner bakery for paczkis.
- **288:** Sometimes the cheapest fix in the whole house is a two-dollar rubber washer and ten minutes with a pair of pliers.
- **289:** When the power flickers twice during a thunderstorm, you already know you're going to be resetting the microwave clock.
- **290:** Ope, sorry about that, let me slide my backpack out of the aisle so you can get past.

### Pacing, Short Reactions & Varied Cadence (Lines 291-300)

- **291:** Hold on. Wait a second. Look at that again.
- **292:** No way. You're kidding me. That actually worked on the first try?
- **293:** Yeah, no, I hear what you're saying, and honestly, I'm not buying it for a second.
- **294:** Alright, take a breath, slow down, and walk me through it one piece at a time.
- **295:** That's it! Right there! Don't touch anything else, leave it exactly where it sits.
- **296:** Well, that went sideways fast, didn't it? Might as well laugh and start over.
- **297:** Listen closely for a second, because if you miss that tiny click at the start, the rest won't make sense.
- **298:** Look, I'm tired, it's freezing outside, and all I want is a hot bowl of soup and a quiet chair.
- **299:** Seriously? After three hours of scraping ice off the windshield, now the sun decides to come out?
- **300:** Good enough for today. Save the file, shut the lid, and let's go get some dinner.
- **301:** A word like sovereign has a specific meaning, so save it for when it actually fits.
