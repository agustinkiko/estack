# Refactor

The structure changes. The behavior does not. A real bug or a missing
feature found on the way gets its own playbook and its own PR.

1. `estack:dev-start`.
2. Pin the behavior first: a test, a snapshot, or a script that records
   today's output. Type checks and lint are not a pin.
3. Name the target shape as if you built it today. The reshape must
   remove branches or bad states, not add layers
   (`estack:principle-model-the-domain`).
4. Delete dead code first (`estack:principle-subtract-before-you-add`).
5. Move in small steps that keep the pin green. Move every caller and
   delete the old API in the same wave
   (`estack:principle-migrate-callers-then-delete-legacy-apis`). Check each
   rename against the files, strings and docs included. A helper may do
   the mechanical edits.
6. Prove the behavior did not change: rerun the pin, or diff old and new
   output.
7. If the diff does not make the code easier to read
   (`estack:principle-minimize-reader-load`), revert it.
8. `estack:blast-radius`, then `estack:dev-ship`. Commit order: deletions,
   then the reshape.

Reply: what moved, the pin, the proof, and what you reverted.
