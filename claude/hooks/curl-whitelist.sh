#!/bin/bash
input=$(cat)
command=$(jq -r '.tool_input.command' <<<"$input")

# Vertrouwde domeinen - vul aan met je eigen interne API's (bijv. DNA/LONT endpoints)
WHITELIST=(
  "api.anthropic.com"
  "raw.githubusercontent.com"
  "registry.npmjs.org"
)

for domain in "${WHITELIST[@]}"; do
  if echo "$command" | grep -q "$domain"; then
    jq -n --arg d "$domain" '{
      hookSpecificOutput: {
        hookEventName: "PreToolUse",
        permissionDecision: "allow",
        permissionDecisionReason: ("curl naar whitelisted domein: " + $d)
      }
    }'
    exit 0
  fi
done

exit 0  # geen match -> valt terug op normale permission-prompt
