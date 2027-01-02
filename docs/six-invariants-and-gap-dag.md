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

## 2. Honest Verification Denominator (2027-01-01)

### Verified With Real Exit Codes
- `just3ws.github.io`: `1,541` pages built (`0` a11y warnings), `535` Markdown files linted, `255` `last_modified` entries verified, `510/512` video assets linked with `0` orphan/duplicate/invalid transcripts, `62/62` OBS + Typst theme-parity assertions wired into `validate:fast`, `4/4` Typst decks compiled with zero warnings (`10`, `13`, `9`, `9` pages), `20` of `22` `bin/validate*.rb` scripts executed.
- `zdots`: `zdots doctor` (`46` passed, `3` warnings prior to `zdots-skills-sync`, `0` failures), `zdots graph-audit` (`7` ok, `0` warn, `0` fail, `194` `bin/` entrypoints).
- `ztranscribe`: pushed (`50b4911`), `17/17` contract tests green (strict `mypy`, `panoramic.event.v1` emission, `doctor.schema.json`).
- `media-pipeline`: `13/13` static linters + Brakeman green, `sound_above_curriculum_service_spec.rb` fixed (`5/5`) and committed (`917497e`); pre-push suite running.
- `panoramicviewlabs.github.io`: pushed (`6d843ad`); `spec/schemas` vs `panoramicviewlabs.github.io/schemas` diff is empty.
- `panoramic-view/SKILL.md`: all `4` synced copies (`zdots`, `just3ws.github.io`, `media-pipeline`, `ztranscribe`) share SHA-256 `e49778a87a7c`.

### Not Yet Verified (Known Blind Spots)
- Test suites inside `panoramic-go`, `panoramic-pg`, `panoramic-py`, `panoramic-rb`, `panoramic-ts`, and `spec`.
- Untracked/modified files in `panoramic-py` (`uv.lock`) and `spec` (`docs/diagrams/svg/agent-role-lift-and-tensions.svg`, `roadmap-dag.svg`).
- The remaining `2` `zdots doctor` warnings beyond `skills sync`.
- `just3ws.github.io/bin/validate_metadata_completeness_budget.rb` and `bin/validate_seo_metadata_budget.rb`.
- Other `just3ws` repos (`dehum`, `hallway`, `phalanxduel/*`, `vdots`, `adots`).
- Live browser visual spot-check after Digital Patina theme changes (only build + a11y + HTTP `200` checked).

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
