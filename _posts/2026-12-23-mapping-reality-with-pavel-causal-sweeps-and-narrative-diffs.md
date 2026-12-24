---
layout: post
title: "Mapping Reality With Pavel: Causal Sweeps, Narrative Contracts, and Season 2 Labs"
date: 2026-12-23 20:05:00 -0600
permalink: /2026/12/23/mapping-reality-with-pavel-causal-sweeps-and-narrative-diffs.html
canonical_url: https://www.just3ws.com/2026/12/23/mapping-reality-with-pavel-causal-sweeps-and-narrative-diffs.html
ai_assisted: true
human_led: true
source_kind: ai-augmented-human-led
robots: index,follow
sitemap: true
categories: [architecture, observability, panoramic-view]
tags: [panoramic-view, pavel, opentelemetry, z3, phalanx-duel, media-pipeline, dfg]
description: "Closing the Wave 5-6 loop across media-pipeline, ztranscribe, zdots, and Phalanx Duel with dead-man timeout sweeping, composable narrative assumptions, panoramic diff, and Season 2 labs."
---

Across the past few essays, each layer of [Panoramic View](/panoramic-view/) solved one piece of the visibility puzzle. Aspect-Oriented Programming seams exposed runtime boundaries, characterization replay pinned what legacy paths actually do, and 4-layer event folds reconstructed game boards purely from telemetry.

Wave 5 and Wave 6 in [Panoramic View Labs](https://panoramicviewlabs.github.io/) close the loop between **what processes promise** and **what live runs prove**, packaged into four bare-metal runnable labs in [Season 2 (`make season-2`)](https://panoramicviewlabs.github.io/series/).

---

## 1. Processes Compose Like Traces and Spans

Real engineering workflows rarely live in one function or service. Inside [media-pipeline](https://github.com/just3ws/media-pipeline/blob/main/config/panoramic_catalog.yml) and [Phalanx Duel](https://github.com/phalanxduel/phalanxduel), processes compose recursively just like traces, spans, and child spans:

1. **Root Workflow (`journey_id`):** `workflow/media-publication.v3` tracks one recording from queue scan to archive closeout; `workflow/match-lifecycle` tracks one duel from socket join to replay ledger.
2. **Composed Sub-Processes (`parent_run_id` / `composes`):** `media-publication.v3` invokes `workflow/ztranscribe.v1` synchronously for fast captions (Path A) and asynchronously for 10-stage canonical distillation (Path B). `match-lifecycle` composes `match-bootstrap`, `turn-action`, `combat-resolution`, and `route-aspect`.
3. **Decision Gates (`parent_asset_id` / `evaluates`):** Leaf gates (`gate/profanity-confidence`, `gate/profanity-bleep`, `gate/validate-action`) decide whether work continues cleanly, pauses in an expected hold (`review_hold`, `quota_hold`), or fails closed (`ILLEGAL_ACTION`, `publication.profanity_bleep_error`).

To let engineers and coding agents like **Pavel** state what each node in that tree exists to do, [`panoramic.catalog.v1`](https://panoramicviewlabs.github.io/schemas/panoramic.catalog.v1.schema.json) now pairs `stated_purpose` (reasons) and `promise` (goals) with optional `assumptions`, `non_goals`, `parent_asset_id`, and `composes`. When runtime signals diverge, Pavel checks both whether the code broke its promise and whether an upstream host or quota assumption stopped holding.

---

## 2. Sweeping Silent Hangs and Diffing Real Telemetry

Waiting only for explicit exceptions fails whenever a worker hits OOM kill or drops mid-handoff before its `finally` handler runs.

Running `panoramic sweep` and the new `panoramic diff` command across our live fixtures and apps surfaces concrete gaps immediately:

- **Proof Lab Timeout Closure:** Running `panoramic sweep` against the unclosed `pair-lab-drop` ingress record emits an idempotent `boundary.dead_man_timeout` (`interrupt.kind = timeout`) record, then reports zero remaining open pairs on re-sweep.
- **Media Pipeline Catalog & Live Runs:** `./bin/mp panoramic catalog` now validates `15` assets anchored to exact source lines under `narrative/media-pipeline-root`, directly alongside live completed canonical runs (`ztranscribe.v1`).
- **Phalanx Duel Conformance Diff:** Running `panoramic diff` against Phalanx Duel's `682`-event playthrough stream confirmed `shadow_paths=0` while catching the single unclosed `boot-7e65fa5a9be6` bootstrap ingress and stale pre-`narrative_ref` checkpoint coverage.

---

## 3. Reading Map: The 7-Part Mapping Reality With Pavel Arc

Every piece of this curriculum links directly from [`/lineage/` on Panoramic View Labs](https://panoramicviewlabs.github.io/lineage/) and [System as a Complicated Machine](/panoramic-view/system-as-machine/):

1. **Origins in Logs & AOP Seams:** [From Runtime Logs and 2009 AOP to OpenTelemetry and Panoramic View Labs](/2026/12/22/from-runtime-logs-and-aop-to-panoramic-view-labs.html)
2. **Hunting the Silent Middle Drop:** [Restoring a Hidden 4% of Customer Applications](/2026/08/30/hunting-the-4-percent-defect-rails-cookie-overflow.html) and [With vs. Without Panoramic View](https://panoramicviewlabs.github.io/with-vs-without/)
3. **Characterization & Shadow Seams:** [Characterization Testing From Boundary Telemetry and AOP Seams](/2026/12/23/characterization-testing-from-boundary-telemetry-and-aop-seams.html)
4. **System Cartography (Parts 1–6):** [The Executive Legibility Gap](/ai/2026/08/20/system-cartography-part-1-the-executive-legibility-gap/) through [Finding the Seam (Strangler Fig)](/ai/2026/08/20/system-cartography-part-4-finding-the-seam-and-the-strangler-fig/)
5. **Reconstructing State From Signals:** [Deriving a Game Board and Bot Decisions Purely From Telemetry Across Layers](/2026/12/23/deriving-a-game-board-and-bot-decisions-from-layer-telemetry.html) and [`/phalanx/` Live](https://panoramicviewlabs.github.io/phalanx/)
6. **Gear-Ratio Sampling & 4D Queries:** [4D Query & Sampling Lab](https://panoramicviewlabs.github.io/mapper/)
7. **Causal Sweeps, Narrative Contracts & Conformance Diffs:** This guide + [Season 2 Runnable Labs](https://panoramicviewlabs.github.io/series/#season-2) (`make season-2` in [`panoramicviewlabs/spec`](https://github.com/panoramicviewlabs/spec))

---

## 4. Primary Sources

- **Distributed Tracing:** [W3C Trace Context](https://www.w3.org/TR/trace-context/) and [OpenTelemetry Traces Concepts](https://opentelemetry.io/docs/concepts/signals/traces/).
- **Legacy Seams & Characterization:** Michael C. Feathers, [*Working Effectively with Legacy Code*](https://www.informit.com/store/working-effectively-with-legacy-code-9780131177055) (Prentice Hall, 2004, ISBN `0-13-117705-2`) and [Martin Fowler's Strangler Fig](https://martinfowler.com/bliki/StranglerFigApplication.html).
- **Cybernetics & Verification:** Stafford Beer, *The Heart of Enterprise* (Wiley, 1979) and [Z3 Theorem Prover](https://github.com/Z3Prover/z3).
