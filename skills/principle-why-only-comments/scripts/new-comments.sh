#!/usr/bin/env bash
# Lists every comment and lint or type suppression this branch adds,
# so each one gets judged against principle-why-only-comments.
# Usage: new-comments.sh <base ref>
set -euo pipefail
base="${1:?usage: new-comments.sh <base ref>}"
git diff -U0 "$base...HEAD" -- . ':(exclude)*.md' ':(exclude)*.txt' ':(exclude)*.json' ':(exclude)*.lock' |
awk '
  /^\+\+\+ / { file = substr($0, 7); next }
  /^@@ / { split($3, a, ","); line = substr(a[1], 2) + 0; next }
  /^\+/ {
    text = substr($0, 2)
    marker = text ~ /^[[:space:]]*(\/\/|\/\*|\*|#|--|<!--)/ || text ~ /[[:space:]](\/\/|#) /
    suppress = text ~ /(eslint-disable|@ts-ignore|@ts-expect-error|type: *ignore|noqa|nolint|prettier-ignore)/
    skip = text ~ /^#!/ || text ~ /^[[:space:]]*#(include|define|if|ifdef|ifndef|endif|else|pragma|import)/
    if ((marker || suppress) && !skip) print file ":" line ": " text
    line++
  }
'
