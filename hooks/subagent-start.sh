#!/usr/bin/env bash
# Gives every helper agent estack's rules plus the helper rules in worker.md.
set -euo pipefail
root="${CLAUDE_PLUGIN_ROOT:-$(cd "$(dirname "$0")/.." && pwd)}"
if command -v jq >/dev/null; then
  jq -n --rawfile rules "$root/rules.md" --rawfile worker "$root/worker.md" \
    '{hookSpecificOutput: {hookEventName: "SubagentStart", additionalContext: ($rules + "\n" + $worker)}}'
else
  python3 -c 'import json,sys; print(json.dumps({"hookSpecificOutput": {"hookEventName": "SubagentStart", "additionalContext": open(sys.argv[1]).read() + "\n" + open(sys.argv[2]).read()}}))' "$root/rules.md" "$root/worker.md"
fi
