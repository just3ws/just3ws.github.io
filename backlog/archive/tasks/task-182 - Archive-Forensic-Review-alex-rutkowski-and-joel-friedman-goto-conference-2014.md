---
id: TASK-182
title: "Archive Forensic Review: Interview with Alex Rutkowski & Joel Friedman on remote pairing at GOTO Chicago 2014"
status: Done
---

# Archive Forensic Review: Interview with Alex Rutkowski & Joel Friedman on remote pairing at GOTO Chicago 2014

## Metadata
- **Interview ID**: alex-rutkowski-and-joel-friedman-goto-conference-2014
- **Transcript ID**: alex-rutkowski-and-joel-friedman-goto-conference-2014
- **Status**: To Do
- **Priority**: Medium
- **Labels**: interview, archive-forensics

## Description
Perform a full archive forensic review on this interview to transform it from a raw transcript into a high-fidelity structured dialogue.

## Guidance
Use the `archive-forensics` skill. This interview is currently in the legacy `content:` format.

1. **Normalize**: Run `./bin/apply_perfect_transcript_rules.rb _data/transcripts/alex-rutkowski-and-joel-friedman-goto-conference-2014.yml`
2. **Structure**: Run `./bin/structure_transcript_heuristics.rb _data/transcripts/alex-rutkowski-and-joel-friedman-goto-conference-2014.yml`
3. **Enrich**: Use the `transcript-conversational-audit` skill for deep semantic analysis and insight extraction.

## Acceptance Criteria
- [ ] Brand name "UGtastic" is perfectly normalized.
- [ ] Monolithic content is converted into `speaker_map` and `turns`.
- [ ] Speakers (M1: Mike Hall, S1: Alex Rutkowski, Joel Friedman) are correctly attributed.
- [ ] Technical jargon is corrected.
- [ ] Key engineering insights are extracted.
- [ ] Site rebuild confirms the "iMessage-style" thread layout is active.
