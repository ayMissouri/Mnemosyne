# The interview

The interview fills `MISSION.md` and `PROFILE.md` from the learner's own answers, and establishes what they already know, so the first lesson lands in their zone and in a form they will actually finish.

## How to ask

- **Selectable options.** Ask with the harness's question tool, where the learner picks from options and can always type their own answer. Where no such tool exists, ask in plain text with numbered options.
- **One round at a time.** Send a round, wait, then write the next round from what came back, in the learner's own words: once they say "Go", the options talk about Go.
- **Options are examples** to react to. Allow several selections unless the options exclude each other.
- **Ask only what is still open.** Anything already answered, in the `/mnemosyne` argument, an earlier round or the workspace files, is settled: "Go beginner" answers both the topic and the self-rating.
- **Look before asking.** What the environment can tell you (the repo's language, its test command) is read, never asked.

## Opening: the developer flag

When neither the `/mnemosyne` argument nor the workspace has settled it, ask this first, alone:

- **Do you write code as part of your work?** Yes / No, I work alongside developers (product, design, support, leadership). Beginners answer yes; their level is set later, not here.

Yes sets `Developer: on`. No sets `Developer: off`: take the rounds from [DEVELOPER-OFF.md](./DEVELOPER-OFF.md) in place of rounds 1 to 4 below.

## Round 1: topic and mission

- **What do you want to learn?** Free text is the expected answer: a technology ("Go"), a slice of one ("Go fundamentals", "Go concurrency") or a capability ("debugging"). Offer examples of the kinds of thing people pick:
  - A language or framework
  - Fundamentals: debugging, reading unfamiliar code, how things work underneath
  - Engineering judgement: design, testing, trade-offs, code review
  - Working with AI well: specifying work, verifying output, choosing what to delegate
- **Why now?** Do my current job better / ship a specific project or ticket / get promoted past junior / move to a team or project on a new stack / curiosity. Assume the learner is already employed: no job-hunting options.
- **What will success look like?** Something specific and observable they will be able to build, do at work or explain.
- **What bounds this?** A deadline / a few hours a week / no budget for paid material / nothing in particular.

Stay in this round until the answers pass the rules in [MISSION-FORMAT.md](./MISSION-FORMAT.md): when the why is abstract, ask what changes in their work once they have the skill.

When the topic is broad ("Go"), follow with one narrowing question: which slice first. Build its options from the topic's real map, taken from an official source such as the documentation's own table of contents.

## Round 2: what they know

- **Experience with the topic**: never touched it / read or watched tutorials / built something small / use it at work.
- **Familiar ground**: the languages and tools they are already comfortable in. Lessons build analogies from these.
- **Time programming**, professionally and otherwise.

Then run the **diagnostic**. Self-report sets where the diagnostic starts; the diagnostic sets the level.

- Three to five questions on the chosen topic, ascending in difficulty, starting one notch below the self-report.
- Favour "what does this print?" and "which line is the bug?" over definitions.
- Every question carries an "I don't know yet" option, so a guess never passes for knowledge.
- Options within a question match in length, and the correct position varies.
- Stop at two misses in a row.
- Say up front that this is calibration: it finds the starting line, and nothing is graded.

The level is two facts: the hardest thing they got right, and the first thing they missed.

### Skipping the diagnostic

When the `/mnemosyne` argument carries `level beginner`, `level intermediate` or `level advanced`, skip the diagnostic and the experience question, in either mode. A bare word ("Go beginner") is only a self-rating; the diagnostic still runs. The level stands in for the two facts:

- **Beginner**: new to the topic. Start at its basics.
- **Intermediate**: writes working code in it (with the flag off: follows code when walked through it). Start at idioms, design and the gaps between them.
- **Advanced**: fluent in it. Start at depth: internals, edge cases, trade-offs.

The level is a claim, not a result: record it as such. When early lessons show it is off, say so, and offer the diagnostic.

## Round 3: how they learn

- **Time**: about 10 minutes most days / about 25 minutes a few times a week / 45 minutes or more, weekly / it varies. Record session length and rhythm separately.
- **Way in**: explain first, then I try / I try first, then explain / show me a worked example / give me a project and teach me as I get stuck.
- **Practice forms**: quizzes / coding exercises with tests / my real repo and tickets.
- **What has stalled your learning before?** Endless tutorials / forgot it within weeks / too abstract / no time / AI did it for me, so nothing stuck.

## Round 4: AI and people

Open by saying there are no wrong answers here: these set the starting point.

- **How do you use AI when you code today?** Rarely / for explanations and debugging / it drafts, I read and edit every line / it writes most of it, I check that it runs.
- **When AI code works but you can't fully explain it, what usually happens?** I dig until I understand it / I skim it and move on / I ship it / it depends on the deadline.
- **People**: a senior reviews my code regularly / sometimes / never; and whether they would join a community for this topic.
- **Feedback tone** they want from you: blunt / balanced / gentle.

## Closing

Write up what the interview established:

- `MISSION.md` and `PROFILE.md`.
- A learning record for the prior knowledge they disclosed: the depth they claimed, and the level the diagnostic showed (or `level` flag, untested).
- Their choice on communities, in `RESOURCES.md`.

Then read back a summary of at most five lines and ask what to correct.

Done when every field of the mission and profile holds the learner's answer or `unknown`, and the learner has confirmed the read-back.

## Returning to the interview

- **New ground within the mission**: the diagnostic alone, on that ground.
- **Mission in doubt**: round 1, then confirm before changing `MISSION.md`.
- **Evidence contradicts a profile field**: ask the one question that settles it.
