---
layout: minimal
title: "Part 4: The Sound Above WIP: OBS Preparation, Toolchain, and Experiments"
description: "Why The Sound Above is still in development, why Episode 1 with Sergio Pereira is held back from promotion, and how the OBS Studio 33 toolchain is wired."
permalink: /ai/series/sound-above-build-log/part-04-obs-studio-workbench-and-sound-above-experiments/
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
      The Sound Above Build Log · Part 4 of 5 · Tier 3 AI Synthesis
    </div>
    <h1 style="margin-top: 0.25rem;">The Sound Above WIP: OBS Preparation, Toolchain, and Experiments</h1>
  </header>

  <div style="background: var(--color-bg-card, #2a2a37); border-left: 5px solid #e6c384; padding: 1.15rem; border-radius: 0 8px 8px 0; margin-bottom: 2rem;">
    <strong>Provenance Notice:</strong> AI-assisted synthesis grounded in <code>obs/README.md</code>, <code>docs/recording-playbook.md</code>, and Dec 2026 UI/curation decisions. Quarantined under <code>/ai/</code>.
  </div>

  <h2>1. Honest Status: Still Finding the Format</h2>
  <p><strong>The Sound Above</strong> is still a work in progress. The goal of the series is to rewatch the 2011-2015 UGtastic interviews and bring out the history, the people, and the software craftsmanship culture they came from.</p>
  <p>Right now, the format is still being dialed in. The early Episode 1 rewatch with Sergio Pereira did not come out at the standard that conversation deserves, so the <a href="/interviews/">Interview Archive</a> intentionally does not promote it as a featured rewatch yet. Until the pacing, framing, and message are sharp, the priority on the site stays on the original interviews themselves.</p>

  <h2>2. How OBS and the Recording Toolchain Are Prepared</h2>
  <p>Even while the on-camera format is being iterated on, the local recording rig in <code>obs/</code> is version-controlled and repeatable:</p>
  <ul>
    <li><strong>Version-controlled OBS Studio 33 setup:</strong> <code>obs/scenes/ugtastic-sound-above.json</code> (8 production scenes) and <code>obs/profiles/The Sound Above/basic.ini</code> (Apple Silicon M4 hardware encoder + 4-track audio profile), installed safely via <code>./obs/scripts/install-obs-config.sh</code>.</li>
    <li><strong>Live HTML/CSS browser overlays:</strong> <code>obs/overlays/overlay-state.json</code> drives <code>lower-third.html</code>, <code>now-watching.html</code>, <code>stream-starting.html</code>, <code>stream-brb.html</code>, and <code>stream-outro.html</code> via <code>overlay-controller.js</code>.</li>
    <li><strong>Operator preflight and cueing:</strong> <code>bin/broadcast --preflight</code> verifies scene/profile parity before recording, and <code>bin/broadcast --rewatch N</code> cues episode metadata without touching OBS's live process.</li>
    <li><strong>Teleprompter and research launchpad:</strong> Textream scripts, episode research bookmarks, and companion series (<em>Ramblin' &amp; Amblin'</em>, <em>Errata</em>, and <em>Studio Workbench</em>) let Mike test different ways of telling the story without rebuilding the rig each time.</li>
  </ul>
  <p>Full operator steps live in the <a href="/youtube/recording-playbook/">Sound Above Recording Playbook</a>.</p>

  <p><a href="/ai/series/sound-above-build-log/part-03-chicago-code-camp-and-wayback-mining/">&larr; Part 3</a> · <a href="/ai/series/sound-above-build-log/">Series Index</a> · <a href="/ai/series/sound-above-build-log/part-05-ai-assisted-recovery-and-curation/">Next: Part 5 (AI in the Loop) &rarr;</a></p>
</article>
