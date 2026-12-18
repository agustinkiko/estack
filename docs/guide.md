# Use estack

This page shows what to type and what the agent does. For what estack
is and how its files fit together, see the [README](../README.md).

You can start any skill in two ways. Type its command, such as
`/estack:catchup`, or ask in plain words, such as "catch me up". The
agent picks skills from their descriptions.

## Set up a repo once

1. Open the repo in Claude Code.
2. Type `/estack:setup-estack`.
3. Answer its questions. It connects the repo, shows each repo setting
   with its default, and asks only about the rows you want to change.
4. Fill in the `<...>` fields in the repo's `AGENTS.md`: deploy targets,
   checks, and process. The agent asks when a fact it needs is missing.
5. Commit `.claude/settings.json`, `AGENTS.md`, and `CLAUDE.md`.

From the next session on, every session in that repo loads estack's
rules.

## Make a change

Ask for the change in plain words, for example "fix the login redirect
bug". The agent runs these skills in order:

| Step | Skill | What you see |
|---|---|---|
| 1 | `estack:dev-start` | A new branch in its own worktree, and the principles it will apply |
| 2 | build | The code change. Bugs with a cheap test start with a failing test (`estack:tdd`) |
| 3 | `estack:dev-prove` | Proof from before and after: a test run, screenshots, or command output |
| 4 | `estack:dev-ship` | A ready PR with the proof, after a self-review and a fresh review by a second agent |

The agent merges only when the repo's "Auto-merge" table in `AGENTS.md`
allows that kind of change. Otherwise the PR waits for you.

Questions and reviews need no branch. Ask them directly.

## Other everyday tasks

| You say | Skill |
|---|---|
| "Production is down" or "this is erroring" | `estack:incident` |
| "Why did this alert fire?" without touching anything | `estack:devops-investigate` |
| "Explain this like I'm 10" or "/bro" | `estack:bro` |
| "Deploy this" or "change this env var" | `estack:deploy` |
| A Terraform, Kubernetes, or CI change | `estack:change` |
| "What could this break?" | `estack:blast-radius` |
| "Why is it like this?" | `estack:decisions` |
| "Write the runbook" or "update the README" | `estack:technical-writing` |

The agent asks for a clear yes before it touches a server or
production.

## Bigger work: estack-mode

Type `/estack:estack-mode` at the start of a big task. The agent then:

1. Picks a playbook: bug fix, feature, refactor, investigation, session
   pickup, or pause safely.
2. Copies the playbook steps into its todo list, so you can follow
   along.
3. Sends the bulk work, such as long reads and mechanical edits, to
   helper agents.
4. Reviews every helper's diff itself and proves the result.

Use it for multi-step features, hard bugs, and large refactors. Skip it
for small fixes. Normal sessions are lighter and cost less.

To stop in the middle, say "pause". The pause-safely playbook commits
the work in progress and writes a resume note. Next time, say "pick up
where we left off".

## Open design questions: arena

Type `/estack:arena` when one first try could lock in the wrong shape,
such as a new API or a new data model. It runs the same task on several
models at once, then a judge model scores the results. The agent picks
the best one and grafts in the strong parts of the others.

Arena costs about one run per model. Use it only when a wrong shape is
expensive to undo.

## Catch up after a long run

Type `/estack:catchup`, or ask "where are we?". You get a short summary
of what changed since your last message. Then you get every decision
that waits on you, each with the agent's pick, the evidence, and the
risk.

## Let the agent drive your app

`estack:dev-prove` is stronger when the agent can start and use your app
like a user. Type `/estack:create-verification-skill` once per repo. It
writes a `verify-<app>` skill into the repo, runs it end to end, and
sets `<verify skill>` in `AGENTS.md`.

When the app changes, run it again. It checks that the skill still
matches the app.

## Change a setting

Type `/estack:setup-estack` again, or edit the "Repo settings" table in
the repo's `AGENTS.md`. A row you leave out uses the default in
[`rules.md`](../rules.md).

| Setting | Use it to |
|---|---|
| `<base branch>`, `<branch name>`, `<worktree folder>` | Match your branch and folder habits |
| `<proof folder>`, `<docs home>`, `<decisions file>` | Choose where proof, docs, and decisions go |
| `<writing skill>` | Use your own writing rules instead of `estack:unslop` |
| `<verify skill>` | Name the skill that drives your app |
| `<helper model>` | Choose the model for helper agents |
| `<arena runners>`, `<arena judge>` | Choose the models arena races and the model that judges |

## Steer the agent

- **Name a principle.** "Apply smallest diff" or "shape the data first".
  The README lists all of them.
- **Ask for its real view.** In estack-mode the agent says no when an
  idea does not earn its place. Push back the same way.
- **Leave it running.** The agent does work it can undo without asking.
  It stops only before a server or production change, a deletion outside
  its branch, or anything public.

## When something goes wrong

| Problem | Fix |
|---|---|
| The agent ignores estack's rules | Run `/plugin` and check that `estack@estack` is on. Start a new session. The rules load at session start. |
| "Unknown skill" for a `core:` name | The repo uses names from 0.7. Rerun `scripts/init-repo.sh` and use the rename table in the README. |
| The agent keeps asking for the same fact | Add the fact to the repo's `AGENTS.md`. |
| `dev-prove` cannot start the app | Run `/estack:create-verification-skill`. |
| Helper agents ignore the rules | The rules hook needs `jq` or `python3` on your machine. In Copilot CLI, the built-in `general-purpose` agent never starts the helper hook. Use another agent type for helpers. |
| Copilot CLI ignores estack's rules | Run `copilot plugin list` and check that `estack@estack` is enabled and at 0.10.0 or later. Start a new session. |
| estack did not update | Run `/plugin marketplace update estack`. |
| Codex loads the rules twice | You trusted estack's hook in Codex. The rules already load from `~/.codex/AGENTS.md`, so answer no when Codex asks to trust the hook. |
| The same mistake happens twice | Turn it into a check (`estack:principle-turn-lessons-into-checks`). If it belongs in estack, change estack. Every repo gets the fix next session. |
