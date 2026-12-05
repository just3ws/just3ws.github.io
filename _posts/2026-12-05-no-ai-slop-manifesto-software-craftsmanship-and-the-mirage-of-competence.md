---
layout: post
title: "The No AI Slop Manifesto, Software Craftsmanship, and the Mirage of Competence"
date: 2026-12-05 11:30:00 -0600
permalink: /2026/12/05/no-ai-slop-manifesto-software-craftsmanship-and-the-mirage-of-competence.html
canonical_url: https://www.just3ws.com/2026/12/05/no-ai-slop-manifesto-software-craftsmanship-and-the-mirage-of-competence.html
ai_assisted: true
human_led: true
source_kind: ai-augmented-human-led
robots: index,follow
sitemap: true
categories: [craftsmanship, ai, engineering, community]
tags: [no-ai-slop, software-craftsmanship, scmc, mirage-of-competence, mastery, process]
description: "Ryan Gerry shared the No AI Slop Manifesto in the Software Craftsmanship McHenry County Slack channel, sparking nostalgia for the Software Craftsmanship Manifesto. Here is how its five values intersect with my Mirage of Competence work, my own verification process, and today's essays, plus my signature on the chain."
---

On December 1, 2026, Ryan Gerry dropped a link to the [No AI Slop Manifesto](https://www.slopmanifesto.com/) into the **Software Craftsmanship McHenry County (SCMC)** Slack channel with a note that it made him nostalgic for the **Software Craftsmanship Manifesto**.

Hearing that from Ryan hits home. Back in late 2009, Ryan, Jim Suchy, and I co-founded [SCMC](/scmc/) out of a shared conviction that software wasn't just about shipping tickets faster; it was about raising the bar of professional craftsmanship, steady practice, and leaving systems in better shape for the next person who has to live in them. Reading the No AI Slop Manifesto feels like picking up that exact same thread in a new era.

## What the No AI Slop Manifesto Actually Says

Written by speakers and attendees of the AIE Code Summit 2026 and modeled deliberately on the 2001 Agile Manifesto, the [No AI Slop Manifesto](https://www.slopmanifesto.com/) does not reject AI tools. It rejects the laziness and abdication of responsibility that happens when we treat volume as value.

Its five core values are plain and sharp:

- **Outcomes over output**
- **Understanding over speed**
- **Our own thinking over a model's first draft**
- **Better work over easier work**
- **Improving the system over patching the output**

Two of its core observations deserve to be taped to every engineering monitor right now:

1. **Slop is asymmetric.** The cost of generating a thousand-line pull request or a ten-page document is approaching zero, while the human cost of reading, verifying, and maintaining it stays constant. Slop happens whenever we put less effort into producing something than we ask the consumer to spend understanding it.
2. **Slop compounds.** Every unreviewed artifact that lands in a codebase, wiki, or chat thread becomes the context the next agent reads and imitates. Left unchecked, quality doesn't plateau; it degrades in a feedback loop.

## Where This Intersects With My Own Work

Reading those resolutions felt like looking across the workbench at the exact themes I have been wrestling with all year:

- **The Mirage of Competence and the Fata Morgana:** The manifesto states plainly that *"AI cannot replace human judgement, it can only amplify our judgement (or lack thereof)."* That is the exact spine of my [Mirage of Competence](/ai/2026/10/20/the-mirage-of-competence-sovereign-verification-and-the-meters-vs-yards-trap/) essays and the **Fata Morgana of Competence** section I just added to [Part 7: The Arrow and the Moon](/2026/12/05/concert-reconstruction-series-part-7-the-arrow-and-the-moon.html). Without prior mastery and strong process, AI amplifies slop just as fast as it amplifies a real solution. When the cognitive self-driving car takes an offramp as an onramp, you still have to know how to drive.
- **Echoes, Compression, and Verification:** In [Tea Leaves, Runes, and the Elephant](/2026/12/05/tea-leaves-runes-and-the-elephant-the-fractal-feedback-loop-of-ai.html), I wrote about how LLMs act as a fractal feedback loop and a lossy compression of human thought. They can surface useful connections across noisy, distant fields, but only human judgment and independent verification can tell a real bridge from a fluent hallucination.
- **Honest Provenance and Real Process:** The manifesto resolves that *"when an agent wrote something we're sending, we make that clear, and we check the parts that matter before it goes out,"* and *"when a mistake shows up twice, we scale ourselves and our team by improving the system and its guardrails."* That is why this site separates human-authored essays, AI-assisted human-led work, and quarantined `/ai/` syntheses with explicit provenance labels; why my [Concert Reconstruction Series](/2026/12/05/concert-reconstruction-series-part-1-inspiration-and-master-clock-sync.html) published the full [token, tool-call, and cost receipt](/2026/12/05/concert-reconstruction-series-part-5-total-cost-and-token-audit.html); and why every recurring failure gets turned into a deterministic script, linter, or validator (`ffmpeg`, `scipy`, RSpec, Playwright, and pre-push checks) rather than another round of wishful prompting.

## Signing the Chain

The Craftsmanship movement was never about nostalgia for old tools. It was about refusing to hand over our judgment, our care for the reader, and our stewardship of the craft just because a faster shortcut showed up.

I added my signature to the [No AI Slop Manifesto signing gist](https://gist.github.com/dexhorthy/4cc96f01be5b1208519e75dad250a948#gistcomment-6512743) following their public guidance. If you are building with AI and care about leaving behind real solutions instead of compounding noise, it is worth five minutes to read and sign too.
