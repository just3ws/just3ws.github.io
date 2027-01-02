---
name: studio-workbench-iterator
description: Recursively prepares, compiles, and closes out sequential Studio Workbench and Panoramic View video episodes so each session builds on what actually surfaced in the previous recording, isolates discrete concepts, pairs them with hosted reaction-watch articles/interviews and interactive visual labs, and wires self-referential embeds back into the canonical site.
---

# Studio Workbench Recursive Iterator

Use this skill whenever preparing a follow-up **Studio Workbench** or **Panoramic View** episode that builds recursively on a preceding broadcast or recording (`iterates_on`), or when closing out a completed session and seeding the next iteration.

Every recursive episode follows a five-phase closed loop grounded in `docs/mike-voice-codex.md`, `CONTEXT.md`, and the Persona Review Council (`docs/persona-review-council.md`).

---

## Core Operating Contract

1. **Iterate on Spoken Reality, Not Just the Prior Script:**
   Before authoring the next episode, pull the actual Whisper/diarized transcript from the preceding recording (`_data/transcripts/*.yml` or `MediaAsset#transcript_text` in `media-pipeline`). Extract the handles, analogies, dialect collisions, and unanswered questions that genuinely surfaced when the host paused or riffed on camera.
2. **Isolate Discrete Concepts Before Connecting Them (The Word Is a Handle, Not a Badge):**
   Grounded in [*You Already Know the Thing. What's the Word?*](https://www.linkedin.com/pulse/you-already-know-thing-whats-word-mike-hall-injkc) and `_posts/2026-12-28-words-that-let-us-steer-software-craftsmanship-with-ai.md`, treat every word as a ratchet for better questions and tighter tests. Separate adjacent promises (such as *resumability* vs. *idempotence*), check *connascence* (degree and locality of shared change obligations), and test each concept (*Actor Journey*, *Decision Intersection*, *Survivorship Bias*, *Open Boundary Pair*, *Bistable Viewing Angle*) in isolation before stitching it back into the broader narrative.
3. **Pair Every Concept with Primary Reaction-Watch Evidence:**
   Anchor each isolated concept in inspectable materials from Mike's verified corpus (`bin/query_career_datalake.rb`, `_posts/`, `_data/transcripts/`, `_data/video_assets.yml`, and `panoramicviewlabs.github.io`) plus concrete visual surfaces (interactive perspective pages, SVG diagrams, OpenPencil `.fig` files) that stay legible at 1080p.
4. **Canonical Episode Lineage (`_data/episodes/workbench-<slug>.yml`):**
   Every iteration lives in one canonical dossier with:
   - `iterates_on: "<previous-workbench-slug>"`
   - `scheduled_date: "YYYY-MM-DD"` (and `recorded_date` once recorded)
   - `related_episodes` chaining backward through the sequence
   - `source_video_id` / `source_video_url` pointing to the preceding episode's published video or episode page
   - `recorded_video_id` / `recorded_video_url` wired after YouTube publication for self-reference
5. **Zero Shortcuts on Voice, Accessibility, or Safety:**
   - First-person singular `I` in spoken copy (`docs/mike-voice-codex.md`), `en_US`, zero em dashes (`no-em-dashes`).
   - Run `modern-web-guidance` before building interactive HTML/CSS/SVG visuals for camera.
   - Verify every link and quote against local files; never leak `.localhost` or internal paths onto public YouTube metadata.

---

## Five-Phase Recursive Loop

### Phase 1: Harvest What Surfaced & Audit Semantic Drift (Episode N)
- Check the finished `MediaAsset` transcript or synced `_data/transcripts/<id>.yml`.
- Record 4 to 6 concrete things that emerged during unscripted segments (new metaphors, listener friction, unfamiliar tool edges, or unclear terms).
- **Semantic Drift Audit & Things Left Unspoken (Pre-Recorded Watch-Through vs. Live Reaction):**
  - Compare terms and claims in the pre-recorded supercut/brief (`recorded_preview_id` / `source_video_id`) against the live recording's spoken Whisper transcript.
  - Note **ASR/Whisper phonetic drift** (for example: *Litronix* / *Angine de Poitrine* mis-transcribed as *"electronics"* / *"Aji and Delpatrine"*), **scope shifts** (where your live voice corrected or sharpened a draft card), and **emergent vocabulary** that needs a canonical handle in `_data/concepts.yml`.
  - Capture **Things Left Unspoken**: topics rushed at the end, cut-off threads, unexamined tabs, or operational anxiety (like NVMe disk-headroom pressure) so Episode N+1 picks them up intentionally instead of losing them.
- Close Episode N cleanly once `media-pipeline` marks it `processed`:
  - Set `recorded_video_id`, `recorded_video_url`, `recorded_date`, and `status: "published"` in `_data/episodes/<ep>.yml`.
  - Update companion setup essays and `ai/panoramic-view/presentation-series.md` with the published embed.

### Phase 2: Scaffold Episode N+1 Recursively
- Generate the baseline YAML dossier and companion files directly from Episode N:
  ```sh
  bin/episode_workbench.rb iterate <prev_workbench_slug> \
    --slug <next_slug> \
    --title "<Next Episode Title>" \
    --date <YYYY-MM-DD>
  ```
- Inspect and refine narrative, `guardrails`, `lexicon`, and `workflow_tasks` inside `_data/episodes/workbench-<next_slug>.yml`.

### Phase 3: Curate Reaction Watches & Interactive Visuals
- Search `bin/query_career_datalake.rb`, `_posts/`, and `_data/video_assets.yml` for verified articles and UGtastic/conference interviews matching the target concepts.
- Verify exact YouTube IDs in `_data/video_assets.yml` and exact chapter/quote accuracy in `_data/transcripts/<slug>.yml`.
- When concepts involve multiple viewpoints or silent negative space, build or update inspectable interactive visuals (for example `/panoramic-view/perspective-and-silence/`) following `modern-web-guidance` accessibility practices.

### Phase 4: Compile Prompter, Setup Post, Cockpit & Bookmarks
- Write the 6-act `teleprompter_script` in the dossier (`Act 1`: reiterate Episode N findings; `Acts 2-5`: reaction watches + visual demos per isolated concept; `Act 6`: refined takeaway and next thread).
- Compile rundown Markdown and Textream JSON from the single canonical dossier:
  ```sh
  bin/episode_workbench.rb prepare workbench-<next_slug> --force
  bin/episode_workbench.rb validate
  ```
- Publish the companion setup blog post under `_posts/`, wire navigation links in `series/index.html`, `panoramic-view/index.html`, `ai/panoramic-view/presentation-series.md`, `_includes/series_wayfinding.html`, `obs/cockpit.html`, and `assets/data/site-search-index.json`.
- Update Chromium bookmarks (`ruby bin/episode_bookmarks.rb --install`), rebuild Jekyll (`JEKYLL_ENV=development SKIP_IMAGE_OPTIMIZATION=true bundle exec jekyll build && rm -f _site/AGENTS.html _site/AGENTS.md && bin/install-localhost`), verify HTTP 200 and headless Chromium interactions, and cue `obs/overlays/overlay-state.json` via `bin/episode_workbench.rb cue workbench-<next_slug>`.

### Phase 5: Watch-Through Record, Stage & Close the Loop
- Confirm `bin/broadcast --preflight` passes, OBS writes masters to **`/Volumes/Dock_1TB/obs-recordings/`** (keeping internal NVMe clear for `media-pipeline` staging), and check `df -h /System/Volumes/Data` headroom **before** capturing a long `60 fps` session (`>= 16 GiB` free avoids `HydrateMediaAssetJob` deferrals against the `10.0 GB` safety floor).
- **Pre-Recorded Watch-Through Setup (Verified Pattern):**
  - Keep any pre-recorded chaptered supercut or brief (`recorded_preview_id`) verified `embeddable: true` and queued at `00:00` in Chromium Tab 2 (`Video Application Audio (Chromium)`).
  - Place the interactive Visual Lab / diagrams in Tab 3, Research Plan in Tab 4, and living seed artifact in Tab 5 so you can pause the supercut on camera and unpack semantic drift or open seams immediately.
- After recording, move (not copy, when disk is tight) the `.mov` into `studio-workbench/pending/` with a sidecar `.yml` setting `title`, `description`, `tags`, `recorded_at`, `playlist_id`, and `privacy`.
- Once `media-pipeline` finishes publishing, return to Phase 1 for Episode N+2 (and feed the live Whisper transcript + Semantic Drift Audit into the next supercut/iteration).
