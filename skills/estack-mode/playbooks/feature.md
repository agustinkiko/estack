# Feature

You own the design. Helpers write the code.

1. `estack:dev-start`. Trace the code the feature touches.
2. Name the data shape first (`estack:principle-model-the-domain`). If
   more than one shape is valid, run `estack:arena` for it.
3. Split the work. List what must happen first, what can run in
   parallel on separate files, and what shares state. If one helper is
   best, say why.
4. Brief each helper with file paths, the chosen data shape, and the
   success check. Review each diff before the next step.
5. Build in small units, each ending in a check
   (`estack:principle-sequence-verifiable-units`).
6. `estack:dev-prove` on the surface the user touches.
7. `estack:blast-radius` if it touches shared code, then `estack:dev-ship`.

Reply: what you built, what you chose and why, and open decisions.
