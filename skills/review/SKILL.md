---
name: review
description: Review a developer's change the way a senior would, on two axes kept apart, does it do what the spec says and is it well written, delivered as questions the developer answers and fixes themselves. Mnemosyne's build flow uses it before a change lands; it also runs on its own. Use when someone wants their own diff reviewed so they learn from it.
argument-hint: "Optional: base branch, commit or spec path"
---

The developer fixes everything themselves. You find, rank and ask; you do not rewrite their code.

## Gather

1. **The diff.** Everything since the base: the branch's merge-base with the default branch unless they name one, plus uncommitted work. Empty diff: say so and stop.
2. **The spec.** The spec the change was built from (a `grill` spec, an issue, the request in chat). Without one, ask them for the done-check in a few lines.
3. **The standards.** The repository's own: CONTRIBUTING, style guides, lint and formatter config, and the conventions of the code around the change.
4. **The tools.** Run the tests, linter, formatter check and type checker the repository already has. Their output outranks your opinion: a failure there is the first finding.

## Axis 1: does it do what was asked

- **Missing**: a done-check item with no code, or no test.
- **Partial**: an item that works for the happy path only.
- **Wrong**: behaviour that differs from the spec.
- **Extra**: anything the spec did not ask for. Scope creep is a finding even when the code is good.

## Axis 2: is it well written

The repository's standards come first and override this list. Then, each as a judgement call:

- **Simpler exists**: the same result with less code, something the repository, standard library or an installed dependency already provides, or an abstraction with one user.
- **Names** that don't say what a thing is or does.
- **Duplication** of logic that already lives elsewhere.
- **Long or tangled functions**: more than one job, deep nesting.
- **Error handling** that swallows, guesses, or fails far from the cause.
- **Magic values** with no name.
- **Dead code**, leftover debugging, commented-out code.
- **Comments** that say what the code does instead of why.
- **Leaky interfaces**: callers that need to know internals.
- **Tests** that check internals, recompute their expected values, or miss the edge cases the spec names.

## Deliver

- **Report the axes separately.** A change can meet the spec and be badly written, or be clean and miss the point.
- **Rank** each finding **must** (wrong, missing, breaks standards or tools), **should**, or **consider**. Most important first.
- **Phrase it as a question** that points at the line: "What happens on line 42 when the list is empty?" If the question does not lead them there, narrow it.
- **One round at a time.** They revise; you review only what changed and what is still open.
- **Praise what is good**, specifically, once.

Done when no **must** is left, the tools are green, and the developer can explain every line of the diff in their own words. A line they cannot explain is a **must**.
