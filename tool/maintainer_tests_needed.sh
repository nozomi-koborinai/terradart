#!/usr/bin/env bash
# Prints why the wrap-init / wrap-promote e2e tests must run for what changed
# since origin/main, committed or not. Prints nothing when they need not run.
#
# Usage (from anywhere):
#   tool/maintainer_tests_needed.sh          # print the reason, if any
#   tool/maintainer_tests_needed.sh --list   # print the files that need them
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

# What those tests run on, as git pathspecs, whose `*` also matches `/`
# except under `:(glob)`: a schema.json there would win over schema/.
# tool/maintainer_tests_needed_test.dart checks the list against the tests.
paths=(
  'packages/terradart_codegen/lib/*.dart'
  'packages/terradart_codegen/test/*wrap_init*'
  'packages/terradart_codegen/test/*wrap_promote*'
  ':(glob)packages/terradart_codegen/test/fixtures/*'
  'packages/terradart_codegen/test/fixtures/schema/*'
  'packages/terradart_codegen/test/fixtures/mm/*'
  'packages/terradart_codegen/dart_test.yaml'
  'packages/terradart_codegen/pubspec.yaml'
  'packages/terradart_core/lib/*.dart'
)

case "${1:-}" in
  "") ;;
  --list)
    git ls-files --cached --others --exclude-standard -- "${paths[@]}"
    exit 0
    ;;
  *)
    echo "maintainer_tests_needed.sh: unknown argument: $1" >&2
    exit 64
    ;;
esac

if ! base="$(git merge-base origin/main HEAD 2>/dev/null)"; then
  echo "no merge base with origin/main, so the changed paths are unknown"
  exit 0
fi
changed="$(
  git diff --name-only --no-renames "$base" -- "${paths[@]}" &&
    git ls-files --others --exclude-standard -- "${paths[@]}"
)"
[[ -n "$changed" ]] || exit 0

reason="${changed%%$'\n'*}"
count="$(wc -l <<<"$changed")"
if ((count > 1)); then
  reason+=" and $((count - 1)) more"
fi
echo "changed since origin/main: $reason"
