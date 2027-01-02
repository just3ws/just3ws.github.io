# Panoramic View Rewatch OBS run sheet

## Stream

- **Working title:** Panoramic View: Words, Decision Intersections, and What the System Doesn't Tell You
- **Format:** live rewatch and response, about 12 to 15 minutes, followed by open questions
- **Source episode:** [Catching Silent 4% Drops](https://youtu.be/8f9sP3Lqa3E)
- **Diagram source:** `assets/diagrams/panoramic-view-foundations-rewatch/one-intention-one-boundary.fig`
- **Diagram preview:** `assets/diagrams/panoramic-view-foundations-rewatch/one-intention-one-boundary.png`
- **Response recording:** [Published on YouTube (`NsLPOy8A46s`)](https://youtu.be/NsLPOy8A46s)

## Prepare OBS

1. Run `bin/broadcast --preflight` and resolve any reported failures before going live. This check does not start OBS, a recording, or a stream.
2. Open OBS with profile **The Sound Above** and scene collection **The Sound Above - UGtastic Rewatch**.
3. Use **02. Monologue / Full Camera** for the opening and closing. Confirm the host camera and microphone meter in the preview.
4. Use **03. Reaction - Video Focus** for the original episode. Cue the live viewer passage and check the `Video Application Audio (Chromium)` meter.
5. Use **04. Split Screen - Video & Research** for the diagram. Open the `.fig` in OpenPencil, then set the existing `Research Window (just3ws.localhost)` capture to the OpenPencil window for this session. Keep the original video in the Chromium window. Check that labels remain readable in the preview.
6. Return to **02. Monologue / Full Camera** for discussion. Confirm Chromium audio is no longer playing before taking questions.
7. Make a short local test recording and review voice level, source-video audio, diagram legibility, framing, and sync.

The run uses the existing Sound Above scenes. It does not require installing a second scene collection or changing the stream destination.

The canonical dossier is `_data/episodes/workbench-panoramic-view-words-and-decisions.yml`. The media-pipeline copy at `data/episodes/workbench-panoramic-view-words-and-decisions.yml` feeds its local cockpit. If the script changes, refresh `obs/teleprompter/workbench-panoramic-view-words-and-decisions-rundown.md` and `workbench-panoramic-view-words-and-decisions.textream`, then sync the dossier to media-pipeline before reopening or refreshing the cockpit.

## Run of show

| Segment | Scene | Action |
| --- | --- | --- |
| 0:00–2:00 | 02. Monologue / Full Camera | Open with the words gap: having the behavior organically before the names, and stepping back to first principles. |
| 2:00–4:00 | 03. Reaction - Video Focus | Rewatch the silent-drop passage through survivorship bias (what the system does not report). |
| 4:00–7:30 | 02. Monologue / Full Camera | Disentangle shared semantic library, boundary objects, actor journeys, decision intersections, absence as signal, and three accounts. |
| 7:30–10:00 | 04. Split Screen - Video & Research | Walk the OpenPencil diagram to show a usage path hitting a decision intersection and dropping after HTTP 200. |
| 10:00–13:30 | 03. Reaction - Video Focus | Return to the live viewer and connect pre-AI human alignment to why this scaffolding is foundational with AI collaborators. |
| 13:30 onward | 02. Monologue / Full Camera | Invite questions, missing words, and survivorship-bias examples. |

## After recording

- Review the recording before staging it in media-pipeline.
- Add the response video URL to the series page and episode dossier.
- Confirm the original episode and the response embed are both present.
- Record any corrections to the diagram or script in the episode dossier.
