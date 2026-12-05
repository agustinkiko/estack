# Pause safely

Use only when the user asks to stop. "Keep going" means do not pause.

1. Stop at a safe point. Finish or back out of the current step. Start
   nothing new. Stop any helpers you started.
2. Take no step you cannot undo. No new push and no new PR.
3. Commit all edits as one `wip:` commit on your branch. If the tree is
   broken, say so in one line of the commit body.
4. Write a resume note at `<proof folder>/resume.md`: the goal, what is
   done and verified, the current state, next steps, key files, and
   gotchas. Point to the `estack:decisions` trail instead of copying it.

Reply: where you stopped, the commit, whether the tree is clean, and the
first step on resume. This is a pause, not a final report.
