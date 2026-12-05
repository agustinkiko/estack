# Working on estack

estack is a Claude Code plugin marketplace. Keep it DRY: every fact has
one home.

## Where each thing lives

| Thing | One home |
|---|---|
| Rules for every session | `rules.md` (loaded by `hooks/hooks.json`) |
| Extra rules for helper agents | `worker.md` (added to `rules.md` for each helper by `hooks/subagent-start.sh`) |
| Helper agents | one file each in `agents/` |
| Playbooks for estack-mode | `skills/estack-mode/playbooks/` |
| Codex copy of the rules | generated into `~/.codex/AGENTS.md` by `scripts/codex-setup.sh`. Never edit it. |
| How to do a task | one skill in `skills/<name>/SKILL.md` |
| Code-quality rules | one `principle-*` skill each in `skills/` |
| Language rules | one `<language>-best-practices` skill each in `skills/` |
| When an agent uses a skill | its `description`, plus a row in the Workflow table of `rules.md` for every skill that is not a `principle-*` |
| Credit for adapted work | `NOTICE.md` |
| Deploy process per platform | `skills/deploy/platforms/<platform>.md` |
| Deploy commands, hosts, paths | each repo's `AGENTS.md`, or a file it links, under "Deploy commands: <env>" |
| Facts about one repo | that repo's `AGENTS.md` (from `templates/AGENTS.md`) |
| Past decisions in one repo | that repo's decisions file (from `templates/decisions-file.md`) |
| Which plugins a repo uses | that repo's `.claude/settings.json` (from `scripts/init-repo.sh`) |
| Plugin description and version | `.claude-plugin/plugin.json` |
| README diagram | `docs/estack.svg`. Update it when skills or the workflow change. |

## Rules for changes

- Before adding text, search for it: `grep -rn "<phrase>" rules.md skills templates`.
  If it exists, point to it instead of copying it.
- A skill names another skill as `plugin:skill` instead of repeating its steps.
- New platform: copy `platforms/_template.md`. Platform files hold
  process only, with no code blocks. Commands belong to the repo.
- estack is one plugin at the repo root. Every skill goes in `skills/`.
- Agents must be able to pick every skill on their own. Never set
  `disable-model-invocation`. Start each `description` with "Use when" or
  "Apply when" and name the trigger.
- This repo is public. No company names, hostnames, IPs, account IDs, or
  secrets. Those go in each repo's own `AGENTS.md`.
- Bump `version` in `.claude-plugin/plugin.json` when you change what the plugin ships.

## Checks

- `scripts/check.sh` validates manifests, skill names, skill references,
  platform sections, and skill routing, and flags rules copied out of
  `rules.md`.
