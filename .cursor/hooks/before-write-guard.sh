#!/usr/bin/env bash
# preToolUse (Write|Edit): block direct edits to generated or CI-critical paths.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
# shellcheck source=../../tool/hook_lib.sh
source "$ROOT/tool/hook_lib.sh"

input="$(cat)"
tool_name="$(printf '%s' "$input" | jq -r '.tool_name // empty')"
file_path="$(printf '%s' "$input" | jq -r '.tool_input.file_path // .tool_input.path // empty')"

case "$tool_name" in
  Write | Edit) ;;
  *) exit 0 ;;
esac

[[ -n "$file_path" ]] || exit 0

rel="$(hook_rel_path "$file_path" "$ROOT")"
if reason="$(hook_protected_write_reason "$rel" "$ROOT")"; then
  hook_deny_shell \
    "Direct edits to $rel are blocked. $reason" \
    "Blocked: protected path $rel"
  exit 0
fi

exit 0
