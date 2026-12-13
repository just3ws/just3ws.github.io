---
id: TASK-206
title: "Archive Forensic Review: Interview with Richard Schneeman on Heroku, open source, and Rails operations at RailsConf 2014"
status: Done
---

# Archive Forensic Review: Interview with Richard Schneeman on Heroku, open source, and Rails operations at RailsConf 2014

## Metadata
- **Interview ID**: richard-schneeman-hacker-at-heroku-and-avid-f-oss-contributor-railsconf-2014
- **Transcript ID**: richard-schneeman-hacker-at-heroku-and-avid-f-oss-contributor-railsconf-2014
- **Status**: To Do
- **Priority**: Medium
- **Labels**: interview, archive-forensics

## Description
Perform a full archive forensic review on this interview to transform it from a raw transcript into a high-fidelity structured dialogue.

## Guidance
Use the `archive-forensics` skill. This interview is currently in the legacy `content:` format.

1. **Normalize**: Run `./bin/apply_perfect_transcript_rules.rb _data/transcripts/richard-schneeman-hacker-at-heroku-and-avid-f-oss-contributor-railsconf-2014.yml`
2. **Structure**: Run `./bin/structure_transcript_heuristics.rb _data/transcripts/richard-schneeman-hacker-at-heroku-and-avid-f-oss-contributor-railsconf-2014.yml`
3. **Enrich**: Use the `transcript-conversational-audit` skill for deep semantic analysis and insight extraction.

## Acceptance Criteria
- [ ] Brand name "UGtastic" is perfectly normalized.
- [ ] Monolithic content is converted into `speaker_map` and `turns`.
- [ ] Speakers (M1: Mike Hall, S1: Richard Schneeman) are correctly attributed.
- [ ] Technical jargon is corrected.
- [ ] Key engineering insights are extracted.
- [ ] Site rebuild confirms the "iMessage-style" thread layout is active.
