# Terraform pipeline

Terraform or Terragrunt stacks that a CI pipeline plans and applies.
The pipeline plans every PR. After merge, it plans each environment
again, waits for approval where the environment needs it, then
applies. Nobody runs `apply` from a laptop.

## Status

The last apply run for this stack and environment succeeded. A fresh
plan of the base branch shows no changes. Changes there mean drift or a
failed apply. Find out which before you deploy.

## Current version

The commit that the last successful apply run used, for this stack and
environment. Also note the pinned module and provider versions in that
commit. Write it down. It is the rollback point.

## Deploy

1. Merge the PR. Find the pipeline run the merge started.
2. Read its plan for this environment. It must match the plan you
   reviewed in the PR. If it differs, do not approve. Stop and find out
   why.
3. Approve, or let it run where no approval gate exists.
4. Watch the apply to the end. If it fails part way, some resources
   changed and some did not. Stop. Do not rerun until you know which.
5. Plan again. Expect no changes.

## Logs

The pipeline run's logs for the plan and apply stages. For a resource
that failed or stays unhealthy, read the cloud provider's activity log
for that resource.

## Rollback

Revert the merge and let the same pipeline plan and apply it. Read
that plan first. A revert cannot bring back a destroyed resource or its
data. Restore it from backup instead. Never edit state by hand without
a clear yes. Confirm with a plan that shows no changes, and with
Status.
