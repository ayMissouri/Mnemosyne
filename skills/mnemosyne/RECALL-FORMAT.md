# RECALL.md Format

`RECALL.md` lives at the workspace root. It is the queue behind each session's recall step: what the learner should retrieve from memory, and when. Learning records say what is known; this file says what is due. Time is counted in sessions, not days, so the learner sets the pace: a break of any length leaves nothing overdue.

## Template

```md
# Recall queue

| In | Interval | Prompt | From | Last |
|---|---|---|---|---|
| 3 | 4 sessions | From memory: why does writing to a nil map panic, and what is the fix? | lesson 0003 | unaided |
| 1 | 1 session | Rebuild the retry wrapper you needed for {ticket} | debt | new |
```

`In` is how many sessions until the row is due; `0` means due now. `Last` is one of `new`, `unaided`, `aided`, `missed`.

## Rules

- **A row is a prompt** the learner answers by producing the idea from memory: in a sentence or two, or as a small task.
- **What gets queued**: each lesson's one or two load-bearing ideas, every solution shown at rung 5, and every learning debt (`From: debt`).
- **Counting down**: at the start of each session's recall step, lower every row's `In` by 1, never below 0. Rows at 0 are due.
- **New rows** start at an interval of 1 session with `In` 1, due next session.
- **Sorted by `In`**, soonest first.
- **Retire** a row recalled unaided at an interval of 32 sessions or more: delete it, and make sure a learning record holds what it proved.
