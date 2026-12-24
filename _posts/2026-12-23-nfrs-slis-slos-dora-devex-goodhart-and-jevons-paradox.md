---
layout: post
title: "NFRs, SLIs, SLOs, OKRs, DORA, and DevEx: Goodhart's Law and Jevons Paradox"
date: 2026-12-23 20:10:00 -0600
permalink: /2026/12/23/nfrs-slis-slos-dora-devex-goodhart-and-jevons-paradox.html
canonical_url: https://www.just3ws.com/2026/12/23/nfrs-slis-slos-dora-devex-goodhart-and-jevons-paradox.html
ai_assisted: true
human_led: true
source_kind: ai-augmented-human-led
robots: index,follow
sitemap: true
categories: [architecture, observability, panoramic-view, sre]
tags: [sre, slo, dora, devex, okr, kpi, goodhart, jevons-paradox, panoramic-view]
description: "How NFRs, SLIs, SLOs, SLAs, KPIs, OKRs, DORA, and DevEx fit together on one shared telemetry model, and why Goodhart's Law and Jevons Paradox break dashboards without cohort and narrative discipline."
---

Engineering teams drown in three-letter acronyms: **NFRs**, **SLIs**, **SLOs**, **SLAs**, **KPIs**, **OKRs**, **DORA**, and **DevEx**. Without a shared runtime model underneath them, teams argue over dashboard colors while silent workflow failures keep hurting users.

The cure is understanding what each layer actually measures, how they connect inside [Panoramic View Labs](https://panoramicviewlabs.github.io/), and two classic laws that punish careless metrics: **Goodhart's Law** and **Jevons Paradox**.

---

## 1. The Operational Measurement Stack: NFR, SLI, SLO, and SLA

In [Google's *Site Reliability Engineering* book (Chapter 4)](https://sre.google/sre-book/service-level-objectives/), reliability targets stack cleanly from expectation to consequence:

1. **NFR (Non-Functional Requirement):** A quality attribute a system must uphold beyond raw features, such as latency, auditability, durability, or data isolation.
2. **SLI (Service Level Indicator):** A concrete, quantitative measurement of runtime behavior (such as successful 1:1 closed boundary pairs divided by eligible ingresses).
3. **SLO (Service Level Objective):** A calibrated target window for an SLI. Inside [`panoramic.slo.v1`](https://panoramicviewlabs.github.io/semconv/), an SLO stays in `calibration` or `insufficient_data` until real `operational` sample counts cross `minimum_samples`, refusing to invent health out of thin traffic.
4. **SLA (Service Level Agreement):** An explicit promise with contractual or user-facing remedies if an SLO breaches sustainably.

Separating synthetic drills (`cohort = "control"`) from customer traffic (`cohort = "operational"`) keeps every SLI honest. Never let smoke tests disguise an empty window as green availability.

---

## 2. Strategy and Delivery: KPIs, OKRs, DORA, and DevEx

Runtime SLOs tell you whether the machine kept its promise today. Strategy and delivery frameworks tell you whether the team can sustain and evolve it cleanly:

- **KPI (Key Performance Indicator):** Ongoing operational health meters tied to enduring outcomes, such as cost per verified outcome or unclosed drop rate.
- **OKR (Objectives and Key Results):** Originated as Intel's iMBOs in Andy Grove's *High Output Management* (1983) and popularized as OKRs by John Doerr in *Measure What Matters*. An Objective sets directional change; Key Results bind measurable evidence to prove progress.
- **DORA Metrics ([dora.dev](https://dora.dev/)):** Four empirically grounded software delivery indicators: deployment frequency, lead time for changes, change failure rate, and failed deployment recovery time (joined more recently by deployment rework rate).
- **DevEx ([ACM Queue: *DevEx: What Actually Drives Productivity*](https://queue.acm.org/detail.cfm?id=3595878), Noda, Storey, Forsgren & Greiler, 2023):** Focuses directly on what engineers experience: **feedback loops**, **cognitive load**, and **flow state**.

In [Gates and Waits](https://panoramicviewlabs.github.io/gates-and-waits/) and [System as a Complicated Machine](/panoramic-view/system-as-machine/), machine SLOs and DORA/DevEx share one grammar. Every pull request, CI build, review hold, and deploy carries machine-stamped work duration (`duration_ms`) alongside handoff queue time (`wait_ms`), ranking friction without guessing.

---

## 3. Goodhart's Law: When Dashboards Teach People to Game

In 1975, economist **Charles Goodhart** warned in *"Problems of Monetary Management: The U.K. Experience"*:
> *"Any observed statistical regularity will tend to collapse once pressure is placed upon it for control purposes."*

Anthropologist **Marilyn Strathern** distilled this in 1997 (`'Improving ratings': audit in the British University system`) into the classic line:
> *"When a measure becomes a target, it ceases to be a good measure."*

Once organizations weaponize DORA deployment frequency or story points as individual quotas, behaviors warp overnight. Developers split trivial commits to inflate deploys, skip integration checks to shrink PR cycle time, or report gateway `HTTP 200` status while dropping 4% of late-stage requests in middleware.

Panoramic View fights Goodhart's Law by binding measurements to **paired causal reality** (`panoramic.boundary.pair_id`), **honest `NO DATA` windows**, and **stated narrative tension** (`panoramic.catalog.v1`). You cannot fake a green metric when `is_closed = false` records stay visible in immutable views and `panoramic diff` flags unclosed paths.

---

## 4. Jevons Paradox in the Era of AI Code Generation

In 1865, **William Stanley Jevons** observed in *The Coal Question* that more fuel-efficient steam engines did *not* lower total coal consumption. Cheaper work expanded demand so fast that total coal burned surged instead.

AI coding agents trigger the exact same paradox inside software teams today:
- Making code generation 10x cheaper produces **more code**, **more webhooks**, **more subtle edge branches**, and **higher review queue pressure** (`wait_ms` spikes even as typing speed hits zero).
- Shipping gigabytes of raw trace logs to cloud LLMs creates a telemetry Jevons loop too: cheaper dashboards invite noisier instrumentation without clearer understanding.

Escaping Jevons Paradox requires scaling **verification and understanding** faster than generation volume. That is why Panoramic View pairs [tail-based collector retention](https://panoramicviewlabs.github.io/mapper/), [`< 2 KB` DuckDB local evidence briefs](https://panoramicviewlabs.github.io/thesis/), [Z3 pre-deploy proofs](https://github.com/Z3Prover/z3), and [characterization replays](/2026/12/23/characterization-testing-from-boundary-telemetry-and-aop-seams.html). Faster typing only helps when seams keep reality legible.

---

## 5. One Understanding Loop

Metrics alone never repair a troubled team or codebase. Indicators (`SLI`, `DORA`, `DevEx`) become genuinely helpful only when paired with narrative intent, honest wait accounting, and a willingness to inspect how the machine actually moves.

Continue into the human philosophical twin in [Wu Wei, Cook Ding, Katas, Koans, and the Importance of Understanding](/2026/12/23/wu-wei-cook-ding-katas-koans-and-the-importance-of-understanding.html), see how team structure and queues constrain metrics in [Socio-Technical Topologies, System Laws, and Flow Constraints](/2026/12/23/sociotechnical-topologies-system-laws-and-flow-constraints.html), or explore the [OTel Concept Parity Matrix and 6-Cluster Reference](https://panoramicviewlabs.github.io/concepts/#concept-parity).

### Primary Sources

- **SLIs, SLOs, and SLAs:** Niall Richard Murphy et al., [*Site Reliability Engineering*, Chapter 4: Service Level Objectives](https://sre.google/sre-book/service-level-objectives/) (O'Reilly / Google).
- **DORA & DevEx:** [DORA Research Program](https://dora.dev/); Abi Noda, Margaret-Anne Storey, Nicole Forsgren, and Michaela Greiler, ["DevEx: What Actually Drives Productivity"](https://queue.acm.org/detail.cfm?id=3595878) (*ACM Queue*, 2023).
- **OKRs:** Andrew S. Grove, *High Output Management* (1983); John Doerr, *Measure What Matters* (2018).
- **Goodhart's Law:** Charles A. E. Goodhart, *"Problems of Monetary Management: The U.K. Experience"* (1975); Marilyn Strathern, *"'Improving ratings': audit in the British University system"* (*European Review*, 1997).
- **Jevons Paradox:** William Stanley Jevons, *The Coal Question* (Macmillan, 1865).
