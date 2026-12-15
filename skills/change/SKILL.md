---
name: change
description: Use for any infrastructure or pipeline change (Terraform, Terragrunt, Kubernetes, Helm, Argo CD, CI/CD, cloud config). Adds the ticket, read-only checks, per-environment plans, review, and approval steps on top of the dev workflow.
---

# Change

The company process (ticket key, reviewers, approver, change window,
change tool, incident process) is in the "Process" section of the repo's
`AGENTS.md`. This skill never holds company details.

## 1. Ticket

Every change links to a ticket. No ticket? Stop and ask.

## 2. Look before you touch

Use read-only commands only in this step.

1. Find what owns the thing you will change: the stack, module, chart,
   or pipeline, and which environments use it. A shared module or chart
   reaches every stack that uses it. Run `estack:blast-radius` for it.
2. Plan the target environments on the base branch, before your change.
   A plan that is not empty there is drift, or another change in
   flight. Stop and report it. Do not fold it into your change.

## 3. Build and plan

1. `estack:dev-start`, then make the change.
2. Plan every environment the change touches, in the order of the
   repo's Deploy targets table. Save each one to
   `<proof folder>/plan-<env>.txt`:

   | Tool | Plan command |
   |---|---|
   | Terraform | `terraform plan -out=plan.tfplan && terraform show -no-color plan.tfplan` |
   | Terragrunt | `terragrunt plan` in the unit folder |
   | Kubernetes | `kubectl diff -f <manifests>` |
   | Helm | `helm diff upgrade <release> <chart>` (helm-diff plugin) |
   | Argo CD | `argocd app diff <app> --local <path>` |

3. Read each plan. List:
   - every destroy and replace. In Terraform look for `-/+`,
     `must be replaced`, and `forces replacement`.
   - every change you did not make. Stop and explain it.
   - every stateful resource touched: databases, storage, disks, key
     stores, DNS zones, and identities. A destroy there loses data or
     breaks access. It needs a clear yes and a checked backup.
4. If the pipeline plans the PR, its plan is the record. A local plan
   is a preview. Credentials, provider versions, or state can differ.
   If they disagree, trust the pipeline and find out why.

## 4. Review

`estack:dev-ship`. Add to the PR body:

- the ticket link.
- per environment: add, change, and destroy counts, and the plan file.
- each destroy and replace, and why it is safe.
- the rollback: what to revert, and what a revert cannot bring back.

Request the reviewers from `AGENTS.md`.

## 5. Apply

- Apply in release order. Confirm each environment before the next.
  Never apply production first.
- Non-production: after review.
- Production: only after approval in the change tool, inside the change
  window. Then `estack:deploy`, or the apply step the repo's pipeline runs.
- After each apply, plan again. Expect no changes. Then check Status from
  the platform file in `estack:deploy`.
