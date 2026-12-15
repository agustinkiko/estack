---
name: setup-estack
description: Use when the user types /setup-estack, asks to connect a repo to estack, or wants to change a repo's estack settings, such as models for arena and helper agents. Connects the repo, then walks through its Repo settings.
---

# Set up estack

Safe to rerun. A second run updates rows and never adds a duplicate.

## 1. Connect the repo

Run estack's setup script on the repo root. It sits at
`../../scripts/init-repo.sh` from this file.

```bash
<path to this skill>/../../scripts/init-repo.sh <repo>
```

It writes `.claude/settings.json`, and `AGENTS.md` and `CLAUDE.md` if
they are missing. It keeps files that exist. Show the user its output.

## 2. Walk the Repo settings

Read the "Repo settings" table in the repo's `AGENTS.md` and the
settings list in estack `rules.md`. A row the repo leaves out takes the
default from `rules.md`.

1. Show one table: each setting, its current value, and whether it is
   the default. Include the model settings:
   - `<helper model>`: the model for helper agents.
   - `<arena runners>`: one runner per model in the list.
   - `<arena judge>`: the model that scores arena runs.
   Model values are agent `model` names your tool accepts: `fable`,
   `opus`, `sonnet`, or `haiku` in Claude Code, a model ID such as
   `claude-opus-5.5` in Copilot CLI, or `inherit` (the main session's
   model).
2. Ask which rows they want to change. Do not ask about the rest.
3. For each row they name, give two options and say which one you
   recommend and why. Prefer the default unless the repo shows a reason
   not to.
4. Write each change as one row in the table. Edit an existing row in
   place. Add a row only when none exists. Remove a row whose new value
   equals the default.

## 3. Offer a verify skill

If `<verify skill>` is not set and the repo has an app to drive, offer
once to run `estack:create-verification-skill`. On no, move on.

## 4. Finish

Show the final settings table and the files changed. The user commits
them, or you do it on a branch with `estack:dev-start` if they ask.
Settings apply from the next session.
