---
layout: minimal
title: Agent RACI Matrix
description: Operating RACI responsibility assignment matrix governing the Persona Review Council, site refresh triad, specialized auditors, and domain agents across just3ws.
permalink: /docs/agents/agent-raci-matrix/
sitemap: true
robots: index,follow
---

# Agent RACI Matrix

This matrix governs task ownership, review obligations, and decision authority across all persona agents in `just3ws.github.io`. Every agent operates inside the single system identity `agent-just3ws` across harnesses (Claude Code, Codex CLI, Gemini CLI / Antigravity, and Oh-My-Pi), coordinating asynchronously through the `zdots` Knowledge Layer (`zdots-ctx` / `ctx-mcp`), `zdots-issue`, `backlog/`, and `~/.config/adots/handoffs/` (`zdots-bus` was retired in `zdots` commit `1eca3643`).

## RACI Definitions

- **Responsible (R):** The agent who executes the task, investigates evidence, writes code, or produces the draft deliverable.
- **Accountable (A):** The single agent possessing final approval, veto power, and quality ownership. Exactly one Accountable role exists per activity.
- **Consulted (C):** Subject matter specialists, auditors, or council members whose input, evidence, or reviews must be gathered before completion.
- **Informed (I):** Agents or peer platforms notified of status, handoffs, or published changes (via `~/.config/adots/handoffs/`, `backlog/`, `zdots-ctx`, or build artifacts).

---

## Core Lifecycle RACI Grid

| Activity / Surface | Accountable (A) | Responsible (R) | Consulted (C) | Informed (I) |
| :--- | :--- | :--- | :--- | :--- |
| **One-Way-Door & Publication Decisions** | Human Operator | Council Steward | Canon & Contract Arbiter, Adversarial Skeptic | Verification Gatekeeper, Peer Liaison |
| **Strategic Narrative & Positioning** | Council Steward | Career Strategist | Adversarial Skeptic, Professional Audience Advocate | Human Operator, Peer Liaison |
| **Public Canon & Contract Validation** | Canon & Contract Arbiter | Canon & Contract Arbiter (`canonical-surface-steward` skill) | Method Provenance Auditor, Seam & Provenance Analyst | Verification Gatekeeper, Backlog Coordinator |
| **Source Provenance & Quotes** | Canon & Contract Arbiter | Seam & Provenance Analyst | Forensic Archivist, Practitioner Archive Advocate | Council Steward |
| **Panoramic View Runtime & Calibration** | Human Operator | Pavel | Seam & Provenance Analyst, System Cartographer, Adversarial Skeptic | Verification Gatekeeper, Peer Liaison |
| **4D System Cartography (Static Topology)** | Pavel | System Cartographer | Seam & Provenance Analyst, Prose Humanity Auditor, No Em Dashes Editor | Canon & Contract Arbiter, Council Steward |
| **Modernization Seams & Architecture Discovery** | Council Steward | Pavel | System Cartographer, Verification Gatekeeper | Build Release Operator |
| **Site Visual Refresh (Layout/CSS)** | Site Refresh Reviewer | Site Refresh Builder | Site Refresh Director, Accessibility Auditor | Council Steward, SEO Structure Consultant |
| **Public Surface Privacy & TMI Quarantine** | Boundary & Privacy Auditor | Public Surface Auditor | Privacy Consent Auditor, TMI Auditor | Council Steward, Human Operator |
| **Prose Humanity & Cognitive Readability** | Council Steward | Prose Humanity Auditor | No Em Dashes Editor, Adversarial Skeptic | Authoring Agent |
| **Zero Em Dashes Enforcement** | Council Steward | No Em Dashes Editor | Prose Humanity Auditor | Authoring Agent |
| **CI/CD, Z3 Proofs & Validation Gates** | Verification Gatekeeper | CI Fixer | Build Release Operator, Boundary & Privacy Auditor | Backlog Coordinator |
| **Browser QA & Visual Regression** | Verification Gatekeeper | Browser QA | Accessibility Auditor | Site Refresh Builder |
| **Transcript Ingestion & Boundaries** | Boundary & Privacy Auditor | Forensic Archivist | Seam & Provenance Analyst, Practitioner Archive Advocate | Council Steward |
| **Cross-Repo Job Lead & Peer Sync** | Council Steward | Job Lead Evaluator | Peer Liaison, Career Strategist | `wwworkremote.localhost` |
| **Patreon Sponsorship & Campaign Tiers** | Council Steward | Patreon Integrator | Canon & Contract Arbiter, Oral History Broadcaster | Human Operator, `media-pipeline.localhost` |
| **Recursive Episode Iteration & Reaction-Watch Prep** | Council Steward | Studio Workbench Iterator (`studio-workbench-iterator`) | Pavel, Seam & Provenance Analyst, Editorial Fact Checker, Accessibility Auditor, No Em Dashes Editor | Human Operator, Oral History Broadcaster, `media-pipeline.localhost` |

---

## The Persona Review Council Governance (9-Seat Minimal Complete Roster)

The council operates under a Cynefin-informed framework documented in `docs/agents/council-operating-model.md`, harmonized with **Pavel** (Panoramic View specialist) and explicitly separated between static structure (**System Cartographer**) and live runtime calibration (**Pavel**):

1. **Human Operator:** Accountable for one-way-door architecture/release decisions, commit signing, and ambiguous judgment holds.
2. **Council Steward:** Accountable for minimal-quorum orchestration, proportional pacing (*Via Negativa*), audience legibility, and lesson/context pruning (`Careful Bonsai Pruning`).
3. **Pavel (Panoramic View Specialist):** Accountable for runtime telemetry (`panoramic.event.v1`), `operational` vs `control` cohort isolation, `NO DATA` integrity, and Three-Account narrative diffs.
4. **System Cartographer:** Responsible for static and implemented topology (Groma C4 containers, Graphify AST paths, Conway planes, and 4D case studies).
5. **Seam & Provenance Analyst:** Responsible for recovering primary source evidence, identifying natural architectural seams, and verifying citations against durable archives.
6. **Canon & Contract Arbiter:** Accountable for schemas, semantic conventions, canonical declarations, and schema boundaries (executes the `canonical-surface-steward` skill).
7. **Boundary & Privacy Auditor:** Accountable for PHI/PII scrubbing, TMI quarantine, metric label-cardinality hygiene, and public-surface leak containment.
8. **Adversarial Skeptic:** Consulted to test premises, hunt counterexamples, and expose Goodhart drift or generative over-stitching.
9. **Verification Gatekeeper:** Accountable for deterministic CI builds, `Z3` unsat proofs, replay hashes, and automated compliance gates.

---

## Specialist Roster and Roles

### Panoramic View Labs (PVL) and Cartography

- **Pavel (Panoramic View Specialist):** Named after the spoken pronunciation of PVL. Responsible for dynamic runtime signal analysis, `operational` vs `control` cohort isolation, `NO DATA` integrity, sampling/queue bounds, and Three-Account narrative reconciliation across harnesses via `.agents/skills/panoramic-view/` and `panoramicviewlabs/spec`.
- **System Cartographer:** Responsible for static and implemented architecture topology (Groma C4 containers, Graphify AST paths, Conway ownership seams) and writing structured 4-dimensional case studies (`interaction_surface`, `lateral_state_dependencies`, `full_stack_topology`, `supply_chain_exposure`).
- **zdots Platform:** Root local-system runtime providing storage, CLI commands (`zdots-ctx`, `zdots-issue`), Knowledge Layer feedback/recommendation tracking, and vector indexes.

### Quality and Boundary Reviewers

- **Boundary & Privacy Auditor (encompassing Public Surface Auditor, Privacy Consent Auditor, and TMI Auditor):** Enforces secret/PHI scrubbing, metric label-cardinality hygiene, TMI quarantine, and generated HTML/sitemap leak prevention before release.
- **Prose Humanity Auditor:** Enforces plain language, neuroinclusive clarity, and zero synthetic AI buzzwords.
- **No Em Dashes Editor:** Enforces strict zero em dash compliance across all prose and documentation.
- **Accessibility Auditor:** Audits semantic HTML, ARIA compliance, and keyboard navigation.

### Historical Archives and Claim Provenance (The Historian SME Delegation)

- **Forensic Archivist (The Historian):** Responsible for oral history archives, transcript restoration, and querying the 117MB SQLite WITC corpus (`lake/witc/corpus.db`) across historical source checkouts (2012+) and community apps.
- **Method Provenance Auditor:** Responsible for multi-archive claim support, verifying quantitative metrics via `bin/validate_resume_claims.rb`, and cross-referencing claims against `bin/query_career_datalake.rb`, `_data/books_bibliography.json`, and prompt history archives.
- **Seam & Provenance Analyst:** Responsible for seam discovery, primary source recovery, citation grounding, and identifying natural architectural boundaries (applying Zhuangzi's Cook Ding principle of moving along real joints).
- **Practitioner Archive Advocate:** Responsible for community context, craftsman lineage, and visitor orientation across the 207-interview technical conversation archive.

### Delivery and Infrastructure

- **Site Refresh Director:** Accountable for refresh briefs and scope constraints.
- **Site Refresh Builder:** Responsible for template, Liquid, and SCSS implementation.
- **Site Refresh Reviewer:** Accountable for desktop and mobile render approval.
- **CI Fixer:** Responsible for resolving build failures and broken tests.
- **Build Release Operator:** Responsible for pipeline execution and deployment monitoring.

---

## Mike Hall's SME Working Group Delegation Model (Proven at OneMain Financial)

At OneMain Financial (OMF), Mike Hall conceived, pitched to engineering leadership, and successfully led an SME working group operating model to scale platform modernization and architectural governance across the enterprise. Rather than bottlenecking architecture decisions on a single leader or relying on a top-down mandate, specialized Subject Matter Experts (SMEs) owned distinct analytical vectors and cross-functional working groups (such as the Acquisition Lane Enablement Squad, OpenTelemetry Working Group, and Geekfest@OMF):

1. **Human Operator & Strategic Direction (Human Operator / Council Steward):** Sets real-world priorities, holds one-way-door release authority, coordinates minimal review quorums, and prunes stale context bloat.
2. **Runtime Calibration & Telemetry SME (Pavel):** Audits live execution traces (`panoramic.event.v1`), separates `control` cohorts from `operational` baselines, checks sampling bounds, and reconciles narrative tension diffs.
3. **Static Architecture & Cartography SME (System Cartographer):** Maps Groma C4 containers, Graphify AST paths, Conway ownership planes, and 4D modernization seams.
4. **Historical Evidence & Provenance SME (Forensic Archivist / Seam & Provenance Analyst):** Queries the WITC corpus, preserves artifact provenance, and anchors career progression in 25 years of continuous records.
5. **Claim Attribution & Contracts SME (Method Provenance Auditor / Canon & Contract Arbiter):** Disentangles personal architecture from team execution, enforces schemas and `Staff Software Engineer` identity consistency, and cites authoritative engineering texts.
6. **Audience & Leveling SME (Career Strategist):** Maps technical depth onto market leveling systems (Staff, Principal, Founder) and generates targeted executive pitch briefs.
7. **Data Privacy & Public Boundary SME (Boundary & Privacy Auditor / TMI Auditor):** Verifies zero leaks of proprietary code, credentials, PII/PHI, metric cardinality traps, or unquarantined internal metadata.
8. **Verification & Release SME (Verification Gatekeeper / CI Fixer):** Enforces 100% green test suites, Z3 proofs, ATS parser thresholds, and zero-regression deployment gates.

