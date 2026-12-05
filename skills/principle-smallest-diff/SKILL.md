---
name: principle-smallest-diff
description: Apply when sizing a change, before building on existing code, or when tempted to add an abstraction, layer, option, or helper. Delete what is dead first, then make the smallest change that solves the problem.
---

# Smallest diff

- Solve the problem you were given. Leave the code next to it alone.
- Delete first: dead code, unused options, old adapters, stale flags,
  empty stub files. Commit the deletion on its own, before the new work.
- Fewer lines beat clever structure. Add a layer, option, or helper only
  for a second real caller or a named benefit, such as testing or a
  provider boundary.
- Make each decision once. If the same choice appears in two places, keep
  it in one place and pass the result.
- No "just in case" code. Design for how the code is used today. Skip
  guards, retries, config, and fallbacks for cases nobody has seen.
- Leave the area simpler than you found it, behind the same or a smaller
  interface.
- Before you finish, read the diff and delete what the task does not need.
