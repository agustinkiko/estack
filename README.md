# estack

My agent stack for Claude Code: one set of rules and skills, reused by
every work repo.

New here? Read the [guide](docs/guide.md): what to type, and what the
agent does.

![estack at a glance: what feeds each agent session, the route every code change takes, and how lessons flow back](docs/estack.svg)

## How it helps coding agents

- **Same start every session.** A hook loads `rules.md`, so
  the agent knows when to ask, what is unsafe, and how to report.
- **Helpers get the rules too.** A second hook gives every helper agent
  `rules.md` plus `worker.md`, the short list of what changes for helpers.
- **Facts, not guesses.** Each repo's `AGENTS.md` names its deploy
  targets and checks. If a fact is missing, the agent asks.
- **One route for every change.** `estack:dev-start`, `estack:dev-prove`,
  `estack:dev-ship`. Each PR carries proof from before and after the change.
- **Less slop.** The `principle-*` skills shape code while it is written.
- **Better every lap.** A lesson goes into one home in estack. Every repo
  gets it in its next session.
- **Playbooks when you want them.** Type `/estack:estack-mode` for a playbook
  per task, helper agents for the bulk work, and `estack:arena` for open
  design questions. Normal sessions stay light.
- **Decisions that stick.** `estack:decisions` keeps a local trail for long
  runs and a short `DECISIONS.md` of the choices a future agent must not
  undo. Agents read it only when they need it.

## How it fits together

```
estack (this repo, one plugin)
├── rules.md     rules every session loads
├── worker.md    extra rules for helper agents
├── hooks/       loads both
└── skills/      every skill

each repo
├── .claude/settings.json   turns on estack
├── AGENTS.md               facts only: repo settings, deploy targets, checks, process
└── DECISIONS.md            past decisions and why, read on demand
```

Rules are written once, in `rules.md`. A hook loads them at
the start of every session. Repos hold only their own facts.

Skills use repo settings such as `<branch name>` and `<docs home>`, never
fixed values. `rules.md` lists each setting and its default. A repo
changes one in the "Repo settings" table of its `AGENTS.md`. A repo with
its own branch format, worktree folder, or docs site uses estack without
a fork.

## Skills

| Group | Skills |
|---|---|
| Workflow | `dev-start`, `dev-prove`, `dev-ship`, `deploy`, `change`, `incident`, `devops-investigate`, `decisions`, `tdd`, `blast-radius`, `technical-writing`, `unslop` |
| Mode and tools | `estack-mode`, `arena`, `catchup`, `in-your-own-words`, `bro`, `create-verification-skill`, `setup-estack` |
| Languages | `typescript-best-practices`, `python-best-practices` |
| Principles: before you code | `principle-compare-options-first`, `principle-shape-data-first`, `principle-smallest-diff`, `principle-move-callers-then-delete` |
| Principles: while you code | `principle-check-data-at-the-edge`, `principle-let-types-catch-bugs`, `principle-easy-to-follow`, `principle-why-only-comments`, `principle-safe-to-rerun` |
| Principles: tests and proof | `principle-test-behavior`, `principle-prove-it-works`, `principle-small-checked-steps`, `principle-question-every-number` |
| Principles: debugging and lessons | `principle-fix-root-causes`, `principle-turn-lessons-into-checks` |

Call a skill as `estack:<skill>`, for example `estack:deploy`. The agent also
picks skills on its own: each description says when to use it, and the
Workflow table in `rules.md` routes every skill that is not
a principle. `scripts/check.sh` fails if a skill has no route.

The language skills load on their own when the agent touches a `.ts`,
`.tsx`, `.py`, or `.pyi` file.

The principle skills are code rules that cut AI slop while code is
written. To steer the agent, name one: "apply smallest diff".
They are adapted from [pstack](https://github.com/backnotprop/pstack).
See `NOTICE.md`.

`estack:estack-mode` is opt-in. It matches each task to a playbook in
`skills/estack-mode/playbooks/` (bug fix, feature, refactor,
investigation, session pickup, pause safely), sends bulk work to helper
agents on `<helper model>`, and keeps the main agent on planning, review,
and proof. `estack:arena` races the same task on each model in
`<arena runners>` and grafts the best parts together. `estack:setup-estack`
sets these models per repo.

`estack:deploy` is one procedure for every platform. The process for each
platform lives in `skills/deploy/platforms/`. The commands,
hosts, and paths live in each repo's `AGENTS.md`. Platforms: `compose-ssh` (home lab),
`compose-release-ssh` (one folder per release), `k3s-flux` (Kubernetes with Flux image automation), `argocd-helm` (Kubernetes with Argo CD and Helm values in a GitOps repo), `terraform-pipeline` (Terraform or Terragrunt planned and applied by CI), `railway`, `vercel`.
Add more with `_template.md`.

## Connect a repo

In Claude Code, open the repo and type `/estack:setup-estack`. It connects the
repo and walks you through its settings. Or, from a clone of estack:

```bash
scripts/init-repo.sh ~/code/some-repo
```

Then fill in the `<...>` fields in that repo's `AGENTS.md` and commit.
Claude Code offers to install the plugin the next time it opens the repo.

## Use in Codex

Codex reads this marketplace as it is. Skills keep the same names, such
as `estack:deploy`. Codex does not load the rules through the hook without
extra approval, so a script copies them into Codex's global `AGENTS.md`:

```bash
scripts/codex-setup.sh
```

Rerun it after estack changes. Your own text in `~/.codex/AGENTS.md` stays.

If Codex asks you to trust estack's hook, answer no. The rules already
load from `AGENTS.md`, and a yes loads them twice.

Each repo's own `AGENTS.md` works in Codex with no setup.

## Use in Copilot CLI

Copilot CLI reads this marketplace, the skills, and the hooks as they
are. The hooks print the rules under the key each tool reads, so Copilot
loads them once with no extra script:

```bash
copilot plugin marketplace add agustinkiko/estack
copilot plugin install estack@estack
```

Update with `copilot plugin update estack@estack`. Copilot reads each
repo's `AGENTS.md`. To set Repo settings for repos you do not own, put
the "Repo settings" table in a Copilot instructions file that covers
them, such as a workspace `.github/copilot-instructions.md`.

## Install by hand

Inside Claude Code:

```
/plugin marketplace add agustinkiko/estack
/plugin install estack@estack
```

## Change estack

Read `AGENTS.md` first. Run `scripts/check.sh` before you push. It also
fails when the README misses a skill, a link is broken, or plugin files
changed without a version bump.

Upgrading from 0.7: the plugin is now `estack@estack`, not `core@estack`.
Rerun `scripts/init-repo.sh` on each connected repo. Skill names change
from `core:` to `estack:`. Renamed skills:

| Old | New |
|---|---|
| `write-plain` | `unslop` |
| `principle-idempotent-operations` | `principle-safe-to-rerun` |
| `principle-encode-lessons-in-structure` | `principle-turn-lessons-into-checks` |
| `principle-boundary-discipline` | `principle-check-data-at-the-edge` |
| `principle-model-the-domain` | `principle-shape-data-first` |
| `principle-type-system-discipline` | `principle-let-types-catch-bugs` |
| `principle-sequence-verifiable-units` | `principle-small-checked-steps` |
| `principle-exhaust-the-design-space` | `principle-compare-options-first` |
| `principle-minimize-reader-load` | `principle-easy-to-follow` |
| `principle-explain-the-number` | `principle-question-every-number` |
| `principle-migrate-callers-then-delete-legacy-apis` | `principle-move-callers-then-delete` |
| `principle-subtract-before-you-add` | merged into `principle-smallest-diff` |
