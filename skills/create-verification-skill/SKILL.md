---
name: create-verification-skill
description: Use when a repo has no scripted way to start and drive its app for proof, when `<verify skill>` is not set, or when asked to make or update a verify skill. Writes a repo-local `verify-<app>` skill that launches the app, drives it like a user, and captures evidence.
---

# Create a verification skill

A verify skill is a script-backed recipe that starts the real app, uses
it the way a user does, and saves proof. `estack:dev-prove` uses it
through `<verify skill>`. Write it for the next agent, who reads it cold
in the middle of a task and has never seen the app.

## 1. Read the repo, not the user

Answer these from the code. Ask the user only what you cannot see.

- **Surface.** What does a user touch: web UI, CLI or TUI, desktop app,
  API, mobile app, library? Pick the main one. Note the others.
- **Run.** How does the app start locally? Use the repo's own dev
  command first (package scripts, Makefile, README). Note ports, env
  variable names, seed data, and auth.
- **Drive.** How can an agent use it from a script? Reuse what exists
  first: Playwright or Cypress specs, curl-able endpoints, a debug port.
  Only then pick a generic recipe: a headless browser for web and
  Electron, a tmux or PTY session for CLI and TUI, plain HTTP for
  services.
- **Observe.** What proof can you capture: screenshots, terminal
  output, response bodies, logs, exit codes, database rows?
- **Isolate.** Can two copies run side by side (ports, data folders)?
  If not, say so in the skill. Refuse to drive a shared copy.

If the checkout does not build or start, fix that first or report it
exactly. A skill written against a broken base teaches wrong steps. If a
missing file that does not matter blocks startup, the skill may create
it, marked as verification scaffolding, and remove it in cleanup.

## 2. Write the skill

Write `.claude/skills/verify-<app>/SKILL.md` in the target repo. Its
frontmatter needs `name: verify-<app>` and a `description` that starts
with "Use when" and names the app and surface. Without frontmatter the
skill never loads. Fill every section from what step 1 found. Leave no
placeholders.

- **Launch.** The exact command, and how to tell it is ready. Ready means
  usable, not just that a process answers. Start from an empty data
  folder, with migrations and seed data. Include teardown. For a
  short-lived CLI, build once, then run each drive in its own session.
- **Doctor.** One read-only check: is this copy worth driving? Process
  up, right build, port owned by this run, auth valid. Run it first
  whenever anything looks off.
- **Drive.** Real selectors and commands from this repo, not examples.
  Prefer stable handles: ARIA labels, data attributes, prompt strings,
  routes. Avoid screen coordinates and tab order.
- **Evidence.** What to capture and where. Save it under
  `<proof folder>`. Use the real user path, never test-only endpoints.
  Capture the action and the result, not only the final screen. Check
  side effects too: files written, rows added, messages sent. For a
  dry-run mode, watch what it really skips. Some dry runs still touch
  the network.
- **Cleanup.** Stop only what this run started. Never kill by process
  name. Cleanup removes copies and scratch state, never the evidence.
- **Helpers.** Every script the skill ships is executable, and the skill
  shows how to call it.

## 3. Seed the feature map

Write `.claude/skills/verify-<app>/features/README.md` and one file per
user-facing feature. Start with the top 3 to 5, found from routes,
commands, menus, or docs. Copy the shape in
[`references/feature-map-example/`](references/feature-map-example/).
Each feature file has four `##` sections: `Sub-features`,
`How to get to it (user POV)`, `Driving it with <harness>`, and
`Gotchas`.

If the seed data lacks what a journey needs, the journey reports a
failure and the reason goes in `Gotchas`. Never weaken a journey to make
it pass. A proof that drives one easy entry point is incomplete when the
map lists others.

## 4. Prove it before you hand it over

Run the new skill end to end once: launch, doctor, drive one mapped
feature, capture evidence, clean up. After cleanup, check the evidence
still exists. A cleanup that deletes the proof fails this step. Fix what
fails, and run cleanup after every failed try so no process or port is
left behind. A skill that was never run is a draft.

If you proved it somewhere other than the real target (a container
instead of a fresh machine), list each setup step the target will not
get. Those stay unverified.

## 5. Turn it on

Set `<verify skill>` to `verify-<app>` in the "Repo settings" table of
the repo's `AGENTS.md`. `estack:dev-prove` then uses it to start and
drive the app.

## Keep it current

The map goes stale when the app changes. Rerun this skill on an existing
`verify-<app>` to audit it.

1. Fix the index: missing, extra, duplicate, or dead feature files.
2. Start one read-only helper agent per feature file, all at once. Each
   reads the source, says how the feature works, cites likely drift, and
   returns one recipe to check it live. Helpers never drive the app or
   edit files.
3. Drive every feature live yourself, even when the source looks clean.
   Run doctor before the first drive and after any failed drive.
4. Sort what you find:
   - Wrong or missing description: fix the map.
   - Working behavior the harness cannot drive: fix the harness.
   - Broken app behavior: report it to the user. Never hide it in the
     docs.
5. Edit only files inside `.claude/skills/verify-<app>/`. Never edit
   product code in this pass. Ship fixes as one PR with
   `estack:dev-ship`, or report "clean" or "blocked" with the reason.
