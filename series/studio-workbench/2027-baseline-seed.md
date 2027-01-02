---
layout: minimal
title: "2027 Living Baseline Seed: Principles, Catalog Governance & Context-Engine Inputs"
description: "Living Markdown seed artifact emitted by the 2026 Recursive Year in Review to initialize 2027 system prompts, catalog governance, Ponytail guardrails, and recursive episode workflows."
permalink: /series/studio-workbench/2026-retrospective/2027-seed/
breadcrumb: "2027 Baseline Seed"
breadcrumb_parent_name: "2026 Retrospective"
breadcrumb_parent_url: "/series/studio-workbench/2026-retrospective/"
body_class: surface-editorial
---

<article class="page">
  {% include breadcrumbs.html %}

  <header style="margin-bottom: 2rem;">
    <p style="font-family: var(--font-mono, monospace); font-size: 0.76rem; font-weight: 800; text-transform: uppercase; color: var(--color-primary, #0f766e); margin: 0 0 0.4rem;">
      Living Output -&gt; Next Cycle Input &middot; 2027 Workspace Seed
    </p>
    <h1 style="margin: 0 0 0.65rem;">2027 Living Baseline Seed</h1>
    <p style="max-width: 74ch; line-height: 1.65;">
      A recursive Year in Review ends by writing the starting baseline for the next cycle. This living Markdown seed translates what actually worked and what stayed broken in 2026 into concrete 2027 architectural rules, data-lake governance targets, and context-engine prompts.
      Source architecture: <a href="/series/studio-workbench/2026-retrospective/research-plan/">2026 Recursive Research Plan</a> &middot; <a href="/obs/cockpit/?ep=workbench-2026-retrospective">Broadcast Launch Cockpit</a>.
    </p>
  </header>

  <h2>1. Architectural Principles Carried Forward</h2>
  <ol>
    <li><strong>The Word Is a Handle, Not a Badge (<a href="https://www.linkedin.com/pulse/you-already-know-thing-whats-word-mike-hall-injkc" target="_blank" rel="noopener"><em>You Already Know the Thing. What's the Word?</em></a>):</strong> Separate adjacent promises before writing code or prompts (for example, <em>resumability</em> vs. <em>idempotence</em>). A shared word acts as a ratchet that unlocks better questions, tighter tests, and lower coupling (<em>connascence</em>: lower degree, higher locality, even when AI writes the patch fast).</li>
    <li><strong>Make the Right Path the Path of Least Resistance (Pit of Success / Poka-Yoke):</strong> Pre-AI for humans and now for AI agents alike, design defaults, wrappers, and interfaces so the next best action is the most accessible and obvious choice. Mistake-proofing at the seam beats relying on prose reminders.</li>
    <li><strong>Instruments Over Plausible Explanations:</strong> Whenever an AI summary conflicts with physical or runtime evidence (FFT spectra, HTTP response sizes, Z3 state proofs, raw Whisper audio), trust and automate the deterministic check.</li>
    <li><strong>Separate Durable Catalogs from Runtime Traces:</strong> Keep stable business intentions, concept definitions, and decision boundaries in version-controlled catalogs; compare them against live telemetry rather than letting prose drift silently.</li>
    <li><strong>Pair Every Ingress With an Explicit Egress or Interrupt:</strong> Green counters measure survivors. Require explicit boundary closure so unclosed pairs make silent drops queryable.</li>
    <li><strong>Climb the Ponytail Ladder From the Bottom:</strong> Default to omission, then inline constants, then standard library simplicity, then an explicit <code># ponytail:</code> seam before adding speculative frameworks.</li>
    <li><strong>Own the Work Under One Roof:</strong> Publish directly under <code>just3ws.com</code> and open PVL specs without hiding behind fragmented project wrappers.</li>
  </ol>

  <h2>2. 2027 Data Lake &amp; Ontology Governance Targets</h2>
  <table>
    <thead>
      <tr>
        <th scope="col">Open 2026 Friction</th>
        <th scope="col">2027 Governance Rule</th>
        <th scope="col">Verification Check</th>
      </tr>
    </thead>
    <tbody>
      <tr>
        <td>Fragmented registries across <code>concepts.yml</code>, <code>laws_deck.yml</code>, and <code>panoramic_catalog.yml</code></td>
        <td>Establish one canonical concept ID and schema source of truth with generated downstream projections.</td>
        <td><code>ruby bin/audit_knowledge_graph.rb</code> + cross-repo schema parity check.</td>
      </tr>
      <tr>
        <td><code>Unassigned</code> stewardship and custodian fields in governance catalogs</td>
        <td>Require an explicit named owner or explicit <code>operator_deferred</code> status on active boundaries.</td>
        <td><code>panoramic verify catalog</code> &amp; quarterly audit pass.</td>
      </tr>
      <tr>
        <td>Background LaunchAgent FileProvider hangs on CloudStorage materialization</td>
        <td>Monitor hydration heartbeats and verify <code>allocated_blocks=0</code> cloud residency plus <code>&gt;= 20 GiB</code> NVMe floor after captures.</td>
        <td><code>mp service doctor</code> + <code>stat</code> residency verification.</td>
      </tr>
      <tr>
        <td>Whisper repetition loops on long quiet/music tails</td>
        <td>Run silence/VAD boundary verification or cross-check captions on music-heavy external ingests.</td>
        <td><code>ztranscribe</code> duration vs. unique token ratio check.</td>
      </tr>
      <tr>
        <td>Pre-existing legacy schema drift (<code>_data/episodes/episode-08.yml</code> missing <code>conference</code>)</td>
        <td>Repair archived dossier gaps cleanly when opening Season One prep instead of carrying permanent red warnings.</td>
        <td><code>./bin/episode_workbench.rb validate</code> exits 0 with zero schema failures.</td>
      </tr>
    </tbody>
  </table>

  <h2>3. Context-Engine &amp; Prompt Seeds (2027 Agent Workspace)</h2>
  <p>Drop these three operating prompts into <code>zdots-ctx</code> lessons, agent reviews, and future Studio Workbench pre-flight briefs:</p>

  <h3>Seed A: Three-Pass Recursive Interrogation</h3>
  <pre><code>Before summarizing any project, month, or incident:
1. Pass 1 (Empirical): Pull verified git commits, dated artifacts, durations, and failure logs.
2. Pass 2 (Contextual): Inspect handoffs, transcripts, and field notes explaining WHY the shift happened.
3. Pass 3 (Meta-Analytical): Report the delta between Pass 1 and Pass 2: quiet valleys, high-chatter/flat-commit stalls, survivorship bias, and vocabulary collisions.</code></pre>

  <h3>Seed B: Negative-Space &amp; Friction Guard</h3>
  <pre><code>Do not report only what succeeded. Name:
- What was planned or discussed heavily that produced zero commits.
- Which green dashboards or passing tests could still conceal an unmeasured drop.
- Which recurring friction from last quarter returned wearing a new disguise.</code></pre>

  <h3>Seed C: Voice &amp; Publication Hygiene</h3>
  <pre><code>Sole author: Mike Hall &lt;mike@just3ws.com&gt; (just3ws). Zero AI attribution trailers.
Write in en_US practitioner voice (docs/mike-voice-codex.md) with zero em dashes.
Disclose synthetic speech explicitly whenever Chatterbox Turbo renders preview narration.
Never leak .localhost URLs or local home paths into public YouTube or production builds.</code></pre>

  <h2>4. Three Strategic Inflection Points Entering 2027</h2>
  <ol>
    <li><strong>Verification Bandwidth Is the New Bottleneck:</strong> Generation is cheap; reviewing plausible AI output, guarding against "AI slop" fatigue, and proving boundary invariants (<code>Z3 -&gt; tests</code>, FFT plots, Jekyll a11y gates) are where real engineering leverage lives.</li>
    <li><strong>Governed Context Beats Prompt Bloat:</strong> Retiring duplicate peer tools (<code>wwworkremote</code>), deduplicating overlapping concept catalogs, and feeding crisp 3-pass context-engine seeds into <code>zdots-ctx</code> beat stuffing giant raw transcripts into context windows.</li>
    <li><strong>Creative Craft &amp; Artist-Rights Boundaries Stay Human-Led:</strong> KEXP discoveries (Litronix, Angine de Poitrine), concert multi-cam DSP, and sole-voice Audio Lab experiments proved that deterministic visual/audio craft plus explicit artist-rights boundaries keep experimentation joyful without blurring authorship.</li>
  </ol>

  <h2>5. Recursive Broadcast Loop Seed (Jan 1 Kickoff -&gt; Episode N+1)</h2>
  <p><strong>Single Core Question Across All Series:</strong> When systems and AI move faster than human shared understanding, how do we stay grounded in reality, name what is actually happening, and see what the system stopped telling us?</p>
  <ul>
    <li><strong>Watch-Through Pattern:</strong> Keep the pre-recorded chaptered supercut or brief (<code>i50h_ZULCp8</code>, verified <code>embeddable: true</code>) queued at <code>00:00</code> in Chromium Tab 2 alongside the interactive Visual Lab (Tab 3), Research Plan (Tab 4), and this 2027 Seed (Tab 5).</li>
    <li><strong>Record Off Internal NVMe:</strong> OBS profiles (<code>The Sound Above</code>, <code>Studio Workbench</code>) now write directly to <code>/Volumes/Dock_1TB/obs-recordings/</code> so long recordings never trigger free-space anxiety or compete with <code>media-pipeline</code> staging.</li>
    <li><strong>After Publication:</strong> Wire the live YouTube ID into <code>recorded_video_id</code> inside <code>_data/episodes/workbench-2026-retrospective.yml</code>, run a <strong>Semantic Drift Audit</strong> (comparing the pre-recorded supercut/brief against the live Whisper transcript), harvest <strong>Things Left Unspoken</strong> (rushed endings, cut-off threads, unexamined tabs), and seed the next recording with <code>bin/episode_workbench.rb iterate workbench-2026-retrospective --slug &lt;next&gt;</code>.</li>
    <li><strong>5-Org Ecosystem Datalake:</strong> Re-harvest <code>lake/ecosystem/</code> with <code>./bin/just3ws lake build --verbose</code> now that <code>panoramicviewlabs</code>, <code>media-pipeline</code>, and <code>ztranscribe</code> are registered in <code>bin/lib/ecosystem_datalake.rb</code>.</li>
    <li><strong>Pre-AI Foundations Synthesis:</strong> Ground future episodes and agent context in the 9 ingested talks (<code>38,623</code> words) mapped in <a href="/series/studio-workbench/foundations-synthesis/">Signal &amp; Noise Foundations Synthesis</a>.</li>
  </ul>
</article>
