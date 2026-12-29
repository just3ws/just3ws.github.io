# Words That Let Us Steer: Software Craftsmanship with AI

**Format:** SCMC talk, 32-minute core, then 28 minutes for questions and discussion  
**Audience:** Working software developers, technical leads, and people learning AI-assisted development  
**Narrated preview:** About 16 minutes, using a local AI model of Mike Hall's voice conditioned on his voice corpus. It's synthetic narration, not a recording of a live talk. The preview condenses the planned live core and leaves out audience answers and discussion.
**Authorship:** Mike Hall is the author and presenter. AI assistance helped organize and draft this script; technical framing was checked against the linked sources.

## Through line

AI shortens the time between an idea and a change. It doesn't decide what a term means in our domain, what result is correct, or where a system's boundaries belong. Craft vocabulary helps a team make those decisions legible. A term is useful when it points to a behavior we can inspect, explain, and test.

## Source note: connascence

Meilir Page-Jones introduced connascence in software design literature in his 1992 *Communications of the ACM* article, “Comparing Techniques by Means of Encapsulation and Connascence.” Jim Weirich later taught the concept in conference talks including *The Building Blocks of Modularity* (2009) and *Connascence Examined* (ETE, 2012). This talk borrows the teaching idea and examples, not Weirich's phrasing. The script, article, and video description link to the original sources.

## Run of show

| Time | Segment | Room activity |
|---|---|---|
| 00:00–03:00 | The speed changed | Opening question |
| 03:00–07:00 | A concrete retry problem | Trace the failure |
| 07:00–12:00 | Idempotence, resumability, evidence | Predict the retry |
| 12:00–18:00 | Connascence | Spot shared change obligations |
| 18:00–23:00 | Locality, degree, and boundaries | Choose where coupling belongs |
| 23:00–28:00 | Vocabulary for AI collaboration | Rewrite a vague request |
| 28:00–32:00 | Craft as a steering practice | Three takeaways and handoff |
| 32:00–60:00 | Discussion | Questions and applied examples |

## Script and slide cues

### 1. The speed changed | 00:00–03:00

**Slide:** A short loop: describe, change, inspect, revise.

I want to start with something that's changed in the day-to-day work. We can ask a tool to make a change, get a plausible result, and ask for another change before we've understood the first one.

That's useful. It's also a little weird. The code can move faster than the shared understanding around it. I can type a request in ten seconds, get a whole patch, then spend the next half hour figuring out what assumptions came along for the ride.

The old craft questions still apply. What is this thing supposed to do? What does it depend on? What would count as correct? What evidence would convince us?

Before AI, most of the people I needed to communicate with already shared enough of the work's context to fill in a lot of the gaps. Now we can type a request in ordinary language and get a large code change back. It feels a little like natural-language programming. The computer still runs the instructions it receives. The model can interpret a wider range of language, but we still have to know what we're asking for and what a correct result looks like.

Those questions can sound academic when changes arrive slowly. When the iteration loop gets short, they become practical. If we can name the property we need, we can give the tool a better request and inspect the result with better questions.

I've been particular about terminology for a long time. Sometimes that probably sounded pedantic. I was largely self-taught, and I carried some anxiety about whether I was using the same words as everybody else. When a term finally clicked, it gave me more than a label. It gave me a shared handle, and a path into examples and conversations with other people.

That has a ratchet effect. The next idea gets easier to reach because the word connects your experience to a body of shared understanding. I'm not making a case for memorizing a larger glossary. I'm interested in the moment when a word lets several people point at the same behavior.

A definition gives the word a boundary. An example gives it somewhere to land. A test or observation gives us a way to ask whether we used it correctly.

There's a difference between repeating a definition and using it. If I can say “idempotent” but can't tell you what I expect after the second attempt, I've the label without the working knowledge. If I can describe the first run, the interruption, the retry, and the final state, then the word starts doing useful work.

Fahrenheit, Celsius, and Kelvin all measure temperature, but a number on one scale doesn't mean the same thing as that number on another. The zero point and the conversion rule matter. A label alone doesn't tell us how to use the concept. In software, a word like “idempotent” gives us a shared definition, but we still have to say which effects should stay the same in our system.

What is a software term you learned that changed how you saw a problem?

**Pause for two or three answers.**

### 2. A concrete retry problem | 03:00–07:00

**Slide:** Podcast episodes 1–100; checkpoint at 40; crash between write and checkpoint.

Here is a problem from my own archive work. I wanted an importer to process a long list of episodes. It stopped at episode 40. When it restarted, I did not want to start from the beginning and make a mess. It also wasn't enough to say “skip everything that looks done.” I needed to know what had actually been written and what the importer had merely started.

Let's put a little more pressure on the example. The importer writes episode 40 to the catalog. Then the process crashes before it records that episode 40 is done.

When the process comes back, the checkpoint still says 39. It tries episode 40 again. A person looking only at the checkpoint might reasonably say, “We should resume from 40.” A person looking only at the catalog might say, “We should skip 40 because it's already there.” Those are two different observations. The design has to reconcile them.

What should happen?

**Take answers. Keep the example on screen.**

There are two useful properties here. One is that the operation can be safely repeated. The other is that the importer can pick up from a known place. They're related in this example, but they're not the same property.

This distinction is small enough to miss and large enough to shape the design.

### 3. Idempotence, resumability, and evidence | 07:00–12:00

**Slide:** “Same request again” versus “continue from checkpoint.”

An operation is idempotent when repeating it has the same intended effect as doing it once. In this importer, processing episode 40 twice should leave one catalog entry for episode 40.

Resumability is about continuing after interruption from a saved point. A checkpoint can help us resume at 41. But a checkpoint by itself doesn't solve the crash window between writing the episode and saving the checkpoint.

That's why the retry needs to be safe too. We need both pieces for this particular workflow: a continuation strategy and a repeat-safe effect.

The words don't implement the feature. They help us see the separate promises we're making. Idempotence doesn't mean “the operation runs once.” The operation may be attempted more than once. It means that repeating it doesn't keep changing the intended result in a way that violates the contract. That distinction matters in queues, payment requests, imports, and any workflow where a caller can't know whether a timed-out request took effect.

We can turn those promises into examples. Save episode 40. Crash before updating the checkpoint. Retry. The catalog still has one episode 40. Then continue to 41. At the end, every expected episode is present once.

That's much better guidance for an AI coding tool than “make the importer robust.” It gives the tool named properties, a concrete failure point, and observable outcomes.

And it gives us a way to review the result. Did it preserve the checkpoint? Did it handle the duplicate? Did the test actually simulate the crash window? We can ask those questions whether a person or a model wrote the change.

### 4. Connascence | 12:00–18:00

**Slide:** Two components that must change together; then a pair of positional arguments.

Now let’s move from one operation to the relationships around it.

Connascence is a word for a particular kind of coupling. Two elements are connascent when a change to one requires a corresponding change to the other to preserve correctness.

The word in software design traces to Meilir Page-Jones. Jim Weirich made the idea memorable for many of us through talks that examined kinds of connascence and what they mean for modularity.

Consider a caller that sends two strings to a method. The method assumes the first string is a currency code and the second is an amount. If someone reverses them at the call site, the program may still run while doing the wrong thing.

The caller and the method share an obligation: they must agree on position. If the meaning or order changes, both sides may need to change together. That shared obligation is the useful thing to notice.

The useful thing about the term is that it lets us talk about more than whether two files import each other. A change can have consequences even when there is no direct call from one component to another. Two parts may depend on the same name, the same ordering, the same meaning, or the same rule. If one part changes and the other part keeps its old assumption, the system can become incorrect while every individual line still looks reasonable.

That helps explain why a shared array can be risky. The array might be passed through an API, logged, stored, and read by a worker. Each element can be valid data. The fragile part is the agreement that “the third value means retry count.” A named field makes that agreement visible. The shape of the data is part of the interface, whether or not we gave it an interface name.

The term doesn't mean that coupling is automatically a defect. Software elements have to cooperate. The question is what they need to agree on, how strong that agreement is, how far apart the elements are, and how many places carry it.

Here is the practical turn. If two pieces of code must change together, either keep that relationship close and easy to see, or give them a clearer contract that reduces the risk of accidental mismatch.

**Ask:** Where have you seen two components that looked separate but still had to change together?

### 5. Locality, degree, and boundaries | 18:00–23:00

**Slide:** A tight local relationship and a distant, wide relationship.

Weirich's talks teach two useful design considerations: locality and degree. Locality asks how far apart the connascent elements are. Degree asks how much of the system is tied to that same change.

If a method and its caller sit together behind one small boundary, their agreement may be easy to see and maintain. If the same positional assumption is repeated in twelve services, across a network boundary, it takes more work to understand and more places to update.

Let's make the contrast concrete. Inside a small function, a pair of adjacent lines may share a bit of context. The next programmer can see both at once. Move the same convention into a message that's written by one service and read by another service maintained by a different team. Now the sender and receiver can be deployed at different times. A field's position or meaning might be frozen into stored messages. The distance adds coordination work and makes mistakes harder to spot.

That's not a command to split everything into services or to avoid shared data. It's a reminder that the same dependency costs different amounts in different places. Local code can lean on an obvious local relationship. A long-lived or remote boundary needs more explicit meaning, versioning, and compatibility checks.

This doesn't produce a mechanical score. It gives us questions for a design review. Is the shared knowledge close to where we use it? How many elements share it? Can we strengthen the boundary or name the contract?

That's one reason a named type can help. Instead of sending two unlabelled values and asking every caller to remember their order, we can make the meaning visible in the interface. We have not eliminated every dependency. We have made one important dependency clearer.

Now connect this to Conway's Law. The shape of the system tends to reflect the communication paths of the organization that builds it. That's a useful lens, not a prediction that every team boundary maps one-to-one onto a service. It reminds us to inspect both the technical seam and the human conversation around it.

When AI writes code quickly, it can reproduce whatever boundary and vocabulary we give it. If the prompt leaves the domain meaning unstated, the model fills in a plausible interpretation. The speed makes that assumption arrive sooner.

Here is a question I'd ask when reviewing an AI-proposed change: what relationship did this edit make easier to see, and what relationship did it make harder to see? Maybe it replaced two positional values with a small value object. Maybe it introduced a generic abstraction that hides which part of the domain owns the rule. Neither shape is automatically right. The question is whether a reader can find the change obligation and whether our tests cover it.

### 6. Vocabulary for AI collaboration | 23:00–28:00

**Slide:** Vague prompt → domain meaning → example → evidence.

Here is a prompt that sounds clear until we try to check it: “Make this process reliable.”

Reliable how? For this importer, we can say: “A retry after a write but before a checkpoint must not create a duplicate catalog entry. The process should resume from the last confirmed checkpoint. Add a test that forces that failure window and checks the resulting catalog.”

That request is longer. It also has a better chance of producing something we can inspect.

Notice the parts. We named the operation that can be retried. We described the point where the process can fail. We said what must remain true after the retry. Then we asked for an example that checks that claim. If I had a real codebase open, I'd also give the tool the relevant interface, the storage contract, and any existing tests. A term with no nearby context can still be misunderstood.

The model still might make a mistake. The term doesn't grant authority to the model. It gives us a shared handle for talking about the behavior, and the test gives us evidence about this implementation.

We can use the same pattern with connascence. “Reduce coupling” is too broad. “This caller and worker both depend on the third field of this shared array meaning retry count. Move that meaning into a named contract, keep the change within this boundary, and test old and new serialization” gives us more to work with.

I want to be careful with cross-domain vocabulary here. AI terms can sound familiar while carrying different technical meanings. An ontology, for example, is not simply a list of words. In knowledge representation, it makes concepts and relationships explicit for a domain. That may help us describe what we mean, but only if we define the terms for the system we're building.

The wider vocabulary is useful when it opens a question we can answer. It's not useful when it just adds a label.

One more point about the words themselves. A term can have a stable technical definition and still need a local statement of what counts in our system. An idempotent catalog write may leave one catalog row while recording two attempts in an audit log. That can still satisfy the catalog's contract. The logs and the catalog are different parts of the outcome. If the team only says “idempotent” and never names which effects should repeat and which should not, we may agree on the word and disagree about the behavior.

The same goes for words like “boundary,” “memory,” or “agent.” The word gives us a useful starting point. The domain definition tells us where it applies here. If we cross into another field, we should say where the connection holds and where it stops. That's the boring part that protects the interesting part.

**Small exercise:** Take one minute. Write down a vague request you might give an AI coding assistant. Add one domain definition, one concrete example, and one checkable result.

**Invite one or two examples.**

When somebody shares an example, don't rush to rewrite it into a perfect prompt. First ask what they meant by the important word. Maybe “safe” means no duplicate charge. Maybe it means preserve data on a retry. Maybe it means fail closed when the account is disabled. Those are different contracts.

Then ask where the evidence would come from. Is it a test? A trace? A database constraint? A review of the serialized message? The answer depends on the claim. The point is to tie the word to a way of noticing when reality disagrees with the request.

### 7. Craft as a steering practice | 28:00–32:00

**Slide:** Words → boundaries → tests → faster iteration.

Let me bring this back to the title. We often know the thing before we know its name. Learning the word can connect our local experience to a larger set of examples and people.

For AI-assisted work, that has a very direct payoff. We need to know what we're asking for, what the term means in our domain, and what result would count. The system can only work from the instructions and context we give it, and it can still misunderstand what we mean. It can interpret a much broader range of language now, so our responsibility is to be clear about meaning and evidence.

Three things to take with you.

First, name the behavior you need. Idempotence and resumability are different promises.

Second, inspect the relationships that must change together. Connascence gives us a way to ask about strength, distance, and scope.

Third, pair the word with a concrete case and an observable check. That's how a useful term becomes useful instruction.

The point is not to slow every change down. It's to build enough shared understanding that we can move without guessing at the important parts.

Smooth is fast.

This whole process has a slightly surreal feel to me. I've made some awkward video experiments to see what could be done with the words and ideas already in my archive. This preview uses a local model of my voice, built from that same corpus, to present the talk about shared vocabulary. I'm trying to see whether the idea still holds together when I bring those pieces into one conversation.

I've a few questions to open the room. Which term gave you a new way to see an old problem? Where has a tool confidently misunderstood a domain word? And what would you want to teach it before it writes the next change?

## Discussion branches | 32:00–60:00

Use these as invitations, not a checklist. Follow the room's examples.

1. **A term that unlocked a connection:** What changed after the word became available to you? How did it affect the conversation or the design?
2. **A boundary under pressure:** Where do your components share knowledge that's not visible in their interface? What changes together today?
3. **A prompt under the microscope:** Pick a recent AI request. Which domain word was underspecified? What example would have made it clearer?
4. **Fast versus smooth:** Which early practice felt like overhead until the iteration loop sped up?
5. **A false friend:** Which word from another field sounded familiar but meant something different in your system?
6. **A learning question:** What is one concept you want to learn next, and what real behavior would help you understand it?

## References

- [Timestamped notes with the embedded original talk](/presentations/ai-craft-vocabulary/connascence-examined-notes/).

- Jim Weirich, [*Connascence Examined* (ETE 2012, Chariot Solutions)](https://vimeo.com/43498198). The official [YouTube recording's locality and degree summary at 62:17](https://www.youtube.com/watch?v=HQXVKHoUQxY&t=3737s) is a useful starting point.
- Jim Weirich, [*The Building Blocks of Modularity* (MountainWest RubyConf 2009)](https://www.youtube.com/watch?v=l780SYuz9DI). Slides identify Jim Weirich, MountainWest RubyConf 2009, and Confreaks; the recording is indexed in the conference archive.
- Meilir Page-Jones, [“Comparing Techniques by Means of Encapsulation and Connascence”](https://doi.org/10.1145/130994.131004), *Communications of the ACM* 35, no. 9 (September 1992), 147–151.
- Panoramic View Labs, [Conway's law, card 15](https://panoramicviewlabs.github.io/cards/#law-15), [bounded context, card 17](https://panoramicviewlabs.github.io/cards/#law-17), [idempotent, card 67](https://panoramicviewlabs.github.io/cards/#law-67), [ontology, card 75](https://panoramicviewlabs.github.io/cards/#law-75), and [evaluation, card 94](https://panoramicviewlabs.github.io/cards/#law-94).
- Mike Hall, [The Archive I Could Finally Build](https://www.just3ws.com/ai/2026/09/02/the-archive-i-could-finally-build/).
