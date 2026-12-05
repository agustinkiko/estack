---
name: principle-safe-to-rerun
description: Apply when writing jobs, queue tasks, webhooks, migrations, backfills, deploy or setup scripts, or anything that can run twice or crash halfway. A second run must give the same result as the first.
---

# Safe to rerun

Safe to rerun (the textbook word is "idempotent") means running it again
does no harm. Two runs give the same result as one.

- Assume every job runs twice. Queues retry, people rerun scripts, and
  deploys restart halfway.
- Read the current state, compare it to the goal, and apply only the
  difference. Don't trust what the last run meant to do.
- Check before you create: upsert, `IF NOT EXISTS`, or a unique key that
  rejects the copy. Never "insert, then hope".
- Give each request or event an ID. Record the ID when the work is done.
  A repeat with the same ID does nothing.
- Key each side effect so a repeat can see it already happened. Emails,
  payments, and external API calls cannot be undone.
- Write to a temp path, then rename it into place. A crash never leaves
  a half-written file where the real one goes.
- Anything a run leaves behind (a lock, a temp file, a claimed job) must
  be easy for the next run to spot as stale.
- Ask "what if it crashed at each step?" If the answer depends on what
  was left behind, add a step that checks and repairs it first.
- A script that changes data takes a dry run and prints what it would
  change. The real run changes only rows the dry run listed.
- Prove it: run the operation twice in a test and assert the second run
  changed nothing.
