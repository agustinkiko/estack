#!/usr/bin/env bash
# Checks estack: manifests, skill and agent names, references, repeated
# rules, hard-coded repo defaults, the README, playbooks, and the version.
# CHECK_BASE sets the branch the version check compares with.
set -uo pipefail
cd "$(dirname "$0")/.."
fail=0
err() { echo "FAIL $*"; fail=1; }

# 1. Manifests (needs the claude CLI).
if command -v claude >/dev/null; then
  for target in .; do
    claude plugin validate "$target" >/dev/null 2>&1 || err "claude plugin validate $target"
  done
else
  echo "skip claude plugin validate (claude CLI not found)"
fi

# 2. Each skill's frontmatter name matches its folder and has a description.
for f in skills/*/SKILL.md; do
  dir="$(basename "$(dirname "$f")")"
  name="$(sed -n 's/^name: //p' "$f" | head -1)"
  [ "$name" = "$dir" ] || err "$f: name '$name' != folder '$dir'"
  grep -q '^description: ' "$f" || err "$f: missing description"
done

# 2b. Each agent's name matches its file and its description says when.
for f in agents/*.md; do
  [ -e "$f" ] || continue
  name="$(sed -n 's/^name: //p' "$f" | head -1)"
  [ "$name" = "$(basename "$f" .md)" ] || err "$f: name '$name' != file name"
  grep -qE '^description: "?Use ' "$f" || err "$f: description must start with 'Use' and name the trigger"
done

# 3. Every estack:name reference points to a real skill or agent.
refs="$(grep -rshoE '`estack:[a-z-]+`' rules.md worker.md skills agents templates README.md AGENTS.md | tr -d '`' | sort -u)"
for ref in $refs; do
  [ -f "skills/${ref#*:}/SKILL.md" ] || [ -f "agents/${ref#*:}.md" ] || err "unknown reference: $ref"
done

# 4. DRY: rule lines from rules.md must not be copied into other files.
while IFS= read -r line; do
  case "$line" in "- "*) ;; *) continue ;; esac
  hits="$(grep -rslF --include="*.md" -- "$line" worker.md skills agents templates)"
  [ -z "$hits" ] || err "rule repeated outside rules.md: '$line' in $hits"
done < rules.md

# 5. Platform files have the five sections estack:deploy uses, and hold
#    process only. Commands belong in each repo's AGENTS.md, which the
#    template must give the same five sections.
for f in skills/deploy/platforms/*.md; do
  for s in Status "Current version" Deploy Logs Rollback; do
    grep -q "^## $s" "$f" || err "$f: missing section '## $s'"
  done
  ! grep -q '^ *```' "$f" || err "$f: code block in a platform file. Move commands to the repo's AGENTS.md."
done
for s in Status "Current version" Deploy Logs Rollback; do
  grep -q "^### $s" templates/AGENTS.md || err "templates/AGENTS.md: missing '### $s' under Deploy commands"
done

# 6. Skills use repo settings, not the defaults from rules.md.
for value in 'origin/main' 'agent/<task>' '../worktrees/' '.artifacts/' 'incidents/' 'DECISIONS.md'; do
  hits="$(grep -rslF --include="*.md" -- "$value" worker.md skills agents templates)"
  [ -z "$hits" ] || err "default '$value' hard-coded in $hits. Use the repo setting from rules.md."
done

# 7. Every script parses.
for f in scripts/*.sh hooks/*.sh skills/*/scripts/*.sh; do
  [ -e "$f" ] || continue
  bash -n "$f" || err "$f: bash syntax error"
done

# 8. Agents can pick every skill on their own: no skill turns off model
#    use, each description says when to use it, and every skill that is
#    not a principle has a row in the rules.md Workflow table.
for f in skills/*/SKILL.md; do
  dir="$(basename "$(dirname "$f")")"
  ! grep -q '^disable-model-invocation: *true' "$f" || err "$f: disable-model-invocation hides the skill from agents"
  grep -qE '^description: "?(Use|Apply) ' "$f" || err "$f: description must start with 'Use' or 'Apply' and name the trigger"
  case "$dir" in principle-*) continue ;; esac
  grep -qF "\`estack:$dir\`" rules.md || err "$f: no route in rules.md. Add a row to the Workflow table."
done

# 9. The README names every skill and agent.
for d in skills/*/; do
  n="$(basename "$d")"
  grep -qF "\`$n\`" README.md || err "README.md does not list skill '$n'"
done
for f in agents/*.md; do
  [ -e "$f" ] || continue
  n="$(basename "$f" .md)"
  grep -qF "\`$n\`" README.md || err "README.md does not list agent '$n'"
done

# 10. estack-mode lists every playbook, and every playbook it lists exists.
mode=skills/estack-mode/SKILL.md
for f in skills/estack-mode/playbooks/*.md; do
  grep -qF "\`$(basename "$f")\`" "$mode" || err "$mode does not list playbook $(basename "$f")"
done
for p in $(grep -oE '`[a-z-]+\.md`' "$mode" | tr -d '`' | sort -u); do
  [ -f "skills/estack-mode/playbooks/$p" ] || err "$mode lists missing playbook $p"
done

# 11. Relative Markdown links point to real files.
while IFS= read -r f; do
  for link in $(grep -oE '\]\([^)#[:space:]]+' "$f" | sed 's/^](//'); do
    case "$link" in http*|mailto:*) continue ;; esac
    [ -e "$(dirname "$f")/$link" ] || err "$f: broken link $link"
  done
done < <(git ls-files '*.md')

# 12. The version goes up when what the plugin ships changes.
base="$(git merge-base HEAD "${CHECK_BASE:-origin/main}" 2>/dev/null || true)"
version_of() { sed -n 's/.*"version": *"\([^"]*\)".*/\1/p'; }
if [ -z "$base" ]; then
  echo "skip version check (no base branch found)"
elif ! git diff --quiet "$base" -- rules.md worker.md hooks skills agents; then
  old="$(git show "$base:.claude-plugin/plugin.json" 2>/dev/null | version_of)"
  new="$(version_of < .claude-plugin/plugin.json)"
  if [ -z "$old" ]; then
    echo "skip version check (no plugin.json at the base)"
  elif [ "$old" = "$new" ]; then
    err "plugin files changed but .claude-plugin/plugin.json version is still $new. Bump it."
  fi
fi

[ "$fail" = 0 ] && echo "all checks passed"
exit "$fail"
