#import "../_theme/digital-patina.typ": *

#set page(
  width: 16in,
  height: 9in,
  margin: (x: 0.75in, y: 0.55in),
  fill: paper-canvas,
)
#set text(
  font: font-sans,
  size: 21pt,
  fill: ink-main,
)

#let accent_teal = teal-craftsman
#let accent_amber = amber-accent
#let accent_slate = ink-muted
#let card_bg = paper-card
#let card_border = border-book
#let dark_pill = paper-subtle

#let slide_header(eyebrow, title, page_label) = {
  grid(
    columns: (1fr, auto),
    align: (left, right),
    text(font: font-mono, size: 12pt, weight: "bold", fill: accent_teal, tracking: 0.08em)[#upper(eyebrow)],
    text(font: font-mono, size: 12pt, weight: "medium", fill: accent_slate)[#page_label],
  )
  v(0.12in)
  text(font: font-serif, size: 33pt, weight: "bold", fill: ink-heading)[#title]
  v(0.10in)
  line(length: 100%, stroke: 1.5pt + card_border)
  v(0.16in)
}

#let card(title_text, body_text, accent: accent_teal) = {
  box(
    width: 100%,
    fill: card_bg,
    stroke: (left: 4pt + accent, rest: 1pt + card_border),
    radius: 6pt,
    inset: 14pt,
  )[
    #text(font: font-serif, size: 17pt, weight: "bold", fill: accent)[#title_text]
    #v(5pt)
    #text(size: 15.5pt, fill: ink-main)[#body_text]
  ]
}

#let slide_footer(note_text) = {
  v(1fr)
  line(length: 100%, stroke: 1pt + card_border)
  v(8pt)
  grid(
    columns: (1fr, auto),
    text(font: font-mono, size: 11pt, fill: accent_slate)[#note_text],
    text(font: font-mono, size: 11pt, fill: accent_amber)[just3ws.com/series/studio-workbench/2026-retrospective/],
  )
}

// Slide 1: Title & Synthetic Rewatch Disclosure
#v(0.08in)
#box(
  fill: dark_pill,
  stroke: 1.2pt + accent_amber,
  radius: 6pt,
  inset: (x: 14pt, y: 8pt),
)[
  #text(font: font-mono, size: 11.5pt, weight: "bold", fill: accent_amber)[SYNTHETIC REWATCH BRIEF · CHATTERBOX TURBO VOICE CORPUS (NOT A LIVE CAMERA CAPTURE)]
]
#v(0.18in)
#text(font: font-serif, size: 38pt, weight: "bold", fill: ink-heading)[2026 Retrospective:\ Where We Started to Where We Landed Entering 2027]
#v(0.18in)
#text(size: 22pt, fill: accent_teal)[From January resume hygiene and arcade tokens to consolidated identity, deterministic tools, and falsifiable domain ontology]
#v(0.3in)
#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 18pt,
  card("2,360 Site Commits", "Started Jan 28 after vdots Jan 2 cleanup; surged 414 in Aug.", accent: accent_teal),
  card("96 Dated Essays", "Apr 4 Sound of Tokens through Dec 31 Ontology & Retro.", accent: accent_amber),
  card("273 Indexed Videos", "Oct 9 Ramblin' start across 7 series up to #705 on Dec 31.", accent: accent_teal),
)
#slide_footer("Mike Hall · Studio Workbench Retrospective · Audio rendered via mlx-community/chatterbox-turbo-fp16 (h2n-calm-reflective-ref.wav)")

#pagebreak()

// Slide 2: Survivorship Bias on a Calendar
#slide_header("Rewatch Framing", "Don't Let December Hide January", "02 / 10")
#card(
  "Why Looking Only at December Misleads Everyone",
  "If you only inspect the last week of December 2026, Panoramic View Labs, 94 engineering cards, 4D telemetry maps, and OBS cockpits look like an overnight machine. That is survivorship bias on a calendar.",
  accent: accent_amber,
)
#v(0.22in)
#grid(
  columns: (1fr, 1fr),
  gutter: 20pt,
  card(
    "Primary Evidence Ledger Audited",
    "67 repositories (3,520 indexed lake commits), 2,210 zdots commits, 2,232 Phalanx Duel commits, 465 media-pipeline commits, and 121 dehum commits.",
    accent: accent_teal,
  ),
  card(
    "The Real Thread Across Twelve Months",
    "Every quarter forced one practical habit: replace fluent guesswork with primary artifacts, named boundaries, deterministic checks, and open seams.",
    accent: accent_teal,
  ),
)
#slide_footer("Source: /series/studio-workbench/2026-retrospective/research-plan/")

#pagebreak()

// Slide 3: Q1 Jan - Mar 2026
#slide_header("Phase I · Jan to Mar 2026", "Cleaning Up the Floor & Deterministic Rules", "03 / 10")
#grid(
  columns: (1fr, 1fr),
  gutter: 20pt,
  card(
    "January: Career Hygiene First",
    "vdots commits began Jan 2. On just3ws.github.io (15 Jan commits), work focused on career_history.md, OneMain Financial history, accessibility fixes, and resume print layouts.",
    accent: accent_teal,
  ),
  card(
    "February 9: Phalanx Duel Game",
    "Initialized phalanxduel/game (2,232 commits in 2026) from a physical deck game with Conrad, forcing implicit tabletop habits into explicit TypeScript rules and later Z3 state proofs.",
    accent: accent_amber,
  ),
)
#v(0.24in)
#card(
  "Q1 Takeaway",
  "No grand unified AI control plane existed yet. Getting messy history and tabletop game state written down unambiguously created the baseline everything else stood on.",
  accent: accent_teal,
)
#slide_footer("Q1 Evidence: 238 vdots commits · 15 Jan + 344 Feb site commits · Phalanx Duel initialized 2026-02-09")

#pagebreak()

// Slide 4: Q2 Apr - Jun 2026
#slide_header("Phase II · Apr to Jun 2026", "Arcade Tokens & Primary-Source Truth", "04 / 10")
#grid(
  columns: (1fr, 1fr),
  gutter: 20pt,
  card(
    "Apr 4: The Sound of Tokens",
    "First 2026 essay compared 1980s arcades flashing 'insert token to continue' with modern coding sessions pausing mid-thought. Economic loops rhyme before names catch up.",
    accent: accent_amber,
  ),
  card(
    "May: 207 UGtastic Interviews",
    "Editing transcripts for Rich Hickey, Aaron Bedra, Colin Jones, and Kiyoto showed fluent models silently inventing words (Koans, Fluentd) whenever domain grounding lacked.",
    accent: accent_teal,
  ),
)
#v(0.24in)
#card(
  "Non-Negotiable Rule Locked in Q2",
  "Fluency proves nothing. Keep raw primary audio, Schema.org VideoObject anchors, and human-audited corrections intact whenever automated pipelines summarize history.",
  accent: accent_teal,
)
#slide_footer("Essays: /2026/04/04/the-sound-of-tokens/ & /2026/05/20/207-technical-conversations-what-i-learned/")

#pagebreak()

// Slide 5: Q3 Jul - Sep 2026
#slide_header("Phase III · Jul to Sep 2026", "From Component Boxes to Seams & Silent Drops", "05 / 10")
#grid(
  columns: (1fr, 1fr),
  gutter: 20pt,
  card(
    "August Surge: 414 Commits, 30 Essays",
    "Documented Chicago Craftsmanship & SCMC (2009-2010 Follett/CDG roots), System Cartography Parts 1 to 6, and mapping ten-year Rails monoliths across 7 concrete seams.",
    accent: accent_teal,
  ),
  card(
    "Aug 30: Restoring a Hidden 4%",
    "HTTP 200 access logs and healthy database pools hid Rails session cookies silently overflowing 4,096 bytes. Success dashboards never surfaced the dropped applications.",
    accent: accent_amber,
  ),
)
#v(0.24in)
#card(
  "The Mental Shift",
  "Look at seams, before-and-after transitions, and Open Boundary Pairs. Sometimes what a monitoring tool never counts matters more than every green counter on screen.",
  accent: accent_teal,
)
#slide_footer("Post: /ai/2026/08/30/hunting-the-4-percent-defect-rails-cookie-overflow/")

#pagebreak()

// Slide 6: Q4 Part 1 - Physics Over Plausibility
#slide_header("Phase IV · Oct to Nov 2026", "345 kV Wires, dehum & Local Infrastructure", "06 / 10")
#grid(
  columns: (1fr, 1fr),
  gutter: 20pt,
  card(
    "Oct 11-12: dehum Beats an AI Story",
    "On Oct 9 Ramblin' & Amblin' launched (162 videos). Under 345 kV power lines, AI blamed 'quartz clock drift.' Local FFT inspection proved 60 Hz harmonics, yielding dehum (121 commits).",
    accent: accent_amber,
  ),
  card(
    "Oct 23 & Nov 14: Pipeline Autonomy",
    "With zdots (2,210 commits) underneath, media-pipeline (465 commits, 705 assets) and ztranscribe (38 commits, Apple Silicon whisper.cpp) turned media ops into inspectable pipelines.",
    accent: accent_teal,
  ),
)
#v(0.24in)
#card(
  "Verification Rule",
  "Never accept a confident explanation over a deterministic instrument. Build small single-purpose validators you can re-run locally without guessing.",
  accent: accent_teal,
)
#slide_footer("Watch: Under the High-Tension Wires (7YeFpKn5FbU) · Without zdots, There Was Nothing (Oct 2)")

#pagebreak()

// Slide 7: Q4 Part 2 - Consolidation
#slide_header("Phase IV Pivot · Nov 2026", "Doing It Scared: Dropping Hidden Brand Shields", "07 / 10")
#grid(
  columns: (1fr, 1fr),
  gutter: 20pt,
  card(
    "Nov 8: Consolidating to just3ws.com",
    "Sixteen years stacking separate wrappers (UGtastic, WHOIS Tech Community, project silos) had acted as protective armor. Bringing everything home under one name exposed the real body of work.",
    accent: accent_amber,
  ),
  card(
    "Nov 22 to 27: Oral History & Live Craft",
    "The Sound Above Episode 1 (Bas-XfgvnPU) rewatched 2012 interviews through modern eyes, followed by Geekfest@OMF and 56 Phalanx Duel stream sessions.",
    accent: accent_teal,
  ),
)
#v(0.24in)
#card(
  "Operational Consequence",
  "Unified identity made cross-project linking, Knowledge Graph lineage, and one shared localhost verification surface practical instead of fragmented.",
  accent: accent_teal,
)
#slide_footer("Post: /2026/11/08/doing-it-scared-consolidating-to-just3ws/ · Sound Above Ep 1 (Bas-XfgvnPU)")

#pagebreak()

// Slide 8: Dec 2026 Convergence
#slide_header("Phase V · Dec 2026", "From Field Habits to Panoramic View Labs", "08 / 10")
#grid(
  columns: (1fr, 1fr),
  gutter: 20pt,
  card(
    "Dec 5 to Dec 23: Telemetry & Proofs",
    "Tea Leaves, Runes, and the Elephant framed AI as a switchboard. 4D Orbit (Dec 15), panoramicviewlabs org & OTel semconv (Dec 22), and Catching Silent 4% Drops (Dec 23) went live.",
    accent: accent_teal,
  ),
  card(
    "Dec 27 to Dec 28: Shared Words",
    "94 flashcards (laws_deck) codified concepts including Ontology and OWL, paired with Words That Let Us Steer (teAyPfVm3KM) and Z3 checks feeding deterministic test suites.",
    accent: accent_amber,
  ),
)
#v(0.24in)
#card(
  "Why Demos Alone Still Left a Gap",
  "Tools caught the drop cleanly on Dec 23, yet viewers still struggled to see WHY those concepts belonged together until we slowed down to name the behaviors cleanly.",
  accent: accent_teal,
)
#slide_footer("Rewatch: UI to 4D Map (lE7j7jJDIls) · Catching Silent 4% Drops (8f9sP3Lqa3E) · Words That Steer (teAyPfVm3KM)")

#pagebreak()

// Slide 9: Dec 31 to Jan 1 Ontology & Perspective
#slide_header("New Year's Eve -> 2027", "Disentangling Words, Intersections & Ontology", "09 / 10")
#grid(
  columns: (1fr, 1fr),
  gutter: 20pt,
  card(
    "Dec 31 Live Reckoning (NsLPOy8A46s)",
    "Pulled apart Words Gap, Shared Semantic Library, Actor Journey (rolling ollie vs standing still), Decision Intersection, Survivorship Bias, and Silence in a 48-minute workbench session.",
    accent: accent_teal,
  ),
  card(
    "Signal & Noise -> Operational Ontology",
    "Ingested TechWithCorey (upVkmKSH2Ds) & Dawson Pate (OJlYcUbB6WE): static APIs hand an agent phone numbers without the org chart. Operational ontology anchors actors, edges, and open pairs.",
    accent: accent_amber,
  ),
)
#v(0.24in)
#card(
  "Recursive Episode Loop Entering Jan 1, 2027",
  "Built the interactive Perspective & Silence Visual Lab (/panoramic-view/perspective-and-silence/) and codified bin/episode_workbench.rb iterate so every broadcast builds on real transcript findings.",
  accent: accent_teal,
)
#slide_footer("Essay: /2026/12/31/ontology-shared-meaning-and-panoramic-view.html · Lab: /panoramic-view/perspective-and-silence/")

#pagebreak()

// Slide 10: Honest 2027 Open Ledger
#slide_header("2027 Handoff", "What Worked, and What Remains Unfinished", "10 / 10")
#grid(
  columns: (1fr, 1fr),
  gutter: 20pt,
  card(
    "Durable Patterns Carried Into 2027",
    "Small single-purpose tools (dehum, ztranscribe, Z3 -> tests), durable catalogs separated from runtime execution spans, localhost CI gates, and unvarnished public ownership.",
    accent: accent_teal,
  ),
  card(
    "Open Technical Debt We Own Explicitly",
    "Registry overlap across concepts.yml / laws_deck.yml / panoramic_catalog.yml, Unassigned stewardship roles, background FileProvider worker quirks, episode-08 metadata drift, and 20 GiB SSD headroom.",
    accent: accent_amber,
  ),
)
#v(0.24in)
#card(
  "Full Chronology & Rewatch Queue",
  "Explore all primary essays, 273 video links, and cockpit checklists at /series/studio-workbench/2026-retrospective/. Keep your feedback loops fast, and your code humane.",
  accent: accent_teal,
)
#slide_footer("just3ws.com · Panoramic View Labs · Sole Author: Mike Hall · Verified Dec 31, 2026")
