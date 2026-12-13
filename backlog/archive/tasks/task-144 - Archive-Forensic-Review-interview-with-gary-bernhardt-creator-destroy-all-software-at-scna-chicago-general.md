---
id: TASK-144
title: "Archive Forensic Review: Interview with Gary Bernhardt creator \"Destroy All Software\" at SCNA Chicago"
status: Done
---

# Archive Forensic Review: Interview with Gary Bernhardt creator "Destroy All Software" at SCNA Chicago

## Metadata
- **Interview ID**: interview-with-gary-bernhardt-creator-destroy-all-software-at-scna-chicago-general
- **Transcript ID**: interview-with-gary-bernhardt-creator-destroy-all-software-at-scna-chicago-general
- **Status**: To Do
- **Priority**: Medium
- **Labels**: interview, archive-forensics

## Description
Perform a full archive forensic review on this interview to transform it from a raw transcript into a high-fidelity structured dialogue.

## Guidance
Use the `archive-forensics` skill. This interview is currently in the legacy `content:` format.

1. **Normalize**: Run `./bin/apply_perfect_transcript_rules.rb _data/transcripts/interview-with-gary-bernhardt-creator-destroy-all-software-at-scna-chicago-general.yml`
2. **Structure**: Run `./bin/structure_transcript_heuristics.rb _data/transcripts/interview-with-gary-bernhardt-creator-destroy-all-software-at-scna-chicago-general.yml`
3. **Enrich**: Use the `transcript-conversational-audit` skill for deep semantic analysis and insight extraction.

## Acceptance Criteria
- [ ] Brand name "UGtastic" is perfectly normalized.
- [ ] Monolithic content is converted into `speaker_map` and `turns`.
- [ ] Speakers (M1: Mike Hall, S1: Gary Bernhardt) are correctly attributed.
- [ ] Technical jargon is corrected.
- [ ] Key engineering insights are extracted.
- [ ] Site rebuild confirms the "iMessage-style" thread layout is active.
