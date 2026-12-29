---
layout: post
title: "Words That Let Us Steer: Software Craftsmanship with AI"
date: 2026-12-28 12:00:00 -0600
permalink: /2026/12/28/words-that-let-us-steer-software-craftsmanship-with-ai.html
ai_assisted: true
human_led: true
source_kind: ai-augmented-human-led
robots: index,follow
sitemap: true
categories: [craftsmanship, software-design, artificial-intelligence]
tags: [scmc, connascence, idempotence, software-craftsmanship, ai-assisted-development]
description: "A Software Craftsmanship McHenry County talk about the words that help us explain system behavior, guide AI-assisted changes, and decide whether the result is right."
---

I keep finding the same idea in different places.

This follows my LinkedIn article, [You Already Know the Thing. What's the Word?](https://www.linkedin.com/pulse/you-already-know-thing-whats-word-mike-hall-injkc).

One day it is a flash card about idempotence. Another day it is a podcast importer that needs to survive a retry. Then it is a presentation about a game, a short video with a forest in it, or a question about why a team keeps making the same system change in several places.

Some of those connections hold up. Some don't. The work is figuring out which is which.

That has become more practical as AI has sped up the distance between asking for a change and seeing code. We can iterate quickly. We can also get a plausible answer before we have said what the important words mean.

## The word is a handle, not the understanding

I used to worry that being particular about terms made me sound pedantic. I was largely self-taught, and it took me a while to see what a shared definition could do. When a term finally clicked, it opened a line of conversation with people who already had examples, tradeoffs, and a vocabulary around it.

That is a small ratchet. A useful word gives you a way to ask a better next question.

Idempotence is a good example. I had an importer that stopped partway through a large archive. A retry could run the last item again. The useful question was not “Can it restart?” There were two separate promises: can it continue from a checkpoint, and can repeating an already written item avoid making a duplicate?

Those are resumability and idempotence. They are related in this workflow, but they are not interchangeable. Once I had the words, I could describe the failure window and ask for a test that proved the result.

That is what I want from a technical term. Not a badge. A handle on behavior.

## Connascence gives us a way to see shared change

The centerpiece of the SCMC talk is connascence. It is a way to describe coupling. Two elements are connascent when a change to one requires a corresponding change to the other to preserve correctness.

The term appears in Meilir Page-Jones's 1992 paper, “Comparing Techniques by Means of Encapsulation and Connascence.” Jim Weirich later made the idea approachable in talks such as *The Building Blocks of Modularity* and *Connascence Examined*. I transcribed Weirich's 2012 Chariot Solutions talk with `ztranscribe` to check the terminology and emphasis before writing this section. The definition and example here are paraphrased, not presented as Weirich's words.

<div class="video-embed">
  <iframe src="https://www.youtube.com/embed/HQXVKHoUQxY" title="Jim Weirich: Connascence Examined, ETE 2012, Chariot Solutions" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" allowfullscreen loading="lazy"></iframe>
</div>

I also made a [timestamped guide to the talk](/presentations/ai-craft-vocabulary/connascence-examined-notes/). It summarizes key sections and links back into the original recording. It is not a full transcript.

I want these records to be useful beyond one platform. I made an independent local transcript so the talk can be searched and checked against its recording. I intend to make that work available to the original publisher to use, and I reserve the right to host my transcription work too. The public guide here links to the original video and presents timestamped summaries rather than the complete talk transcript.

Picture a method that receives two unlabelled values. The caller and the method both have to remember which position means currency and which position means amount. They share a change obligation. If the order or meaning changes, both sides may need to change.

That doesn't make every coupling bad. Software elements need to cooperate. The questions are where that shared knowledge lives, how many elements depend on it, and how far apart those elements are.

Weirich's teaching points around locality and degree help turn the word into design questions. Is the agreement close to where we use it? How widely does it spread? Can a named type or a stronger interface make the dependency easier to see?

Near 62:17 in [*Connascence Examined*](https://www.youtube.com/watch?v=HQXVKHoUQxY&t=3737s), Weirich summarizes the direction as lowering degree and increasing locality. His practical example is to put elements that need to change together in the same module, where the relationship is easier to see and update.

Those are useful questions even when the next code change comes from an AI tool. The tool can generate a plausible interface. We still have to say what the domain means and inspect the dependencies the change creates.

## Fast is not the same as smooth

The pace of AI-assisted development has made some old craft concerns feel less academic to me. We already knew how to build and maintain systems. But if a change took a long time to make, it was easy to treat questions about boundaries, contracts, and vocabulary as overhead.

When the change arrives quickly, unclear meaning can become the slow part. A short prompt like “make this reliable” leaves the tool to choose which kind of reliability it thinks we want. A better request names the behavior, gives a failure example, and says what evidence would count.

For the importer, that might be: “If the process writes episode 40 and crashes before updating the checkpoint, a retry must leave one catalog entry for episode 40, then continue with episode 41. Add a test that exercises that failure window.”

That is not magical prompting. It is ordinary communication with the terms and examples made explicit. AI changes how quickly we can produce a response. It does not remove our responsibility to know what we asked for.

## The odd path that led to this talk

The source material has some funny company. There are engineering flash cards, a podcast archive, a tabletop game presentation, a *Darmok* essay, an electrician analogy, a strangler fig, and [a forest video with an autotuned screech in it](/2026/12/13/a-fever-dream-in-the-woods-recovering-12-years-of-lost-video.html).

Those videos did not feel like a day at an easy beach. They felt more like dropping into a big bowl for the first time. I was uncomfortable and exposed, but I was having a good time because I did not know whether I would find the line or have to do the transition run of shame. That feeling is part of what made the experiments worth making.

I don't think those objects prove one grand theory. They are experiments that helped me notice different parts of a question: how a concept gets learned, how a boundary is explained, how an interface carries meaning, and what happens when an idea crosses into another field.

That crossing can be an opportunity. AI can make a connection between domains easier to explore. It can also make a weak analogy arrive with a very confident voice. So I want to keep the useful strangeness and make the verification visible. What came from the source? What is my interpretation? What behavior can we check?

That is part of why the presentation itself feels surreal. I am taking a word I once had to look up, drawing on a talk recorded years ago, connecting it to a real archive problem, and using a local pipeline to build a narrated preview from a model of my voice. A [longer Studio Workbench session from this same stretch of work](https://youtu.be/gDsGftUhO7Q) records some of the surrounding experiments, including an own-voice synthesis segment. The method is plain. The materials are strange.

I like that combination. It keeps me from pretending that learning is a clean straight line.

## What I want to discuss at SCMC

The talk has a 32-minute core. The rest of the hour is for examples and questions from the room.

I want to ask where a shared word changed how someone saw an old problem. I want to look at a place where two parts of a system keep changing together. And I want to take one vague AI request and add the domain definition, example, and check that would make it reviewable.

The point is not to memorize every concept card. It is to learn a few words well enough that they help us notice the next thing.

Smooth is fast.

**How this piece was made:** I brought the topic, examples, and source material. An AI assistant helped organize and draft the article and talk script. I checked the technical framing against Page-Jones's paper and Weirich's recorded talk using `ztranscribe`. The interpretation and final responsibility are mine.

I made an independent transcript of Weirich's talk as a searchable working record. I intend to make my transcription available to the original publisher for use without requiring a separate request, and I reserve the right to host my transcription work. The public guide here links to the original recording and offers time-coded paraphrases so readers can check the source in context.

### Watch and explore

This is an approximately 16-minute narrated preview of the planned SCMC talk, not a recording of the live 32-minute core or its discussion. It uses a local Chatterbox model conditioned on my voice corpus. The narration is synthetic, not my live delivery. The slides use original text and diagrams.

<div class="video-embed">
  <iframe src="https://www.youtube.com/embed/JYCLx6Hi-h4" title="Words That Let Us Steer: Software Craftsmanship with AI | Narrated Preview" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" allowfullscreen loading="lazy"></iframe>
</div>

[Watch the narrated preview on YouTube](https://youtu.be/JYCLx6Hi-h4).

- [Live talk script and discussion guide](/presentations/ai-craft-vocabulary/live-talk-script/)
- [Timestamped notes on Weirich's original Connascence Examined talk](/presentations/ai-craft-vocabulary/connascence-examined-notes/)
- Jim Weirich, [*Connascence Examined* (ETE 2012)](https://vimeo.com/43498198) and the [YouTube recording](https://www.youtube.com/watch?v=HQXVKHoUQxY)
- Jim Weirich, [*The Building Blocks of Modularity* (MountainWest RubyConf 2009)](https://www.youtube.com/watch?v=l780SYuz9DI)
- Meilir Page-Jones, [“Comparing Techniques by Means of Encapsulation and Connascence”](https://doi.org/10.1145/130994.131004)
- Panoramic View Labs, [Engineering Concepts in a Flash](https://panoramicviewlabs.github.io/cards/)
