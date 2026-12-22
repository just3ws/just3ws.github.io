---
layout: post
title: "From Runtime Logs and 2009 AOP to OpenTelemetry and Panoramic View Labs"
date: 2026-12-22 14:50:00 -0600
permalink: /2026/12/22/from-runtime-logs-and-aop-to-panoramic-view-labs.html
canonical_url: https://www.just3ws.com/2026/12/22/from-runtime-logs-and-aop-to-panoramic-view-labs.html
ai_assisted: true
human_led: true
source_kind: ai-augmented-human-led
robots: index,follow
sitemap: true
categories: [architecture, observability, panoramic-view]
tags: [panoramic-view, opentelemetry, aop, logging, postsharp, geekfest, scmc]
description: "Tracing a long causal chain: how slow lessons from 2009 .NET logs, HttpModules, and PostSharp AOP seams forced better questions about legacy systems, peer learning rooms, OpenTelemetry, and bare-metal proofs."
---

These notes trace a causal chain that took years of trial, error, and shared work to settle. None of the ideas in [Panoramic View](/panoramic-view/) or [Panoramic View Labs](https://panoramicviewlabs.github.io/) arrived fully formed. Each step came from hitting a limit in an earlier attempt and asking why teams still struggled to see what a system was actually doing at runtime.

## 1. Early Logs, Distributed .NET Systems, HttpModules, and 2009 PostSharp AOP

Before formal observability tools existed in my stack, trying to see what distributed software was doing in production meant piecing together ad hoc clues across process and machine boundaries:

- **Precursor `.NET` inventory locking and message tracing (`2005–2008`)**: At TicketsNow, coordinating distributed EventInventory broker clients behind NAT firewalls ([NStun](/2026/09/02/the-skunkworks-lab-real-time-inventory/)) and bridging `WatiN` toward Ruby `Watir`, alongside early notes on [logging from installers (`2007`)](/2007/07/16/know-what-s-cool-blogging-from-your-installer-is-cool.html), [sequence diagrams (`2008`)](/2008/07/31/cool-tool-quick-sequence-diagram-editor.html), [asynchronous message handling (`2008`)](/2008/08/28/coffee-donuts-and-asynchronous-message-handling.html), and giving my first Chicago Alt.NET talk (`Nov 2008`), exposed how blind systems are when business flow and runtime diagnostics live in separate worlds.
- **Compile-time join points (`2009`)**: In [Clean AOP using Post# Multicast Syntax](/2009/12/27/clean-aop-using-post-multicast-syntax.html) and my [Introduction to AOP with PostSharp](/videos/mike-hall-introduction-to-aop-with-postsharp/), `OnMethodBoundaryAspect` and multicast weaving showed that cross-cutting observation could attach cleanly around entry, exit, duration, and failure instead of cluttering business logic with scattered log calls.
- **Stream-level pipeline observation (`2010`)**: In [Playing with HttpModules, HttpResponse.Filters and Streams in .NET](/2010/01/15/playing-with-httpmodules-httpresponse-filters-and-streams-in-net.html), moving inspection into request and response filters confirmed that pipeline boundaries are where system-wide context belongs.

Writing those retrospectives much later in [From PostSharp to Modern Observability](/ai/2026/08/20/from-postsharp-to-modern-observability-what-aop-taught-us/) and [AOP as the Bridge Between OpenTelemetry and the Strangler Fig](/ai/2026/09/01/aop-opentelemetry-strangler-fig/) made the continuity explicit: join points in 2009 were an early vocabulary for what distributed tracing spans try to capture across process boundaries.

## 2. System Cartography Across Rails, Queues, and Mainframes

Years later inside long-lived Ruby on Rails platforms, local AOP seams were no longer enough because one request crossed browsers, monolith controllers, MuleSoft gateways, background queues, and mainframe backends. Extending the same non-invasive boundary idea via `Module#prepend`, Rack middleware, and W3C `traceparent` headers ([System Cartography Part 3](/ai/2026/08/20/system-cartography-part-3-aop-as-a-diagnostic-lens/) and [Rolling Out OpenTelemetry in the Real World](/ai/2026/08/30/rolling-out-opentelemetry-in-the-real-world/)) grew directly out of missing links in production.

The [4% digital application drop](/2026/08/30/hunting-the-4-percent-defect-rails-cookie-overflow.html) was one clear teacher: HTTP 200 metrics looked healthy while cookies exceeding 4 KB caused silent middleware drops before error handlers ran. Reconciling assumptions against runtime traces there planted the core rule of comparing intended policy, implemented code, and observed behavior. Listening at [KubeCon NA 2023](/ai/2026/08/21/kubecon-na-2023-field-retrospective-observability-finops/) reinforced the same lesson around CI/CD pipelines and structured logging: every workflow stage benefits from explicit causal identity.

## 3. Shared Learning Rooms: SCMC, Geekfest@OMF, and the OTel WG

Another limit surfaced repeatedly: isolated tooling never solves a cross-team blind spot. Long before observability tooling, launching the McHenry Cloud Developer's Group with Ryan Gerry in late 2009 and co-founding [Software Craftsmanship McHenry County (SCMC)](/2026/08/17/software-craftsmanship-mchenry-county-a-retrospective.html) with Ryan Gerry and Jim Suchy in 2010, alongside Obtiva's Tuesday Geekfest and recording [UGtastic](/interviews/), showed how much engineering clarity depends on open, low-ego rooms where people compare notes honestly.

Inside OneMain Financial, bringing that peer-room format to telemetry took three gradual stages ([Geekfest@OMF Part 4](/2026/11/27/geekfest-at-omf-part-4-from-brown-bag-to-community-of-practice-and-handoff.html)):

1. **Geekfest@OMF (`Nov 2022–Feb 2024`)**: Weekly brown-bag rooms where small scratch experiments removed team defensiveness, from a minimal Rails app sending OTLP spans to port `4318` on September 12, 2023 to rehearsing an SCMC talk (*"From Monitoring to Observability with OpenTelemetry"*) on February 13, 2024 ([Part 3](/2026/11/27/geekfest-at-omf-part-3-local-first-ai-and-opentelemetry-demos.html)).
2. **OpenTelemetry Working Group (`Apr 2024–Sep 2025`)**: A shared cross-lane forum (122 invited, 40+ active engineers across six lanes) working under a plain-language one-page Code of Conduct so anyone could ask basic tracing questions without title barriers.
3. **Transition to Permanent Ownership (`Sep 12, 2025`)**: Handing stewardship to two dedicated full-time roles and three permanent working groups once shared patterns held on their own.

Each stage exposed what was still missing between teams: shared words for synthetic vs. real traffic, open vs. closed boundaries, and explicit proof when changes shipped.

## 4. Deterministic Boundaries, Pavel (`PVL`), and the Proof & Teaching Lab

Writing deterministic software with non-deterministic AI tools forced the final piece of this chain. In my September 15, 2026 SCMC talk [Phalanx Duel: Make the Rules Legible](/2026/10/20/phalanx-duel-make-the-rules-legible-scmc-presentation-and-game-architecture.html) and in [building deterministic audio tools under the high-tension wires](/ai/2026/10/12/under-the-high-tension-wires-building-deterministic-tools-from-nondeterministic-systems/), probabilistic agents accelerate hypothesis generation only when bounded by strict, machine-checked contracts. Inside **Panoramic View Labs** (`PVL`, pronounced *"Pavel"*, which also names the **Pavel** specialist agent running on `zdots`), non-deterministic exploration stays separated from deterministic verification: agents explore and emit structured proposals, while schemas, replay hashes, Z3 proofs, and runtime collectors verify truth.

**Panoramic View Labs** ([panoramicviewlabs.github.io](https://panoramicviewlabs.github.io/)) exists to hold those slow lessons in one open place: plain semantic conventions (`panoramic.*`), Draft 2020-12 schemas, thin adapters (`Go`, `TypeScript`, `Python`, `Ruby`, `Shell`, `PostgreSQL`), and no requirement to buy into custom libraries when stock OpenTelemetry suffices.

Heavy container rigs often hide simple mechanics behind infrastructure setup, so containerized demos (`PVL-014`) remain pinned while the active learning path stays bare-metal in the **[4-Stage Proof & Teaching Lab](https://github.com/panoramicviewlabs/spec/tree/main/examples/proof-lab)** (`make proof-lab`):

1. **Time-to-First-Trace (`cohort=control`)**: Time a basic `control` trace reaching a local collector and stamp the exercise gate (`panoramic.gate.v1`).
2. **Silent Drop Boundary Drill**: Compare an unclosed `ingress` drop (`closed=false` in `panoramic.v_boundary_pairs`) against a paired remediation (`closed=true`) plus the Z3 silent-drop check (`unsat`).
3. **Zero-Lock-In Stock OpenTelemetry**: Send pure Python-stdlib OTLP JSON without importing any `panoramic-*` SDK, then project it via `panoramic otel-project` into `panoramic.v_run_waterfall`.
4. **Schema Conformance and Portable Viewer**: Check every envelope against Draft 2020-12 schemas and inspect both cohorts inside the [PVL Live Evidence Viewer](https://panoramicviewlabs.github.io/viewer/).

For the broader mapping approach and references, see [Panoramic View](/panoramic-view/), [Experiments on Panoramic View Labs](https://panoramicviewlabs.github.io/experiments/), and [System as a Complicated Machine](/panoramic-view/system-as-machine/).
