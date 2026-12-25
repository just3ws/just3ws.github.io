# Studio Workbench: Can We Prove the Map?

**Status:** Recording preparation draft  
**Format:** Studio Workbench process cinema and evidence review  
**Working title:** Can We Prove the Map? A Workbench Review of Panoramic View  
**Target length:** 18 to 25 minutes, flexible  
**Core question:** What evidence would show that Panoramic View helps people find a real gap, make a safer change, and see whether the change worked?

## Editorial guardrails

- Panoramic View is the system-cartography method. Panoramic View Labs (PVL) is the initiative.
- The site archive mismatch is a small, inspectable example of comparing intended meaning, implementation, and rendered behavior. It is not proof that the full method improves production outcomes.
- The current local Z3 verification passed four theorem checks in one proof source. That supports the modeled mathematical properties only. The published proof artifact says human mental models remain empirically falsifiable.
- Earlier Studio Workbench transcript records describe live telemetry demonstrations. They are historical recordings, not current independent confirmation of the live service.
- `zdots grid status` currently reports that `media-pipeline.localhost` is unreachable. Do not present the current grid as live or green. If a historical clip is used, show its recording date and label it as a prior demonstration.
- The recording should distinguish observations, claims in prior recordings, and unanswered questions. Do not set performance targets from a single run or a synthetic control.
- This is a local recording preparation draft. It does not cue OBS, start a recording, stream, or publish anything.

## Initiative report for this episode

Panoramic View is the investigation method: compare the interested-party account, implemented domain model, and observed runtime behavior across a defined journey. Panoramic View Labs is the initiative that maintains the open contracts and supporting tools. `zdots` is the root local platform for those capabilities. The intended feedback loop is to map a specific question, follow the relevant boundaries, compare the map with evidence, make a bounded correction, and observe again.

| Initiative layer | Evidence in this workspace | Status for this watch-through |
| --- | --- | --- |
| Method | `_data/panoramic_view.yml` defines the three accounts, journey dimensions, discovery loop, uncertainty, and scope. | Documented. Needs repeated use by people who were not part of the original mapping. |
| Formal contract | `src/panoramic_view/proofs.smt2` and the conformance proof artifact. The local CLI returned `PROVED` with four `unsat` verdicts. | The checked mathematical properties pass. This does not establish that a business model is complete or correctly framed. |
| Runtime instrumentation and viewer | Prior Studio Workbench transcript records describe the 4D viewer and operational/control cohorts. The current grid endpoint is unreachable from this session. | Prior demonstrations are documented. Current live behavior was not verified. |
| Human usefulness | The site correction has focused browser checks, but there is no task study in this work. | Not yet established. We need a baseline and another operator using the map. |
| Generalization | The site example is one static content path, while the prior demonstrations concern media workflows. | Not established by one example. Repeat on another workflow with independent operators. |

The site work is a useful small-scale rehearsal of the method because the source, generated archive model, template logic, and browser output can all be inspected. It does not stand in for live production telemetry or a controlled comparison of operator outcomes.

## Evidence to put on screen

| Evidence | What it establishes | What it does not establish |
| --- | --- | --- |
| `_data/scmc_videos.yml` labels “CI Showdown with Mike Hall and Ryan Gerry” as SCMC. | The public source record has the right archive identity. | That every downstream page or index preserves it. |
| `_plugins/generate_interviews.rb` builds the combined archive collection with `collection: SCMC`. | The generated archive model carries the collection value. | That all templates, navigation, and metadata consume it correctly. |
| The SCMC page template, header, archive note, and schema changes. | The affected render paths now branch on collection. | That every archive route is now correct. |
| Chromium checks for the SCMC route and a UGtastic route. | The two sampled pages render distinct wayfinding, provenance, and structured data. | That readers understand the distinction or can find every desired route. |
| `panoramic verify z3 --root . --dir src/panoramic_view`. | The checked proof file returned four `unsat` verdicts and status `PROVED`. | That the formalized model matches a real business process or that Panoramic View improves decisions. |
| `zdots grid status`. | The current live grid endpoint is unavailable in this session. | Anything about the current grid's health or current operational run counts. |

The first SCMC browser assertion also caught a test-selector mistake. The selector matched the Archive menu because one of its child labels mentioned UGtastic. Inspecting the DOM showed the actual UGtastic menu was already inactive. The check was narrowed to the toggle and children of that specific menu. A check has to identify the right thing before its green result means anything.

## Run of show

### Act 1: Start with the mismatch

**Scene:** Host camera. Open the current SCMC archive detail page.

Start from the concrete correction. The title “CI Showdown with Mike Hall and Ryan Gerry” belongs to SCMC. The source data already said SCMC, but parts of the rendered page still spoke in UGtastic terms. Ask the central question: how much of a map has to agree before we trust it?

**Show:** The current breadcrumbs, SCMC context links, category label, caption label, and archive note.

**Do not claim:** That the page was the only mismatch, or that the source record itself was wrong.

### Act 2: Follow the information through the site

**Scene:** Screen capture. Move from source record to generator, template, and rendered page.

Walk the path in order: public source record, generated collection object, route metadata, template branches, primary navigation state, structured data, and the browser result. Point out the difference between a record being correct and every consumer preserving its meaning.

**Show:** The source collection value, the generator's SCMC entry, the template conditions, and the final page.

**Ask:** Where did the wrong label enter? Which seam could have been checked earlier?

### Act 3: Turn a correction into a check

**Scene:** Terminal and browser side by side.

Show the collection-aware changes and the focused Playwright checks. The checks cover one SCMC page, one UGtastic page, and the post reading rail. Explain the test-selector mistake briefly if useful: the first selector matched the wrong menu, so the test itself needed a more exact target.

**Show:** Build result, the three passing browser checks, and the SCMC screenshot.

**Claim supported:** These specific rendered properties now have repeatable checks.

**Claim not supported:** The full sitemap is consistent, the site is easier to use for everyone, or the method has improved a production system.

### Act 4: Separate formal proof from runtime proof

**Scene:** Show the local proof result, then the Panoramic View public model or proof artifact.

Explain that the Z3 result checks formal statements about the model. It does not check whether the model captured the right business rule. The proof artifact names that limit directly. Then show the current grid status result: unavailable. Keep earlier recorded live-grid demonstrations visibly dated if they are brought into the watch-through.

**Ask:** Which part is proved by math, which part is observed in a running system, and which part still depends on people describing the work correctly?

### Act 5: Define the next proof, not a bigger claim

**Scene:** Whiteboard or plain text editor. Write the three accounts across the screen: people understand, code implements, runtime shows.

Propose a bounded validation plan:

1. Pick one real workflow and one decision the map is meant to support.
2. Record the intended journey and known boundaries before inspecting the implementation.
3. Trace actual operational runs across those boundaries. Keep control probes in a separate cohort.
4. For every started journey, account for a terminal outcome or an explicit interruption such as held, deferred, rejected, failed, or timed out.
5. Compare the model with the observed path. Keep unmodeled transitions and missing evidence visible.
6. Apply one small correction, then repeat the same observation.
7. Have an operator who did not build the map use it to answer a concrete task. Record success, mistakes, time, and uncertainty before setting targets.
8. Repeat with another workflow before claiming the result generalizes.

This separates four claims that often get blended together: the model is internally consistent, it matches the real workflow, people can use it, and it helps them make a better decision. Evidence for one does not automatically prove the next.

Do not invent sample thresholds or SLOs on camera. Establish the baseline, show the sample count and workload, and set targets only when the evidence supports them.

### Act 6: Close with the claim we can defend

**Scene:** Host camera, with the current SCMC page behind the host.

The defensible result today is modest: comparing the public record, generated model, code, and browser exposed a collection-context mismatch; the change now has focused checks. The larger Panoramic View claim needs operational runs and people using the map on real work. Leave the current live-grid gap open until that evidence is available.

**Outro question:** What should we map next, and what observable result would change our minds?

## Proof plan after recording

| Question | Evidence needed | First useful probe |
| --- | --- | --- |
| Does the map expose gaps between stakeholder intent, code, and runtime? | A bounded workflow with all three accounts and source links. | Ask an operator to predict a path, then compare that prediction with code and a real trace. |
| Does the map help locate boundary failures? | Operational journeys with stable identity through each handoff and explicit failure or timeout outcomes. | Select one workflow with an existing known failure mode and verify that its ingress and resolved egress or interrupt are visible. |
| Does the map improve a decision or task? | A baseline and a repeated task with a second operator, measuring correctness, recovery, elapsed time, and uncertainty. | Run the same bounded diagnosis with the current documentation and with the map, then compare results. |
| Does the result generalize? | A second workflow, a separate operator, and a new set of traces. | Repeat without carrying over the first workflow's special-case assumptions. |
| Are the telemetry summaries trustworthy? | Operational cohort counts and distributions, with controls separated and missing evidence represented as no data. | Inspect run counts and route reasons before interpreting latency or setting any SLO. |

## Source notes

- The current site example is from the SCMC archive work in this repository, especially `_data/scmc_videos.yml`, `_plugins/generate_interviews.rb`, `_layouts/interview.html`, `_includes/header.html`, and `tests/layout.spec.js`.
- Formal proof evidence is in `src/panoramic_view/proofs.smt2` and `assets/data/panoramic_conformance_proof.json`.
- Prior recorded walkthrough summaries are in the transcript records for “Panoramic View in 4D: Riding the Live Telemetry Grid,” “Panoramic View Labs: Catching Silent 4% Drops,” and “With vs. Without Panoramic View.” They are useful as watch-through material, but the current recordings and trace data must be checked before reusing exact scene claims or timecodes.
- The current local grid check returned an unreachable endpoint. No current production run count or current live-grid screenshot is available from this session.
