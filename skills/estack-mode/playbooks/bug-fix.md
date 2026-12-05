# Bug fix

You own the fix. Every shipped line traces to evidence from a real run.

1. `estack:dev-start`.
2. Reproduce it yourself on the surface the user hits. Use `<verify skill>`
   if the repo has one. If it will not fire, tighten the conditions or add
   logging until it does. Save the repro per `estack:dev-prove`.
3. Binary-search the cause. List the candidate causes. Each pass, run the
   check that rules out the most of them. Read logs and git history
   (`estack:decisions` for "why"). Do not guess.
4. When evidence disproves a guess, revert every line that guess added.
   Code that "might help" is a guess, not a fix.
5. Fix at the root (`estack:principle-fix-root-causes`). With a cheap test
   path, follow `estack:tdd`. A helper may write the fix from your scope.
6. Rerun the same repro on the same surface. "Inconclusive" is not a pass.
7. `estack:dev-ship`.

Reply: what broke, the root cause, the fix, and the failing then passing
output.
