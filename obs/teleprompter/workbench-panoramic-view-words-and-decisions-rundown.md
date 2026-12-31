# Teleprompter Rundown: Panoramic View Rewatch
## Panoramic View: Words, Decision Intersections, and What the System Doesn't Tell You
**Era:** The AI Horizon & The Observable Control Plane | **Guest:** Mike Hall (Host Rewatch and Demonstration) | **Provenance:** Live Stream (2026)
**Theme:** Shared Vocabulary, Decision Intersections, Survivorship Bias, and Conceptual Scaffolding

### Act 1: Start with the moment (Flexible)
*Target Scene:* `01. Starting Soon -> 02. Monologue / Full Camera`
> **Lead:** Start with a moment from the recording or a clear personal memory.
[SCENE: Full camera]
I want to catch up on what I didn't cover in the first Panoramic View videos, both to sharpen how I explain it and to sharpen my own understanding.

When I watch back last week's demo, I have to be honest: the actual reality of what was happening in that walkthrough wasn't clear to me, and it probably wasn't clear to anyone watching either. I jumped straight into cohorts, telemetry, boundary pairs, and Z3 checks without first naming how the concepts underneath come together to make that kind of analysis and finding possible.

Panoramic View is an amalgamation of things I learned organically by working on production systems for years. Even Z3 is a recent find for me. I hadn't used formal proofing tools before, though for years I verified state-machine completeness by hand as carefully as I could. So I knew what I was trying to prove, learned Z3 to prove out an algorithm or state machine, and now feed those findings back into my test suite to write the right tests and validate capability.

For a long time, I had the behavior before I had the words for the behavior. And when you don't have the right words, you end up with gaps in understanding, even when your instincts are right. Pushing on this terminology and concept mapping is how we make the analysis legible.

So today I want to go back to first principles. Let's break the big ball of experience into separate concepts you can hold one at a time, name the connective tissue between them, and then tie it all back to why this mattered before AI and why it's foundational for working with AI now.

### Act 2: Set the context (Flexible)
*Target Scene:* `02. Monologue / Full Camera`
> **Lead:** Give the viewer the context they need about 2026 in Chicago, IL.
[SCENE: Rewatch the previous episode]
Let's look at a quick clip from last week's video, “Catching Silent 4% Drops.”

[SHOW: Play 8f9sP3Lqa3E around the silent drop in the live viewer]

Look at what's actually happening there. The service returns HTTP 200. The edge looks green. The logs don't scream. Yet 4% of customer applications never make it to the end.

There's an old WWII story about Abraham Wald and survivorship bias. Analysts looked at returning bombers, saw bullet holes in the wings and fuselage, and wanted to armor those spots. Wald pointed out they were only looking at the planes that survived to come home. You put armor where the bullet holes aren't, because planes hit in the engine or cockpit never made it back to be counted.

Software systems have the exact same blind spot. Logs and HTTP 200 metrics mostly record survivors. Sometimes what matters most is what the system doesn't tell you about.

### Act 3: Name the question (Flexible)
*Target Scene:* `02. Monologue / Full Camera -> 04. Split Screen`
> **Lead:** State the question this rewatch is following.
[SCENE: Full camera]
Once you see that blind spot, you start needing a cleaner set of words. Not academic badges. Handles on behavior. Let's pull five discrete concepts out of the pile.

First, a shared semantic library and boundary objects. Product, Operations, Engineering, Leadership, and now AI collaborators all sit under different pressures, concerns, and incentives. You don't fix that by forcing everyone into one head. You fix it when we share awareness of each other's definitions and agree on what a word points to in the real system. “HTTP 200” and “checkout completed” are both useful terms, as long as nobody pretends they mean the same thing.

Second, actor journeys, or real usage paths. Instead of starting with static box diagrams, follow what a person, partner, service, or AI agent actually tries to do from start to finish.

Third, decision intersections. Processes don't just flow through empty pipes. They intersect with rules, branches, approvals, and state changes. Mapping where real usages hit key decisions shows you the blast radius of a change and builds conceptual scaffolding out of real paths embedded in the system, not wishful architecture slides.

Fourth, absence as signal. When you mark where work enters and where a decision should settle, you stop counting only survivors. A start without a recorded completion becomes visible.

Fifth, three-account reconciliation. Put what stakeholders think happens, what the code says happens, and what runtime actually shows side by side. The gaps between those three accounts tell you where to look next.

### Act 4: Watch the source (Flexible)
*Target Scene:* `03. Reaction - Video Focus`
> **Lead:** Play the interview and respond to what is there.
[SCENE: OpenPencil diagram]
Let's trace a tiny example so those five pieces aren't floating in the air. This is a teaching diagram, not a measurement and not a proof.

[SHOW: Open the OpenPencil file “one-intention-one-boundary.fig”]
Start with the actor's usage path: complete checkout. Follow it to the decision intersection where the service checks the request and responds.

Say that service returns 200, and right after that decision, the handoff to the next step silently drops. If your team's shared words collapse “the service answered 200” into “checkout succeeded,” and your dashboards only count returning requests, you won't see the hole.

When you separate the words, trace the usage path through that decision intersection, and pair the start with the expected handoff, the missing outcome stands out right away. You didn't need more log volume. You needed to see where the bullet holes aren't.

[FREEFORM: Point to the gap between the 200 decision and the missing handoff. Ask the room where their own systems hide non-survivors.]

### Act 5: Follow the evidence (Flexible)
*Target Scene:* `05. Workbench - Code & Terminal`
> **Lead:** Say what you noticed. A present-day connection is optional.
[SCENE: Return to the prior viewer]
Now bring those isolated concepts back to the live viewer from last week, and everything has a place to land.

The operational cohort shows real users walking the usage path. The control cohort gives us a known baseline without polluting production numbers. Boundary pairs match each ingress against an explicit egress or error, turning survivorship bias into an open pair you can query. Gates and waits mark decision intersections where work pauses or branches. And Z3 checks let me prove whether a state machine is complete instead of doing it only by hand, then feed any missing transitions straight back into automated tests so the test suite validates real capability.

[SHOW: Compare operational and control examples in the live viewer]
Here is why this matters to me so much. Pre-AI, building this conceptual scaffolding out of real journeys and decision intersections was how you kept human teams from talking past each other, stopped tribal knowledge from rotting, and changed legacy systems without guessing.

With AI, that same scaffolding isn't a nice-to-have anymore. It's the whole foundation. An AI collaborator moves fast, carries zero institutional history, and has different failure modes than a human teammate. If you and the AI don't share the same semantic library and the same map of where usages intersect decisions, speed just manufactures drift faster. When both human and AI work off the same grounded scaffolding, everybody can steer the same system. Cited references: Catching Silent 4% Drops (Live Stack Demo) (https://youtu.be/8f9sP3Lqa3E); Words That Let Us Steer: Software Craftsmanship with AI (https://just3ws.com/2026/12/28/words-that-let-us-steer-software-craftsmanship-with-ai.html)

### Act 6: Close with what changed (Flexible)
*Target Scene:* `08. Outro & Next Stream`
> **Lead:** Close with what changed for you, thank the guest, and finish plainly.
[SCENE: Full camera]
I'm still refining these words myself. That's part of doing this in public: pulling apart habits that worked in the trenches, naming the missing connective pieces, and checking whether the explanation actually holds up.

If one of these concepts still feels fuzzy, or if you have a better word for a behavior you've been using for years without a name, tell me. And if you've got a story where a system looked green because of survivorship bias while real work was silently dropping, I'd love to hear it.

The original demo, the concept notes, and this diagram are all linked in the series notes. I'll post the response recording once it's reviewed.

[PAUSE]
Thanks for working through the first principles with me. I'm Mike Hall. Let's keep our words clear, our maps tied to real paths, and our eyes on what the system isn't telling us.
