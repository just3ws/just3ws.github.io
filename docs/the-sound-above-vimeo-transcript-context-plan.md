# The Sound Above: Vimeo, Transcript, and Context Plan

**Status:** Planning draft  
**Date:** 2026-12-26  
**Series:** The Sound Above  
**Purpose:** Plan a source-faithful section for Corey Haines's own-account videos, their transcripts, and Mike's contextual analysis.

## Intent

The Sound Above can preserve and interpret videos published from Corey Haines's own Vimeo account, including the early Software Journeyman Adventures material the user has in mind. This is a history project: show what those videos captured in their original moment, trace how their lessons influenced or anticipated current practice, and explain what remains useful for future software work. A Brian Liles appearance may be relevant only if it is part of a video from Corey's series; identify that exact source and its rights separately. It does not mean the existing Mike-recorded Brian Liles interview is in scope.

The archive should preserve the source's identity and provenance. A Vimeo link, an allowed embed, permission to keep a working copy, and permission to publish a full transcript are separate facts. A good-faith transcription process improves accuracy and provenance, but it does not grant copyright permission by itself.

## Planning boundary

This plan covers candidate inventory, rights and platform checks, authorized source handling, transcript preparation, editorial context, and the public publication gate. It does not authorize downloading a video, changing Vimeo privacy or embed settings, publishing a transcript, or republishing source footage.

The site publication contract already requires pipeline-synced videos to be explicitly public. Vimeo's Unlisted setting can allow embedding, but an unlisted video is not eligible for Public Canon in this repository. Public visibility and rights clearance must be checked separately. See [CONTEXT.md](../CONTEXT.md) and [ADR 0001](adr/0001-public-archive-publication-contract.md).

## Scope and source inventory

The first inventory target is Corey Haines's own Vimeo account and the exact videos associated with the Software Journeyman Adventures period. Record each original Vimeo URL, account/uploader, title, series relationship, date, and any linked interview or guest. The exact URLs and series membership still need to be identified. The uploader account is evidence of source provenance, not proof that the uploader controls every right in the recording, music, venue, or guest contributions.

The canonical catalog also contains these distinct, existing interview records. They are not the target collection for this plan:

| Existing Mike-recorded item (out of scope) | Vimeo source in the catalog | Transcript record | Current catalog note |
| --- | --- | --- | --- |
| Corey Haines, Clojure and functional programming | [Vimeo 50863074](https://vimeo.com/ugtastic/corey-haines) | `corey-haines-general` | Existing UGtastic interview and transcript, not a video from Corey's own account. |
| Brian Liles, WindyCityRails 2012 | [Vimeo 49265045](https://vimeo.com/49265045) | `brian-liles-windycityrails-2012` | Existing Mike-recorded interview and transcript, not a Corey Haines source video. |

If Corey’s own-account series links to or includes a Brian Liles interview, inventory that item under its actual original source and uploader. Do not substitute the existing WindyCityRails interview record for it. The same distinction applies to the existing Corey Haines UGtastic interview.

## Separate permissions to record

For each source item, record the rights holder and the scope of each permission independently:

1. **Link:** May the public archive point to the original source page?
2. **Embed:** Does the uploader allow embedding, and does the current privacy and domain configuration permit this site?
3. **Process:** May the archive obtain a source file and send it through the local transcription workflow?
4. **Retain:** May the archive keep a local source copy, for how long, and under what access controls?
5. **Publish transcript:** May the archive publish a complete verbatim transcript or captions?
6. **Quote and analyze:** What excerpts, time-coded clips, stills, and adaptations may accompany Mike's commentary?

Keep the evidence for each answer: the source page and account, the date checked, applicable license or written permission, any download and embed settings, and any limits or expiration. The Vimeo account that hosts a file may not be the only rights holder whose authorization matters.

## Proposed source and transcript workflow

### 1. Inventory without acquiring copies

Collect the exact source URL, displayed title, uploader, series or event, date, current Vimeo privacy setting, embed setting, public mirror if any, transcript record, and known provenance. Do not use a downloader or bypass access controls to fill metadata gaps.

### 2. Choose an allowed source path

- If the source is public and embeddable on the intended domain, use Vimeo's player and retain a direct link to Vimeo.
- If the source is public but embedding is disabled, link to the source page and ask the owner before proposing a different presentation.
- If the source is Unlisted, password-protected, private, or otherwise restricted, keep it out of Public Canon under the existing site contract.
- If the source is available only through a Vimeo embed, keep playback on Vimeo. Do not treat playback access as permission for a local archive copy.

### 3. Get processing and retention clearance

Before acquiring a durable file for ztranscribe, establish that the download path is allowed and that the rights holder permits the intended processing and retention. A creator-enabled Vimeo download is a useful permission signal for saving a copy, but this plan does not assume it also covers automated transcription or public transcript distribution. Record the scope in writing when it is not explicit.

If the needed permission is absent, leave the source on its hosting service and develop the page using the permitted embed or link, original analysis, and only the excerpts that have a reviewed basis for use.

### 4. Prepare and review the transcript

For an authorized source, retain provenance from the exact source item through ztranscribe. Keep model and processing details, diarization and confidence limitations, corrections, and validation state visible in the transcript dossier. Review names, technical vocabulary, speaker turns, and timestamps against the source. Keep automated summaries and analysis distinct from the forensic transcript.

Do not make the transcript appear more certain or more canonical than its validation state supports. The existing archive transcript gates in [pipeline continuity](pipeline-continuity.md) remain in force.
### 5. Add historical context and analysis

Give the source its own identity first. Then build the analysis around three questions: what the video records in its historical context; what changed, persisted, or spread into present-day practice; and what lesson can guide future engineering work. Support those connections with evidence and time-coded references. Mark interpretation and uncertainty clearly, and do not let a summary replace source attribution.

### 6. Apply the publication gate

Before a page enters Public Canon, confirm all of the following:

- The source meets the repository's public-privacy rule.
- The exact Vimeo player or outbound link is permitted by the current source settings.
- Rights status separately covers any local copy, retention, transcript, quotation, still, or clip that the page uses.
- Transcript state, source provenance, and correction path are recorded accurately.
- The page makes clear which text is transcript, which is Mike's analysis, and which material is an automated aid.
- The page does not mirror or rehost the source video unless a separate permission expressly allows it.

If rights or provenance remains uncertain, publish only the cleared parts or leave the item pending. Do not use the existence of a Vimeo URL or a public player as proof that a complete transcript is cleared.

## Suggested page shape

1. **Historical frame:** Explain when and where the video sits in Corey Haines's software journeyman travels and why it matters to The Sound Above.
2. **Original source:** Show the permitted Vimeo embed, source title, uploader or creator, date, and direct link.
3. **Then and now:** Add sourced context connecting the recorded practice to what changed or persisted in today's software work.
4. **Transcript access:** Show the complete transcript only after clearance. Otherwise show reviewed excerpts and timecodes that support the analysis.
5. **Lessons for what comes next:** Keep original commentary distinct from the recorded words, connect durable lessons to future practice, and note unresolved interpretations.
6. **Provenance and corrections:** Link to the source, transcript record, transcript state, permissions or license evidence that can be made public, and the correction route.

## Fair-use and platform notes

Fair use is a case-specific assessment under the four statutory factors. Criticism, comment, scholarship, and research are recognized purposes, but they do not automatically make an entire transcript fair use. Amount used and market substitution still matter, and there is no fixed word count or percentage that guarantees a result. A public full transcript therefore needs explicit permission or a documented item-specific review before publication.

In the Seventh Circuit, *Flava Works, Inc. v. Gunter* distinguished a connection to a video hosted elsewhere from creating and uploading a copy. The opinion did not establish permission to make local backups or resolve every embedding and public-performance scenario. A later Fifth Circuit opinion in *Emmerich Newspapers, Inc. v. Particle Media, Inc.* used a different transmission analysis for framed news articles. It is not binding in Illinois and is not a Vimeo interview case. These cases support keeping embed, copy, and transcript decisions separate rather than assuming one rule covers all three.

Vimeo's current help pages make embedding depend on the uploader's embed settings and privacy setting. Its Terms restrict downloading, reproducing, mirroring, and archiving content except where the service expressly authorizes the action or the user has written permission. Check the actual source settings at review time because settings and Terms can change.

This is a publication-planning document, not a legal clearance opinion. Before adopting a blanket rule for public full transcripts or long-term retention of third-party video, get a copyright attorney's review of the proposed workflow and a representative item.

## Decisions still open

- Which exact videos from Corey Haines's own Vimeo account belong in the first candidate set, and how do they relate to the Software Journeyman Adventures series?
- If a relevant series video features Brian Liles or another guest, who uploaded that specific video and which rights holders can authorize the planned uses?
- Should the pipeline add separate, item-level rights states for embedding, processing, retention, and transcript publication?
- What written-permission language should request the source-copy, retention, transcript, quote, and public-context scopes separately?
- Which single Corey Haines source video has enough provenance and clearance to be the first end-to-end pilot?

## References

- [Vimeo: How to embed a video](https://help.vimeo.com/hc/en-us/articles/12426259908881-How-to-embed-my-video)
- [Vimeo: Video privacy settings](https://help.vimeo.com/hc/en-us/articles/12426199699985-About-video-privacy-settings)
- [Vimeo Terms of Service](https://vimeo.com/legal)
- [Vimeo: Download permissions and guidance](https://vimeo.com/blog/post/how-to-download-videos-from-vimeo)
- [17 U.S.C. § 106, exclusive rights](https://www.law.cornell.edu/uscode/text/17/106)
- [17 U.S.C. § 107, fair use](https://www.law.cornell.edu/uscode/text/17/107)
- [U.S. Copyright Office Fair Use Index](https://www.copyright.gov/fair-use/)
- [*Flava Works, Inc. v. Gunter*, Seventh Circuit (2012)](https://law.justia.com/cases/federal/appellate-courts/ca7/11-3190/11-3190-2012-08-02.html)
- [*Emmerich Newspapers, Inc. v. Particle Media, Inc.*, Fifth Circuit (2026)](https://www.ca5.uscourts.gov/opinions/pub/25/25-60550-CV0.pdf)
