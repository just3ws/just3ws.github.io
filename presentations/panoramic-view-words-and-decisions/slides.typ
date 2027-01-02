#import "../_theme/digital-patina.typ": *

#set page(
  width: 16in,
  height: 9in,
  margin: (top: 0.55in, bottom: 0.75in, left: 0.75in, right: 0.75in),
  fill: paper-canvas,
  footer: [
    #set text(font: font-mono, size: 11.5pt, fill: ink-muted)
    #grid(
      columns: (1fr, auto),
      [Synthetic voice preview (Chatterbox Turbo conditioned on Mike Hall's voice corpus) · Not a live broadcast recording],
      [just3ws.com · panoramicviewlabs.github.io],
    )
  ],
)
#set text(font: font-sans, size: 23pt, fill: ink-main)
#set par(leading: 0.48em)

#let slide_eyebrow(label) = {
  text(font: font-mono, size: 12pt, weight: "bold", fill: amber-accent, tracking: 0.08em)[#upper(label)]
  v(0.15em)
}

#let slide_title(t) = {
  text(font: font-serif, size: 37pt, weight: "bold", fill: ink-heading)[#t]
  v(0.15em)
  line(length: 100%, stroke: 1.5pt + border-book)
  v(0.25em)
}

#let callout(body, accent: "#0f766e") = {
  box(
    width: 100%,
    fill: paper-card,
    stroke: (left: 4pt + rgb(accent), rest: 1pt + border-book),
    inset: 16pt,
    radius: 4pt,
    body,
  )
}

// Slide 1
#slide_eyebrow[Studio Workbench · Preview Notes · December 31, 2026]
#slide_title[Pushing Past Intuition to Shared Definition]
#v(0.2em)
#callout[
  How decomposing lived production habits into discrete concepts creates shared conceptual scaffolding for human teams and AI collaborators.
]
#v(0.45em)
- *Dec 22–23:* Live Telemetry, 1:1 Boundary Pairs, and Z3 Proofs (`8f9sP3Lqa3E`)
- *Dec 27:* Ruby Fridays and the 94-Card Engineering Laws Deck
- *Dec 28:* Words That Let Us Steer Software Craftsmanship with AI (`teAyPfVm3KM`)
- *Dec 31:* Returning to First Principles Before Today's Rewatch

#pagebreak()

// Slide 2
#slide_eyebrow[First Principles · The Words Gap]
#slide_title[Having the Behavior Before Having the Word]
#v(0.15em)
Years of production work build real instincts long before we have clean names for them:
#v(0.25em)
- You learn to squint past green dashboards and check what happened downstream.
- You ask awkward questions before touching legacy code.
- *The Words Gap:* Without discrete handles, every teammate or AI session rebuilds context from scratch.
#v(0.3em)
#callout(accent: "#8ed8a8")[
  Shared labels are like temperature scales (`70°`): meaningless unless everyone knows the zero point and what the number points to in the system.
]

#pagebreak()

// Slide 3
#slide_eyebrow[Concept 1 · Mutual Awareness Without Forced Uniformity]
#slide_title[Shared Semantic Library & Boundary Objects]
#v(0.15em)
Product, Operations, Engineering, Support, and AI agents hold different pressures and incentives.
#v(0.25em)
#grid(
  columns: (1fr, 1fr),
  gutter: 0.4in,
  callout[
    *Shared Semantic Library* \
    Teams do not have to think alike. They agree on what each term points to in the real system and recognize neighboring definitions.
  ],
  callout(accent: "#8ed8a8")[
    *Boundary Object* \
    A sequence dossier, diagram, or boundary schema that crosses team and AI boundaries without losing precision.
  ],
)
#v(0.35em)
Example: `"Gateway returned HTTP 200"` and `"Checkout settled"` stay distinct facts instead of collapsing into one vague story.

#pagebreak()

// Slide 4
#slide_eyebrow[Concepts 2 & 3 · Paths Through Real Rules]
#slide_title[Actor Journeys & Decision Intersections]
#v(0.15em)
- *Actor Journey (Usage Path):* Follow what a customer, partner webhook, worker, or AI agent tries to finish end to end, rather than starting with static component boxes.
- *Decision Intersection:* Every point where a live path meets validation, permissions, queue locks, feature flags, or state transitions.
#v(0.35em)
#callout(accent: "#b45309")[
  *Conceptual Scaffolding:* Mapping real actor journeys across decision intersections reveals true blast radius and grounds architecture in how the system actually runs.
]

#pagebreak()

// Slide 5
#slide_eyebrow[Concept 4 · What the System Doesn't Tell You]
#slide_title[Survivorship Bias & Absence as Signal]
#v(0.15em)
#callout[
  *Abraham Wald (WWII Bombers):* Do not armor only where bullet holes appear on returning planes. Armor the engines and cockpits where hits kept planes from returning.
]
#v(0.35em)
- HTTP 200 charts, throughput gauges, and passing mocks mostly count survivors.
- If middleware drops a 4 KB cookie before app code executes, error dashboards stay quiet.
- Pairing every *ingress start* with a verified *egress finish* makes missing completions visible as open pairs.

#pagebreak()

// Slide 6
#slide_eyebrow[Teaching Walkthrough · Separating Two Outcomes]
#slide_title[A Tiny Checkout Path in One Boundary]
#v(0.2em)
#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 0.25in,
  callout(accent: "#8ed8a8")[
    *1. Usage Start* \
    Actor submits checkout. \
    `ingress` recorded with `pair_id`.
  ],
  callout(accent: "#b45309")[
    *2. Decision Intersection* \
    Edge gateway answers `HTTP 200`. \
    Do not stop counting here.
  ],
  callout(accent: "#ff8c7a")[
    *3. Dropped Handoff* \
    Ledger step never fires. \
    Unclosed pair exposes the hole.
  ],
)
#v(0.4em)
You did not need larger log volume. You needed separate definitions and an explicit finish check.

#pagebreak()

// Slide 7
#slide_eyebrow[Concept 5 · Checking Reality Across Three Views]
#slide_title[Three-Account Reconciliation]
#v(0.2em)
Keep three separate accounts in view beside one another:
#v(0.25em)
1. *Stated Narrative:* What product specs, runbooks, or stakeholders believe happens.
2. *Implemented Topology:* What the code and tests enforce at decision intersections.
3. *Observed Runtime:* What separated `operational` vs. `control` traces actually emit.
#v(0.35em)
#callout(accent: "#8ed8a8")[
  The gap between any two accounts tells you where a silent drop, stale assumption, or drifted prompt is hiding.
]

#pagebreak()

// Slide 8
#slide_eyebrow[Pre-AI to AI Collaboration]
#slide_title[Why Scaffolding Becomes the Foundation With AI]
#v(0.2em)
#grid(
  columns: (1fr, 1fr),
  gutter: 0.4in,
  callout[
    *Pre-AI Reality* \
    Conceptual scaffolding aligned human silos, slowed tribal-knowledge rot, and exposed blast radius before changing legacy flows.
  ],
  callout(accent: "#b45309")[
    *With AI Collaborators* \
    Models arrive fast with zero institutional memory. Shared definitions and decision maps stop rapid code generation from manufacturing silent drift.
  ],
)
#v(0.35em)
Push past intuition *with* AI: challenge loose phrasing, test candidate definitions, and anchor changes to live boundary evidence.

#pagebreak()

// Slide 9
#slide_eyebrow[Rewatch Prep · Launch Control Cockpit]
#slide_title[Context Driven Out for Today's Live Session]
#v(0.2em)
- *Essay & Concept Notes:* `just3ws.com/2026/12/31/pushing-past-intuition-to-shared-definition.html`
- *Episode Workbench:* `just3ws.com/series/studio-workbench/panoramic-view-words-and-decisions/`
- *Launch Control Cockpit:* `just3ws.com/obs/cockpit/?ep=workbench-panoramic-view-words-and-decisions`
- *Panoramic View Labs Concepts:* `panoramicviewlabs.github.io/concepts/`
#v(0.4em)
#callout(accent: "#8ed8a8")[
  Keep our words clear, our maps tied to real usage paths, and our eyes on what the system isn't telling us.
]
