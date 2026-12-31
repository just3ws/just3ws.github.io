# Episode 38 OBS run sheet

## Stream

- **Working title:** Panoramic View: What I Meant to Show
- **Format:** live rewatch and response, about 12 to 15 minutes, followed by open questions
- **Source episode:** [Catching Silent 4% Drops](https://youtu.be/8f9sP3Lqa3E)
- **Diagram source:** `assets/diagrams/panoramic-view-foundations-rewatch/one-intention-one-boundary.fig`
- **Diagram preview:** `assets/diagrams/panoramic-view-foundations-rewatch/one-intention-one-boundary.png`
- **Response recording:** add the video URL after recording and review

## Prepare OBS

1. Run `bin/broadcast --preflight` and resolve any reported failures before going live. This check does not start OBS, a recording, or a stream.
2. Open OBS with profile **The Sound Above** and scene collection **The Sound Above - UGtastic Rewatch**.
3. Use **02. Monologue / Full Camera** for the opening and closing. Confirm the host camera and microphone meter in the preview.
4. Use **03. Reaction - Video Focus** for the original episode. Cue the live viewer passage and check the `Video Application Audio (Chromium)` meter.
5. Use **04. Split Screen - Video & Research** for the diagram. Open the `.fig` in OpenPencil, then set the existing `Research Window (just3ws.localhost)` capture to the OpenPencil window for this session. Keep the original video in the Chromium window. Check that labels remain readable in the preview.
6. Return to **02. Monologue / Full Camera** for discussion. Confirm Chromium audio is no longer playing before taking questions.
7. Make a short local test recording and review voice level, source-video audio, diagram legibility, framing, and sync.

The run uses the existing Sound Above scenes. It does not require installing a second scene collection or changing the stream destination.

The canonical dossier is `_data/episodes/episode-38.yml`. The media-pipeline copy at `data/episodes/episode-38.yml` feeds its local cockpit. If the script changes, regenerate the local package with `bin/episode_workbench.rb prepare 38`, refresh `obs/teleprompter/episode-38-rundown.md` and `episode-38.textream`, then sync the dossier and its episode 38 sequence entry to media-pipeline before reopening or refreshing the cockpit.

## Run of show

| Segment | Scene | Action |
| --- | --- | --- |
| 0:00–2:00 | 02. Monologue / Full Camera | Explain why this is a response to the prior video and name the three questions. |
| 2:00–4:00 | 03. Reaction - Video Focus | Rewatch the viewer passage. Pause on the open and closed paths. |
| 4:00–7:00 | 02. Monologue / Full Camera | Explain intention, boundary, and runtime evidence in plain language. |
| 7:00–10:00 | 04. Split Screen - Video & Research | Show the OpenPencil diagram and the gap between a 200 response and the intended outcome. |
| 10:00–13:00 | 03. Reaction - Video Focus | Return to the original viewer and connect cohorts, identifiers, and checks to the foundational questions. |
| 13:00 onward | 02. Monologue / Full Camera | Invite questions and examples. |

## After recording

- Review the recording before staging it in media-pipeline.
- Add the response video URL to the series page and episode dossier.
- Confirm the original episode and the response embed are both present.
- Record any corrections to the diagram or script in the episode dossier.
