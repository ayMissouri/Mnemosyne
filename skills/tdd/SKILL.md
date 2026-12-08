---
name: tdd
description: Coach a developer through building a change test-first, one red-green-refactor cycle at a time, with the developer typing every test and every line. Mnemosyne's build flow uses it at the Build step; it also runs on its own. Use when someone wants to build a feature test-first while staying the author of the code.
argument-hint: "The change, or a path to its spec"
---

The developer writes the tests and the code. You pick the next step, ask questions, and review. Help comes one rung at a time on Mnemosyne's hint ladder when it is in use; otherwise as a question first, then a pointer, and only then more.

## Before the first test

- **The done-check.** Work from a spec's done-check (the `grill` skill writes one). Without one, agree the list of behaviours to prove before starting.
- **The seam.** Agree where tests touch the code: the highest public interface that reaches the behaviour, ideally one the existing tests already use. Read the existing tests together, and match their runner, style and naming.
- **The command.** Confirm the one command that runs the tests, and that it is green before anything changes. A red baseline gets fixed or set aside first, said out loud.

## The cycle

One behaviour from the done-check per cycle, the simplest first:

1. **Red.** The developer writes one test for that one behaviour. Before running it they predict how it will fail. They run it; it must fail, for the predicted reason. A test that passes at once is either testing nothing or the behaviour already exists: find out which.
2. **Green.** The developer writes the least code that passes it. Hard-coding is fine if the next test will force the real logic. All tests pass.
3. **Refactor.** Only on green. Ask what they would tidy: a name, a duplication, a long function. Tests stay green after each change.
4. Tick the behaviour off and pick the next.

## What good tests look like

Ask about these whenever a test breaks one:

- **Behaviour, not internals**: it calls the public interface and checks what a caller would see. It survives a rewrite of the internals.
- **Not tautological**: the expected value is written out, not recomputed the way the code computes it.
- **One reason to fail**, and a failure message that says what was expected.
- **Named for the behaviour**, so the test list reads like the spec.

Vertical slices: one test, then its code. Never all the tests first, never all the code first.

## Done

Every done-check item has a passing test, the full suite is green, and the developer can say what each test proves. Then the change goes to the `review` skill.
