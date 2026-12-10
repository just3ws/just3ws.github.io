---
layout: minimal
title: "Part 1: From 2007-2015 Community Rooms to the 2026 Recovery"
description: "Tracing the lineage from early Chicago user groups, SCMC, Chicago Code Camp, and UGtastic interviews to the 2026 repository recovery effort."
permalink: /ai/series/sound-above-build-log/part-01-lineage-from-2007-to-2026/
date: 2026-12-10
ai_generated: true
source_kind: ai-generated-research-synthesis
robots: noindex,follow
sitemap: false
---

<article class="page">
  {% include breadcrumbs.html %}

  <header class="home-header" style="margin-bottom: 1.5rem;">
    <div style="display: inline-block; font-size: 0.8rem; font-weight: 800; text-transform: uppercase; color: #e6c384; letter-spacing: 0.05em; background: rgba(230, 195, 132, 0.12); padding: 0.25rem 0.6rem; border-radius: 4px; margin-bottom: 0.5rem;">
      The Sound Above Build Log · Part 1 of 5 · Tier 3 AI Synthesis
    </div>
    <h1 style="margin-top: 0.25rem;">From 2007-2015 Community Rooms to the 2026 Recovery</h1>
  </header>

  <div style="background: var(--color-bg-card, #2a2a37); border-left: 5px solid #e6c384; padding: 1.15rem; border-radius: 0 8px 8px 0; margin-bottom: 2rem;">
    <strong>Provenance Notice:</strong> AI-assisted synthesis built from git commit logs and archived posts in <code>just3ws.github.io</code>. Quarantined under <code>/ai/</code> with <code>noindex,follow</code>.
  </div>

  <h2>1. The 2007-2015 Primary Source Era</h2>
  <p>Long before there was a local transcription pipeline or a Jekyll archive, there were community rooms around Chicago and the Midwest. The earliest artifacts in <code>_posts/</code> go back to 2007-2010: notes on database tooling, developer practices, and local meetups like Chicago Alt.NET (<code>2009-03-12-chicagoalt-net-march-meeting-recap.html</code>) and early Ruby tooling (<code>2010-06-09-rvm-ruby-version-manager-is-neat.html</code>).</p>
  <p>In late 2009, Mike Hall co-founded <strong>Software Craftsmanship McHenry County (SCMC)</strong> with Ryan Gerry and Jim Suchy, hosted at Follett Software Company in McHenry, Illinois. Between 2010 and 2012, the Chicago community also ran <strong>Chicago Code Camp</strong> on a custom Rails application (<code>just3ws/ccs</code>). Then from 2011 through 2015, <strong>UGtastic</strong> captured on-site video interviews at conferences and user groups: SCNA, WindyCityRails, ChicagoWebConf, GOTO Conference, RailsConf, WebVisions, ChiPy, and SCMC.</p>
  <p>Even back in 2013 and 2014, the core problem was already visible: video alone is opaque. You cannot grep a 30-minute conference conversation. In 2014, UGtastic experimented with crowdsourced transcription (<em>Many Hands Make Light Work</em>), because manual transcription by one person simply did not scale.</p>

  <h2>2. The 2016-2023 Bridge Years</h2>
  <p>Git history in <code>just3ws.github.io</code> starts in earnest in December 2016 and January 2017, with 210 commits standing up the Jekyll site as a durable home for older posts and career history. Between 2018 and 2023, the repository saw light, periodic updates (38 commits total across 2017-02 through 2023-11).</p>
  <p>Meanwhile, outside this repository in 2023, the transcription problem got its first real local-hardware answer through <strong>Fluffle</strong> (<code>just3ws/fluffle</code>), a five-Raspberry-Pi cluster running <code>whisper.cpp</code>. That experiment proved local speech-to-text could work without cloud API bills, even if ARM SBCs were slow.</p>

  <h2>3. The 2026 Recovery Surge</h2>
  <p>Starting in January 2026, the pace changed completely. Across 2026 alone, the repository accumulated over 2,200 commits across distinct operational phases:</p>
  <ul>
    <li><strong>Jan - Feb 2026 (359 commits):</strong> Site architecture cleanup, accessibility pass, career history structuring, canonical interview/speaker linking, and static <code>_site/</code> deployment parity.</li>
    <li><strong>Apr - May 2026 (416 commits):</strong> Resume schema normalization, backlog tracking, and heavy transcript cleanup passes (fixing technical terminology and removing AI transcription hallucinations across interviews like Rich Hickey, Aaron Bedra, and Colin Jones).</li>
    <li><strong>Jul - Sep 2026 (786 commits):</strong> CI/hygiene gates, YouTube timestamp seeking, Light/Dark layout parity, prose/Vale audits, case study updates, and narrative alignment.</li>
    <li><strong>Oct - Dec 2026 (664+ commits):</strong> <em>The Sound Above</em> scoping, episode research bookmarks, Wayback Machine article recovery, UGtastic catalog consolidation, conference/community taxonomy pages, and video metadata refreshes.</li>
  </ul>
  <p>Everything built in 2026 exists to make those 2007-2015 conversations searchable, navigable, and honest about their context.</p>

  <p><a href="/ai/series/sound-above-build-log/">Series Index</a> · <a href="/ai/series/sound-above-build-log/part-02-fluffle-to-ztranscribe-and-media-pipeline/">Next: Part 2 (Fluffle, ztranscribe &amp; Media Pipeline) &rarr;</a></p>
</article>
