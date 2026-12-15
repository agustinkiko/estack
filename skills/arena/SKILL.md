---
name: arena
description: Use when the user types /arena or "arena this", or when one attempt at a non-trivial design or artifact could lock in the wrong shape. Runs the same task on several models at once, picks the best base, and grafts in the best parts of the others.
---

# Arena

Arena costs about N times the tokens of one attempt, where N is the
number of runners. Use it only when the shape is open and a wrong first
shape is costly. For a clear task, just do it.

`<arena runners>` and `<arena judge>` come from the repo settings in
estack `rules.md`.

Make a todo list with one item per phase before you start.

## 1. Frame

Every runner gets the same prompt, so the prompt is the contract.

1. Name the artifact each runner makes.
2. Write a rubric: 3 to 6 concrete, gradeable criteria for success on
   this task. Only you and the judge see it. Runners see only the task.
3. Take one runner per model in `<arena runners>`. Each value is an
   agent `model` your tool accepts: `fable`, `opus`, `sonnet`, or `haiku`
   in Claude Code, or a model ID such as `claude-opus-5.5` in Copilot
   CLI. `inherit` means leave `model` out. Repeat a model for more
   runners when the work is mostly generation.
4. Give each runner its own git worktree, so no two runners write the
   same files. In Claude Code, start it with `isolation: "worktree"`. If
   your tool has no such option, run `git worktree add` per runner and
   put the path in its brief.

## 2. Fan out

Start every runner in one message, so they run at the same time. Each
gets the task, pointers to the files it needs, its worktree path, and
this instruction: make the artifact, then write a short note on the
options you weighed and what you rejected.

If a runner returns nothing, go on with the rest and note the dropout.

## 3. Judge

When all runners finish, start one read-only Agent on `<arena judge>`.
If that is the same model as this session, use the first model in
`<arena runners>` that differs, and say so. The judge scores each
candidate on each rubric criterion and recommends a base.

## 4. Pick a base

Read every candidate in full before you pick. Score each on the rubric,
criterion by criterion, not on feel. Compare with the judge. Agreement
confirms the pick. Disagreement means bias or a vague rubric, so read
both notes again before you decide.

Pick the base a future maintainer can extend most easily without
breaking its rules. On a tie, pick the smaller API or cleaner boundary
(`estack:principle-smallest-diff`).

## 5. Graft

Walk each losing candidate once more. Port one or two strong parts,
usually not more. Rewrite each graft by hand so the result reads as one
design. Do not paste.

If the candidates agree on one shape, ship that shape. No graft needed.
If they differ wildly, the frame was vague. Rewrite it and rerun. Never
average the differences.

## 6. Verify

Check the result like any other change (`estack:principle-prove-it-works`).
If the check finds a problem the arena missed, either the frame was
wrong (go back to step 1) or a candidate caught it and you missed the
graft (go back to step 5).

Remove the losing runners' worktrees when you are done.

## Output

The merged artifact, plus a short note: the base and why, the judge's
verdict, each graft and its source, what you rejected and why, any
dropouts, and the check result.
