---
layout: post
title: "Phalanx Duel v1.6.1: MCTS Ladders, Formal Proofs, Microtonal Audio, and the Khn & Klek Card Backs"
date: 2026-12-05 11:30:00 -0600
permalink: /2026/12/05/phalanx-duel-v1-6-1-khn-klek-microtonal-ladders.html
canonical_url: https://www.just3ws.com/2026/12/05/phalanx-duel-v1-6-1-khn-klek-microtonal-ladders.html
ai_assisted: true
human_led: true
source_kind: ai-augmented-human-led
robots: index,follow
sitemap: true
categories: [phalanx-duel, engineering, release]
tags: [phalanx-duel, typescript, formal-verification, z3, mcts, web-audio, microtonal, angine-de-poitrine]
description: "Phalanx Duel v1.6.1 ships 4-tier Glicko-2 ladders (including Monte Carlo Tree Search), 8/8 Z3 unbounded combat proofs, a 33-episode video curriculum, a Web Audio microtonal effects option, and two free claimable card backs—Khn and Klek—inspired by seeing Angine de Poitrine live at The Salt Shed."
---

**Phalanx Duel v1.6.1 is live at [play.phalanxduel.com](https://play.phalanxduel.com) and [phalanxduel.com](https://phalanxduel.com).**

<div class="video-embed">
  <iframe src="https://www.youtube.com/embed/nq2xun11Kgs" title="Phalanx Duel v1.6.1: Khn &amp; Klek Card Backs, Microtonal Audio &amp; Signup Flow" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" allowfullscreen loading="lazy"></iframe>
</div>

*Watch on YouTube: [youtu.be/nq2xun11Kgs](https://youtu.be/nq2xun11Kgs) · [Phalanx Duel Playlist](https://www.youtube.com/playlist?list=PLHenvAZhJjHo)*

Over the past week I've been shipping a major milestone for Phalanx Duel (`v1.6.0` → `v1.6.1`) right alongside writing the [Concert Reconstruction Series](/2026/12/05/concert-reconstruction-series-part-1-inspiration-and-master-clock-sync.html) after seeing **Angine de Poitrine** at The Salt Shed on November 30. Those two tracks just collided in the best way.

## What's New in v1.6.0 & v1.6.1

- **Four-Tier Competitive Ladders (`pvp`, `sp-random`, `sp-heuristic`, `sp-mcts`):** Every registered account now builds persistent Glicko-2 rating history not only against human opponents, but across three distinct bot tiers topped by a new **Monte Carlo Tree Search (`sp-mcts`)** opponent.
- **8/8 Z3 Unbounded Mathematical Proofs (Q.E.D.):** Every core combat resolution invariant—damage cascade, carryover, suit boundaries, and zero-RNG determinism—is now formally verified with Z3 SMT-LIB2 proofs.
- **33-Episode Video Mastery Curriculum:** All 33 playable walkthrough episodes are recorded and live at [phalanxduel.com/mastery/](https://phalanxduel.com/mastery/), backed by verifiable Playwright trajectories.
- **Locked Dark-Mode Battlefield Layout:** Zero layout shift across desktop, laptop, and 4K displays, with inline attack forecasts and snappy 1-click pass/skip controls.
- **Go `duel-cli` & Generated SDKs:** Play the exact same authoritative matches from your terminal with reconnect, ACK replay, and session rejoin, or build your own agent with the generated Go/TypeScript SDKs and MCP server.
- **Lean Production Footprint:** Consolidated onto a single game machine (`phalanxduel-production`) plus an on-demand admin machine (`phalanxduel-admin`) that scales to zero when idle.

## Inspired by the Salt Shed Show: Khn, Klek, and Microtonal Audio

In [Part 2 of the Concert Reconstruction Series](/2026/12/05/concert-reconstruction-series-part-2-live-audio-dsp-and-reactive-visuals.html), I wrote about building monochrome polka-dot iris wipes, a 64-bin logarithmic radial FFT ring, and a Lissajous stereo phase scope in FFmpeg to match **Angine de Poitrine**'s stage visuals and microtonal dual-guitar loops.

As an unofficial fan tribute from that night (completely unaffiliated with the band), **v1.6.1** adds:

<div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)); gap: 1.5rem; margin: 1.5rem 0;">
  <figure style="margin: 0; text-align: center;">
    <img src="/assets/images/card-backs/khn.webp" alt="Khn card back: monochrome polka-dot iris mandala, 64-bar radial spectrum ring, and microtonal waveform hairlines" style="max-width: 240px; width: 100%; border-radius: 10px; box-shadow: 0 12px 28px rgba(0,0,0,0.45);">
    <figcaption style="margin-top: 0.6rem; font-size: 0.9rem;"><strong>Khn</strong> (unofficial fan tribute): monochrome polka-dot iris mandala, 64-bar radial spectrum ring, and microtonal waveform hairlines.</figcaption>
  </figure>
  <figure style="margin: 0; text-align: center;">
    <img src="/assets/images/card-backs/klek.webp" alt="Klek card back: industrial charcoal ink with interlocking Lissajous stereo phase-loop and dot-matrix grid" style="max-width: 240px; width: 100%; border-radius: 10px; box-shadow: 0 12px 28px rgba(0,0,0,0.45);">
    <figcaption style="margin-top: 0.6rem; font-size: 0.9rem;"><strong>Klek</strong> (unofficial fan tribute): industrial charcoal ink with an interlocking Lissajous stereo phase-loop and dot-matrix grid.</figcaption>
  </figure>
</div>

1. **Two Free Claimable Card Backs (Khn & Klek, unofficial fan tributes):**
   - **Khn:** High-contrast monochrome ink with a concentric polka-dot iris mandala, 64-bar radial spectrum ring, and microtonal waveform hairlines.
   - **Klek:** Deep industrial charcoal ink with an interlocking Lissajous stereo phase-loop figure-eight and rhythmic dot-matrix grid.
2. **Microtonal Effects (Web Audio Option):**
   - In **Settings**, toggle **`MICROTONAL_EFFECTS`** to switch Phalanx Duel's built-in Web Audio synthesizer ([`MusicEngine`](https://github.com/phalanxduel/phalanxduel/blob/main/client/src/music-engine.ts)) from standard tuning to **24-TET quarter-tone intervals** and dry-percussion phase cues during deployment and combat.

## How to Play, Sign Up, and Claim Khn & Klek

1. **Jump right into a match:** Visit **[play.phalanxduel.com](https://play.phalanxduel.com)** (or challenge the MCTS AI directly at **[play.phalanxduel.com/?action=bot-mcts-med](https://play.phalanxduel.com/?action=bot-mcts-med)**).
2. **Register & claim Khn + Klek in one click:** Open **[play.phalanxduel.com/?claim=khn,klek](https://play.phalanxduel.com/?claim=khn,klek)** to create a free account, build persistent Glicko-2 ladder history (`pvp` and `sp-mcts`), and automatically claim both card backs.
3. **Enable Microtonal Effects:** In **Settings**, toggle **`MICROTONAL_EFFECTS`** to **`ENABLED`**.

## Support Phalanx Duel

Phalanx Duel is free, zero-RNG, and open source under AGPL-3.0:

- **Star or contribute on GitHub:** [github.com/phalanxduel/phalanxduel](https://github.com/phalanxduel/phalanxduel)
- **Sponsor development:** [GitHub Sponsors & funding options](https://github.com/phalanxduel/phalanxduel/blob/main/.github/FUNDING.yml)
- **Read the full docs & rules:** [phalanxduel.com](https://phalanxduel.com)
