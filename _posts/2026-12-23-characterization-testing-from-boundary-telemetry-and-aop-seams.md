---
layout: post
title: "Characterization Testing From Boundary Telemetry and AOP Seams"
date: 2026-12-23 17:00:00 -0600
permalink: /2026/12/23/characterization-testing-from-boundary-telemetry-and-aop-seams.html
canonical_url: https://www.just3ws.com/2026/12/23/characterization-testing-from-boundary-telemetry-and-aop-seams.html
ai_assisted: true
human_led: true
source_kind: ai-augmented-human-led
robots: index,follow
sitemap: true
categories: [architecture, observability, testing, panoramic-view]
tags: [characterization-testing, aop, opentelemetry, strangler-fig, phalanx-duel, panoramic-view]
description: "How Michael Feathers' characterization tests combine with AOP join points, shadow Strangler seams, and event-sourced boundary telemetry to pin real system behavior before you change a line of code."
---

Every engineering team hits the same wall when trying to change a live workflow without breaking production: unit tests check isolated helpers inside memory, while real user requests cross middleware, queues, state machines, and third-party APIs. Before you extract a service or trust an AI refactor, you have to answer a simpler question: **what does this system actually do today?**

Back during our Tuesday [Geekfest@OMF curriculum sessions](/2026/11/27/geekfest-at-omf-part-2-a-practical-curriculum-for-working-engineers.html), we revisited [Michael Feathers'](https://michaelfeathers.silvrback.com/) definition from [*Working Effectively with Legacy Code*](https://www.informit.com/store/working-effectively-with-legacy-code-9780131177055) (Prentice Hall, 2004, ISBN `0-13-117705-2`): a **characterization test** preserves what the running system *actually produces* rather than asserting against a wish list, so any future change surfaces immediately. Across years of `.NET`, Rails, OpenTelemetry, and [Phalanx Duel](/2026/10/20/phalanx-duel-make-the-rules-legible-scmc-presentation-and-game-architecture.html) work, pairing that habit with [Aspect-Oriented Programming (AOP)](https://doi.org/10.1007/BFb0053381) seams and structured boundary telemetry solved the hardest part: getting honest behavior capture across boundaries you cannot hold in one function call.

---

## 1. Why Characterization Needs a Seam First

Feathers also defined a **seam** as a place where you can alter behavior without editing code in that spot. Without a clean seam, writing a characterization test around legacy logic stalls because you have to drag half an application context into test setup.

Over two decades of production work documented in [From Runtime Logs and 2009 AOP to OpenTelemetry and Panoramic View Labs](/2026/12/22/from-runtime-logs-and-aop-to-panoramic-view-labs.html), that boundary evolved through four concrete implementations:

1. **Compile-time join points (`2009` `.NET`):** [Post#](https://postsharp.net/) (`OnMethodBoundaryAspect`, created by Gaël Fraiteur, rooted in [Kiczales et al., ECOOP '97](https://doi.org/10.1007/BFb0053381)) wrapped entry, exit, duration, and exception paths cleanly ([2009 Post# syntax writeup](/2009/12/27/clean-aop-using-post-multicast-syntax.html)).
2. **Stream and HTTP pipeline filters (`2010` `.NET`):** [`HttpModule` and `HttpResponse.Filter` seams](/2010/01/15/playing-with-httpmodules-httpresponse-filters-and-streams-in-net.html) proved that network and serialization edges hold context invisible inside inner domain methods.
3. **Dynamic wrappers in monoliths (`Ruby` / `Rails`):** Rack middleware and `Module#prepend` intercepted cross-service calls and caught middleware drops such as the [4% cookie-overflow defect](/2026/08/30/hunting-the-4-percent-defect-rails-cookie-overflow.html) before application handlers ran.
4. **Explicit composable TypeScript aspects (`Phalanx Duel`):** Rather than implicit bytecode magic, `withRouteAspect` in `server/src/http-aspect.ts` wraps Fastify routes at one shared seam that handles tracing spans, fail-closed `503` DB guards, and `401` auth rejection while route bodies remain clean.

Once every critical flow enters and exits through an explicit seam (`ingress` paired 1:1 to `egress` or `error`), you already have the exact observation hook needed for characterization testing.

---

## 2. Three Ways Boundary Telemetry Drives Characterization

Traditional golden-master tests capture stdout or one database row. When you treat structured OpenTelemetry and boundary events (`panoramic.event.v1`) as your capture format, you gain three progressively stronger ways to pin system behavior.

### Level A: Hash-Pinned Action Logs and Deterministic Replay

In [Phalanx Duel](https://github.com/phalanxduel/phalanxduel), completed matches expose `GET /api/matches/:id/actions` and `GET /api/matches/:id/replay?step=N`. Every recorded move carries `sequenceNumber`, normalized input payload, `stateHashBefore`, and `stateHashAfter` (verified in `server/tests/match-replay-api.test.ts`).

That action stream acts as a durable characterization ledger: replay the exact recorded actions after changing combat, reinforcement, or validation code, and any mismatch in `stateHashAfter` proves behavioral drift down to the exact turn.

### Level B: Reconstructing State Strictly From Telemetry Folds

Sometimes you do not own the legacy engine's internal serializer, or you want to characterize behavior across *multiple layers* (`client -> actor gate -> engine -> ledger`) together.

In our companion note on [deriving a game board and bot decisions from layer telemetry](/2026/12/23/deriving-a-game-board-and-bot-decisions-from-layer-telemetry.html), [the `/phalanx/` live workbench](https://panoramicviewlabs.github.io/phalanx/) folds `682` ordered telemetry records from blank `2x4` boards without touching server memory. Because boundaries carry domain payloads (`gridIndex`, `incomingDamage`, `lpAfter`, `destroyed`, and pre-commit `bot.decision` candidates), folding the recorded telemetry stream becomes an end-to-end characterization check: if future changes break phase brackets, turn ownership, combat cascade math, or `ILLEGAL_ACTION` rejection, the derived board diverges visibly.

### Level C: Shadow Routing Inside a Strangler Fig Seam

For legacy monoliths that lack pure deterministic seeds, you cannot replay offline on day one. Instead, you wrap the AOP or gateway seam (`cohort = "control"` for synthetic runs or dark-launched shadow compares), keep the legacy system authoritative, and run the candidate replacement beside it via [Martin Fowler's Strangler Fig pattern](https://martinfowler.com/bliki/StranglerFigApplication.html) ([System Cartography Part 4](/ai/2026/08/20/system-cartography-part-4-finding-the-seam-and-the-strangler-fig/)).

Comparing structured boundary pairs (`panoramic.boundary.pair_id`) between the legacy path and shadow candidate surfaces two silent failures standard unit suites miss:

- **Accidental open pairs:** One branch forgets to emit `egress` or drops out in middleware before closing its pair (`is_closed = false`).
- **Outcome or latency drift:** Both branches finish, yet error codes, gate waits, or downstream mutations diverge.

---

## 3. Keeping Synthetic Checks Out of Production Baselines

Teams often avoid running characterization probes against realistic staging or production topologies because test runs pollute operational dashboards and P95 alerts.

The rule across [Panoramic View](/panoramic-view/) and [Panoramic View Labs](https://panoramicviewlabs.github.io/) prevents that pollution by birth-marking every signal with `panoramic.cohort`:

| Signal Purpose | Cohort Value | Why Separate |
|---|---|---|
| Live customer or production traffic | `operational` | Measures real SLO baselines; empty windows render `NO DATA` rather than green badges |
| Replay suites, chaos drills, shadow probes | `control` | Exercises real boundary wiring safely while quarantined from customer metrics |

When you quarantine characterization and chaos drills under `cohort = "control"`, engineers can keep continuous behavioral checks active without crying wolf on operational latency charts.

---

## 4. From "What Does It Do?" to "Did It Keep Its Promise?"

Feathers emphasized a crucial boundary: a characterization test tells you **what the code does**, not **whether the code is right**. A ten-year-old bug gets locked in just as faithfully as intended logic.

Pairing boundary telemetry with `panoramic.catalog.v1` **narrative contracts** ([Agent Sensemaking Guide](https://panoramicviewlabs.github.io/sensemaking/)), grounded in Stafford Beer's POSIWID dictum (*"the purpose of a system is what it does"*, *The Heart of Enterprise*, 1979) and [OpenTelemetry trace propagation](https://www.w3.org/TR/trace-context/), closes that second half. By recording explicit expectations (`stated_purpose`, `promise`, `consequence_if_broken`, `acceptable_interrupts`) alongside runtime signals (`panoramic.narrative.ref`), both human reviewers and agents like Pavel can ask two distinct questions before modifying code:

1. **Characterization question:** *Did my edit preserve every existing transition and SHA-256 boundary outcome under replay?*
2. **Posiwid tension question:** *If the code reliably does X today, does X actually satisfy the business promise, or have we been preserving silent drift?*

### Primary Sources and Original Authors

- **Characterization Tests &amp; Seams:** Michael C. Feathers, [*Working Effectively with Legacy Code*](https://www.informit.com/store/working-effectively-with-legacy-code-9780131177055) (Prentice Hall, 2004, ISBN `0-13-117705-2`) and [Michael Feathers' essays](https://michaelfeathers.silvrback.com/).
- **Aspect-Oriented Programming (AOP) &amp; Post#:** Gregor Kiczales et al., ["Aspect-Oriented Programming"](https://doi.org/10.1007/BFb0053381) (ECOOP '97, Springer LNCS Vol. 1241, DOI `10.1007/BFb0053381`); Gaël Fraiteur's [PostSharp](https://postsharp.net/).
- **Strangler Fig &amp; Conway's Law:** Martin Fowler, [Strangler Fig Application](https://martinfowler.com/bliki/StranglerFigApplication.html) (2004); Melvin E. Conway, ["How Do Committees Invent?"](https://www.melconway.com/Home/Conways_Law.html) (*Datamation*, April 1968).
- **Distributed Tracing Standards:** [W3C Trace Context Specification](https://www.w3.org/TR/trace-context/) (`traceparent` / `tracestate`) and [OpenTelemetry Traces Concepts](https://opentelemetry.io/docs/concepts/signals/traces/).
- **Cybernetics / POSIWID &amp; Formal Checks:** Stafford Beer, *The Heart of Enterprise* (John Wiley &amp; Sons, 1979) and University of Valladolid address (2001); Leonardo de Moura and Nikolaj Bjørner, [Z3 Theorem Prover](https://github.com/Z3Prover/z3).

### Further Reading and Runnable Labs

- **Reading Map Across Repos:** [Lineage &amp; Further Reading on Panoramic View Labs](https://panoramicviewlabs.github.io/lineage/)
- **Live Layer Telemetry Demo:** [Phalanx Duel 4-Layer Telemetry &amp; Derived 2x4 Board](https://panoramicviewlabs.github.io/phalanx/)
- **Legacy Seam &amp; Cartography Foundations:** [AOP Diagnostic Lens](/ai/2026/08/20/system-cartography-part-3-aop-as-a-diagnostic-lens/), [Strangler Fig Seams](/ai/2026/08/20/system-cartography-part-4-finding-the-seam-and-the-strangler-fig/), and [System as a Complicated Machine](/panoramic-view/system-as-machine/)
- **Bare-Metal OpenTelemetry Lab:** [Zero-SDK Cookbook](https://panoramicviewlabs.github.io/cookbook/) and `make proof-lab` inside [`panoramicviewlabs/spec`](https://github.com/panoramicviewlabs/spec)
