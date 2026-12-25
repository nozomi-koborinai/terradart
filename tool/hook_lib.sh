# shellcheck shell=bash
# Shared helpers for .cursor/hooks/*.sh (source from repo root paths).

# Strip to a repo-relative path when possible.
hook_rel_path() {
  local file_path="$1"
  local root="$2"
  if [[ "$file_path" == "$root"/* ]]; then
    printf '%s' "${file_path#"$root"/}"
  else
    printf '%s' "$file_path"
  fi
}

# Packages written entirely by hand: SDK dart format checks all of them.
HOOK_HANDWRITTEN_PACKAGES=(
  packages/terradart_cli
  packages/terradart_core
  packages/terradart_codegen
  packages/terradart_hcl
  packages/terradart_migrate
  packages/terradart_time
)

# Top-level directories outside packages/ whose Dart files are hand-written:
# both the afterFileEdit hook and CI format_check.sh format all of them.
HOOK_HANDWRITTEN_DIRS=(
  tool
  examples
)

# Packages `terradart wrap` generates into, filled from tool/providers.yaml
# by hook_load_provider_lanes. Their generated files keep the format of
# wrap's pinned dart_style (guarded byte-for-byte by `wrap --check`); only
# their hand-written files take SDK dart format.
HOOK_PROVIDER_PACKAGES=()
HOOK_TYPE_PREFIXES=()
HOOK_SCHEMA_DIRS=()

# providers.yaml path. Tests point HOOK_PROVIDERS_FILE at a fixture.
hook_providers_file() {
  if [[ -n "${HOOK_PROVIDERS_FILE:-}" ]]; then
    printf '%s\n' "$HOOK_PROVIDERS_FILE"
  else
    local here
    here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
    printf '%s\n' "$here/providers.yaml"
  fi
}

# One row per lane: outputPackage, typePrefix, schemaDir (the last two empty
# when unset; `|` because read collapses tabs around an empty field).
hook_load_provider_lanes() {
  HOOK_PROVIDER_PACKAGES=()
  HOOK_TYPE_PREFIXES=()
  HOOK_SCHEMA_DIRS=()
  local pkg prefix schema file
  file="$(hook_providers_file)"
  while IFS='|' read -r pkg prefix schema; do
    [[ -n "$pkg" ]] || continue
    HOOK_PROVIDER_PACKAGES+=("$pkg")
    HOOK_TYPE_PREFIXES+=("$prefix")
    HOOK_SCHEMA_DIRS+=("$schema")
  done < <(awk '
    function flush() {
      if (pkg != "") print pkg "|" prefix "|" schema
      pkg = ""
      prefix = ""
      schema = ""
    }
    /^  [A-Za-z0-9-]+:[[:space:]]*$/ { flush(); next }
    /^    outputPackage:[[:space:]]*/ { pkg = $2; next }
    /^    schemaDir:[[:space:]]*/ { schema = $2; next }
    /^    typePrefix:[[:space:]]*/ {
      prefix = $2
      gsub(/["'\'']/, "", prefix)
      next
    }
    END { flush() }
  ' "$file")
}

# The first-line marker wrap treats as generated (`_isGeneratedFile` in
# packages/terradart_codegen/lib/src/cli/wrap_command.dart).
HOOK_GENERATED_MARKER='// GENERATED FILE - DO NOT EDIT'

# The first line of the file at [path]; empty when there is none.
hook_first_line() {
  local line=""
  if [[ -f "$1" ]]; then IFS= read -r line <"$1" || true; fi
  printf '%s' "$line"
}

# Whether the Dart file at [path] carries wrap's generated header.
hook_is_generated_dart() {
  [[ "$(hook_first_line "$1")" == "$HOOK_GENERATED_MARKER" ]]
}

# SDK dart format applies: the hand-written packages, the hand-written files
# of the provider packages, plus HOOK_HANDWRITTEN_DIRS (tool/, examples/).
# [rel] is repo-relative; [root] (default: cwd) resolves it for the
# generated-header check.
hook_is_handwritten_dart() {
  local rel="$1" root="${2:-.}" dir pkg
  [[ "$rel" == *.dart ]] || return 1
  for dir in "${HOOK_HANDWRITTEN_DIRS[@]}" "${HOOK_HANDWRITTEN_PACKAGES[@]}"; do
    [[ "$rel" == "$dir"/* ]] && return 0
  done
  hook_load_provider_lanes
  for pkg in "${HOOK_PROVIDER_PACKAGES[@]}"; do
    if [[ "$rel" == "$pkg"/* ]]; then
      hook_is_generated_dart "$root/$rel" && return 1
      return 0
    fi
  done
  return 1
}

# Prints the paths the format gate checks, one per line: every hand-written
# package directory, HOOK_HANDWRITTEN_DIRS (tool/, examples/), then each
# tracked or untracked-but-not-ignored hand-written Dart file of the provider
# packages. Run from the repo root.
hook_format_scope() {
  hook_load_provider_lanes
  printf '%s\n' "${HOOK_HANDWRITTEN_PACKAGES[@]}" "${HOOK_HANDWRITTEN_DIRS[@]}"
  local f
  git ls-files -z --cached --others --exclude-standard -- \
    "${HOOK_PROVIDER_PACKAGES[@]/%//*.dart}" |
    while IFS= read -r -d '' f; do
      if [[ -f "$f" ]]; then printf '%s\0' "$f"; fi
    done |
    xargs -0 -r awk -v m="$HOOK_GENERATED_MARKER" \
      'FNR == 1 { if ($0 != m) print FILENAME; nextfile }'
}

# Prints how the protected file at [rel] changes; returns 1 for a file edited
# by hand. A Dart file is generated when its first line says so (`// GENERATED
# FILE` of wrap, `// GENERATED CODE` of synth, `// GENERATED —` of the coverage
# stacks), so the barrels need no list and the hand-written files beside them
# (google_provider.dart, iam/iam_principal.dart) stay editable. The patterns
# cover what has no such line and what is not written yet. CI catches the same
# edits from agents without hooks: `wrap --check`, the golden tests and the
# fixture digests (tool/fixture_digests.dart).
hook_protected_write_reason() {
  local rel="$1" root="${2:-.}"
  local wrap='terradart wrap writes it: change the override YAML, then run dart tool/wrap_lanes.dart --gate regen --lane <lane>.'
  case "$rel" in
    .github/workflows/*)
      echo 'It is a CI workflow.'
      return 0
      ;;
    *.golden | packages/*/test/golden/*.tf.json | packages/terradart_codegen/test/fixtures/wrap/expected_output/*)
      echo 'It is a golden: change the code, then run dart tool/refresh_goldens.dart.'
      return 0
      ;;
    website/src/content/docs/docs/coverage/*)
      echo 'It is a coverage page: run dart tool/render_coverage_page.dart.'
      return 0
      ;;
    packages/*/lib/src/_provider_version.g.dart | packages/terradart_migrate/lib/src/manifest/*.g.dart)
      echo "$wrap"
      return 0
      ;;
  esac
  hook_load_provider_lanes
  local i pkg prefix schema in_lane=''
  for i in "${!HOOK_PROVIDER_PACKAGES[@]}"; do
    pkg="${HOOK_PROVIDER_PACKAGES[$i]}"
    prefix="${HOOK_TYPE_PREFIXES[$i]}"
    schema="${HOOK_SCHEMA_DIRS[$i]}"
    if [[ -n "$schema" && "$rel" == "$schema"/* && "$rel" != */README.md ]]; then
      echo 'It is a copy of upstream that only the tool fetching it writes: dart tool/wrap_lanes.dart --gate regen --lane <lane> runs that tool. Correct a wrong upstream value in the override YAML.'
      return 0
    fi
    if [[ "$rel" == "$pkg/lib/src/_catalog.g.dart" ]] ||
      [[ -n "$prefix" && ! -f "$root/$rel" && "$rel" == "$pkg/lib/src/"*"/${prefix}"*.dart ]]; then
      echo "$wrap"
      return 0
    fi
    if [[ "$rel" == "$pkg"/* ]]; then in_lane=1; fi
  done
  [[ "$rel" == *.dart ]] || return 1
  [[ "$(hook_first_line "$root/$rel")" == '// GENERATED'* ]] || return 1
  if [[ -n "$in_lane" ]]; then
    echo "$wrap"
  else
    echo 'Its first lines say what generates it: change the source and run that.'
  fi
}

hook_is_protected_write_path() {
  hook_protected_write_reason "$@" >/dev/null
}

hook_deny_shell() {
  local agent_message="$1"
  local user_message="${2:-Action blocked by project hooks.}"
  jq -n \
    --arg permission "deny" \
    --arg agent_message "$agent_message" \
    --arg user_message "$user_message" \
    '{permission: $permission, agent_message: $agent_message, user_message: $user_message}'
}
