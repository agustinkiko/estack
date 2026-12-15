#!/usr/bin/env bash
# Loads estack's rules into a session or a helper agent.
# Usage: hooks/load-rules.sh SessionStart|SubagentStart
# Helpers also get worker.md. Prints one JSON object with the rules under
# both keys: Claude Code reads hookSpecificOutput.additionalContext and
# Copilot CLI reads the top-level additionalContext. Each ignores the other.
set -euo pipefail
event="${1:?usage: $0 SessionStart|SubagentStart}"
root="${CLAUDE_PLUGIN_ROOT:-$(cd "$(dirname "$0")/.." && pwd)}"
files=("$root/rules.md")
[ "$event" = SubagentStart ] && files+=("$root/worker.md")
if command -v jq >/dev/null; then
  jq -n --arg event "$event" --rawfile text <(cat "${files[@]}") \
    '{additionalContext: $text, hookSpecificOutput: {hookEventName: $event, additionalContext: $text}}'
else
  python3 -c 'import json,sys; t="".join(open(f).read() for f in sys.argv[2:]); print(json.dumps({"additionalContext": t, "hookSpecificOutput": {"hookEventName": sys.argv[1], "additionalContext": t}}))' "$event" "${files[@]}"
fi
