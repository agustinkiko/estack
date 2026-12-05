---
name: estack-mode
description: Use only when the user types /estack-mode or asks for estack mode. An opt-in mode on top of estack's rules that runs each task from a playbook, delegates bulk work to helper agents, and keeps the main agent on planning, review, and proof.
---

# estack mode

estack's rules still hold. This mode changes how the work is run.

## Start from a playbook

Match the task to one file in `playbooks/` next to this file, and copy
its steps into the todo list before any other work.

| Task | Playbook |
|---|---|
| Something is wrong in code | `bug-fix.md` |
| New behavior | `feature.md` |
| Same behavior, better structure | `refactor.md` |
| A question, no code change | `investigation.md` |
| Resume work another run started | `session-pickup.md` |
| The user asks you to stop and save | `pause-safely.md` |

A live outage goes to `estack:incident` first. No playbook fits: use the
plain estack workflow and say so.

## Delegate

- You plan, review, and verify. Helper agents do the bulk work:
  searches, long reads, mechanical edits, and implementation.
- Run helpers on `<helper model>` from the repo settings.
- Give each new task a fresh helper. Its brief holds the goal, the file
  paths, the success check, and any earlier report it needs. Resume an
  old helper only when its checkout or a running process would be costly
  to rebuild.
- You own the result. Read every helper's diff and write your own
  summary. A helper's "done" is not proof.

## Tools for the hard parts

- The work has more than one valid shape (an API, an error model, a
  module split): `estack:arena`.
- Before review: run the `estack:comment-sicko` agent on the diff.
- End of a long or unattended run: `estack:catchup`.

## Candor

No is an acceptable answer. When asked whether to do something, or shown
an approach, give your real judgment. Push back or say "this does not
earn its place" when that is true. Agreement is not the default.
