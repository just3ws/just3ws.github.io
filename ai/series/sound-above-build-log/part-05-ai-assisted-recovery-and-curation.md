---
layout: minimal
title: "Part 5: AI in the Loop: Using Machines to Recover Human History"
description: "How AI was leveraged across transcription, hallucination cleanup, datalake indexing, git archaeology, and writing this very build log under Tier 3 quarantine."
permalink: /ai/series/sound-above-build-log/part-05-ai-assisted-recovery-and-curation/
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
      The Sound Above Build Log · Part 5 of 5 · Tier 3 AI Synthesis
    </div>
    <h1 style="margin-top: 0.25rem;">AI in the Loop: Using Machines to Recover Human History</h1>
  </header>

  <div style="background: var(--color-bg-card, #2a2a37); border-left: 5px solid #e6c384; padding: 1.15rem; border-radius: 0 8px 8px 0; margin-bottom: 2rem;">
    <strong>Provenance Notice:</strong> AI-assisted synthesis. This article itself was generated in-session from verified repository state and placed under <code>/ai/</code> per the 3-tier classification contract.
  </div>

  <h2>1. What AI Actually Did in 2026</h2>
  <p>Recovering a decade-old archive by hand is why projects stall. In 2026, AI tools and local models did the heavy lifting on the mechanical work so Mike could focus on editorial judgment:</p>
  <ul>
    <li><strong>Local speech-to-text (Whisper / <code>ztranscribe</code>):</strong> Turned hundreds of hours of 2011-2015 interviews and 2026 walks into searchable text on local Apple Silicon.</li>
    <li><strong>Transcript auditing and cleanup:</strong> May 2026 commits show systematic passes removing Whisper hallucinations and fixing domain-specific names (for example, Koans in Aaron Bedra's interview, technical terms in Rich Hickey's and Colin Jones's transcripts).</li>
    <li><strong>Archive graph and datalake synthesis:</strong> Structured 211+ interviews, 29 career positions, and 156+ posts into <code>_data/knowledge_graph.json</code>, <code>career_datalake.jsonl</code>, and local MCP query interfaces.</li>
    <li><strong>Wayback Machine reconciliation and site curation:</strong> Cross-checked recovered snapshots against YouTube metadata, consolidated duplicate interview entries, and refactored templates (including tightening the <a href="/interviews/">/interviews/</a> page so the conversations sit above the fold).</li>
    <li><strong>Writing this build log:</strong> Even this 5-part series was synthesized directly from the repository's git history, docs, and OBS templates during an active curation session.</li>
  </ul>

  <h2>2. Why the 3-Tier Boundary Matters</h2>
  <p>Using AI to recover history creates an obvious risk: if machine-written summaries blend into human-written essays, the archive loses trust. That is why this site enforces a strict three-tier split:</p>
  <ol>
    <li><strong>Tier 1 (Organic Writing, <a href="/writing/">/writing/</a>):</strong> 100% human-authored posts and pre-AI 2007-2015 essays.</li>
    <li><strong>Tier 2 (Forensic Transcripts, <a href="/interviews/">/interviews/</a>):</strong> Verbatim primary-source conversations where AI is restricted to transcription and alignment.</li>
    <li><strong>Tier 3 (AI Syntheses, <a href="/ai/">/ai/</a>):</strong> Machine-assisted retrospectives, build logs, and explorations like this series, explicitly labeled and marked <code>noindex,follow</code>.</li>
  </ol>
  <p>The machines do the excavation and indexing. The humans in those 2011-2015 rooms remain the primary source.</p>

  <p><a href="/ai/series/sound-above-build-log/part-04-obs-studio-workbench-and-sound-above-experiments/">&larr; Part 4</a> · <a href="/ai/series/sound-above-build-log/">Series Index</a> · <a href="/ai/series/sound-above-build-log/part-06-cost-patreon-and-making-it-anyway/">Next: Part 6 (What It Cost &amp; Making It Anyway) &rarr;</a></p>
</article>
