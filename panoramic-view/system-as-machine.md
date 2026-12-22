---
layout: base
title: "Panoramic View: Mapping the System as a Complicated Machine"
description: "A source-grounded guide to nested process boundaries, hidden coupling, system evidence, formal methods, and cost models across media-pipeline and Phalanx Duel."
permalink: /panoramic-view/system-as-machine/
hide_command_palette: true
---

# Panoramic View: mapping the system as a complicated machine

This chapter extends the concepts and scripts documented by the [Panoramic View material on just3ws.github.io](https://github.com/just3ws/just3ws.github.io/tree/main/docs) with two concrete terrains: media-pipeline and Phalanx Duel. The site supplies the investigative lenses and verification patterns; media-pipeline supplies durable operational instrumentation; Phalanx Duel supplies a deterministic rules engine and a capture-to-replay panoramic rendering path. They are related examples, not one shared runtime.

![Nested inverted graph of a journey, its inner decisions and dependency spans, and the before and after context around the outer boundary.](/assets/diagrams/panoramic-system-as-machine.svg)

Download the [nested graph source (Mermaid)](/assets/diagrams/panoramic-system-as-machine.mmd) or [open the rendered map](/assets/diagrams/panoramic-system-as-machine.svg).

## The nested inverted graph

Read a business journey as a bounded outer span. Its outer edges are the consequential actions: an actor or upstream process enters, the system accepts or rejects an intent, and the subject eventually exits through success, hold, cancellation, or failure. Between those edges, nested spans contain smaller decisions and the dependency work needed to resolve them. The nesting resembles S-expressions: each pair of boundaries scopes a smaller expression whose result becomes input to its parent.

```text
BEFORE: prior actor state, prior system state, policy and objective
  ┌─ JOURNEY / OUTER PROCESS SPAN ───────────────────────────────────┐
  │ INGRESS: actor or upstream action                                │
  │   ┌─ decision span ──────────────────────────────────────────┐   │
  │   │   ┌─ dependency span ─────────┐  ┌─ dependency span ──┐ │   │
  │   │   │ request → effect → receipt│  │ request → result   │ │   │
  │   │   └───────────────────────────┘  └─────────────────────┘ │   │
  │   └───────────────────────────────────────────────────────────┘   │
  │ EGRESS: verified / rejected / held / deferred / failed           │
  └───────────────────────────────────────────────────────────────────┘
AFTER: resulting actor state, system state, next journey or feedback
```

“Inverted” describes how to inspect the graph: begin at the broad business boundary and recurse inward until every meaningful decision and dependency has a bounded owner, identity, and observable result. Then walk outward again and verify that each child result contributes to the parent outcome. The outside edges are where the real-world interaction happens; inner nodes explain how the machine transforms it.

The graph’s shape is evidence about distribution. A narrow chain of nested spans can reveal a centralized decision point. A fan-out into independently versioned child processes, queues, services, or external providers reveals distributed authority and the joins required to call the parent complete. This is an investigative clue, not proof of organizational structure. Conway’s Law suggests asking whether software boundaries and temporal handoffs echo communication boundaries; source and runtime evidence cannot establish the team map by themselves.

## Finding changes that do not look causally related

Two code changes can be far apart in the source tree and still meet at a shared business outcome, identity, state transition, resource, or timing boundary. Conversely, two nearby changes may have no runtime dependency. The map helps discover the first kind of relationship by tracing through the nested graph instead of relying on directory proximity or a developer’s first mental model.

For each change, identify its **touch set**:

- semantic codepoints and contracts changed;
- states read or written, including versions and ownership;
- journeys, runs, and causal identities propagated;
- dependencies, queues, storage objects, external APIs, or hardware touched;
- signals, gates, metrics, and user-visible outcomes affected;
- timing assumptions: ordering, timeout, retry, expiry, or eventual consistency.

Then join the touch sets by shared nodes and edges. A coupling candidate exists when the changes converge on a common downstream decision or outcome, when one changes an assumption another relies on, or when both alter the same temporal boundary. Record why the edge is suspected and what observation would confirm or disconfirm it.

| Relationship evidence | What it supports | What it does not establish |
|---|---|---|
| Same journey or causal identity across parent and child spans | The recorded work belongs to one causal chain | That every side effect was captured or that the outcome succeeded |
| Producer/consumer contract or shared state version | A direct dependency or compatibility constraint | That both sides are deployed together or currently healthy |
| Shared resource, queue, quota, lock, or storage boundary | A resource-mediated coupling candidate | That contention or failure occurred in a particular run |
| Ordered observations with a common parent and matching state transition | A runtime causal path, subject to instrumentation coverage | That temporal precedence alone proves causation |
| Co-change or co-failure across revisions/runs | A correlation worth investigating | A causal relationship without a mechanism or controlled comparison |
| Similar names or neighboring source files | A search lead | A meaningful system dependency |

Use this investigation sequence:

1. Start from the outcome or regression that changed, not from a presumed component owner.
2. Find the outer journey and its ingress, terminal boundary, and revision.
3. Walk inward across child spans, shared state, queues, and dependencies; follow identities and contract versions rather than names alone.
4. Compare before/after traces or operational cohorts at the same semantic checkpoints. Keep sample size, workload, version, and missing evidence visible.
5. Inspect the implementation seam and its characterization tests; state a mechanism that could connect the changes.
6. Seek a discriminating observation: a controlled replay, bounded rollout, dependency receipt, state-version check, or counterexample that would falsify the hypothesis.
7. Promote the edge to a documented dependency only when evidence supports it. Otherwise keep it labeled as a hypothesis or unknown.

For example, changing transcript timing could appear unrelated to editing a bleep render. The nested map asks whether both consume the same cue boundaries, confidence decision, or source revision; whether the bleep operation adjusts start/stop times; and whether the delivery copy, captions, and review UI share that identity. A shared asset name is not enough. The relationship becomes stronger if a common cue ID and version are propagated and a trace shows each consumer reading that version. This is the practical value of mapping: it surfaces where to look and what to measure before changing the system.

The temporal envelope is explicit:

- **Before** records the relevant prior state, policy, objective, and unresolved obligations. It answers what was true before the action.
- **During** records the ingress, decisions, child spans, state transitions, errors, waits, retries, and receipts in causal order.
- **After** records the terminal process outcome, the state actually verified, outstanding work, and the next relationship or journey state.

“After” is not merely the last log line. It is a boundary assertion backed by evidence. An accepted command is not necessarily an applied change; an applied change is not verified realization. Missing evidence remains unknown.

## Named lenses that make the graph legible

| Concept | What it contributes to this map | Practical use |
|---|---|---|
| S-expressions / tree structure | Explicit nesting and scope | Make parent/child process boundaries and result propagation visible |
| Functional programming | Pure transformations, explicit inputs and outputs | Separate deterministic decision rules from I/O and side effects |
| DOM / XML | A traversable, typed tree with stable relationships | Treat the inventory as a navigable model; validate node IDs, parent links, and references |
| Aspect-Oriented Programming (AOP) | Cross-cutting concerns at declared join points | Record ingress, egress, error, identity, and timing without hiding business decisions inside telemetry code |
| Characterization testing | Captures current behavior before changing a legacy seam | Pin observed behavior and expose accidental compatibility requirements |
| Strangler Fig | Incrementally redirects a bounded capability | Replace a child span behind a stable process contract and compare old/new results |
| Value-stream / journey mapping | Connects user-visible intent to elapsed time and handoffs | Distinguish work time, queue wait, retries, and time without evidence |
| Conway’s Law | A hypothesis about communication and software boundaries | Compare ownership/handoff topology with code and runtime topology; validate with people |
| Formal methods | Checks stated invariants over an explicit model | Prove bounded properties of the model, while keeping model-to-runtime conformance as a separate obligation |

Together, these lenses produce a repeatable practice: name the outcome, draw the outer boundary, recurse through decisions and dependencies, bind stable semantic identities, attach revision-specific source locations, collect observations, reconcile declared/implemented/observed reality, and change one verified seam at a time.

## Three terrains, three kinds of evidence

| Terrain | What it teaches | Direct evidence | Limit |
|---|---|---|---|
| media-pipeline | A large asynchronous publication journey can carry durable journey/run identity through boundary events, jobs, gates, and child processes. | `PanoramicTrailService` creates journey/run/correlation/ingress identities and captures revision and parent context; `PanoramicFlowPillar` writes paired ingress, egress, and error boundary events. | The contract and instrumentation do not make every external side effect instantly verifiable. A successful local egress must still mean what its declared boundary says. |
| Phalanx Duel | A server-authoritative game can isolate deterministic state transitions from network and presentation concerns, and preserve replay evidence for inspection. | `engine/src/state-machine.ts` declares valid phase transitions. `bin/qa/panoramic-view.ts` renders capture events, replay frames, screenshots, and optional O2 correlation into lanes. | The renderer derives some events: “ENGINE APPLY” is synthesized one millisecond after each action; screenshot times are evenly interpolated across capture duration. Those are useful visual joins, not measured engine timestamps. Missing O2 export is labeled unknown, not success. |
| just3ws.github.io | The method can be taught and checked through diagrams, conformance scripts, proof artifacts, and explicit epistemic boundaries. | Four-axis cartography, three-reality reconciliation, AI evidence-packet loop, and `verify_panoramic_conformance.rb` are documented artifacts. | A proof shows a property of the encoded model. It does not by itself prove deployment behavior, completeness of source mapping, or correctness of the human model. |

The three terrains connect as a learning loop: the site names the method; the media pipeline shows the method instrumented in an operational workflow; Phalanx Duel shows a different architecture where deterministic rules, server authority, replay, and capture evidence provide other ways to inspect behavior. Do not force identical event schemas on them. Map each system’s identities and evidence to common concepts, and retain system-specific provenance.

## The historical method: outside-in, then instrument the first blind boundary

The method predates AI assistance. Its OMF-era starting point was practical: map discrete business decisions and the ingress and egress points for the processes embedded in the system. Begin at the customer or operator action and trace outward-visible process stages. Work with the people who know the business path to agree what a boundary means, then map that assertion to the exact place in the implementation where the process starts, makes a decision, or exits. The model as the business describes it and the models and state transitions actually encoded in the system must be visible side by side.

The investigation moves from outside to inside. Capture the end-to-end path and pre/post action evidence first. Walk the existing flow with a harness and characterization scenarios; use the observed behavior to identify where the current map loses resolution. Instrument the first subordinate level where a meaningful action or state transition is no longer visible, then repeat the walk. This puts instrumentation where the process crosses a real seam instead of blanketing every class with signals. Over repeated passes, the map can support characterization test generation and comparison, and it can follow the long tail from development through deployment and maintenance.

The public archive contains recorded reflections on mapping business decisions and ingress/egress points, an end-to-end flow before OpenTelemetry, and the growth of the practice. Those are first-person accounts, not a complete audit trail of every OMF-era artifact. The timeline combines the author's explicit recollection with the published archive, and leaves exact dates and implementation details open where they have not been verified.

### Rails offers native seams for the same investigation

Rails gives this style of mapping useful mechanisms, but their roles should remain distinct:

- `ActiveSupport::Notifications` is an instrumentation event system with publishers and subscribers. It can expose named events, duration, an event ID, and payload for framework and application operations.
- `ActiveModel::Callbacks` provides before, around, and after hooks around declared model lifecycle events.
- `ActionController` callbacks provide hooks around controller action processing; `around_action` can wrap an action, while `after_action` does not run when an exception aborts the action.
- Rack middleware composes applications and wrappers around the request/response call. It is a natural outer boundary for ingress, egress, and cross-cutting request context.
- AOP is a useful reasoning lens for cross-cutting concerns and join points. It is not a synonym for Rails callbacks, Notifications, or middleware, and Rails does not need to be described as implementing one AOP mechanism.

This distinction helps preserve business meaning. A middleware boundary can say where a request entered and left a technical layer. A model callback can expose a lifecycle transition. A notification can publish an event to independent observers. None of these names, by itself, says whether the business objective was met. The Panoramic mapping binds each technical seam to a business decision, expected state transition, owner, and evidence rule. When the business model and the implemented domain model disagree, that mismatch becomes an explicit finding rather than being hidden in a callback chain.

The sequence is therefore: map the business path and its claimed boundaries; bind each to its code and deployed layer; add pre/post evidence at the outer seam; find the first subordinate visibility gap; instrument that seam natively; derive characterization checks from existing behavior; and repeat across deployment and maintenance. AI can accelerate source discovery or suggest candidate relationships, but the domain mapping, proof obligations, and acceptance of a change remain grounded in source and observed evidence.

Rails provides concrete mechanisms for several of these seams. `ActiveSupport::Notifications` publishes named instrumentation events for subscribers; `ActiveModel::Callbacks` and `ActionController` callbacks are lifecycle hooks; Rack middleware wraps request/response handling as a nested call chain. These mechanisms can be observed and mapped to the Panoramic boundary model, but they are not interchangeable, and none alone defines a business outcome. The [Rails instrumentation guide](https://guides.rubyonrails.org/active_support_instrumentation.html), [Active Model callbacks guide](https://guides.rubyonrails.org/active_model_basics.html#callbacks), [Action Controller callbacks](https://guides.rubyonrails.org/action_controller_overview.html#controller-callbacks), and [Rails on Rack](https://guides.rubyonrails.org/rails_on_rack.html) describe their current roles.

Historical source anchors in the public archive include the [business-decision mapping reflection](https://github.com/just3ws/just3ws.github.io/blob/main/_data/transcripts/ramblin-amblin-mapping-business-decisions-across-the-system-ramblin-amblin.yml), the [ingress and egress reflection](https://github.com/just3ws/just3ws.github.io/blob/main/_data/transcripts/ramblin-amblin-mapping-ingress-and-egress-points-to-business-processes-ramb.yml), the [end-to-end mapping reflection](https://github.com/just3ws/just3ws.github.io/blob/main/_data/transcripts/ramblin-amblin-mapping-end-to-end-system-flows-ramblin-amblin-oct-23-2026.yml), and the [AOP and PostSharp interview record](https://github.com/just3ws/just3ws.github.io/blob/main/_data/transcripts/mike-hall-introduction-to-aop-with-postsharp.yml). They are retrospective sources with different coverage; together they support a practice lineage, not a perfect project chronology.

### Plumbing and fluid dynamics as a diagnostic analogy

Think of a process as flow through specified piping. The ingress supplies demand; decision points act like valves; dependencies form branches and joins; egress is where the expected flow is delivered or explicitly diverted. Then ask: does the route meet the business specification, does each section have the capacity the workload needs, and where do pressure loss or turbulence appear?

In the system map, friction may show up as queue wait, repeated transformations, scarce capacity, retries, manual re-entry, or costly context handoffs. Turbulence may show up as variable latency, inconsistent state, branching into exceptions, duplicate work, or an error that changes the next path. These are prompts to measure, not literal equations: latency, error rate, saturation, and unit cost need their own operational definitions and evidence. The analogy is useful because it shifts the question from “which box is slow?” to “where does the flow lose pressure, change shape, or fail to deliver the specified outcome?”

## Identity and evidence through nested spans

Each nested boundary needs identities that answer distinct questions. Keep stable definitions (`business_process_id`, `decision_id`, `codepoint_id`, `boundary_id`) separate from occurrence identities (`journey_id`, `run_id`, `observation_id`, `causation_id`) and technical tracing (`trace_id`, `span_id`). A child process keeps a parent journey link while receiving its own process/run boundaries. A source line is only meaningful with the repository revision and symbol that were deployed.

At every parent/child join, ask:

1. Which parent intent and state version caused this child work?
2. What child process and attempt actually ran?
3. Did the child accept, apply, and verify the requested effect, or only report an intermediate state?
4. Which evidence and source revision support that claim?
5. What does the parent do with a child failure, timeout, retry, or missing receipt?

If any answer cannot be established, preserve the gap as unknown or missing evidence. Never fill a temporal gap with a convenient inferred success.

## Source map and revision discipline

Repository links below use the locally inspected repository heads on 2026-12-21. A line link is a locator for that source revision; it is not a claim that the same revision is deployed.

| Lesson / codepoint | Source location | What the source establishes |
|---|---|---|
| Media-pipeline journey and run identities | [PanoramicTrailService](https://github.com/just3ws/media-pipeline/blob/9b474f279527dd313cb382697dc279bd58f8ffd0/app/services/panoramic_trail_service.rb#L63-L101) | Creates a run, correlation and ingress IDs; resolves a journey; records workflow/contract version, actor, intent, parent, causation, boundary URI, and `APP_REVISION`. |
| Media-pipeline boundary envelope | [PanoramicFlowPillar](https://github.com/just3ws/media-pipeline/blob/9b474f279527dd313cb382697dc279bd58f8ffd0/app/services/panoramic_flow_pillar.rb#L427-L470) | Records ingress then completed egress, or error with causation; restores prior thread context and fails closed if evidence persistence fails. |
| Phalanx Duel declared FSM | [state-machine.ts](https://github.com/phalanxduel/game/blob/6343010c651f88a2f0420a80be7de7a562797b6a/engine/src/state-machine.ts#L21-L40) | Defines a canonical transition table and identifies its normative rules and implementation references. |
| Phalanx Duel capture projection | [panoramic-view.ts](https://github.com/phalanxduel/game/blob/6343010c651f88a2f0420a80be7de7a562797b6a/bin/qa/panoramic-view.ts#L89-L155) | Maps captured event types into lanes; labels capture events observed; derives engine-apply markers; interpolates screenshot timestamps; distinguishes absent replay frames and unknown O2 export. |
| Site verification script | [verify_panoramic_conformance.rb](https://github.com/just3ws/just3ws.github.io/blob/78859378320273bd818440d3f8d6fa23a0d2d2e3/bin/verify_panoramic_conformance.rb#L1-L55) | Runs DAG, finite-state-machine, and trace-conformance checks and writes a digest-bearing proof ledger. |
| Site four-axis cartography | [3D/4D RFC](https://github.com/just3ws/just3ws.github.io/blob/78859378320273bd818440d3f8d6fa23a0d2d2e3/docs/panoramic-view-3d-4d-spatial-cartography-rfc.md#L31-L85) | Defines longitudinal sequence, abstraction strata, sovereign system boundaries, and time as distinct coordinates. Treat future-facing visualization features as proposals unless implemented evidence is separately available. |

The Phalanx map is intentionally a contrast: its state machine is a declarative rules artifact, while the panoramic HTML is a projection from capture artifacts. A renderer’s synthesized line should not be mistaken for a trace span emitted by the engine. The visual timeline should encode provenance and certainty per marker.

## From a mapped state machine to proof and cost

Panoramic View gives formal methods a better starting point: a scoped business outcome, named process boundaries, states, decisions, dependency contracts, versioned source locations, and runtime evidence. Those become the inputs to a formal model. The proof is only as useful as the fidelity of that translation, so keep the model beside its source mapping and state its assumptions.

Represent one bounded workflow as `M = (S, A, δ, s₀, F)`: states `S`, actions or events `A`, transition relation `δ`, initial state `s₀`, and terminal states `F`. Add typed dependency receipts, versions, timers, and error transitions where they change what “complete” means. Then express properties in business terms, for example: *a successful egress is reachable only when every required dependency has verified the latest accepted intent version*.

| Tool | Useful job in the Panoramic View loop | What its result means |
|---|---|---|
| SMT solver (such as Z3) | Check finite state/transition constraints, dependency joins, arithmetic, bounded liveness assumptions, and cost formulas; ask for a counterexample to an invariant. | `sat` can give a violating assignment or trace; `unsat` means no counterexample exists under the encoded constraints and solver scope; `unknown` is inconclusive. It does not prove the production implementation matches the encoding. |
| Lean | Define state and transition types and prove stronger theorems, often by induction over transitions; keep the theorem and proof term in version control. | Lean’s kernel checks the proof term against the theorem and definitions. This establishes the theorem inside that formal model and its declared axioms, not that the deployed machine conforms to the model. |
| Characterization/property tests and trace conformance | Compare implementation behavior and recorded transitions with the formal contract, including legacy examples and generated paths. | These provide evidence about implementation-to-model correspondence for tested paths and cohorts; they do not replace a proof for all possible executions. |
| Revision and evidence ledger | Bind model, theorem, source revision, generated solver input, runtime observations, and result digest together. | Reviewers can reproduce which model was checked and see where runtime evidence supports or fails to support it. |

For an SMT safety check, encode allowed transitions and assert a reachable state violating the desired property. A returned counterexample is a concrete design question: an omitted guard, an invalid terminal path, or a missing dependency condition. If the query is `unsat`, keep the bounds, abstraction, omitted environment behavior, and assumptions beside the result. A bounded search is not an unbounded theorem. Lean can carry a proof over recursive transitions, but its theorem may still rely on assumptions such as a dependency eventually replying or a policy version being immutable. Make those assumptions visible as named contracts rather than burying them in the proof.

The path from code to proof should be explicit:

1. Extract or declare a canonical transition model from source definitions; avoid hand-maintaining a second, drifting state table.
2. Map each model state, transition, and guard to a stable `codepoint_id`, symbol, repository revision, file, and line.
3. State invariants and environmental assumptions in the proof artifact.
4. Generate SMT obligations and/or Lean definitions from that model where practical; check generated artifacts in CI.
5. Replay characterization cases and actual event sequences against the model, recording mismatches as counterexamples or missing evidence.
6. Bind the checked result to the exact source revision and model digest; re-run when a transition, contract, or relevant dependency changes.

### Cost becomes an explainable function

Once the process has typed spans and boundaries, cost can be a versioned function over observed work instead of a hand-waved total. For a run `r`, a basic model could be:

```text
C(r) = Σ over non-overlapping work intervals i (durationᵢ × rateᵢ)
     + Σ over measured resource units j (unitsⱼ × unit_rateⱼ)
     + Σ over human review actions k (minutesₖ × labor_rateₖ)
     + Σ over external charges m (provider_unitsₘ × provider_rateₘ)
```

Each term links to `process_run_id`, `codepoint_id`, `dependency_id`, resource class, currency, rate-card version, and measurement provenance. Keep queue wait separate from compute time; include opportunity or service-delay cost only when its business definition and rate are explicit. Do not sum parent span duration with nested child durations as if they were disjoint: parallel work overlaps, and the parent interval contains its children. Keep fixed infrastructure allocation and marginal per-run cost as separate quantities.

Formal checks can validate properties of the cost model: units match, intervals do not double-count, every included charge maps to an observed or declared source, and the formula has a defined result for holds, retries, and missing measurements. They cannot establish that a cloud invoice, labor rate, or event stream is truthful unless those inputs are independently governed and reconciled. For extrapolation, use representative operational cohorts, show sample count and workload/version segments, and report distributions and uncertainty. One run can validate a calculation path; it cannot establish a population estimate.

This connects directly to FinOps unit economics: join technology cost with the business outcome it supports, and make the calculation understandable to engineering, finance, and business owners. For a defined scope and cohort, a metric such as `cost_per_verified_outcome = allocated_cost / verified_outcome_count` makes the denominator and completion rule explicit. If the verified outcome count is zero or unavailable, report the ratio as undefined or unavailable; do not manufacture a finite value. Cost per attempt, cost per hold, and cost per verified outcome answer different questions and should retain distinct definitions. FinOps guidance emphasizes unit economics and value-based metrics alongside collaborative accountability and accessible, timely, accurate data ([FinOps Framework](https://www.finops.org/framework/), [Unit Economics capability](https://framework.finops.org/framework/capabilities/unit-economics/)).

The same map can expose organization-to-machine friction. Long waits between owned gates, repeated re-keying, recurring manual exceptions, unclear escalation paths, and services that cannot return a receipt are observable seams. They can support two competing hypotheses: the organization’s process or ownership needs to adapt to the machine’s real boundaries, or the machine needs to change so it serves the organization’s stated objective. A trace cannot choose between those by itself. Bring the people who own the goal and the operational boundary into the map, compare intended policy with actual work, and test the smallest change that can distinguish the hypotheses. The cost model can show the resource and labor consequences; the objective and outcome measures show whether the change improved the business result.

The deliverable is therefore not “the mathematical proof of the entire system.” It is a proof-bearing, revision-bound model of a stated system slice, plus conformance evidence about observed execution and explicit unknowns outside the slice. That is strong enough to support safer reasoning and defensible extrapolation without claiming more than the evidence shows.

Lean references: [Lean language reference](https://lean-lang.org/doc/reference/latest/) and [Inductive Types](https://lean-lang.org/doc/reference/latest//The-Type-System/Inductive-Types/). SMT references: [Z3 guide](https://microsoft.github.io/z3guide/docs/logic/intro/) and [Microsoft Research Z3 overview](https://www.microsoft.com/en-us/research/project/z3-3/).

## From model to action

Use the nested graph to choose the next investigation or change:

1. State the user/business outcome and the outer journey’s ingress and terminal egress.
2. Inventory nested decisions, child processes, dependencies, and owners; distinguish linear sequence from fan-out and fan-in.
3. Bind semantic codepoints and boundaries to exact source revision, file, line, and symbol.
4. Record start, wait, decision, handoff, receipt, and terminal evidence with causal identities; keep business IDs out of metric labels.
5. Reconcile the interested-party account, implemented model, and observed execution; label evidence observed, derived, absent, or unknown.
6. Pin existing behavior at a seam, change one bounded part, and compare outcome and time against an appropriate operational cohort.
7. Update the contract, map, owner, and proof obligations when semantics or dependency topology changes.

This is how Panoramic View makes a complicated machine discussable: not by flattening it into one diagram, but by providing a navigable boundary around each claim and a path from the claim to its implementation and evidence.

## Related artifacts

- [Panoramic View Labs portal](https://panoramicviewlabs.github.io/) ([open specification and SDKs on GitHub](https://github.com/panoramicviewlabs))
- [Media-pipeline Panoramic View architecture](https://github.com/just3ws/media-pipeline/blob/main/docs/panoramic-view.md)
- [Foundations](https://github.com/just3ws/media-pipeline/blob/main/docs/panoramic-view-foundations.md)
- [Deeper concepts](https://github.com/just3ws/media-pipeline/blob/main/docs/panoramic-view-deeper-concepts.md)
- [Phalanx Duel combat cascade source diagram](https://github.com/just3ws/just3ws.github.io/blob/78859378320273bd818440d3f8d6fa23a0d2d2e3/src/diagrams/phalanx-duel-combat-cascade.d2)
- [Three-reality reconciliation source diagram](https://github.com/just3ws/just3ws.github.io/blob/78859378320273bd818440d3f8d6fa23a0d2d2e3/src/diagrams/panoramic-view-reconciliation.d2)
- [AI evidence and proof loop source diagram](https://github.com/just3ws/just3ws.github.io/blob/78859378320273bd818440d3f8d6fa23a0d2d2e3/src/diagrams/panoramic-view-ai-integration.d2)
