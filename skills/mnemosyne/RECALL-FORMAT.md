# RECALL.md Format

`RECALL.md` lives at the workspace root. It is the queue behind each session's recall step: what the learner should retrieve from memory, and when. Learning records say what is known; this file says what is due.

## Template

```md
# Recall queue

| Due | Interval | Prompt | From | Last |
|---|---|---|---|---|
| {YYYY-MM-DD} | 4 days | From memory: why does writing to a nil map panic, and what is the fix? | lesson 0003 | unaided |
| {YYYY-MM-DD} | 1 day | Rebuild the retry wrapper you needed for {ticket} | debt | new |
```

`Last` is one of `new`, `unaided`, `aided`, `missed`.

## Rules

- **A row is a prompt** the learner answers by producing the idea from memory: in a sentence or two, or as a small task.
- **What gets queued**: each lesson's one or two load-bearing ideas, every solution shown at rung 5, and every learning debt (`From: debt`).
- **New rows** start at an interval of 1 day, due the day after they were added.
- **Sorted by `Due`**, soonest first.
- **Retire** a row recalled unaided at an interval of 32 days or more: delete it, and make sure a learning record holds what it proved.
