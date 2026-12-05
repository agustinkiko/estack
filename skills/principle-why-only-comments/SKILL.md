---
name: principle-why-only-comments
description: Apply whenever you write, keep, or review a code comment or a lint or type suppression, including in tests and scripts. Keep a comment only for a reason the code cannot show.
---

# Why-only comments

A comment must give a reason the code cannot show. Everything else goes.

## Delete

- Comments that restate the code, narrate steps (`// Step 1: load users`),
  or describe a change (`// fixed bug`).
- Banners, section dividers, and commented-out code.
- When you are not sure a keep-list item applies, delete the comment.

## Keep only these (the keep-list)

- license or legal headers
- doc comments that define a public API
- issue or RFC links for a limit the code cannot express
- a quirk forced by a vendor, platform, or protocol we cannot change,
  still true today on a path that runs

## Fix the code instead

- A surprise in our own code is not a reason to comment. Reshape the code
  so it reads plainly: rename, extract a function, or add a type.
- A workaround that needs a long comment to justify it is a sign the code
  is wrong. Fix the code. Never shorten a bad comment into a smaller
  excuse.
- A comment that says "do not remove" or "do not change" becomes a test,
  type, or lint check when it can. Then delete the comment.

## Warning words

"IMPORTANT", "do not remove", "too risky", and "fine for now" are a reason
to look, not a reason to keep. Read the nearby code, trace the symbol the
comment names, and use the "why" recipe in `estack:decisions`. Keep the
comment only if it then fits the keep-list.

## Suppressions

Check each lint or type suppression (`eslint-disable`, `@ts-ignore`,
`@ts-expect-error`, `# type: ignore`, `noqa`). Look up the rule. If it
catches real bugs or protects safety, remove the suppression and fix the
code. Keep it only when the rule is wrong, pedantic, or style-only.

## Tests and scripts

The assertion or log message names the step:
`assert(saved, "persists after restart")`.

## Enforce it

Run `scripts/new-comments.sh origin/<base branch>` from this skill's
folder. It lists every comment and suppression the branch adds, with its
file and line. Judge each line against this page, then delete it, fix the
code, or keep it under a keep-list item. `estack:dev-ship` runs it in
step 1.
