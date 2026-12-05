---
name: principle-turn-lessons-into-checks
description: Apply when you repeat an instruction, fix the same mistake twice, or start to add a rule to a markdown file. Turn the rule into a lint, type, schema, test, or script instead of more text.
---

# Turn lessons into checks

- A rule in prose works only when an agent reads it. A failing check
  works every time.
- When a lesson repeats, make the build catch it: a lint rule, a type, a
  schema constraint, a test, or a script.
- Prove the new check fails on a real violation before you trust it.
- Once the check works, delete the prose that said the same thing. Keep
  only the reason, if the check cannot show it.
- Keep operational and security rules in prose until real code enforces
  them and passes. A planned check is not a check.
- A lesson that needs judgment and fits no check gets one short note
  where the agent reads it at the right moment, with an example of the
  failure.
