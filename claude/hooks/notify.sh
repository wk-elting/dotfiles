#!/bin/bash
input=$(cat)
msg=$(jq -r '.message // "Claude Code heeft je aandacht nodig"' <<<"$input")
curl -s -d "$msg" https://ntfy.sh/wessel-cc-ntf-wke-1904 >/dev/null
exit 0
