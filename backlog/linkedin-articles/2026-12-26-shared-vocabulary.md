# You Already Know the Thing. What’s the Word?

![The article’s presentation title slide: “You already know the thing. What changes when you learn the word?”](linkedin-article-cover.jpg)

I could be a real stickler about definitions.

We’d be in the middle of figuring something out and I’d want to stop and ask, “Wait a minute. What do you mean by that?”

I’m largely self-taught. What the other person probably didn’t know was how often I was worried that *I* had the wrong end of the stick. I might’ve been doing something for years, heard somebody give it a name, and wondered if we were talking about the same thing.

Sometimes we were. And boy, was that a relief.

Now I had a word I could look up. I could find people who’d spent years working on that particular problem. I could talk to somebody I’d just met and pick up a conversation that, five minutes earlier, I wouldn’t have known how to start.

I’ve been on the other side of that conversation, too. Somebody walks me through a problem they’ve worked out and I get to say, “You know, there’s a name for that.”

[Watch the one-minute Studio Workbench presentation](https://youtu.be/Z03vEZaRKCE)

## Did I just import episode 40 twice?

While reviewing [The Archive I Could Finally Build](https://www.just3ws.com/ai/2026/09/02/the-archive-i-could-finally-build/), I noticed one detail in its timeline: by August 2023, I was asking for help writing a podcast processing script that was *resumable* and *idempotent*.

Here’s why I wanted both.

Say I’ve got 100 episodes to import. I get through 40 and the process dies. I’d like to pick up at 41. That’s what I mean by **resumable**.

Now suppose the script saved episode 40 to the catalog and died before it wrote down that it had finished 40.

Where’s it going to start?

At 40. Which is already in there.

I want the second pass over that same episode to leave me with the same catalog entry I’d have had if I’d processed it once. That’s what I mean by [**idempotent**](https://panoramicviewlabs.github.io/cards/#law-67): repeating the operation has the same intended effect as doing it once. I might have two attempts in the log. I still want one episode in the catalog.

Those two words give me two different questions to ask about the same crash.

## What I’d ask an AI assistant

I could type “Make the import restartable” and get back something that saves its place every time through the loop. It might even pass a test that stops the process neatly between episodes.

I’d rather give it the awkward part.

> Make the import resumable and the catalog update idempotent. Show me a test that stops the process after it saves episode 40 but before it records its progress. Restart it. Check that all 100 episodes are present exactly once.

Now I know where to look when I read the test. Did it actually stop between those two writes?

With AI, ordinary language has become a programming interface. The computer can understand more of our words, but it still acts on the instructions it receives. The words and grammar matter. A shared term can make a request more precise, and a concrete test gives us a way to check the result. As in my [electrician analogy](https://www.just3ws.com/2026/12/05/concert-reconstruction-series-part-7-the-arrow-and-the-moon.html), knowing how to ask for an outlet isn’t the same as knowing what’s live in the panel. AI makes it easier to describe a result; it doesn’t make the check unnecessary.

A teammate who’s spent all week helping me clean duplicates out of a catalog might fill in quite a bit when I say “restartable.” I can’t count on an AI assistant having that history unless I give it the context.

And if I don’t know the word yet, I can start with the mess I’ve got. “I ran this twice and now I’ve got two copies of the same episode. What’s the property I want here?”

That works with people, too.

I had that experience again while building a small AI vocabulary expansion. I ran into **ontology**: a structured description of the kinds of things in a domain and how they relate. Then I learned **OWL**, the W3C Web Ontology Language, which lets people express an ontology in a formal way so software can check consistency and work out what follows. They’re connected, but they aren’t synonyms. I had to learn OWL too. The [W3C OWL Guide](https://www.w3.org/TR/owl-guide/) was the doorway; the later [OWL 2 Primer](https://www.w3.org/TR/owl2-primer/) builds on it with the newer version of the language.

I don’t need to become an ontology engineer to get value from that distinction. Now I can ask a more specific question: what does this system represent, and what rules can it actually reason from? That’s the ratchet: one useful word makes the next conversation easier to start.

AI can help me mine a problem or a conversation for terms I may be missing. Finding the label is the easy part. Learning still takes context, trying the idea on a real example, and coming back to see if I can explain it accurately later.

Richard Feynman drew a distinction between knowing a name and knowing a thing. In [the bird story he told about his father](https://wist.info/feynman-richard/57651/), the name only says what people call the bird; to learn about it, look at what it does. The name still gives us a place to start. It does not explain the behavior for us. ([Feynman’s official quote page](https://www.richardfeynman.com/about/quote.html))

A Caltech colleague later recalled Feynman trying to explain why spin-1/2 particles obey Fermi-Dirac statistics at a freshman level. He couldn’t reduce it that far, and concluded they did not understand it yet. I take the point narrowly: trying to explain an idea can expose the edge of our understanding. That does not make every technical term unnecessary. ([Caltech’s account](https://calteches.library.caltech.edu/4802/1/Feynman100.summer18.pdf#page=1))

Alan Watts takes up this balance in [*Seeing Through the Net*](https://www.organism.earth/library/document/tao-of-philosophy-4). The net is how we break the world’s wiggliness into things we can name, count, and discuss. That’s useful, but those lines are ours; they don’t capture the whole world. His prickles and goo are the sharp edges and the connected, changing reality around them. We need both to understand the world we find ourselves in. Shared terms give us edges; examples and lived context keep those edges from posing as the whole picture.

That same relation gives us the [Strangler Fig pattern](https://martinfowler.com/bliki/StranglerFigApplication.html). In nature, a strangler fig can start in a host tree’s canopy and send roots down around it, eventually becoming self-supporting ([botanical description](https://ask.ifas.ufl.edu/publication/ST250)). The roots are visible contact points; the plant’s continuation depends on the whole growth pattern. In software, replacement grows at seams between old and new behavior until the old system can be retired.

Botany brings the gooey part: living growth shaped by its surroundings. Software engineering tends to give us prickly terms like seams and boundaries. A strangler fig’s roots grow down from its start in the canopy; that doesn’t make the software pattern inherently top-down. Its modernization goal may be broad, but replacement happens seam by seam. AI can make cross-domain comparisons easier to find. Broad education gives us more places to look and better questions to ask, but neither a broad education nor a fluent analogy proves the connection. We still have to understand enough of each domain to check what transfers.

## A word I get to keep

I think of it as a ratchet. The next time I run into this problem, even if it’s in a completely different line of work, I get to start a little further along. So does the person who taught me the word. The next time we talk, we can get right to the interesting part.

There’s a catch. I wrote about it in [*Darmok*](https://www.just3ws.com/2025/01/24/the-sound-above-bridging-inspiration-and-understanding-in-tech.html). A familiar reference can leave somebody else out of the conversation. If I say “idempotent” and you look at me sideways, it’s on me to tell you about episode 40.

That’s also how I’ve been reworking my [94 free engineering flash cards](https://panoramicviewlabs.github.io/cards/). The new AI vocabulary cards put each word next to a concrete example, name where the analogy stops, and link to a source for more. You can play a round in your browser, export the cards for Anki, or print them.

I borrowed the format from [Jeff Langr](https://www.langrsoft.com/2009/02/04/agile-in-a-flash/) and [Tim Ottinger](https://agileotter.dev/posts/2011-01-20-agile-in-flash.html), who wrote [*Agile in a Flash*](https://agileinaflash.blogspot.com/) together. I also had the pleasure of [talking with Tim about software craftsmanship](https://www.just3ws.com/interviews/tim-ottinger-general/).

The deck is free to use. It still costs a little time and attention, and whatever energy your browser or printer uses. I don’t make anything from it. Try one word against a problem you’ve actually had. That’s how I find out which ones are worth keeping.

What’s something you knew how to do long before you knew what to call it?

---

## Companion LinkedIn Post (For Sharing the Article)

I could be a real stickler about definitions. Sometimes I worried I was being pedantic. Often I was trying to find out whether we meant the same thing.

This article starts with two words that changed how I asked for help on a podcast importer: *resumable* and *idempotent*. From there, it looks at what shared vocabulary can do in conversations with teammates and AI. I also include Feynman retelling his father’s bird lesson: knowing a name doesn’t tell you what the bird does. Examples and practice help us find out whether we understand the thing.

What’s something you knew how to do before you knew what to call it?

#SoftwareEngineering #SoftwareCraftsmanship #AI

<!-- Pre-publish reference. Exclude this from LinkedIn HTML.
Article words: 1,410
Read time: 7 minutes at 220 words per minute
Video: https://youtu.be/Z03vEZaRKCE
Source claims checked: idempotency definition against flash card 67; August 2023 milestone against the public archive chronology; video excerpt against the media-pipeline transcript for asset 694; ontology and OWL distinction against W3C OWL Guide and OWL 2 Primer; Feynman’s name-versus-thing distinction against the estate quote page; freshman-level explanation anecdote against Caltech’s account
-->
