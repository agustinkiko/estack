# Session pickup

You own the resume point. Read the prior trail. Do not redo it.

1. Find the trail: the branch, `<proof folder>/decisions.tsv`, the resume
   note, the open PR, and `<decisions file>`. Have a helper read a long
   transcript and hand back a short timeline.
2. Rebuild the state: what landed (`git log` and `git diff` against
   `<base branch>`), what is open, and the decisions made.
3. Trust the trail. Compare what shipped against the plan and name the
   resume point. Do not rerun finished work "to be sure".
4. Log a `start` row in the trail, per `estack:decisions`.
5. Move the rest of the work to the matching playbook.
6. Before you call it done, prove the original goal on the real
   artifact (`estack:principle-prove-it-works`). An earlier "it passed"
   is not proof.

Reply: where the last run stopped, what you inherited, what you redid
(ideally nothing), and the resume point.
