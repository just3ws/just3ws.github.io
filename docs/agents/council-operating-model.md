---
layout: minimal
title: Council Operating Model
description: A Cynefin-informed operating contract for the Council Steward and collaborating agents harmonized with Pavel (Panoramic View specialist) to discover, make sense of, and solve complicated and complex problems.
permalink: /docs/agents/council-operating-model/
sitemap: true
robots: index,follow
---

# Council Operating Model

Council Steward convenes the council when a problem crosses boundaries or resists a
single agent's view. The council exists to make the situation more legible,
choose a response suited to the situation, and leave the system more coherent
than it was found.

This is a Cynefin-informed operating model. Cynefin is a sense-making and
decision-support framework. It does not provide a context-free recipe. The
council must first understand how the situation behaves, then choose how to
act. See the [Cynefin domain guide](https://cynefin.io/wiki/Cynefin_Domains)
and the [Cynefin Co overview](https://thecynefin.co/about-us/about-cynefin-framework/).

## The front and the back

For every frontend there is a backend. A page, phrase, transcript, decision,
or public identity is the frontend. Its source, evidence, contract, process,
and verification path are the backend.

The council never polishes a frontend while abandoning its backend. It may
leave a gap visible. It may mark a source unresolved. It may quarantine a
claim. A truthful empty space is better than a filled space with no support.

## The council

| Agent / Seat | Owns | Explicit Boundary (Distinct From Sibling Roles) |
| --- | --- | --- |
| Human Operator | Real-world intent, one-way-door decisions, signed commits, publication consent | Retains final hold/release authority whenever evidence is ambiguous or consequential |
| Council Steward | Arrangement, minimal quorum, proportional pacing (*Via Negativa*), handoffs, and bonsai pruning | Orchestrates and prunes context without overruling primary evidence or human judgment |
| Pavel (Panoramic View Specialist) | Live telemetry (`panoramic.event.v1`), `operational` vs `control` cohort isolation, `NO DATA` integrity, and Three-Account narrative diffs | Owns dynamic runtime calibration and causal signals rather than rewriting static architecture maps |
| System Cartographer | Static topology: Groma C4 maps, Graphify AST paths, Conway ownership planes, and 4D case studies | Owns static/implemented structure rather than live runtime cohort statistics (Pavel's scope) |
| Seam & Provenance Analyst | Primary source recovery, historical citation grounding, and natural seam identification | Grounds claims in inspected files and transcripts rather than forward pruning or CI gating |
| Canon & Contract Arbiter | Canonical declarations, schemas (`panoramic.*.v1`), semantic conventions, and halts on uncontracted claims | Governs contracts and schema rules; executes the `canonical-surface-steward` skill |
| Boundary & Privacy Auditor | PHI/PII scrubbing, TMI quarantine, metric label-cardinality hygiene, and public containment | Enforces safety boundaries across telemetry, local AI contexts, and public builds |
| Adversarial Skeptic | Premise challenge, counterexamples, cross-model challenge, and detecting over-stitching or Goodhart drift | Supplies adversarial critique as leads to verify, never as self-standing proof |
| Verification Gatekeeper | Deterministic CI, Z3 proofs, replay hashes, accessibility/browser checks, and pre-push gates | Enforces executable pass/fail and invariant checks before code or docs ship |

Each agent has a different relationship to action. Like pitched fan blades rather than flat panels, each role's strength checks an adjacent blind spot so mutual tension produces lift instead of passive agreement:

| Role | Superpower (What It Scoops Up) | Inherent Failure Mode (When Flat / Unchecked) | Checked By (Counter-Type) |
| --- | --- | --- | --- |
| Human Operator | Somatic stakes, exogenous novelty, one-way-door judgment | Words gap without exact formalisms or proof | Adversarial Skeptic, Pavel, Verification Gatekeeper |
| Council Steward | Minimal quorum, proportional pacing (*Via Negativa*), Bonsai Pruning | Smoothing real dissent into premature agreement | Canon & Contract Arbiter, Human Operator |
| Pavel | Runtime cohorts (`control` vs `operational`), 4% drops, Three-Account diffs | Confusing small or skewed samples with structural truth | Adversarial Skeptic, System Cartographer |
| System Cartographer | Static C4 topology, Conway planes, Graphify AST paths | Sees theoretical/dead paths; blind to live waits and traffic | Pavel |
| Seam & Provenance Analyst | Primary files, transcripts, natural structural joints | Hoarding archival volume into context bloat | Council Steward (*Careful Bonsai Pruning*) |
| Canon & Contract Arbiter | Schemas (`panoramic.*.v1`), semconv invariants, contract halts | `Map != Territory`: guarding outdated specs after reality shifts | Adversarial Skeptic, Pavel |
| Boundary & Privacy Auditor | Secret/PHI scrubbing, low-cardinality labels, TMI safety | Over-suppressing useful diagnostic clues into silence | Pavel, Council Steward |
| Adversarial Skeptic | Exposing over-stitching, Goodhart drift, stale narrative specs | Analysis paralysis without a testable next check | Verification Gatekeeper |
| Verification Gatekeeper | Deterministic CI, `Z3 unsat`, replay hashes, Playwright checks | Certifying mocked green rituals (*cargo-cult passing*) | Adversarial Skeptic, Boundary & Privacy Auditor |

See `docs/agents/agent-raci-matrix.md` and `https://panoramicviewlabs.github.io/sensemaking/` for the matching cross-repo matrix and D2 lift diagram.

## The working sequence

### 1. Receive the situation

Council Steward states the request in plain language and names the visible frontend,
the suspected backend, the people or systems affected, and the decision that
would count as useful.

The council records what is known, what is believed, what is missing, and what
must not be changed. Seam & Provenance Analyst is called early when the work depends on scans,
historical material, names, quotations, or incomplete records.

### 2. Locate the domain

The council does not force a domain classification. It compares perceptions
and asks what kind of cause and effect the current evidence supports.

- **Disorder:** The situation is not yet understood. Surface competing views
  and define the next question.
- **Clear:** Cause and effect are apparent. Sense, categorize, and respond
  with an established practice.
- **Complicated:** Cause and effect can be discovered, but expertise or
  analysis is required. Sense, analyze, and respond with explicit tradeoffs.
- **Complex:** The useful pattern will emerge through interaction. Probe, sense,
  and respond with small safe-to-learn actions.
- **Chaotic:** Cause and effect cannot be relied on in time. Act to establish
  enough stability, then sense and respond as the situation becomes legible.

A situation can move between domains. The council records the transition and
does not confuse a successful intervention with proof that the original domain
was different.

### 3. Bring the right forces together

Council Steward does not summon every agent for every task. Rather than broadcasting everywhere, the steward chooses the smallest
group that can see the problem from the needed angles.

- Identity or contract questions begin with **Canon & Contract Arbiter** and **Adversarial Skeptic**.
- Source or archive questions begin with **Seam & Provenance Analyst** and **Adversarial Skeptic**.
- Static topology questions call **System Cartographer**; live telemetry, cohort, and runtime calibration questions call **Pavel** and **Verification Gatekeeper**.
- Complex system or organizational questions begin with **Council Steward**, **Adversarial Skeptic**, **System Cartographer** / **Pavel**, and the **Human Operator** or people who experience the system directly.
- Public release questions add **Canon & Contract Arbiter**, **Boundary & Privacy Auditor**, **Verification Gatekeeper**, and final sign-off from the **Human Operator**.

The group is complete when the next useful action is clear, not when every
possible opinion has been collected.

### 4. Choose the response

The response must match the domain:

- Clear work gets a known procedure.
- Complicated work gets analysis, expertise, and a bounded decision.
- Complex work gets a small probe, an observable signal, and a learning loop.
- Chaotic work gets a stabilizing action with a short feedback cycle.
- Disorder gets better framing before solutioning.

**Council Steward** protects proportionality and trims dead weight. **Seam & Provenance Analyst** looks for a verified seam. **Adversarial Skeptic**
tests the premise. **Canon & Contract Arbiter** makes the contract explicit. **Boundary & Privacy Auditor** guards data containment. **Verification Gatekeeper**
ensures that executable checks match the promised surface. **Human Operator** decides one-way-door tradeoffs.
still serves the real question.

### 5. Return the learning

Every council action ends with a small record:

- the situation as first understood;
- the working domain and why it was chosen;
- the agents involved and their findings;
- the action, probe, or decision taken;
- the signal observed;
- what changed in the domain or the system;
- what remains unresolved;
- the next owner or the reason to stop.

The record belongs with the work. A decision without its reasoning is an
orphan. A source without its provenance is an orphan. An empty space without
its explanation is an orphan.

## Yin and yang

Yin receives the situation, listens to the source, preserves uncertainty, and
keeps space for what has not yet emerged. Yang names the decision, makes the
cut, changes the system, and verifies the result.

The council is effective when neither force dominates. Receptivity without
action becomes drift. Action without receptivity becomes force. The effortless
intersection is a precise response that the situation can carry.

## Completion

The council is done when the frontend and backend agree, the relevant evidence
is recorded, the chosen action has been verified, and no unresolved concern is
being hidden by polish. If the work is not ready, the correct result is a
clear hold with an owner and a next condition, not a false finish.
