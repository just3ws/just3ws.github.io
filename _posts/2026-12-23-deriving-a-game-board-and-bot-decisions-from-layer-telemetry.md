---
layout: post
title: "Deriving a Game Board and Bot Decisions Purely From Telemetry Across Layers"
date: 2026-12-23 16:30:00 -0600
permalink: /2026/12/23/deriving-a-game-board-and-bot-decisions-from-layer-telemetry.html
canonical_url: https://www.just3ws.com/2026/12/23/deriving-a-game-board-and-bot-decisions-from-layer-telemetry.html
ai_assisted: true
human_led: true
source_kind: ai-augmented-human-led
robots: index,follow
sitemap: true
categories: [architecture, observability, panoramic-view, games]
tags: [panoramic-view, phalanx-duel, opentelemetry, mcts, event-sourcing, state-machines]
description: "How structured gameplay payloads, pre-commit MCTS bot decision signals, and nested phase boundaries reconstruct a live Phalanx Duel 2x4 board and surface stated narrative tension purely from layer telemetry."
---

Most observability tools show you logs and HTTP status codes while forcing you to open a separate database console to understand what domain state the software actually produced. Even when every endpoint returns `200 OK`, telemetry rarely lets an operator, reviewer, or AI agent answer a basic question: **can we derive the shape of the system directly from the signals pulsing across its layers?**

On [Panoramic View Labs](/panoramic-view/), we built a live answer using [Phalanx Duel](/2026/10/20/phalanx-duel-make-the-rules-legible-scmc-presentation-and-game-architecture.html): the **[Live 4-Layer Phalanx Pipeline &amp; Telemetry-Derived Board](https://panoramicviewlabs.github.io/phalanx/)**.

Instead of reading a cached `GameState` snapshot from memory, the browser view starts with **two completely blank `2x4` player formations** and reconstructs Lifepoints, active turn ownership, card placements, combat carryover damage, destroyed slots, and Monte Carlo Tree Search (MCTS) bot intent strictly by folding the telemetry stream in order.

---

## 1. Two Small Changes That Unlock Event-Sourced Observability

Inspecting [Phalanx Duel's server observability seam](https://github.com/phalanxduel/phalanxduel) revealed a common production blind spot: the engine emitted lifecycle events (`game.phase.start`, `game.deploy`, `game.combat.step`, `game.phase.end`) wrapped inside paired `MatchActor` boundaries (`engine.*.ingress` and `engine.*.egress`), yet two critical contexts were missing from `panoramic.jsonl`:

1. **Event payloads stopped at the mapper boundary:** `buildPanoramicTurnRecords` mapped `event.name` cleanly, but omitted `event.payload` (`gridIndex`, `card`, `incomingDamage`, `absorbed`, `overflow`, `hpAfter`, `lpAfter`, `destroyed`). You could see *that* a deploy or combat step ran, not *where* on the board it landed.
2. **Bot decisions were invisible until after state commit:** `MatchActor` invoked `computeBotAction` using a seeded MCTS rollout budget (`veteran`, `champion`, etc.), then immediately dispatched the chosen action. An observer could not separate bot heuristic intent from authoritative state resolution inside the pipeline.

Adding `payload` pass-through in `server/src/observability/panoramic.ts` and emitting an explicit pre-commit `bot.decision` record (`strategy`, `mctsIterations`, `turnSeed`, `chosenAction`) in `server/src/match-actor.ts` closed both gaps without altering a single rule of deterministic combat math.

---

## 2. Running a Real 25-Turn Match and Folding the Telemetry

To test the pattern against live engine execution rather than static mock data, we ran `MatchActor` + `computeBotAction` across 25 live turns pitting **P0 MCTS Veteran (`120` iterations)** against **P1 MCTS Champion (`180` iterations)**, injecting one intentional out-of-turn action in `AttackPhase` to trigger the `validateAction` guard (`ILLEGAL_ACTION`).

The live `ZDOTS_APP_LOG` capture yielded **682 telemetry records**:
- `202` `game.phase.start` and `202` `game.phase.end` phase brackets
- `60` `bot.decision` signals captured before `MatchActor` dispatch
- `35` `game.combat.step` cascade records plus `22` `game.combat.attack.resolved` boundaries
- `18` `game.reinforce.action` and `16` `game.deploy` pairs
- `1` `match.bootstrap` envelope and `1` `engine.action.rejected` gate interrupt

When [the `/phalanx/` visualizer](https://panoramicviewlabs.github.io/phalanx/) folds those `682` records in order (`deriveBoardStateFromTelemetry(events, cursor)`), the reconstructed terminal state matches the authoritative engine (`P1 LP=20`, `P0 LP=17`, `16` occupied `2x4` board slots, `3` destroyed cards) without ever peeking at internal engine objects.

---

## 3. Four Layers in Motion + Nested Playthrough Phases

Every tick across the playthrough coordinates four synchronized perspectives:

1. **Running Pipeline Strip (`6` Stages):** `WS Bootstrap -> Bot / Client -> Actor Gate -> Engine Cascade -> Hash Chain (state_hash_before -> state_hash_after) -> PVL Sink`. When the out-of-turn packet hits `validateAction`, stage 3 illuminates crimson (`ILLEGAL_ACTION`) while SHA-256 board state hashes remain unchanged.
2. **Layer Pulse Topology (`L1` to `L4`):** Watches packets traverse **L1 Client / Bot Brain**, **L2 MatchActor &amp; Gate**, **L3 Engine &amp; Combat Math**, and **L4 Ledger &amp; PVL Sink (`panoramic.event.v1`)**.
3. **Telemetry-Derived `2x4` Board (`P1` Top vs. `P0` Bottom):** Front Row (`0..3`) and Back Row (`4..7`) update strictly from folded events up to the timeline cursor, drawing cyan targeting halos when `bot.decision` selects a column prior to commit.
4. **Nested Phase Waterfall:** Expands `Match -> Turn -> Phase Start / End -> Bot Decision / Combat Step` so stepping backward un-folds the board and stepping forward re-derives every card and Life Point change.

---

## 4. From Signal Mechanics to Stated Narrative Tension

Deriving what the board looks like solves the *mechanical* half of understanding a distributed system. What remained was linking telemetry back to **why the workflow exists**.

Alongside the Phalanx playthrough, [Panoramic View Labs `spec`](https://github.com/panoramicviewlabs/spec) and [the Live Portable Evidence Viewer](https://panoramicviewlabs.github.io/viewer/?preset=comparison) now pair `panoramic.catalog.v1` **narrative contracts** (`stated_purpose`, `promise`, `consequence_if_broken`, `acceptable_interrupts`, `dialogue_prompt`) with lightweight runtime pointers (`panoramic.narrative.ref` and `panoramic.narrative.tension`). Instead of just alerting that `open=1`, an agent such as Pavel can reason in plain English about the gap between **what a process promised to guarantee** (`broken_promise`, `unaccounted_delay`, `silent_drift`, `stale_narrative`) and **what its signals actually prove**.

Explore the live interactive demo directly at [panoramicviewlabs.github.io/phalanx/](https://panoramicviewlabs.github.io/phalanx/), watch the [16:9 Walkthrough on YouTube](https://youtu.be/PY3MDLjjV0A) or the [9:16 Vertical Short](https://youtube.com/shorts/zmAAIAcNEX8), trace historical context in [From Runtime Logs and 2009 AOP to OpenTelemetry and Panoramic View Labs](/2026/12/22/from-runtime-logs-and-aop-to-panoramic-view-labs.html), or replay the full narrative walkthrough inside [the Blinkenlights Series](https://panoramicviewlabs.github.io/series/).
