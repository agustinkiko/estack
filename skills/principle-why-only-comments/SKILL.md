---
name: principle-why-only-comments
description: Apply whenever you write or keep a code comment, including in tests and scripts. Keep a comment only for a non-obvious reason the code cannot show.
---

# Why-only comments

- Delete comments that restate the code, narrate steps
  (`// Step 1: load users`), or describe a change (`// fixed bug`).
- Keep only these (the keep-list):
  - license or legal headers
  - doc comments that define a public API
  - issue or RFC links for a limit the code cannot express
  - a quirk forced by a vendor, platform, or protocol we cannot change
- A surprise in our own code is not a reason to comment. Reshape the code
  so it reads plainly: rename, extract a function, or add a type.
- A comment that says "do not remove" or "do not change" becomes a test,
  type, or lint check when it can. Then delete the comment.
- A workaround that needs a long comment to justify it is a sign the code
  is wrong. Fix the code.
- Check each lint or type suppression (`eslint-disable`, `@ts-ignore`,
  `# type: ignore`, `noqa`). If the rule catches real bugs, remove the
  suppression and fix the code.
- In tests and scripts, the assertion or log message names the step:
  `assert(saved, "persists after restart")`.
