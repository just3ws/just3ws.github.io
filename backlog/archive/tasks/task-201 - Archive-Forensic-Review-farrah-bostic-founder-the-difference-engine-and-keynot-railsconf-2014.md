---
id: TASK-201
title: "Archive Forensic Review: Interview with Farrah Bostic on The Difference Engine and keynote perspective at RailsConf 2014"
status: Done
---

# Archive Forensic Review: Interview with Farrah Bostic on The Difference Engine and keynote perspective at RailsConf 2014

## Metadata
- **Interview ID**: farrah-bostic-founder-the-difference-engine-and-keynot-railsconf-2014
- **Transcript ID**: farrah-bostic-founder-the-difference-engine-and-keynot-railsconf-2014
- **Status**: To Do
- **Priority**: Medium
- **Labels**: interview, archive-forensics

## Description
Perform a full archive forensic review on this interview to transform it from a raw transcript into a high-fidelity structured dialogue.

## Guidance
Use the `archive-forensics` skill. This interview is currently in the legacy `content:` format.

1. **Normalize**: Run `./bin/apply_perfect_transcript_rules.rb _data/transcripts/farrah-bostic-founder-the-difference-engine-and-keynot-railsconf-2014.yml`
2. **Structure**: Run `./bin/structure_transcript_heuristics.rb _data/transcripts/farrah-bostic-founder-the-difference-engine-and-keynot-railsconf-2014.yml`
3. **Enrich**: Use the `transcript-conversational-audit` skill for deep semantic analysis and insight extraction.

## Acceptance Criteria
- [ ] Brand name "UGtastic" is perfectly normalized.
- [ ] Monolithic content is converted into `speaker_map` and `turns`.
- [ ] Speakers (M1: Mike Hall, S1: Farrah Bostic) are correctly attributed.
- [ ] Technical jargon is corrected.
- [ ] Key engineering insights are extracted.
- [ ] Site rebuild confirms the "iMessage-style" thread layout is active.
