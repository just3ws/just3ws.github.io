#import "../_theme/digital-patina.typ": *

#set page(
  width: 16in,
  height: 9in,
  margin: (x: 0.72in, y: 0.52in),
  fill: sumi-canvas,
)
#set text(
  font: font-sans,
  size: 20pt,
  fill: paper-canvas,
)

#let teal = sumi-teal
#let amber = sumi-amber
#let slate = sumi-muted
#let card_bg = sumi-card
#let border = sumi-border
#let pill_bg = sumi-pill

#let header(kicker, title, badge) = {
  grid(
    columns: (1fr, auto),
    align: (left, right),
    text(font: font-mono, size: 11.5pt, weight: "bold", fill: teal, tracking: 0.08em)[#upper(kicker)],
    text(font: font-mono, size: 12pt, weight: "bold", fill: amber)[#badge],
  )
  v(0.10in)
  text(font: font-serif, size: 31pt, weight: "bold", fill: paper-canvas)[#title]
  v(0.08in)
  line(length: 100%, stroke: 1.5pt + border)
  v(0.14in)
}

#let box_card(heading, body, accent: teal) = {
  box(
    width: 100%,
    fill: card_bg,
    stroke: (top: 3pt + accent, rest: 1pt + border),
    radius: 4pt,
    inset: 13pt,
  )[
    #text(font: font-serif, size: 16.5pt, weight: "bold", fill: accent)[#heading]
    #v(5pt)
    #text(size: 15pt, fill: paper-canvas)[#body]
  ]
}

#let footer(left_txt) = {
  v(1fr)
  line(length: 100%, stroke: 1pt + border)
  v(8pt)
  grid(
    columns: (1fr, auto),
    text(font: font-mono, size: 11pt, fill: slate)[#left_txt],
    text(font: font-mono, size: 11pt, fill: amber)[just3ws.com/series/studio-workbench/2026-retrospective/],
  )
}

// Card 01: Master Title Card
#v(0.05in)
#box(fill: pill_bg, stroke: 1.2pt + teal, radius: 4pt, inset: (x: 14pt, y: 7pt))[
  #text(font: font-mono, size: 11.5pt, weight: "bold", fill: teal)[2026 SUPERCUT OF SUPERCUTS · 100% REAL ARCHIVE CLIPS & RECURSIVE YEAR IN REVIEW]
]
#v(0.14in)
#text(font: font-serif, size: 37pt, weight: "bold", fill: paper-canvas)[2026 Year in Review:\ From zdots & Arcade Tokens to Panoramic View & 2027 Seeds]
#v(0.15in)
#text(size: 19pt, fill: teal)[zdots/adots/vdots/my · just3ws & Resume · UGtastic & Code Camp Recovery · Phalanx Duel · Retired wwworkremote · dehum · ztranscribe · media-pipeline · KEXP / Litronix / Angine de Poitrine & Audio Lab · Ramblin' & AImblin' · Panoramic View · Learning With AI]
#v(0.22in)
#grid(
  columns: (1fr, 1fr, 1fr, 1fr),
  gutter: 14pt,
  box_card("67 Repos", "2,360 site · 2,210 zdots · 2,232 Phalanx Duel · 465 pipeline.", accent: teal),
  box_card("96 Essays", "Apr 4 Sound of Tokens through Dec 31 Ontology & Seed.", accent: amber),
  box_card("273 Videos", "162 Ramblin' · 56 Phalanx · 25 Workbench · 11 AImblin'.", accent: teal),
  box_card("510 Nodes", "970 edges in knowledge_graph.json + 94 PVL cards.", accent: amber),
)
#footer("Mike Hall · Studio Workbench New Year's Day Rewatch Supercut · Verified 2026 Git, Essay & Video Corpus")

#pagebreak()

// Card 02: Chapter 1 - zdots, just3ws, Resume & Retired wwworkremote
#header("Chapter 01 · The Root Control Plane & CareerOS", "zdots Quartet, just3ws.github.io, Resume & Retired wwworkremote", "01 / 11")
#grid(
  columns: (1fr, 1fr),
  gutter: 18pt,
  box_card("zdots / adots / vdots / my & just3ws.github.io", "zdots (May 2017 -> 2,210 commits in 2026) is the root personal OS, paired with adots ($HOME), vdots (Neovim), and my (private vault). just3ws.github.io (2,360 commits) carries canonical resume exports, ATS benchmarks, and 96 essays.", accent: teal),
  box_card("Retired wwworkremote Peer Platform", "6 repos built as a local-first Rails 8 + pgvector career search engine (16 ATS adapters, 4-stage prompt-injection defense). Retired cleanly after proving peer sync and local search patterns, refocusing energy on zdots + just3ws.", accent: amber),
)
#v(0.2in)
#box_card("Up Next (Real Field Clips)", "Local data lake with DuckDB & SQLite, followed by cross-system handoffs across local platforms.", accent: teal)
#footer("Anchors: career_history.md (Jan 2026) · Personal OS Quartet (Sep 3-6) · Without zdots, There Was Nothing (Oct 2)")

#pagebreak()

// Card 03: Chapter 2 - Arcade Tokens & Learning With AI
#header("Chapter 02 · Epistemology & AI Craft", "Arcade Tokens & My Learning Curve With AI Across 67 Repos", "02 / 11")
#grid(
  columns: (1fr, 1fr),
  gutter: 18pt,
  box_card("Apr 4: The Sound of Tokens", "First 2026 essay linked 1980s arcades flashing 'insert token to continue' to coding agents stopping mid-flight. Fluency never equals truth.", accent: amber),
  box_card("From Hype to Deterministic Guardrails", "2026 taught one hard pattern across every repo: pair AI velocity with FFT spectra, Z3 state proofs, Jekyll a11y gates, Ponytail pruning, and adversarial critique.", accent: teal),
)
#v(0.2in)
#box_card("Up Next (Real Field Clips)", "The Mirage of Competence as a Vulnerability, followed by AI Never Asks Questions.", accent: teal)
#footer("Anchors: /2026/04/04/the-sound-of-tokens/ · No AI Slop Manifesto (Dec 5) · 3-Pass Feedback Loop Audit")

#pagebreak()

// Card 04: Chapter 3 - UGtastic Recovery & The Sound Above
#header("Chapter 03 · Oral History Recovery & Consolidation", "UGtastic Recovery, Doing It Scared & The Sound Above", "03 / 11")
#grid(
  columns: (1fr, 1fr),
  gutter: 18pt,
  box_card("207 Interviews & 12 Years of Lost Video", "Cleaned ASR/AI drift across Rich Hickey, Aaron Bedra, Colin Jones, and Kiyoto against primary audio; recovered 12 years of buried conference tape.", accent: teal),
  box_card("Nov 8 Doing It Scared -> Nov 22 Sound Above", "Dropped 16 years of separate brand umbrellas to stand openly under just3ws.com and launched The Sound Above Ep 1 (Sergio Pereira & Chicago Alt.NET).", accent: amber),
)
#v(0.2in)
#box_card("Up Next (Real Broadcast Clips)", "The Sound Above Ep 1 opening (Bas-XfgvnPU) and A Fever Dream in the Woods (eGXG7Qu4G1E).", accent: teal)
#footer("Anchors: /2026/05/20/207-technical-conversations-what-i-learned/ · /2026/11/08/doing-it-scared-consolidating-to-just3ws/")

#pagebreak()

// Card 05: Chapter 4 - Chicago Code Camp Recovery
#header("Chapter 04 · Software Archaeology", "Chicago Code Camp Recovery (2012 Rails -> Apple Silicon)", "04 / 11")
#grid(
  columns: (1fr, 1fr),
  gutter: 18pt,
  box_card("The 2012 Time Capsule (9 Videos)", "Resurrected the May 2012 Rails 3.0.11 conference app (796 commits, Sesja model, Bullet, Hoptoad, ?dss=1, #color-proof A11y) booting on Apple Silicon.", accent: teal),
  box_card("Chicago Community Lineage", "Matched 1:1 against Wayback Machine captures alongside reflections on founding CDG (2009) and co-founding Software Craftsmanship McHenry County (SCMC, 2010).", accent: amber),
)
#v(0.2in)
#box_card("Up Next (Real Clips)", "The Time Capsule: Booting 2012 Chicago Code Camp on Apple Silicon (OuLfNhOCxxc) & Mike reflects on Chicago Code Camp (Awi9l22ILAk).", accent: teal)
#footer("Anchors: Chicago Code Camp Recovery Series (Nov 2026) · SCMC & CDG Oral History")

#pagebreak()

// Card 06: Chapter 5 - Phalanx Duel
#header("Chapter 05 · Deterministic Rules & Formal Proofs", "Phalanx Duel: Card Table With Conrad to 4D & Z3 Proofs", "05 / 11")
#grid(
  columns: (1fr, 1fr),
  gutter: 18pt,
  box_card("2,232 Commits · 56 Videos (Feb 9 -> Dec 26)", "Started from a standard deck of cards played with Conrad Hall, turning tabletop habits into a strict TypeScript rules engine, 4-tier Glicko-2 MCTS ladders, and hash-chain ledger.", accent: amber),
  box_card("8/8 Z3 Unbounded Proofs Feeding Real Tests", "Adopted Z3 to verify state-machine completeness over all integers (unsat / Q.E.D.), feeding proven edge cases straight back into deterministic test suites.", accent: teal),
)
#v(0.2in)
#box_card("Up Next (Real Clips)", "Early Version Walkthrough with Conrad Hall (CdYwA0SG34M) straight into Phalanx Duel in 4D & Z3 Proofs (n--8w0A4YdY).", accent: teal)
#footer("Anchors: phalanxduel/game (initialized 2026-02-09) · Speed, Ground, and the Map (gDsGftUhO7Q)")

#pagebreak()

// Card 07: Chapter 6 - dehum, ztranscribe & media-pipeline
#header("Chapter 06 · Autonomous Local Media Infrastructure", "Fluffle, dehum, ztranscribe & media-pipeline Engine", "06 / 11")
#grid(
  columns: (1fr, 1fr),
  gutter: 18pt,
  box_card("Fluffle (5 Pis), dehum (121) & ztranscribe (38)", "Distributed 5-Pi Fluffle paved the way for Apple Silicon ztranscribe (Nov 14). FFT 60 Hz harmonics under 345 kV wires disproved AI 'quartz clock drift' (dehum, Oct 11-12).", accent: amber),
  box_card("media-pipeline (465 Commits · 706 Assets)", "Rails 8 + Solid Queue + OpenTelemetry + BPMN subprocess engine streaming cloud captures to YouTube with editorial review gates and dataless archive verification.", accent: teal),
)
#v(0.2in)
#box_card("Up Next (Real Walkthrough Clips)", "Media Pipeline UI to 4D Map and Back (lE7j7jJDIls) and ztranscribe Subprocess Across Traceparent (ovaIDAxZgO0).", accent: teal)
#footer("Anchors: Fluffle (Oct 16) · High-Tension Wires (Oct 12) · media-pipeline (Oct 23) · ztranscribe (Nov 14)")

#pagebreak()

// Card 08: Chapter 7 - Ramblin' & Amblin' + Ramblin' & AImblin'
#header("Chapter 07 · Unfiltered Field Notes & AI Counterparts", "Ramblin' & Amblin' (162) + Ramblin' & AImblin' (11)", "07 / 11")
#grid(
  columns: (1fr, 1fr),
  gutter: 18pt,
  box_card("Ramblin' & Amblin' (Started Oct 9)", "162 unscripted Northern Illinois trail walks, train commutes, and Crystal Lake observations forming the authentic spoken baseline in docs/mike-voice-codex.md.", accent: teal),
  box_card("Ramblin' & AImblin' (AI-Assisted Vignettes)", "11 clearly labeled AI-assisted visual essays (The Dashboard That Couldn't Hear, Insert Token to Continue) probing the boundary where machines stop hearing human context.", accent: amber),
)
#v(0.2in)
#box_card("Up Next (Real Field Clips + AImblin' Excerpt)", "Strangler Fig in the Woods, Good News: The Flag Was Back Up, and The Dashboard That Couldn't Hear (f9bJCB_ToYk).", accent: teal)
#footer("Anchors: Ramblin' & Amblin' · Ramblin' & AImblin' · Explicit AI-Assisted Separation")

#pagebreak()

// Card 09: Chapter 8 - KEXP Catalysts: Litronix, Angine de Poitrine & Audio Lab
#header("Chapter 08 · KEXP Creative Catalysts & Sonic Experiments", "Litronix (Electric Panoramic), Angine de Poitrine & Audio Lab", "08 / 11")
#grid(
  columns: (1fr, 1fr),
  gutter: 18pt,
  box_card("KEXP -> The Salt Shed -> 7-Part Supercut", "Litronix ('Electric Panoramic') and Angine de Poitrine on KEXP (Nov 20, mis-transcribed by Whisper as 'electronics' & 'Aji and Delpatrine'!) sparked Nov 30 at The Salt Shed and a 7-part GCC-PHAT multi-cam supercut with polka-dot iris wipes, 64-bin FFT rings & Lissajous scopes.", accent: amber),
  box_card("Microtonal Phalanx Duel & Laws in a Flash Audio Lab", "Khn & Klek card backs and Web Audio microtonal ladders landed in Phalanx Duel v1.6.1 (Dec 5), followed by sole-voice DSP songs (pyworld, musicgen-small, audio-lab-evolve) respecting artist rights first (Dec 27).", accent: teal),
)
#v(0.2in)
#box_card("Up Next (Real Salt Shed & Audio Lab Clips)", "When Cameras Joined the Light Show (Angine de Poitrine @ Salt Shed) & High Control Systems Always Fail (Laws in a Flash Audio Lab, nQROUrJso9U).", accent: teal)
#footer("Anchors: Concert Reconstruction Series Parts 1-7 (Dec 5) · Audio Lab Field Guide & Voice Experiments (Dec 27)")

#pagebreak()

// Card 10: Chapter 9 - Panoramic View, Words That Steer & Ontology
#header("Chapter 09 · Synthesis & Shared Semantic Scaffolding", "Panoramic View: Silent 4% Drops, Words & Ontology", "09 / 11")
#grid(
  columns: (1fr, 1fr),
  gutter: 18pt,
  box_card("From Aug 30 Cookie Overflow to PVL (Dec 22)", "HTTP 200 logs hid 4% dropped applications. Panoramic View Labs launched open OTel conventions, 94 flashcards, and Dec 23's live silent-drop proof (8f9sP3Lqa3E).", accent: teal),
  box_card("Dec 28 to Dec 31: Naming the Missing Tissue", "Words That Let Us Steer (teAyPfVm3KM) and Dec 31's 48m reckoning (NsLPOy8A46s) disentangled Actor Journeys (rolling ollie), Decision Intersections, Negative Space & Ontology.", accent: amber),
)
#v(0.2in)
#box_card("Up Next (Real Panoramic View Clips)", "Catching Silent 4% Drops (8f9sP3Lqa3E), Words That Let Us Steer (teAyPfVm3KM), and Dec 31 Live Reckoning (NsLPOy8A46s).", accent: teal)
#footer("Anchors: panoramicviewlabs.github.io · /panoramic-view/perspective-and-silence/ · Signal & Noise Ontology")

#pagebreak()

// Card 11: Chapter 10 - Across the 2026 Lake of Possibilities
#header("Chapter 10 · What Else Surfaced From the Corpus", "Across the 2026 Lake of Possibilities", "10 / 11")
#grid(
  columns: (1fr, 1fr),
  gutter: 18pt,
  box_card("Monolith Archaeology & Community Playbooks", "Coderwall to Assembly (9 security patches in 14 days, MongoDB to Postgres, Resque to Sidekiq) and the 4-part Geekfest@OMF brown-bag-to-community playbook (Nov 27).", accent: teal),
  box_card("Epistemology, Search & Governance Spine", "The Digital Theremin, Ship of Theseus in AI, Tea Leaves & the Elephant, Wu Wei & Cook Ding, Nogon local search (1,800 docs), Graphify + Groma, Patreon compute underwriting, and Nine-Seat Persona Review Council.", accent: amber),
)
#v(0.2in)
#box_card("Why Surface the Whole Lake?", "A recursive retrospective resists selective memory: creative detours (KEXP, concert DSP, music experiments) and quiet archaeology shape the core architecture just as much as flagship launches.", accent: teal)
#footer("Explore all 96 essays & 510 knowledge-graph nodes at just3ws.com/intelligence/")

#pagebreak()

// Card 12: Chapter 11 - Recursive Stratigraphy & Quiet Valleys
#header("Chapter 11 · Recursive Year in Review Framework", "Conceptual Stratigraphy, Quiet Valleys & 3-Pass Analysis", "11 / 11")
#grid(
  columns: (1fr, 1fr),
  gutter: 18pt,
  box_card("Negative Space & Quiet Valleys", "Site commits swung Feb (344) -> Mar (4) -> May (194) -> Jun (23) -> Aug (414). Quiet months and high-chat/flat-commit stalls mark real career friction and cross-repo shifts.", accent: amber),
  box_card("Multi-Pass Recursive Loop", "Pass 1 (Empirical): raw git, video, and audio facts. Pass 2 (Contextual): real field friction, KEXP sparks, and identity shifts. Pass 3 (Meta-Analytical): the gap between Pass 1 and Pass 2.", accent: teal),
)
#v(0.2in)
#box_card("Four Geological Concept Slices (Q1 -> Q4)", "Verification vs. Plausibility · Seams & Negative Space · Shared Vocabulary & Ontology · Local Control Plane (zdots -> media-pipeline).", accent: teal)
#footer("Read the full 4-layer architecture: /series/studio-workbench/2026-retrospective/research-plan/")

#pagebreak()

// Card 13: Living 2027 Baseline Seed
#header("Output Becomes Next Cycle's Input", "Living 2027 Baseline Seed: What Carries Forward", "2027 SEED")
#grid(
  columns: (1fr, 1fr),
  gutter: 18pt,
  box_card("Durable 2027 Operating Principles", "Deterministic instruments over plausible stories; separate durable catalogs from runtime traces; pair every ingress with egress or error; Ponytail ladder first; respect artist rights; publish under one roof.", accent: teal),
  box_card("Explicit 2027 Governance Debt We Own", "Deduplicate concepts.yml / laws_deck.yml / panoramic_catalog.yml; fill Unassigned stewards; guard 20 GiB NVMe & FileProvider residency; fix episode-08 metadata; run bin/episode_workbench.rb iterate.", accent: amber),
)
#v(0.2in)
#box_card("Ready for Live Reaction & Next Iteration", "Every primary link, transcript, interactive Perspective Lab, and copy-ready 2027 prompt seed lives at /series/studio-workbench/2026-retrospective/. Keep your feedback loops fast, and your code humane.", accent: teal)
#footer("just3ws.com · Panoramic View Labs · Sole Author: Mike Hall · New Year's Day 2027")
