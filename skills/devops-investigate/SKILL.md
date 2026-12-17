---
name: devops-investigate
description: Use when the user wants an outage, slow service, failed deploy, failed pipeline, alert, or cluster or cloud resource problem diagnosed without changing anything. Read-only triage across monitoring, Kubernetes, the cloud, CI/CD, and tickets. Ends with ranked causes backed by evidence and next steps for a person to run. Skip it for a single known lookup, or when the user asked for a fix.
---

# DevOps investigate

Find out what is wrong and why. Change nothing.

Where to look (monitoring tool, clusters and contexts, cloud accounts,
pipelines, ticket system) is in the "Investigation sources" section of
the repo's `AGENTS.md`. If it is missing, ask which sources to use.

## Read-only means

Allowed: commands that only read resource state.

| Tool | Allowed |
|---|---|
| Kubernetes | `get`, `describe`, `logs`, `top`, `events`, `rollout status`, `rollout history`, `auth can-i` |
| Helm, Argo CD | `helm list`, `helm history`, `helm status`, `helm get metadata`, `argocd app get`, `argocd app history` |
| Cloud CLI | `show` and `list` on resources, activity log and metric queries |
| Monitoring | search, query, and list for logs, traces, metrics, monitors, and events |
| CI/CD | run status, timeline, and logs |
| Tickets and wiki | search and read |
| Git | `log`, `show`, `diff`, `blame` |

Never run these. If one is the only way to get the evidence, stop and
ask the user.

- Any create, update, delete, apply, patch, scale, restart, rollout
  restart, set image, label, annotate, cordon, or drain.
- `kubectl exec`, `port-forward`, `debug`, and `cp`. They act inside the
  live system.
- Cloud start, stop, restart, update, and delete.
- Mute, downtime, or editing of monitors and dashboards.
- Queue, rerun, cancel, or approve of pipelines.
- Comments, transitions, or edits on tickets and wiki pages.

Some reads print secrets. Skip them, and list names only:

- `kubectl get secret -o yaml`, and `-o yaml` or `-o json` on pods,
  deployments, and configmaps. Use `describe`, and do not copy env values
  out of it.
- `helm get values` and `helm get all`.
- Key vault and secret manager `show` or `download` on a secret.
- Cloud commands that list keys, credentials, connection strings, or app
  settings.

If something you ran printed a secret anyway, leave it out of the report.

If the user asks for a change, say this skill is read-only and hand off:
`estack:incident` to stop harm now, `estack:change` for an infra or
pipeline change, `estack:deploy` for a rollback or deploy.

## Habits

- Name the target on every command. Never trust the current default. It
  can point at production.

  | Tool | Flag |
  |---|---|
  | kubectl | `--context <ctx> -n <ns>` |
  | Helm | `--kube-context <ctx> -n <ns>` |
  | Argo CD | `--argocd-context <ctx>` |
  | Azure CLI | `--subscription <id>` |
  | gcloud | `--project <id>` |
  | AWS CLI | `--profile <name> --region <region>` |
  | Monitoring | an `env:` or `service:` filter in the query |

- Use one time zone for the whole report, and write it down. Use UTC
  unless the repo says otherwise.
- Write down every command you ran. The report lists them so a person
  can run them again.

## Steps

### 1. Frame it

Write down: the environment, the service, the symptom, and the time
window. Fill gaps from the alert or the logs. Ask only if they stay
unclear.

If users are hurting right now and a recent deploy lines up with the
start, stop. Report that and hand off to `estack:incident` step 3. Dig
further only after the user says to.

### 2. Anchor on the first signal

Start with the alert, error rate, log, or trace that shows the problem.
Pin:

- when it started: the first bad data point, not the first alert
- what is affected: services, endpoints, pods, jobs
- the error text, word for word

Look for the first error, not the loudest.

### 3. Find what changed

Use the list in `estack:incident` step 2. Also check:

- pipeline runs and deploys in the window, with the version they shipped
- infra changes: cloud activity log, Helm and Argo CD history
- planned work and open incidents in the ticket system
- cert, secret, and key expiry dates
- quota, scaling, or traffic changes

### 4. Check each layer

Go down the stack until the evidence stops pointing lower.

| Layer | Look for |
|---|---|
| App | error and latency by endpoint, traces of failing calls, logs at the start time |
| Workload | restarts, `OOMKilled`, failing probes, rollout state, HPA at max, pending pods |
| Node and cluster | node pressure, not-ready nodes, scheduling and image pull events |
| Network | DNS errors, timeouts, refused connections, ingress and gateway errors |
| Dependencies | database, cache, queue, and third-party health and limits |
| Cloud | resource health, activity log, identity and permission errors, quota |
| Pipeline | the failing step, its first error line, and the last green run |

For each finding, keep the source, the time, and the command or query.

### 5. Rank the causes

Give 1 to 3 causes. For each: the evidence for it, the evidence against
it, and your confidence (high, medium, or low). Name the exact failing
part when you know it: the pod, job, resource, or pipeline step.

Run every read-only check that would confirm or rule out a cause before
you report. Put the result under "What I saw".

If the evidence is still not enough, say what is unknown and what would
settle it.

### 6. Suggest next steps

List only steps you are not allowed to run: changes, rollbacks, and the
commands from the "Never run these" list. Keep them apart from the
findings. Put the step that best fixes or confirms the top cause first.

## Report

```markdown
# Investigation: <what is wrong>
- Scope: <env, service, cluster, time window with time zone>
- Status: <ongoing / resolved / watching>

## What I saw
- <time> <fact> (source: <tool or command>)

## Likely cause
1. <cause> (confidence: high / medium / low)
   - For: <evidence>
   - Against or missing: <gap>

## Impact
- <who or what is affected, and since when>

## Next steps (for a person to run)
1. <step>

## Unknowns
- <what is still not known, and what would settle it>

## Commands run
- `<command>`
```

If the user needs it for a non-technical reader, follow with `estack:bro`.
