# 2026 Recursive Year in Review: OBS Live Recording Run Sheet (Fri Jan 1, 2027)

- **Working title:** 2026 Recursive Year in Review: From Arcade Tokens to Living 2027 Seeds
- **Scheduled date:** 2027-01-01
- **Iterates on:** `workbench-panoramic-perspective-and-paths`
- **Primary Watch & React Supercut (14m 34s, 34 segments):** `https://youtu.be/i50h_ZULCp8` (100% real 2026 clips + Typst chapter cards)
- **Companion 3m 45s synthetic brief:** `https://youtu.be/imybshTIpus`
- **Companion dossier:** `_data/episodes/workbench-2026-retrospective.yml`
- **Fractal surfaces:**
  - Dynamic Visual Lab (Animated Telemetry, OpenPencil 4x4, D2, Mermaid): `/series/studio-workbench/2026-retrospective/visual-lab/`
  - Executive essay: `/2026/12/31/2026-retrospective-from-tokens-to-ontology.html`
  - 4-Layer Research Plan: `/series/studio-workbench/2026-retrospective/research-plan/`
  - Living 2027 Seed File: `/series/studio-workbench/2026-retrospective/2027-seed/`
  - Perspective & Silence Visual Lab: `/panoramic-view/perspective-and-silence/`

## Pre-Flight Checklist (10 Minutes Before Record)

1. Run `./bin/broadcast --preflight` (confirm `56/56` green, `iTerm2` Workbench Terminal owner, `48 kHz` 4-track recording).
2. Confirm `obs/overlays/overlay-state.json` is cued to `workbench-2026-retrospective` (`./bin/episode_workbench.rb cue workbench-2026-retrospective`).
3. Open Chromium (`The Sound Above` studio profile, `910x1080` split target) with these 6 pinned tabs in order:
   - Tab 1: `https://just3ws.localhost/obs/cockpit/?ep=workbench-2026-retrospective`
   - Tab 2: `https://youtu.be/i50h_ZULCp8` (14m 34s **2026 Supercut of Supercuts**, queued at `00:00`, check `Video Application Audio (Chromium)` meters)
   - Tab 3: `https://just3ws.localhost/series/studio-workbench/2026-retrospective/visual-lab/` (animated Q1-Q4 scrubber + OpenPencil 4x4 board + D2 + Mermaid)
   - Tab 4: `https://just3ws.localhost/series/studio-workbench/2026-retrospective/research-plan/`
   - Tab 5: `https://just3ws.localhost/panoramic-view/perspective-and-silence/`
   - Tab 6: `https://just3ws.localhost/series/studio-workbench/2026-retrospective/2027-seed/`
4. Load `obs/teleprompter/workbench-2026-retrospective.textream` in Textream (or launch per-act via Launch Control Cockpit).
5. Confirm `df -h /System/Volumes/Data` headroom (`>= 18 GiB` free before starting a `60 fps` capture).

## Live Run of Show (6 Acts, ~30-40 Min)

| Act | OBS Scene | On-Screen Surface | Focus |
| :--- | :--- | :--- | :--- |
| **Act 1** | `01 Intro` -> `02 Full Camera` | Full camera + lower third | Calendar survivorship bias vs. living recursive Year in Review in Markdown; disclose synthetic preview. |
| **Act 2** | `03 Video Focus` -> `04 Split Screen` | Tab 2 (`imybshTIpus`) + Tab 3 (Layer 1 Research) | Play & react to `3m 45s` brief; compare 5 Chronological Phases vs. 4-layer Conceptual Stratigraphy, quiet valleys (`Mar=4`, `Jun=23`), and Recursive Benchmarking. |
| **Act 3** | `04 Split Screen` | Tab 3 (Layer 2 Aggregation) + Terminal (`iTerm2`) | Unified Event Stream (`67` repos, `96` essays, `273` videos), progressive semantic compression, and `510`-node Knowledge Graph. |
| **Act 4** | `04 Split Screen` | Tab 3 (Layer 3 Analysis) + Tab 4 (Perspective Lab) | Honest Feedback Loop Audit (AI acceleration vs. quartz drift / echo chambers + Ponytail Principle), Q1->Q4 mental model shift, and 3-Pass Synthesis (Empirical -> Contextual -> Meta-Analytical). |
| **Act 5** | `04 Split Screen` | Tab 3 (Layer 4 Fractal Map) + Executive Essay | Fractal Markdown zoom levels and Bi-Directional Precedent Trail linking Dec 31 findings directly back to Q1-Q3 causes. |
| **Act 6** | `04 Split Screen` -> `02 Full Camera` -> `08 Outro` | Tab 5 (`2027-seed`) -> Camera | Walk the Living 2027 Baseline Seed (principles, open governance debt, 3-Pass & Negative-Space prompt seeds, recursive `iterate` loop); sign off. |

## Post-Recording Close-Out

1. Stage capture via `bin/stage_workbench` (or move to `studio-workbench/pending/` with `.yml` sidecar).
2. After `media-pipeline` marks `processed`, verify Google Drive archive `allocated_blocks=0` and write the live YouTube ID into `recorded_video_id` / `recorded_video_url` inside `_data/episodes/workbench-2026-retrospective.yml` (`status: published`).
3. Harvest unscripted discoveries from the live Whisper transcript and run `bin/episode_workbench.rb iterate workbench-2026-retrospective --slug <next-slug>` to seed the next episode.
