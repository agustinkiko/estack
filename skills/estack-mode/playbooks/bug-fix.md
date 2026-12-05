# Bug fix

You own the fix. Every shipped line traces to evidence from a real run.

1. `estack:dev-start`.
2. Reproduce it yourself on the surface the user hits. Use `<verify skill>`
   if the repo has one. Save the repro per `estack:dev-prove`.
3. Binary-search the cause. List the candidate causes. Each pass, run the
   check that rules out the most of them. Use `estack:decisions` for the
   "why" history.
4. Fix it by `estack:principle-fix-root-causes`, including its revert
   rule. With a cheap test path, follow `estack:tdd`. A helper may write
   the fix from your scope.
5. Rerun the same repro on the same surface. "Inconclusive" is not a pass.
6. `estack:dev-ship`.

Reply: what broke, the root cause, the fix, and the failing then passing
output.
