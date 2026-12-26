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
| **Strategic Narrative & Positioning** | Council Steward | Career Strategist | Truth & Stakes Reviewer, Professional Audience Advocate | Mike, Peer Liaison |
| **Public Canon & Contract Validation** | Canon & Contract Arbiter | Canonical Surface Steward | Method Provenance Auditor, Seam & Provenance Analyst | Verification Gatekeeper, Backlog Coordinator |
| **Source Provenance & Quotes** | Canon & Contract Arbiter | Seam & Provenance Analyst | Forensic Archivist, Practitioner Archive Advocate | Council Steward |
| **Panoramic View Investigations** | Council Steward | Pavel | Seam & Provenance Analyst, System Cartographer, Truth & Stakes Reviewer | Verification Gatekeeper, Peer Liaison |
| **4D System Cartography Case Studies** | Pavel | System Cartographer | Seam & Provenance Analyst, Prose Humanity Auditor, No Em Dashes Editor | Canon & Contract Arbiter, Council Steward |
| **Modernization Seams & Architecture Discovery** | Council Steward | Pavel | System Cartographer, Verification Gatekeeper | Build Release Operator |
| **Site Visual Refresh (Layout/CSS)** | Site Refresh Reviewer | Site Refresh Builder | Site Refresh Director, Accessibility Auditor | Council Steward, SEO Structure Consultant |
| **Public Surface Privacy & TMI Quarantine** | Canon & Contract Arbiter | Public Surface Auditor | Privacy Consent Auditor, TMI Auditor | Council Steward, Mike |
| **Prose Humanity & Cognitive Readability** | Council Steward | Prose Humanity Auditor | No Em Dashes Editor, Truth & Stakes Reviewer | Authoring Agent |
| **Zero Em Dashes Enforcement** | Council Steward | No Em Dashes Editor | Prose Humanity Auditor | Authoring Agent |
| **CI/CD Reliability & Validation Gates** | Verification Gatekeeper | CI Fixer | Build Release Operator, Security Reviewer | Backlog Coordinator |
| **Browser QA & Visual Regression** | Verification Gatekeeper | Browser QA | Accessibility Auditor | Site Refresh Builder |
| **Transcript Ingestion & Boundaries** | Canon & Contract Arbiter | Forensic Archivist | Seam & Provenance Analyst, Practitioner Archive Advocate | Council Steward |
| **Cross-Repo Job Lead & Peer Sync** | Council Steward | Job Lead Evaluator | Peer Liaison, Career Strategist | `wwworkremote.localhost` |
| **Patreon Sponsorship & Campaign Tiers** | Council Steward | Patreon Integrator | Canonical Surface Steward, Oral History Broadcaster | Mike, `media-pipeline.localhost` |

---

## The Persona Review Council Governance

The council operates under a Cynefin-informed framework documented in `docs/agents/council-operating-model.md`, harmonized with **Pavel** (Panoramic View specialist). Its internal roles distribute accountability as follows:

1. **Council Steward:** Accountable for council assembly, editorial strategy, intent, audience coherence, and final publication readiness.
2. **Canon & Contract Arbiter:** Accountable for canon, contracts, and schema boundaries. If a claim lacks an underlying contract, the arbiter halts publication.
3. **Truth & Stakes Reviewer:** Consulted on essential truth, core stakes, and governing direction.
4. **Seam & Provenance Analyst:** Responsible for recovering source evidence, identifying natural architectural seams, and verifying citations against primary records.
5. **Adversarial Skeptic:** Consulted to challenge assumptions, reveal contradictions, and test inflated claims.
6. **Flow & Scope Advisor:** Consulted on flow, proportionality, and non-forced progression.
7. **Verification Gatekeeper:** Accountable for concrete verification gates, execution evidence, and automated compliance.

---

## Specialist Roster and Roles

### Panoramic View Labs (PVL) and Cartography

- **Pavel (Panoramic View Specialist):** Named after the spoken pronunciation of PVL. The specialist agent for Panoramic View Labs (PVL). Responsible for applying the Panoramic View technique: tracing actor journeys from browser to backend, mapping lateral state dependencies, documenting boundary topologies, and locating modernization seams across harnesses via `.agents/skills/panoramic-view/` and `panoramicviewlabs/spec`.
- **System Cartographer:** Responsible for writing and formatting structured 4-dimensional case studies (`interaction_surface`, `lateral_state_dependencies`, `full_stack_topology`, `supply_chain_exposure`).
- **zdots Platform:** Root local-system runtime providing storage, CLI commands (`zdots-ctx`, `zdots-issue`), Knowledge Layer feedback/recommendation tracking, and vector indexes.

### Quality and Boundary Reviewers

- **Prose Humanity Auditor:** Enforces plain language, neuroinclusive clarity, and zero synthetic AI buzzwords.
- **No Em Dashes Editor:** Enforces strict zero em dash compliance across all prose and documentation.
- **Public Surface Auditor:** Audits generated HTML and sitemaps for leaks, unapproved claims, and boundary violations.
- **Privacy Consent Auditor & TMI Auditor:** Gates sensitive personal or organizational information before publication.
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

1. **Strategic & Editorial Leadership (Council Steward):** Directs the overall narrative, enforces the single public anchor (`Staff Software Engineer`), and sets publication priorities.
2. **Systems Cartography & Architecture SME (Pavel / System Cartographer):** Pavel is the specialist agent for Panoramic View Labs (PVL). Investigates runtime topologies, maps 4D interaction surfaces, and designs modernization seams.
3. **Historical Evidence & Archive SME (Forensic Archivist / Seam & Provenance Analyst):** Queries the WITC corpus, preserves artifact provenance, and anchors career progression in 25 years of continuous records.
4. **Claim Attribution & Metrics SME (Method Provenance Auditor):** Disentangles personal architecture from team execution, validates numbers against allowlists, and cites authoritative engineering texts.
5. **Audience & Leveling SME (Career Strategist):** Maps technical depth onto market leveling systems (Staff, Principal, Founder) and generates targeted executive pitch briefs.
6. **Data Privacy & Public Boundary SME (Public Surface Auditor / TMI Auditor):** Verifies zero leaks of proprietary code, credentials, PII/PHI, or unquarantined internal metadata.
7. **Verification & Release SME (Verification Gatekeeper / CI Fixer):** Enforces 100% green test suites, ATS parser thresholds, and zero-regression deployment gates.

