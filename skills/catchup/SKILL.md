---
name: catchup
description: Use when the user types /catchup, asks "where are we", "catch me up", or "what happened", or returns after a long run. Explains what changed since their last message in plain words and lists every decision waiting on them, each with a pick.
---

# Catch up

Catch the user up on what changed since the last message they wrote.
Help them understand each change, not only its status. Then list every
call waiting on them, so they can make it from this reply alone.
Notifications and helper-agent results are not their messages. Assume
they remember their last message and nothing after it.

## Voice

- Plain words, short sentences, no jargon. Talk like one person catching
  up another.
- Say what changed for the user, not how you did it. "The tests pass",
  not "CI is green".
- Leave out hashes, file paths, commands, and counts unless the user
  needs one to act.
- Call each PR, branch, or agent by a name the user knows.
- If a fact needs context, give it or drop the fact.

## Gather

This turn is read-only. Do not change code, start an app or job, or
post anything.

- Collect your own work, helper-agent reports, and messages from others
  in this chat since the user's last message.
- Check the current state of each PR, check run, or agent this chat
  touched.
- Check each number against its source. Say so when you correct one.
- An action item is a call only the user can make: a product choice, an
  approval, an action that cannot be undone, or access you lack. Include
  ones raised before their last message that still wait. Work you can do
  yourself is not an action item. Never invent one.
- For each item collect: link, what it changes for users, evidence for
  your pick, risk, and your pick. Write "unknown" for a missing fact.

## Write

1. One sentence: what waits on the user, or that nothing does. If
   nothing happened and nothing waits, say so and stop.
2. What happened, pictures first. Embed screenshots and videos the work
   made. Then a Mermaid diagram if a change is easier to see than read.
3. One bullet per thing the user asked for: what came of it, and whether
   it is done, running, failed, or not checked. Write it as you would
   say it: "Search was slow from a missing index". Never mark done
   something that still waits on the user.
4. At most three lines that change what the user knows or must do. One
   line naming work left that you can do yourself.
5. The action items. For each: the call, your pick, what it changes for
   users, the evidence, and the risk. Give risk even when low: "Low
   risk: only the colors change." For a choice between options, give
   each option's gain and cost.

Keep step 2 and 3 under 100 words, not counting pictures. Give each
action item about 30 words. Never drop or merge items to save words.

## Pictures

- A Markdown table is not a picture.
- Draw only what connects: how a system works, a PR chain with each PR's
  state, before and after, options side by side. Never draw a status
  list.
- At most six boxes, at most eight words each, in plain words.
- Never invent a number or draw a screen you did not capture. If a
  visible change has no screenshot, write "No screenshot yet" and say
  what changed on screen.
