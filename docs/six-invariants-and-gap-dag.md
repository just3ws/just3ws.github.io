# Six Derived Invariants & Cross-Repo Gap DAG

Date: 2027-01-01
Sole Author: Mike Hall `<mike@just3ws.com>`

This document reduces the apparent sprawl across `just3ws.github.io`, `media-pipeline`, `ztranscribe`, `zdots`, and `@panoramicviewlabs` into six recurring intentions inverted directly from code, validators, and `# ponytail:` seams already in production. It also records the honest verification denominator as of 2027-01-01 and orders every remaining gap in a strict dependency DAG.

---

## 1. The Six Derived Invariants (Behavior Before Name)

Across the platform, dozens of local guards (`quarantine`, `drift`, `bypass`, `ponytail`, `freshness`, `TMI`) protect the same six invariants under different names:

| # | Invariant Handle | Organic Codebase Evidence | Derived Intention |
| :- | :--- | :--- | :--- |
| 1 | **Epistemic Containment** | `_config.yml:135` (`/ai/` quarantine), `Rakefile:920` (TMI gate), `publish_media_asset_job.rb:65` (`editorial_review_required`, `episode_release_guard`), `bin/validate_ai_disclosures.rb` (`102` flagged articles), `bin/validate_timeline_links.rb` | Fluent or sensitive output never slips onto a public or hiring surface silently. It stays in a labeled lane until a human clears the gate. |
| 2 | **Single-Operator Conservation** | `bin/intake_drive_video.rb:195-249` (`WIP=1`, `df -k` parse, APFS birthtime), `media_staging.rb:18` (fixed defer interval), `publish_media_asset_job.rb:752` (rename preserves FileProvider item), `bin/pipeline:10` | Match concurrency, disk, and abstraction to one operator on one machine. Never pay framework or duplicate-upload tax for imaginary scale. |
| 3 | **Canonical Parity** | `bin/archive/modules/validate.rb:63` (`drift > 0.15`), `video_auto_grade_service.rb` (`unique_cue_ratio`), `youtube_metadata_drift_batch_job.rb`, `bin/validate_obs_setup.rb` (SCSS, OBS, and Typst hex parity + retired-hex guard), `zdots-skills-sync` | When a fact, token, or skill lives in more than one place, the copy must prove it matches the authoritative source or fail loudly. |
| 4 | **Sovereign Provenance** | `zdots graph-audit` (`assert_local!`), `site_video_metadata_sync_job.rb:15` (`min_quota_reserve`), synthetic-voice disclosure in `presentations/2026-retrospective/slides.typ` | Keep inference local, reserve quota for recovery, and never let generated output impersonate live human evidence. |
| 5 | **Receipt-Backed Claims** | `Rakefile:197-204` (`validate_last_modified_output`, `validate_generated_freshness`), `bin/validate_resume_claims.rb` (`75` attested numbers across `13` surfaces), `bin/validate_position_dates.rb` (`28` files) | Every number, date, and exported surface must trace back to a primary artifact. If the source moves, the derived copy fails until rebuilt. |
| 6 | **Scoped Exception** | `publish_media_asset_job.rb:188-229, 337, 514` (`bypass_active?`, `AUDIO_TRANSCRIPTION_BYPASS_RULE`, `"source_preserved" => true`) | When reality needs an exception (such as a wind-noise field clip with no speech), carve out a named, logged bypass for that rule on that asset while every other guard stays locked. |

### Cross-Repo Registry Locations (Resolved)

Three concept registries mentioned in the 2027 baseline seed live in three separate repositories (not all under `just3ws.github.io/_data/`):

1. `just3ws.github.io/_data/concepts.yml` (`269` lines)
2. `panoramicviewlabs/panoramicviewlabs.github.io/_data/laws_deck.yml` (rendered via `scripts/laws_deck.typ`)
3. `just3ws/media-pipeline/config/panoramic_catalog.yml` (served via `app/services/panoramic_catalog_service.rb`)

---

## 1.5 Cross-Repo Registry Ownership (G9 Resolved)

The three registries are **not** duplicates; each owns a distinct bounded role:

| Registry | Location | Role | Items |
| :--- | :--- | :--- | :- |
| **Site Concept Glossary** | `just3ws.github.io/_data/concepts.yml` | Public wiki definitions, aliases, and site graph links | `33` |
| **Practitioner Laws Deck** | `panoramicviewlabs.github.io/_data/laws_deck.yml` | Teaching flashcards (`maxim`, `tension`, `tells`, `counter_move`, `invariant`, `trap`) | `94` |
| **Runtime Asset Catalog** | `media-pipeline/config/panoramic_catalog.yml` | Operational system assets, domains, lifecycles, and relations | Served by `PanoramicCatalogService` |

---

## 2. Verification Denominator (Updated After DAG Run)

Run `ruby bin/audit_denominator.rb` for one live read-only screen showing every repo SHA, dirty count, registry size, datalake count, and validator denominator.

### Verified With Real Exit Codes
- **G1:** `media-pipeline` (`917497e`, `13/13` linters, `1,074` RSpec examples, `0` failures) and `just3ws.github.io` (`063116bac`, `1,542` pages, `0` a11y warnings) pushed cleanly. `ztranscribe` (`50b4911`, `17/17` contract tests) and `panoramicviewlabs.github.io` (`6d843ad`) pushed cleanly.
- **G2:** MediaAsset `#709` live at `https://youtu.be/njPTy8MwOD0` (`status: processed`, `privacy: public`, `oembed=200`), wired into `_data/episodes/workbench-2026-retrospective.yml`, `_data/video_assets.yml`, and `_data/transcripts/`.
- **G3:** `validate_metadata_completeness_budget.rb` PASS (`95.08%` transcript coverage), `validate_seo_metadata_budget.rb` PASS (`0` duplicate titles). All 3 `zdots doctor` warnings documented (`working tree` dirty, `com.zdots.colima-autostart` not loaded, no `com.zdots` unified-log entries in 24h).
- **G4:** `src/templates/resume.typ` exposes canonical contact text on page 1; `validate_resume_quality.rb` exits `0` (`0` errors).
- **G5:** `validate_semantic_output.rb` accepts `CreativeWork` `/id/video/` nodes alongside strict `Interview` validation; exits `0` (`checked=1464`).
- **G6:** `executive-swimlane-board.{fig,png,svg}` re-exported via `@open-pencil/cli` `0.19.0` in Digital Patina (`#faf8f5` paper, `#0f766e` teal, `#b45309` amber, Charter headings).
- **G7:** `panoramic-go` PASS, `panoramic-rb` `8/8` PASS, `panoramic-ts` `5/5` PASS, `panoramic-py` `4/4` unittest PASS (`uv.lock` untracked, `spec` has 2 single-line SVG diffs).
- **G8:** `./bin/just3ws lake build --verbose` completed: `76` repos, `5,557` commits, `14` artifacts, `120` timeline events (`ecosystem.db` `3.84 MB`, `ecosystem.duckdb` `2.26 MB`).
- **G9:** Bounded roles of all 3 registries verified and documented above.
- **G10:** Added read-only `ruby bin/audit_denominator.rb`.

### Remaining Known Blind Spots
- `panoramic-py` untracked `uv.lock` and `spec` 2 single-line SVG diffs (left untouched pending review).
- Other `just3ws` repos (`dehum`, `hallway`, `phalanxduel/*`, `vdots`, `adots`) not test-run in this session.
- `validate_obs_setup.rb` (`62/62`) now runs automatically on every `validate:fast` commit hook.

---

## 3. Gap Remediation DAG

```mermaid
flowchart TD
    G1["G1: Push media-pipeline & just3ws.github.io (in flight)"]
    G2["G2: Close Asset #709 upload & wire recorded_video_id"]
    G3["G3: Run remaining 2 just3ws validators + inspect 2 zdots warnings"]
    G4["G4: Fix mike-hall-resume-typst.pdf page-1 contact extraction"]
    G5["G5: Add Interview JSON-LD to flagged interviews & vimeo-* pages"]
    G6["G6: Re-export OpenPencil executive-swimlane-board in Digital Patina"]
    G7["G7: Run test suites in panoramic-* & spec repos; clean uv.lock/SVG drift"]
    G8["G8: Rebuild 5-org ecosystem datalake (just3ws lake build)"]
    G9["G9: Cross-repo registry map (concepts + laws_deck + panoramic_catalog)"]
    G10["G10: Wire full denominator summary into single read-only audit command"]

    G1 --> G2
    G1 --> G3
    G3 --> G4
    G3 --> G5
    G3 --> G7
    G2 --> G8
    G4 --> G10
    G5 --> G10
    G6 --> G10
    G7 --> G9
    G8 --> G9
    G9 --> G10
```

---

## 4. Ordered Action Table

| ID | Gap / Finding | Invariant | Target Surface | Verification Gate |
| :- | :--- | :--- | :--- | :--- |
| **G1** | Push `917497e` (`media-pipeline`) and `7b068378b` (`just3ws.github.io`) | Receipt-Backed Claims | Both repos (`main`, `master`) | `git push` exits `0` |
| **G2** | Wait for MediaAsset `#709` (`publishing`) to reach `processed`, verify Drive `allocated_blocks=0`, wire `recorded_video_id` into `_data/episodes/workbench-2026-retrospective.yml` | Sovereign Provenance | `media-pipeline`, `just3ws.github.io` | Live `video_id`, clean WebVTT, `episode_workbench.rb prepare` |
| **G3** | Run `validate_metadata_completeness_budget.rb`, `validate_seo_metadata_budget.rb`, and surface the 2 unseen `zdots doctor` warnings | Canonical Parity | `just3ws.github.io`, `zdots` | Exact exit codes + warning lines recorded |
| **G4** | Fix extractable name, email, and phone on page 1 of `exports/resumes/mike-hall-resume-typst.pdf` (the sole remaining `validate_resume_quality.rb` error) | Receipt-Backed Claims | `just3ws.github.io` resume Typst export | `bundle exec ruby bin/validate_resume_quality.rb` exits `0` |
| **G5** | Add `Interview` JSON-LD to flagged `interviews/*` and `interviews/vimeo-*` pages (or explicitly mark non-interview video pages) | Epistemic Containment | `just3ws.github.io` interview templates & data | `bundle exec ruby bin/validate_semantic_output.rb` exits `0` |
| **G6** | Re-export `executive-swimlane-board.{fig,png,svg}` from the updated warm-paper Digital Patina HTML source | Canonical Parity | `assets/diagrams/2026-retrospective/` | Visual check matches `_sass/_p_variables.scss` |
| **G7** | Run native test suites across `panoramic-{go,pg,py,rb,ts}` and `spec`; reconcile `panoramic-py/uv.lock` and `spec` SVG diffs | Canonical Parity | `~/github.com/panoramicviewlabs/*` | Each repo test command exits `0`, clean `git status` |
| **G8** | Rebuild 5-org ecosystem datalake (`./bin/just3ws lake build --verbose`) after `#709` settles | Receipt-Backed Claims | `lake/ecosystem/` | `@panoramicviewlabs`, `media-pipeline`, `ztranscribe` rows populated |
| **G9** | Document/reconcile authoritative ownership across `concepts.yml`, `laws_deck.yml`, and `panoramic_catalog.yml` (single source per field, no silent overlap) | Canonical Parity | 3 repos listed above | Zero conflicting definitions across registries |
| **G10** | Add a single read-only audit entrypoint printing exact pass/fail/not-run denominators for every repo and invariant | Single-Operator Conservation | `zdots` or `bin/pipeline` | One screen shows checked vs. unchecked surface |

### Companion Notes (Deferred, Not Blocking DAG)
- `docs/studio-workbench-ship-of-theseus-briefing.md:43`: historical snapshot (`66 repositories / 4 GitHub organizations`).
- `_data/episodes/episode-08.yml`: missing `conference` field.
- 5 caption-less pre-AI talks queued for local `ztranscribe -mc 0`: `PUv66718DII`, `cbaYX_Diu1s`, `EbLh7rZ3rhU`, `Sir59K8ZDPU`, `WvBtBy011Ww`.
- `MediaAsset #690`: older duplicate of `#697` (*Even the forest has noise*), pending explicit decision.
