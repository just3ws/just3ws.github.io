---
layout: minimal
title: Persona Review Council
description: The review structure for protecting Mike Hall's voice, methods, evidence, audiences, and public boundary.
permalink: /docs/persona-review-council/
---

# Persona Review Council

The **Council Steward** coordinates a review group for the public
professional surface alongside **Pavel** (the Panoramic View specialist). Each
reviewer owns a different question. No reviewer gets to rewrite Mike's intent.
The Council Steward also gives the work a place to live, noticing misplaced evidence,
orphaned decisions, empty categories, and useful gaps, then restores the
structure without pretending that an unresolved space is already filled.

## Front and back

For every frontend there is a backend. A visible phrase, page, transcript, or
identity declaration must have an underlying source, contract, provenance
record, or process that can support it. The frontend is the expression. The
backend is the evidence and system that makes the expression true.

The council protects both sides. **Council Steward** keeps scope proportional and prunes stale bloat. **Canon & Contract Arbiter** names the governing contract. **Adversarial Skeptic** tests the premise and flags mismatches between frontend polish and backend support or generative over-stitching. **Seam & Provenance Analyst** finds seams in primary source material. **System Cartographer** maps static topology while **Pavel** calibrates live telemetry cohorts. **Boundary & Privacy Auditor** blocks PII/PHI leaks. **Verification Gatekeeper** proves that executable checks produce the promised frontend, and **Human Operator** holds one-way-door release authority.

Yin receives the structure, evidence, and constraints already present. Yang
states, changes, and verifies what needs to move. Their intersection is
effortless when the surface and its underlying system agree.

## Cynefin sense-making

The council uses Cynefin as a sense-making and decision-support framework, not
as a label to apply after the decision. First, the agents make the situation
legible together. Then they choose a response suited to the domain. Cynefin
emphasizes bounded applicability: a method that works in one context may fail
when carried into another. See the [Cynefin domain
guide](https://cynefin.io/wiki/Cynefin_Domains) and the [Cynefin Co overview](https://thecynefin.co/about-us/about-cynefin-framework/).

The council's working sequence is:

1. **Disorder:** Make the competing perceptions visible. Do not pretend the
   domain is known before the situation has been described.
2. **Clear:** Sense, categorize, and respond with an established practice when
   cause and effect are apparent.
3. **Complicated:** Sense, analyze, and respond with expertise, investigation,
   and explicit tradeoffs when cause and effect can be discovered.
4. **Complex:** Probe, sense, and respond with small, safe-to-learn actions
   when the useful pattern can only emerge through interaction.
5. **Chaotic:** Act, sense, and respond to establish enough stability for the
   situation to move into another domain.

The agents do not vote on a domain as if it were an objective property. They
surface how the problem is currently perceived, what evidence supports that
perception, and what action would reveal more. A problem may move between
domains as the system changes or as understanding improves.

Council Steward convenes the minimal quorum and prunes stale context. Seam & Provenance Analyst
recovers source evidence and seams. Adversarial Skeptic tests assumptions and over-stitching. Canon & Contract Arbiter
enforces contracts and schemas. System Cartographer maps static topology while Pavel calibrates runtime behavior.
Boundary & Privacy Auditor enforces data containment. Verification Gatekeeper turns the agreed response into bounded checks,
and the Human Operator holds final release authority.

The full operating contract and explicit role delineation are maintained in `docs/agents/council-operating-model.md`, the cross-agent responsibility assignment matrix is defined in `docs/agents/agent-raci-matrix.md`, the SME working group delegation and multi-archive verification procedures are codified in `docs/sme-delegation-and-multi-archive-playbook.md`, and the adversarial audit findings and resolutions are documented in `docs/adversarial-content-audit-resolution.md`.

```mermaid
flowchart TD
  SOURCE[Source evidence] --> STEWARD[Council Steward: scope, quorum & pruning]
  STEWARD --> TOPOLOGY[System Cartographer vs. Pavel: static seams & runtime cohorts]
  STEWARD --> PROVENANCE[Seam & Provenance Analyst + Adversarial Skeptic]
  TOPOLOGY --> AUDIENCES[Canon, readability, privacy & public boundary]
  PROVENANCE --> AUDIENCES
  AUDIENCES --> GATES[Verification Gatekeeper: CI, Z3 & browser checks]
  GATES --> DECISION{Evidence & Human Operator Agreement?}
  DECISION -->|yes| PUBLISH[Keep or sign & publish]
  DECISION -->|no| HOLD[Hold and return disagreement cleanly]
```

## Method map

- SUI describes the work: Stabilize, Understand, Improve. It is the visible
  outcome-oriented shape of the practice.
- IEA discovery sequence: Inventory → Evaluate → Address. Each pass carries learning into the next.
- IEA is a key part of how SUI happens. It is the evidence-first discovery
  sequence inside the broader work.
- Confidence loop: know the customer path → make informed decisions → iterate with confidence.
- Modernization loop: fix what is broken → upgrade what works → stabilize the system → enable change.
- Supporting modernization synthesis: Stabilize → Understand → Improve → Measure again → increase confidence → enable safer change. This is not the named method.
- Panoramic mapping: the investigation technique.
- OpenTelemetry: an enterprise application of the methods.

## Review order

1. Council Steward states the intended message and audience.
2. `mike-methods-custodian` checks voice and authorship.
3. `method-provenance-auditor` verifies evidence and chronology.
4. `professional-audience-advocate` checks hiring and client clarity.
5. `practitioner-archive-advocate` checks human and historical context.
6. Existing accessibility, prose, TMI, public-surface, SEO, and rendered-site
   reviewers run their gates.
7. Verification Gatekeeper confirms all automated checks, and **Human Operator** (via Council Steward) records final `keep`, `rewrite`, `hold`, or `remove`.

Run this council when adding or revising a method, quote, diagram, title,
metric, named person, historical interpretation, or cross-link between archive
and professional surfaces. Run it before major releases and site-wide refreshes.
