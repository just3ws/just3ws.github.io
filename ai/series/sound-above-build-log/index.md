---
layout: minimal
title: "The Sound Above Build Log: Archive Recovery, Tooling, and Experiments"
description: "A 6-part series tracing how 2007-2015 software craftsmanship history connects to Fluffle, ztranscribe, media-pipeline, Chicago Code Camp recovery, OBS preparation, AI-assisted curation, and what it actually cost."
permalink: /ai/series/sound-above-build-log/
date: 2026-12-10
ai_generated: true
source_kind: ai-generated-research-synthesis
robots: noindex,follow
sitemap: false
---

<article class="page series-overview-page">
  {% include breadcrumbs.html %}

  <header class="home-header" style="margin-bottom: 1.5rem;">
    <div style="display: inline-block; font-size: 0.8rem; font-weight: 800; text-transform: uppercase; color: #e6c384; letter-spacing: 0.05em; background: rgba(230, 195, 132, 0.12); padding: 0.25rem 0.6rem; border-radius: 4px; margin-bottom: 0.5rem;">
      Tier 3 Archival Synthesis · Build Log Series · Work In Progress
    </div>
    <h1 style="margin-top: 0.25rem;">The Sound Above Build Log</h1>
    <p style="font-size: 1.05rem; line-height: 1.65; color: var(--color-text-muted, #c8c093);">
      How a 2007-2015 archive of software craftsmanship interviews, user groups, and conference code turned into a 2026 recovery pipeline, and why The Sound Above itself is still an active work in progress.
    </p>
  </header>

  <div style="background: var(--color-bg-card, #2a2a37); border-left: 5px solid #e6c384; padding: 1.25rem; border-radius: 0 8px 8px 0; margin-bottom: 2rem;">
    <strong>Provenance &amp; Quarantine Notice:</strong> This series was synthesized with AI assistance directly from this repository's git history, documentation, OBS configuration, and published post archive. It is quarantined under <code>/ai/</code> with <code>noindex,follow</code> so machine-assisted build logs stay clearly separated from Tier 1 human essays in <a href="/writing/">/writing/</a>.
  </div>

  <h2>Three Eras, One Lineage</h2>
  <p>The tooling running this site in December 2026 did not appear out of nowhere. Every script, queue, and transcription pass traces back to problems that started in the 2007-2015 community rooms.</p>

  <div style="overflow-x: auto; margin-bottom: 2rem;">
    <table>
      <thead>
        <tr>
          <th>Era</th>
          <th>Window</th>
          <th>What Happened</th>
        </tr>
      </thead>
      <tbody>
        <tr>
          <td><strong>1. The Original Rooms</strong></td>
          <td>2007 - 2015</td>
          <td>Early technical writing (2007-2010), Software Craftsmanship McHenry County (co-founded late 2009), Chicago Alt.NET, Chicago Code Camp (2010-2012), and UGtastic conference interviews (2011-2015).</td>
        </tr>
        <tr>
          <td><strong>2. Migrations &amp; Precursors</strong></td>
          <td>2016 - 2023</td>
          <td>Initial <code>just3ws.github.io</code> Jekyll buildout (210 commits in Dec 2016 - Jan 2017) and the 2023 <strong>Fluffle</strong> experiment: five Raspberry Pi 4s running <code>whisper.cpp</code> across 1,017 Dead Rabbit Radio episodes.</td>
        </tr>
        <tr>
          <td><strong>3. Recovery &amp; Curation</strong></td>
          <td>Jan - Dec 2026</td>
          <td>Over 2,200 commits in 2026: <code>ztranscribe</code> on Apple Silicon, <code>media-pipeline</code> Maildir queues, Chicago Code Camp Colima resurrection, Wayback Machine recovery, OBS Studio 33 setup, and ongoing Sound Above experiments.</td>
        </tr>
      </tbody>
    </table>
  </div>

  <h2>Series Parts</h2>
  <section style="display: grid; gap: 1.15rem; margin-bottom: 2.5rem;">
    <div style="background: var(--color-bg-card, #2a2a37); padding: 1.35rem; border-radius: 8px; border: 1px solid var(--color-border, #363646);">
      <div style="font-size: 0.8rem; font-weight: 800; text-transform: uppercase; color: #e6c384;">Part 1 · Lineage</div>
      <h3 style="margin: 0.25rem 0 0.45rem;"><a href="/ai/series/sound-above-build-log/part-01-lineage-from-2007-to-2026/">From 2007-2015 Community Rooms to the 2026 Recovery</a></h3>
      <p style="margin: 0;">How early Chicago user groups, Chicago Code Camp, and UGtastic created the primary-source archive that 2026 tooling is still reasoning through.</p>
    </div>

    <div style="background: var(--color-bg-card, #2a2a37); padding: 1.35rem; border-radius: 8px; border: 1px solid var(--color-border, #363646);">
      <div style="font-size: 0.8rem; font-weight: 800; text-transform: uppercase; color: #e6c384;">Part 2 · Transcription &amp; Media Pipeline</div>
      <h3 style="margin: 0.25rem 0 0.45rem;"><a href="/ai/series/sound-above-build-log/part-02-fluffle-to-ztranscribe-and-media-pipeline/">From Five Raspberry Pis (Fluffle) to ztranscribe and Media Pipeline</a></h3>
      <p style="margin: 0;">How Fluffle's dotfile state markers and 16kHz WAV pipeline evolved into ztranscribe, 5-state Maildir queues, and automated YouTube publishing.</p>
    </div>

    <div style="background: var(--color-bg-card, #2a2a37); padding: 1.35rem; border-radius: 8px; border: 1px solid var(--color-border, #363646);">
      <div style="font-size: 0.8rem; font-weight: 800; text-transform: uppercase; color: #e6c384;">Part 3 · Historical Mining</div>
      <h3 style="margin: 0.25rem 0 0.45rem;"><a href="/ai/series/sound-above-build-log/part-03-chicago-code-camp-and-wayback-mining/">Mining the Past: Chicago Code Camp and Wayback Machine Recovery</a></h3>
      <p style="margin: 0;">Booting 2012 Rails 3 / Ruby 1.9.3 in Colima, cross-checking against May 2012 Internet Archive captures, and recovering lost UGtastic context.</p>
    </div>

    <div style="background: var(--color-bg-card, #2a2a37); padding: 1.35rem; border-radius: 8px; border: 1px solid var(--color-border, #363646);">
      <div style="font-size: 0.8rem; font-weight: 800; text-transform: uppercase; color: #e6c384;">Part 4 · Production &amp; Experiments</div>
      <h3 style="margin: 0.25rem 0 0.45rem;"><a href="/ai/series/sound-above-build-log/part-04-obs-studio-workbench-and-sound-above-experiments/">The Sound Above WIP: OBS Preparation, Toolchain, and Experiments</a></h3>
      <p style="margin: 0;">Why The Sound Above is still in development (including holding back Episode 1 with Sergio Pereira), and how OBS, Textream, and bin/broadcast are wired.</p>
    </div>

    <div style="background: var(--color-bg-card, #2a2a37); padding: 1.35rem; border-radius: 8px; border: 1px solid var(--color-border, #363646);">
      <div style="font-size: 0.8rem; font-weight: 800; text-transform: uppercase; color: #e6c384;">Part 5 · AI in the Loop</div>
      <h3 style="margin: 0.25rem 0 0.45rem;"><a href="/ai/series/sound-above-build-log/part-05-ai-assisted-recovery-and-curation/">AI in the Loop: Using Machines to Recover Human History</a></h3>
      <p style="margin: 0;">Where AI actually helped (Whisper transcription, hallucination cleanup, datalake indexing, and writing this build log) and where the human quarantine boundary sits.</p>
    </div>

    <div style="background: var(--color-bg-card, #2a2a37); padding: 1.35rem; border-radius: 8px; border: 1px solid var(--color-border, #363646);">
      <div style="font-size: 0.8rem; font-weight: 800; text-transform: uppercase; color: #e6c384;">Part 6 · Reckoning</div>
      <h3 style="margin: 0.25rem 0 0.45rem;"><a href="/ai/series/sound-above-build-log/part-06-cost-patreon-and-making-it-anyway/">What It Cost, Patreon, and Making It Anyway</a></h3>
      <p style="margin: 0;">Recovering interviews thought lost, the real math of early Patreon support and Final Cut Pro X, and why making awkward work still shaped everything that followed.</p>
    </div>
  </section>

  <p><a href="/interviews/">Back to UGtastic Interviews</a> · <a href="/ai/">Back to AI Syntheses</a></p>
</article>
