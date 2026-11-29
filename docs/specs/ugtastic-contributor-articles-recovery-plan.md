---
layout: minimal
title: UGtastic Contributor Articles Recovery Plan
description: Restore UGtastic guest articles and their assets as local pages.
permalink: /docs/specs/ugtastic-contributor-articles-recovery-plan/
---

# UGtastic Contributor Articles Recovery Plan

## Objective

Recover the complete text and article-specific media for eight James Chesters
interviews and Sean Massa's essay from the local Wayback corpus into durable,
navigable pages on just3ws.com. Keep the original contributor attribution,
dates, URLs, and capture provenance. Make each page readable when the Internet
Archive and the original UGtastic host are unavailable.

This recovery does not change authorship. Preserve James Chesters and Sean
Massa as the authors of their contributions. Mike Hall is the original UGtastic
publisher and archive curator. Do not label these pieces as Mike Hall writing
or AI-generated writing.

## Current state

- The full-text Markdown sources are in
  `context/interviews-history/articles/`. That directory is excluded from the
  Jekyll build, so these files are not public article pages.
- Corresponding captured HTML files are in the local corpus at
  `~/.local/share/just3ws/wayback-corpus/ugtastic/articles_html/`.
- `career_datalake.json` and `.jsonl` include the nine records in
  `publications_and_writings`, with author, source URL, Wayback timestamp, and
  an excerpt. Their record URL currently points to Wayback.
- The guest articles are not in the site's browsable article archive or site
  search as individual just3ws.com pages. Their only reader-facing full-text
  links currently depend on Wayback.
- Captured HTML contains many theme, avatar, sharing-widget, and sidebar images.
  They are not automatically article assets. Inspect article bodies separately.
- The prior site checkpoint is `37eefa89` on `master`. Wave 1 video records and
  the other recovered UGtastic writing are already deployed.

## Recovery inventory

Markdown sources are in `context/interviews-history/articles/`. Captured HTML
is in the local `articles_html/` Wayback corpus. Each row below names the
Markdown source file, legacy path, capture timestamp, and cached HTML file.

**Dmitri Grabov, Hacker News London**, James Chesters

Legacy: `/dmitri-grabov-interview/`; capture: `20140129181602`.
Source: `2014-01-23-dmitri-grabov-interview.md`.
Cached HTML: `dmitri-grabov-interview.html`.

**Richard McAllister, Agile Perth**, James Chesters

Legacy: `/richard-mcallister-agile-perth/`; capture: `20140428073742`.
Source: `2014-04-18-richard-mcallister-agile-perth.md`.
Cached HTML: `richard-mcallister-agile-perth.html`.

**Dan Siepen, Sunday Coder Club**, James Chesters

Legacy: `/sunday-coder-club-sydney/`; capture: `20140428104636`.
Source: `2014-04-10-sunday-coder-club-sydney.md`.
Cached HTML: `sunday-coder-club-sydney.html`.

**Martijn Verburg, London Java Community**, James Chesters

Legacy: `/martijn-verburg-london-java/`; capture: `20140501023621`.
Source: `2014-04-03-martijn-verburg-london-java.md`.
Cached HTML: `martijn-verburg-london-java.html`.

**Andrej Sidorov, Melbourne Node.js**, James Chesters

Legacy: `/andrej-sidorov-nodejs-melbourne-node-js-meetup-group/`;
capture: `20140504130912`.
Source: `2014-04-03-andrej-sidorov-nodejs-melbourne-node-js-meetup-group.md`.
Cached HTML:
`andrej-sidorov-nodejs-melbourne-node-js-meetup-group.html`.

**Andrew Stone, OzBerryPi**, James Chesters

Legacy: `/ozberrypi/`; capture: `20140504130957`.
Source: `2014-04-25-ozberrypi.md`. Cached HTML: `ozberrypi.html`.

**Andy Hicks, London Scala Usergroup**, James Chesters

Legacy: `/interview-andy-hicks-london-scala-usergroup/`;
capture: `20140515011204`.
Source: `2014-04-03-interview-andy-hicks-london-scala-usergroup.md`.
Cached HTML: `interview-andy-hicks-london-scala-usergroup.html`.

**Mario Koppen, Hadoop Munich**, James Chesters per the local datalake

Legacy: `/mario-koppen-organiser-of-hadoop-munich/`;
capture: `20140504130947`.
Source: `2014-04-03-mario-koppen-organiser-of-hadoop-munich.md`.
Cached HTML: `mario-koppen-organiser-of-hadoop-munich.html`.

**Meetups are Hard Work**, Sean Massa

Legacy: `/meetups-hard-work/`; capture: `20140513151542`.
Source: `2014-05-09-meetups-hard-work.md`.
Cached HTML: `meetups-hard-work.html`.

## Durable artifacts to produce

1. **Public article pages:** One locally rendered page per contribution, with a
   stable just3ws.com permalink, the full recovered text, original author,
   original publication date, original UGtastic URL, and the earliest matching
   locally recovered Wayback snapshot. The archive note must link separately to
   the original URL and that earliest snapshot; derive the timestamp from the
   local CDX corpus using a successful HTML capture for the exact legacy path.
1. **Public archive index:** A browsable UGtastic contributor-writing page that
   links to all nine local pages, identifies each author, and links to the
   relevant original/capture as provenance evidence.
1. **Asset manifest:** A tracked manifest mapping each article to every
   article-body image or embedded media item, original URL, capture evidence,
   local path, SHA-256, media type/dimensions, caption/alt text, and publication
   disposition. The manifest must distinguish `preserved_public`,
   `preserved_not_published`, `missing_from_local_corpus`, and
   `not_article_media`
   so shared WordPress chrome is not mistaken for lost content.
1. **Datalake update:** Keep the original source URL and capture timestamp. Add
   the current just3ws page URL as the canonical reader URL, and regenerate both
   JSON and JSONL exports. Readers should reach the local copy first; provenance
   links remain supplemental evidence.
1. **Legacy routing and discovery:** Map the nine original UGtastic paths to
   their local pages, add the pages to site search and the public archive index,
   and include them in generated publication counts and sitemap output.

## Staged execution

### Stage 1: Freeze and compare sources

- Confirm a clean worktree and record the starting commit.
- Match each Markdown source to its exact local captured HTML using the table
  above. Do not call Wayback APIs while the exact local capture exists.
- Compare article-body text after removing WordPress navigation, comments,
  sharing controls, ads, and theme chrome. Record omissions, extraction errors,
  title variants, and Unicode normalization issues before publishing.
- Compute and record SHA-256 for each source Markdown file and captured HTML.
- Preserve the current source files as evidence. Make corrections in the
  publishable page layer or a documented normalized copy; do not silently
  rewrite the evidence source.

### Stage 2: Reconcile article media

- Parse only each captured article's main content region. Enumerate images,
  audio, video, downloadable files, and meaningful captions. Exclude shared
  headers, author avatars, related-post thumbnails, comment avatars, tracking,
  and WordPress widget assets unless the article itself uses them as evidence.
- Search the local Wayback corpus and known local archive storage for each
  referenced binary. Use a remote Wayback fetch only when the exact asset URL is
  verified missing locally, and record the request URL, capture, result, and
  checksum.
- Copy recovered, approved article assets under
  `assets/images/ugtastic/` or the matching media directory.
  Keep source bytes unchanged; record transformations separately if a web
  derivative is needed.
- Give each asset a SHA-256 and record its source, author/credit, dimensions,
  caption, alt text, and whether it is safe to publish. Preserve discovered
  bytes locally even when rights or identity are unclear; mark those
  `preserved_not_published` rather than linking a public page to Wayback.
- Keep ordinary outbound references as outbound citations. Core article text
  and article-specific media must not require the original host or Wayback to
  render.

### Stage 3: Publish locally with attribution

- Add the nine articles as canonical Jekyll content, using an archive-article
  layout or equivalent pattern that displays the contributor byline and a
  concise recovery/provenance note.
- Preserve the authors' words and article context. Do not merge or paraphrase
  contributions. Correct only demonstrable capture/encoding errors, and record
  each correction in the recovery manifest.
- Use stable routes under `/ugtastic/contributor-articles/`; add redirects from
  each original path and retain the original URL in structured provenance.
- Add a public index linked from the UGtastic archive hub and the site's
  interview/history discovery surfaces. Ensure all nine pages are in global
  search, sitemap, and the CareerOS datalake.
- Use local copies for all article-body images/media that are approved for
  publication. A Wayback link may document provenance but must not be the only
  route to the article or any required asset.

### Stage 4: Validate and release

- Validate that all nine articles have full text, correct bylines/dates,
  source/capture metadata, stable local URLs, and no unintended template chrome.
- Validate that every in-body media reference resolves to the local site or is
  explicitly recorded as an outbound citation. Fail the release if an
  article-body asset silently depends on Wayback.
- Run archive data, generated freshness, transcript/content, Markdown, Jekyll,
  HTML-Proofer, public-surface, and publication-safety checks appropriate to
  the changed paths.
- Install with `bin/install-localhost`; verify all nine routes, the index, site
  search, redirects, and datalake locally. After pushing, verify those same
  public routes and that the datalake points to just3ws pages.
- Commit source, generated outputs, asset manifest, and documentation together;
  update the local-only rolling handoff with commit SHA, deployment state, and
  any held/missing assets.

## Completion criteria

- All nine full articles render from just3ws.com without fetching Wayback.
- Every article is discoverable from the public index and site search.
- Original contributor attribution, publication date, original path, and capture
  provenance remain visible and machine-readable.
- Every article-specific asset found in the source is either locally preserved
  with checksum and provenance or explicitly documented as missing. No
  article-body media URL relies on Internet Archive hosting.
- The CareerOS datalake exposes each local page as the canonical URL while
  retaining the archival source and capture as evidence.
- Local verification and post-deploy production verification are recorded in
  the handoff.

## Resume instructions

Start from the current `master` checkout and this file. First inspect
`git status --short`, then compare the nine local Markdown files with the
matching `articles_html` captures listed above. Resume at **Stage 1**; no new
Wayback request is needed unless a specific local source or asset is proven
missing. The current nine records are discoverable in
`career_datalake.json` under `publications_and_writings` by author and
`kind` (`guest_interview` or `guest_essay`).
