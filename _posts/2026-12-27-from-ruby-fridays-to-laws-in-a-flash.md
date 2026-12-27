---
layout: post
title: "From Ruby Fridays to 52 Engineering Law Cards"
date: 2026-12-27 08:30:00 -0600
permalink: /2026/12/27/from-ruby-fridays-to-laws-in-a-flash.html
canonical_url: https://www.just3ws.com/2026/12/27/from-ruby-fridays-to-laws-in-a-flash.html
ai_assisted: true
human_led: true
source_kind: ai-augmented-human-led
robots: index,follow
sitemap: true
categories: [craftsmanship, observability, panoramic-view, systems-thinking]
tags: [ruby-fridays, scmc, ugtastic, flashcards, conways-law, posiwid, opentelemetry, z3, panoramic-view]
image: /assets/images/writing/2026-12-27-ruby-fridays-laws-in-a-flash.png
description: "How a memory of Carl Sagan playing at Ruby Fridays connects craft vocabulary, 1:1 OpenTelemetry checks, and a free 52-card engineering deck you can print."
---

<figure>
  <img src="/assets/images/writing/2026-12-27-ruby-fridays-laws-in-a-flash.png" alt="Procedural composite showing the interactive Conway's Law flashcard beside the 3.5x2.5 inch printable duplex card sheet.">
</figure>

A technical era often arrives with a sound, a room, and a table where the work stops feeling mysterious.

At my first Ruby Fridays in Libertyville, laptops sat open across the tables. RSpec and Vim were running everywhere. John Boswell's *melodysheep* track, [Carl Sagan's *A Glorious Dawn*](https://www.youtube.com/watch?v=zSgiXGELjbc), was playing in the background. Boswell locked clips from Sagan and Stephen Hawking onto a beat and turned honest science explanations into lines you can't shake.

Hearing *"A still more glorious dawn awaits"* still brings back that afternoon. The command line stopped feeling like a locked door. It became a place to stand.

That same habit runs through my notebooks. I wrote Approach 97 SQL queries between truck tire repairs. In the 90s, I worked as an expediter at Red Lobster in Orland Park, IL. Later I co-founded [**SCMC**](/scmc/) with Ryan Gerry and Jim Suchy and filmed [**UGtastic**](/interviews/) talks, including conversations with community ambassadors like [Ray Hightower](/interviews/ray-hightower-chicagoruby-software-craftsmanship-north-america-2011/). Real understanding starts when you name what breaks in front of you. AI coding tools have made speed cheap, and speed without shared words creates a quiet trap.

## The Words Gap and the Mirage of Competence

Watch two engineers hand the same codebase to the same model. One gets brittle boilerplate. The other gets clean seams and tighter code.

The gap rarely comes down to clever prompts. It comes down to naming the problem clearly.

Without exact terms, prompts scatter across vague guesses. The model still writes fluent syntax, green mocks, and tidy summaries. Output moves faster than comprehension. As explored in [The No AI Slop Manifesto](/2026/12/05/no-ai-slop-manifesto-software-craftsmanship-and-the-mirage-of-competence.html), that fluency creates a mirage of competence.

With exact terms, the fog lifts fast. [**Conway's Law**](https://panoramicviewlabs.github.io/cards/#law-15), [**POSIWID**](https://panoramicviewlabs.github.io/cards/#law-01) (The Purpose of a System Is What It Does), [**Nyquist-Shannon sampling**](https://panoramicviewlabs.github.io/cards/#law-11), [**Hyrum's Law**](https://panoramicviewlabs.github.io/cards/#law-18), [**Little's Law**](https://panoramicviewlabs.github.io/cards/#law-19), and [**Chesterton's Fence**](https://panoramicviewlabs.github.io/cards/#law-21) pack hard-won lessons into a few words (alongside [Cook Ding craft attention](/2026/12/23/wu-wei-cook-ding-katas-koans-and-the-importance-of-understanding.html) and [socio-technical flow constraints](/2026/12/23/sociotechnical-topologies-system-laws-and-flow-constraints.html)). You see why a team split broke an API boundary. You see why one-minute polling hides a sub-second worker stall. You also see why HTTP 200 status charts still leave real users stuck mid-flow.

## 52 Cards From an 84-Minute Workbench Stream

During yesterday's 84-minute [Studio Workbench session on YouTube](https://youtu.be/gDsGftUhO7Q), I walked [**Phalanx Duel**](https://phalanxduel.com) beside [**Panoramic View**](https://panoramicviewlabs.github.io/phalanx/) telemetry. We compared what the design claimed against what the code ran and what live events proved.

From that session came a low-tech tool to keep beside your keyboard: [Laws of Software Engineering in a Flash](https://panoramicviewlabs.github.io/cards/).

Inspired by [Jeff Langr](https://www.langrsoft.com/2009/02/04/agile-in-a-flash/) and [Tim Ottinger's](https://agileotter.dev/posts/2011-01-20-agile-in-flash.html) [*Agile in a Flash*](https://agileinaflash.blogspot.com/) cards, this deck packs 52 laws and runtime invariants onto two sides. Pick up the original deck at [The Pragmatic Bookshelf](https://pragprog.com/titles/olag/agile-in-a-flash/) (digital edition), [Bookshop.org](https://bookshop.org/a/2696/9781934356715) (indie print), or [Amazon](https://www.amazon.com/Agile-Flash-Speed-Learning-Software-Development/dp/1934356719). (I also spoke with Tim about software craft in an [SCMC interview](/interviews/tim-ottinger-general/).)

- **Front:** A plain maxim paired with a debugging tension you recognize immediately.
- **Back:** Concrete code tells, telemetry signals, a practical counter-move, a binary check, and the common trap.

You can browse cards online across five axes (*Seams*, *Sampling*, *Flow*, *Proofs*, *Epistemology*) or export Anki TSV. You can also download an 18-page duplex PDF formatted as `3.5" x 2.5"` cards to print and cut at home. Four short cuts from the stream are live on YouTube:

- [Architectural Seams (`#law-02`)](https://youtube.com/shorts/_j0sCDRqtTU).
- [Vendor Independence and Printable Rules (`#law-30`)](https://youtube.com/shorts/5HDIxxxdjn8).
- [Gear-Ratio Sampling and the Mirage of Competence (`#law-11`)](https://youtube.com/shorts/xOUS3GXW8Xk).
- [Conway's Law and Vocabulary Density (`#law-15` and `#law-36`)](https://youtube.com/shorts/H5Blg1AWoxE).

## Checks in the System, Not Just in Prompts

Flashcards sharpen human vocabulary. They don't protect production alone.

As Lauren Tan argued in [All Code Is Slop (Except Mine)](https://www.youtube.com/watch?v=O_zcc6Xl12g), reliable agent work rests on system constraints. Schemas, linters, runtime checks, and human gates around irreversible changes do the heavy lifting. In [Panoramic View Labs](https://github.com/panoramicviewlabs/spec), that starts with three [**OpenTelemetry**](https://opentelemetry.io/) habits before adding a custom vendor dashboard.

First, pair every workflow start with its finish `1:1` using `boundary_pair_id` ([proof comparison](https://panoramicviewlabs.github.io/with-vs-without/)). When I worked as an expediter at Red Lobster in Orland Park, four hot plates under heat lamps didn't make a table 80% served if one side dish vanished on the line. Open spans settle into verified completion, error, or a bounded timeout sweep instead of disappearing silently behind HTTP 200.

Second, separate synthetic probes (`cohort=control`) from real traffic (`cohort=operational`). Test probes shouldn't skew user latency baselines, and zero samples stay clearly marked `NoData`.

Third, check workflow transitions offline before shipping. Let [**Z3**](https://github.com/Z3Prover/z3) catch missing terminal states ahead of deploy while SQL views catch open pairs in production.

## Put One Card Against a Live Tuesday Bug

If an engineering law matters, it holds up against an ordinary bug on an ordinary Tuesday.

Pick card `#15` (*Conway's Law*) or `#1` (*POSIWID*) from [the 52-card deck](https://panoramicviewlabs.github.io/cards/). Put it next to a silent drop or stubborn handoff on your team, and compare notes. Explore the [craft lineage and primary sources](https://panoramicviewlabs.github.io/lineage/), walk the [8-module syllabus](https://panoramicviewlabs.github.io/syllabus/), read [The Long Way Back to Here](/2026/09/02/the-long-way-back-to-here.html), or email [mike@just3ws.com](mailto:mike@just3ws.com).

We don't outrun complexity by generating code faster. We earn clarity by naming what breaks, running honest checks, and keeping the craft clear enough for the next person at the table.
