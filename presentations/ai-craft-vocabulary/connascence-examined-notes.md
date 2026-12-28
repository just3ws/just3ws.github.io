---
layout: minimal
title: "Jim Weirich: Connascence Examined | Timestamped Notes"
description: "A time-coded guide to Jim Weirich's 2012 Connascence Examined talk, with the original Chariot Solutions recording embedded."
permalink: /presentations/ai-craft-vocabulary/connascence-examined-notes/
ai_assisted: true
human_led: true
source_kind: ai-augmented-human-led
robots: index,follow
sitemap: true
---

# Jim Weirich: *Connascence Examined*

These notes point into Jim Weirich's 2012 ETE talk, published by Chariot Solutions. The video is the original recording.

<div class="video-embed">
  <iframe src="https://www.youtube.com/embed/HQXVKHoUQxY" title="Jim Weirich: Connascence Examined, ETE 2012, Chariot Solutions" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" allowfullscreen loading="lazy"></iframe>
</div>

*Watch the [original Chariot Solutions recording on YouTube](https://www.youtube.com/watch?v=HQXVKHoUQxY) or [on Vimeo](https://vimeo.com/43498198).*

## What these notes are

I used a local `ztranscribe` pass to search the talk and check timestamps. This page is a navigational summary with my paraphrases. It is not a verbatim transcript. Follow the time links to hear Weirich's examples and wording in context.

I made an independent transcript as a searchable working record. I intend to make that transcription available to the original publisher for use without requiring a separate request, and I reserve the right to host my transcription work. This page links to the original recording and shares time-coded paraphrases so readers can go directly to the source.

## Time-coded guide

- [01:18](https://www.youtube.com/watch?v=HQXVKHoUQxY&t=78s): Weirich introduces the image of two things born together and expected to change together. He uses it to lead into connascence.
- [08:00](https://www.youtube.com/watch?v=HQXVKHoUQxY&t=480s): He begins the name example. A method definition and its call sites must agree on the name.
- [09:48](https://www.youtube.com/watch?v=HQXVKHoUQxY&t=588s): He defines connascence of position through agreement about order, using method arguments as the example.
- [17:19](https://www.youtube.com/watch?v=HQXVKHoUQxY&t=1039s): He introduces connascence of meaning: separate components must interpret data consistently.
- [30:06](https://www.youtube.com/watch?v=HQXVKHoUQxY&t=1806s): He recaps several static forms, including name, position, meaning, algorithm, and type.
- [62:17](https://www.youtube.com/watch?v=HQXVKHoUQxY&t=3737s): He summarizes the design direction: reduce degree, increase locality, and keep elements that must change together close in one module.
- [62:42](https://www.youtube.com/watch?v=HQXVKHoUQxY&t=3762s): He adds a related caution about relying on stable things, since a strong dependency on something volatile creates more change work.

## How I use the idea

Connascence gives me a way to ask what two parts of a system must agree on, how many parts share that obligation, and how far apart those parts are. It does not say that all coupling is bad. It helps make a dependency visible so we can decide where it belongs.

For AI-assisted changes, I pair the term with a concrete failure case and a checkable result. “Reduce coupling” leaves too much unstated. Naming the shared assumption, its boundary, and the expected behavior gives a reviewer something specific to inspect.

This is my application of the talk's design ideas to the current AI development loop. It is not a claim that Weirich was discussing generative AI.

## Sources for further reading

- Jim Weirich, [*Connascence Examined* (ETE 2012, Chariot Solutions)](https://vimeo.com/43498198), with the [YouTube recording](https://www.youtube.com/watch?v=HQXVKHoUQxY).
- Jim Weirich, [*The Building Blocks of Modularity* (MountainWest RubyConf 2009)](https://www.youtube.com/watch?v=l780SYuz9DI).
- Meilir Page-Jones, [“Comparing Techniques by Means of Encapsulation and Connascence”](https://doi.org/10.1145/130994.131004), *Communications of the ACM* 35, no. 9 (September 1992), 147–151.

**Production note:** Mike Hall supplied the topic and interpretation. AI assistance helped organize these notes. The transcript was used for local research and timestamp discovery; the public page links to the source recording and presents paraphrase rather than reproducing the talk.
