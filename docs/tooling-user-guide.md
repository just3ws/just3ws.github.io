# Engineering Tooling & Operational User Guide

This guide provides clear instructions on **why** and **how** to use the primary executable tools and AI skills in this repository to accomplish common platform tasks.

---

## 1. Executive Pitch Brief Generator (`bin/generate_executive_brief.rb`)

### Why Use It
When applying for Staff/Principal Engineer or Platform Architect roles, engineering leadership and recruiters respond far more effectively to a tailored 1-page executive pitch than a generic resume. This tool reads canonical YAML data (`_data/resume/`) and generates a custom executive brief mapping your 4D System Cartography case studies (OneMain Financial, Phalanx Duel, WWWorkRemote) directly to the target company's platform scaling challenges.

### How to Use It
```bash
# View CLI usage and options
ruby bin/generate_executive_brief.rb --help

# Generate a brief for a specific company and role
ruby bin/generate_executive_brief.rb "Stripe" "Principal Software Engineer"
ruby bin/generate_executive_brief.rb "Datadog" "Staff Platform Architect"
```

**Output Location:** `tmp/executive_briefs/brief_<company_name>.md`

---

## 2. Job Lead Evaluator & Match Bridge (`bin/evaluate_job_lead.rb`)

### Why Use It
Evaluates active job leads from `wwworkremote.localhost` against your canonical resume data (`_data/resume/`) and personal OS strategy guidelines (`zdots-ctx`). Fits match scoring via `bin/wwwr match` (`LLM::ProfileMatcher`) in `wwworkremote/core` and generates calibrated 1-page executive pitch briefs.

### How to Use It
```bash
# View CLI usage and options
ruby bin/evaluate_job_lead.rb --help

# Evaluate a specific lead or job posting by ID
ruby bin/evaluate_job_lead.rb --posting 5048
ruby bin/evaluate_job_lead.rb --lead 112

# Run a fresh LLM match scan via bin/wwwr
ruby bin/evaluate_job_lead.rb --posting 5048 --escalate
```

**Output Location:** `docs/executive-briefs/<company>_<role>.md`

---

## 3. PDF Resume Exporters (`bin/regenerate_resumes`, `bin/generate_pdf_resume.js`)

### Why Use It
Recruiters and hiring portals often require a traditional PDF attachment. Rather than manually exporting from a web browser, this automated Playwright workflow renders crisp, print-optimized PDF packages for all 5 resume archetypes and exports them directly to `$HOME/Desktop/resumes` (with repository mirrors in `exports/resumes/` and `_site/exports/`).

### How to Use It
```bash
# Regenerate archetype metadata and export PDFs to $HOME/Desktop/resumes
./bin/regenerate_resumes

# Or via Rake
bundle exec rake resumes

# Or via the pipeline runner
./bin/pipeline resumes

# Or run the direct Node script (supports custom destination)
node bin/generate_pdf_resume.js --dest ~/Desktop/resumes

# Validate PDF export integrity and file size budget in CI
ruby bin/validate_exports.rb
```

**Output Locations:**
- Desktop: `$HOME/Desktop/resumes/` (human-friendly named PDFs for all archetypes)
- Repository exports: `exports/` and `exports/resumes/`
- Site distribution: `_site/exports/`

---

## 4. Stdio MCP Protocol Verification Suite (`bin/verify_mcp_spec.js`)

### Why Use It
To maintain 100% self-verifying site integrity. This script connects directly to the repository's stdio MCP server (`bin/mcp_server.js`) to execute end-to-end schema validation (`validate_data.rb`), HTML link checking across 820+ pages (`html-proofer`), SEO metadata budget verification, and workspace skill manifest audits.

### How to Use It
```bash
# Execute full MCP verification suite
node bin/verify_mcp_spec.js
```

---

## 5. Unified Pipeline Runner (`bin/pipeline`)

### Why Use It
Provides a single, standardized entry point for all site build, test, and deployment workflows, preventing command drift between local development and GitHub Actions CI.

### How to Use It
```bash
# Build the production static site
./bin/pipeline build

# Run the complete test and validation suite
./bin/pipeline test

# Launch local development server on http://127.0.0.1:4000/
./bin/server

# Regenerate locally, then run the full CI gate
./bin/pipeline ci

# Verify committed artifacts without regeneration, matching GitHub Actions
./bin/pipeline verify
```

## 6. Public Surface Auditor (`bin/audit_public_surface.rb`)

The public site is an edited surface. This audit checks both the source content
roots and the generated `_site/` boundary before publication. It reports
credential-shaped values, personal and health context, uncertain recollections,
local paths, internal files, backlog routes, and AI pages missing quarantine
metadata. Reports are redacted and remain under `tmp/`.

```bash
# Inventory review candidates
ruby bin/audit_public_surface.rb --json

# Publication gate
ruby bin/audit_public_surface.rb --strict

# Inspect the operator surfaces
ruby bin/audit_public_surface.rb --help
ruby bin/audit_public_surface.rb --man
ruby bin/audit_public_surface.rb --completion zsh
```

```mermaid
flowchart TD
  A[Private context] --> B[Human curation]
  B --> C[Public canon]
  C --> D[Jekyll build]
  D --> E[Source and _site audit]
  E -->|critical or unresolved| F[Local redacted queue]
  F --> B
  E -->|strict pass| G[Release]
```

The audit is a decision aid, not an automated consent or truth engine. When a
detail is uncertain, identifying, or not clearly yours to publish, hold it or
generalize it while preserving the useful lesson.

---

## 6. Registered Agent Skills (`.agents/skills/`)

### Why Use Them
Agents and subagents operating in this workspace rely on registered skills to perform specialized audits without manual instruction:

1. **`job-lead-evaluator`** (`.agents/skills/job-lead-evaluator/SKILL.md`): Evaluates job leads from `wwworkremote.localhost` against personal OS context and canonical resume data.
2. **`executive-brief-generator`** (`.agents/skills/executive-brief-generator/SKILL.md`): Formats 1-page executive pitch briefs for specific Principal Engineer opportunities.
3. **`system-cartographer`** (`.agents/skills/system-cartographer/SKILL.md`): Audits legacy codebases and structures 4-dimensional cartography breakdowns.
4. **`prose-humanity-auditor`** (`.agents/skills/prose-humanity-auditor/SKILL.md`): Audits technical writing across site Markdown, YAML data, and resume surfaces for plain language, cognitive load (<20 wps), and zero AI jargon.
5. **`no-em-dashes`** (`.agents/skills/no-em-dashes/SKILL.md`): Enforces em-dash-free writing across prose, case studies, briefs, and documentation.
6. **`canonical-surface-steward`** (`.agents/skills/canonical-surface-steward/SKILL.md`): Keeps identity declarations, shorthand, agents, documentation, CLI help, validators, and generated surfaces synchronized.

These 8 are the skills in this directory with real `SKILL.md` content. The
remaining registered capabilities may exist only as `.claude/agents/*.md`
subagent personas (TASK-262), a different mechanism from a loaded skill. Do not
assume every AGENTS.md-named capability has a matching skill file here.

---

## 7. Executive Brief PDF Exporter & Lightweight CI Parity (`bin/export_brief_pdfs.js`)

### Why Use It
Generates print-optimized 1-page PDF pitch briefs under `exports/briefs/pdfs/` for all executive briefs created in `exports/briefs/`. 

### CI Dependency Safety Pattern
To prevent CI pipeline build failures on lightweight containers (where Node browser dependencies like Playwright are not installed during the static compilation phase), headless exporter scripts wrap browser imports in a graceful fallback:

```javascript
let chromium;
try {
  ({ chromium } = require('playwright'));
} catch (err) {
  console.warn('⚠️ [Brief PDF Exporter] Playwright module not available in this environment. Skipping PDF re-rendering (pre-built PDFs in exports/ will be preserved).');
  process.exit(0);
}
```

This pattern ensures static site builds (`rake build`) remain 100% reliable on light CI jobs while preserving pre-rendered vector PDF artifacts tracked in git.

---

## 8. Automated Resume Quality & ATS Validator (`bin/validate_resume_quality.rb`)

### Why Use It
Simulates ATS plain-text parsing (Greenhouse, Lever, Workday), verifies action verb density, asserts Staff+/Principal competency keyword coverage, checks Schema.org `Person` JSON-LD linked data, and enforces strict `no-em-dashes` compliance and datalake parity.

### How to Use It
```bash
# View CLI options
ruby bin/validate_resume_quality.rb --help

# Run standalone resume quality and ATS parseability audit
ruby bin/validate_resume_quality.rb
bundle exec rake validate:resume_quality
```

---

## 9. ATS Benchmark & Keyword Density Engine (`bin/benchmark_ats_keywords.rb`)

### Why Use It
Evaluates plain-text and markdown resume exports against 5 target Staff+/Principal role requirement profiles (Huntress Rails/SOC, Coder Platform, Enterprise Telemetry, Fintech Modernizer, Founding Staff AI). Calculates composite match scores, section extraction rates, and hard skill coverage.

### How to Use It
```bash
# View CLI options
ruby bin/benchmark_ats_keywords.rb --help

# Run the benchmark suite interactively
bundle exec rake benchmark:ats

# Run with custom failure thresholds in CI
ruby bin/benchmark_ats_keywords.rb --fail-under=85.0 --min-archetype=75.0
bundle exec rake validate:ats_benchmarks
```

---

## 10. CareerOS Datalake Query Engine (`bin/query_career_datalake.rb`)

### Why Use It
Provides deterministic, instantaneous command-line search across the technical history archive (29 positions, 136 skills, 156 articles, 211 oral history interviews, 4D case studies, and archetype positioning strategies).

### How to Use It
```bash
# View man page and comprehensive integration guide
ruby bin/query_career_datalake.rb --man

# Query technology provenance and timeline
ruby bin/query_career_datalake.rb --tech "OpenTelemetry"
ruby bin/query_career_datalake.rb --tech "PostgreSQL"

# Query full position dossier for a company
ruby bin/query_career_datalake.rb --company "onemain"

# Query archetype positioning strategy
ruby bin/query_career_datalake.rb --archetype "principal_systems_architect"

# Emit raw structured JSON for tool chaining or prompt injection
ruby bin/query_career_datalake.rb --tech "Rails" --json
```

---

## 11. Automated Resume Claims & Attestation Gate (`bin/validate_resume_claims.rb`)

### Why Use It
Prevents hallucinated numbers, metric drift, or unattested scale claims from appearing on public resume and case study surfaces. Scans percentage, multiplier, and scale claims against canonical sources (`_data/resume/` and `_data/case_studies.yml`) or the allowlist registry (`_data/resume_claim_allowlist.yml`).

### How to Use It
```bash
# Run strict gate (exits non-zero if unattested metrics exist)
ruby bin/validate_resume_claims.rb

# Run automated AI semantic adjudication on pending findings
ruby bin/validate_resume_claims.rb --explain
```

---

## 12. WITC Corpus SQLite Query Engine (`bin/query_witc_corpus.rb`)

### Why Use It
Enables full-text search across the complete historical oral history and developer interview corpus indexed in `lake/witc/corpus.db` (117MB SQLite FTS5 database).

### How to Use It
```bash
# View corpus volume and document distribution statistics
ruby bin/query_witc_corpus.rb --stats

# Run full-text search across all documents
ruby bin/query_witc_corpus.rb --search "distributed tracing" --limit 10

# Filter search by source kind (transcript, source, documentation, metadata)
ruby bin/query_witc_corpus.rb --search "database migration" --kind transcript

# Emit structured JSON for subagent ingestion
ruby bin/query_witc_corpus.rb --search "chaos engineering" --json
```

---

## 13. Voice Corpus Slicing, Pronunciation Reference & Local Preview (`bin/slice_voice_corpus.py`, `bin/generate_interviewee_pronunciation_guide.rb`, `bin/voice_preview.sh`)

### Why Use Them
Provides end-to-end local voice corpus preparation and zero-shot preview on Apple Silicon without touching cloud TTS APIs:
- **`bin/slice_voice_corpus.py`** (`./bin/pipeline media voice-slice`): Splits Zoom H2n `48 kHz` WAV recordings at silence boundaries, transcribes in loop-safe windows (`whisper-cli -mc 0`), drops `"retake"` / `"scratch that"` flubs, maps takes against `docs/voice-corpus-tier2-prompts.md`, writes `audit.json`, and exports `24 kHz` mono `16-bit` WAV clips + `manifest.json` (including `[MOOD]` tags).
- **`bin/generate_interviewee_pronunciation_guide.rb`** (`./bin/pipeline media voice-pronounce`): Extracts opening self-introduction turns and `0:00` YouTube/archive jump links for all UGtastic interviewees into a searchable HTML pronunciation reference sheet on Google Drive.
- **`bin/voice_preview.sh`** (`./bin/pipeline media voice-preview`): Speaks arbitrary text locally via `mlx-audio` (`mlx-community/chatterbox-turbo-fp16`) conditioned on a default H2n reference clip, any `dataset-v2` `--tone` mood clip, or a custom `--ref` WAV.

### How to Use Them
```bash
# Audit and slice one or more H2n block WAVs into dataset-v2/
./bin/pipeline media voice-slice \
  --input ~/ai/media-pipeline/just3ws-mike/the-sound-above/assets/voice-corpus/raw/H2N_SD-2026-12-06/STEREO/FOLDER01/tier2-block-*.wav \
  --out-dir ~/ai/media-pipeline/just3ws-mike/the-sound-above/assets/voice-corpus/dataset-v2

# Regenerate the 167-guest UGtastic pronunciation reference sheet in Google Drive
./bin/pipeline media voice-pronounce

# Speak arbitrary text in Mike's voice (default reference or mood-conditioned)
./bin/pipeline media voice-preview "Hey everybody, Mike Hall here, testing the local model."
./bin/pipeline media voice-preview --tone warm "It's genuinely good to sit down and talk through how you built this."
```
