---
name: bro
description: Use when the user types /bro, says "explain like I'm 10", "ELI5", "plain English", "explain it simply", or "summarize this for a non-technical person", or asks to turn findings, logs, a PR, an incident, or a technical thread into an update anyone can read. Rewrites it at about a 5th-grade reading level and keeps every fact, number, name, decision, and risk.
---

# Bro

Explain technical content so anyone can follow it, without losing a
fact. Simple words, same truth.

This adds to `<writing skill>`. That skill makes text plain. This one
also drops the reading level and checks that no fact was lost.

## 1. Find the source

- Use what the user points at: a pasted thread, a file, a link, a PR,
  or your own findings earlier in this session.
- Nothing named? Use your last technical answer.
- Who will read it? If the user names a reader (a manager, a client,
  a team), write for them. Otherwise write for a smart 10-year-old.

## 2. List the facts first

Before you write, list every item in the source that must survive:

- numbers, with their units, dates, times, and time zones
- names of people, teams, services, and systems
- what happened, what changed, and what was decided
- risks, open questions, owners, and next steps

Keep numbers exact. "99.2%" stays "99.2%", not "almost all". Add a plain
meaning only when the source says what the number measures:
"99.2% of requests worked (about 1 in 125 failed)". Check your math.

## 3. Write

- Lead with the point. If the reader must decide or do something, say
  that first.
- Short sentences. One idea each. Everyday words.
- A technical term that must stay: say what it is in one short
  sentence the first time. "A pod is one running copy of the app."
- Use an analogy only if it is true in the way that matters and needs
  no fact the source does not give. Use one at most.
- Keep exact names, commands, and IDs as they are, in backticks. The
  reader may need to search for them or pass them on. Leave out secret
  values and internal hostnames. Write "a password" or the variable
  name instead.
- Never add a cause, number, or promise that is not in the source. If
  the source does not say, write "not known yet".
- Mark guesses as guesses: "probably", "we think". Keep the source's
  level of certainty. Do not make a guess sound sure, or a fact sound
  unsure.

## 4. Use this shape

```markdown
## In short
<3 to 7 short lines. What happened, why it matters, what happens next.>

## Key facts
- <fact, with its number, name, or time unchanged>

## Still open
- <risk, open question, or next step, with its owner if known>
```

Leave out "Still open" when nothing is open. For a short source, a few
lines are enough. Do not pad to fill the shape.

## 5. Check before you send

- Every item from step 2 is in the reply, unchanged.
- No new facts, causes, or numbers.
- Certainty matches the source.
- A person who has never heard of the system can follow "In short".
