#!/usr/bin/env bash
# Validate every cookbook package: format, strict analyze, unit tests, server
# compilation, Stack synth, and Terraform validation.
#
# Usage (from anywhere):
#   tool/check_cookbook.sh           # run the full cookbook validation gate
#   tool/check_cookbook.sh --list    # print auto-discovered targets (<kind>\t<path>)
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

MODE="run"
case "${1:-}" in
  "") ;;
  --list) MODE="list" ;;
  -h | --help)
    sed -n '2,7p' "$0"
    exit 0
    ;;
  *)
    echo "check_cookbook.sh: unknown argument: $1" >&2
    exit 64
    ;;
esac

is_flutter_pkg() {
  grep -qE '^[[:space:]]*sdk:[[:space:]]*flutter([[:space:]]|$)' "$1/pubspec.yaml"
}

mapfile -t ALL_PKGS < <(
  find cookbook \
    \( -name .dart_tool -o -name build -o -name tf-out \) -prune \
    -o -name pubspec.yaml -print \
    | sed 's|/pubspec\.yaml$||' \
    | LC_ALL=C sort
)

ANALYZE_PKGS=()
FORMAT_TARGETS=()
TEST_PKGS=()
INFRA_PKGS=()
BUILD_RUNNER_PKGS=()

for pkg in "${ALL_PKGS[@]}"; do
  if is_flutter_pkg "$pkg"; then
    for sub in lib test; do
      if [[ -d "$pkg/$sub" ]]; then
        FORMAT_TARGETS+=("$pkg/$sub")
      fi
    done
    continue
  fi

  ANALYZE_PKGS+=("$pkg")
  FORMAT_TARGETS+=("$pkg")

  if [[ -d "$pkg/test" ]] && [[ -n "$(find "$pkg/test" -name '*_test.dart' -print -quit)" ]]; then
    TEST_PKGS+=("$pkg")
  fi

  if [[ -f "$pkg/bin/infra.dart" ]]; then
    INFRA_PKGS+=("$pkg")
  fi

  if grep -qE '^[[:space:]]*build_runner:' "$pkg/pubspec.yaml"; then
    BUILD_RUNNER_PKGS+=("$pkg")
  fi
done

if ((${#ANALYZE_PKGS[@]} == 0)); then
  echo "check_cookbook.sh: found no non-Flutter cookbook packages" >&2
  exit 1
fi
if ((${#INFRA_PKGS[@]} == 0)); then
  echo "check_cookbook.sh: found no cookbook infra packages (bin/infra.dart)" >&2
  exit 1
fi

if [[ "$MODE" == "list" ]]; then
  for p in "${FORMAT_TARGETS[@]}"; do printf 'format\t%s\n' "$p"; done
  for p in "${ANALYZE_PKGS[@]}"; do printf 'analyze\t%s\n' "$p"; done
  for p in "${TEST_PKGS[@]}"; do printf 'test\t%s\n' "$p"; done
  for p in "${INFRA_PKGS[@]}"; do printf 'infra\t%s\n' "$p"; done
  exit 0
fi

CLEANUP_DIRS=()
cleanup() {
  for d in ${CLEANUP_DIRS[@]+"${CLEANUP_DIRS[@]}"}; do
    rm -rf "$d"
  done
}
trap cleanup EXIT

COOKBOOK_GCP_PROJECT_ID="${COOKBOOK_GCP_PROJECT_ID:-ci-test-project-id}"
COOKBOOK_REGION="${COOKBOOK_REGION:-asia-northeast1}"
COOKBOOK_IMAGE_URI="${COOKBOOK_IMAGE_URI:-$COOKBOOK_REGION-docker.pkg.dev/$COOKBOOK_GCP_PROJECT_ID/lunch-concierge/app:demo}"
COOKBOOK_INVOKER_EMAIL="${COOKBOOK_INVOKER_EMAIL:-demo@example.com}"
COOKBOOK_DB_PASSWORD="${COOKBOOK_DB_PASSWORD:-ci-placeholder-password}"
COOKBOOK_ALERT_EMAIL="${COOKBOOK_ALERT_EMAIL:-alerts@example.com}"

echo ">> dart pub get"
dart pub get

for pkg in ${BUILD_RUNNER_PKGS[@]+"${BUILD_RUNNER_PKGS[@]}"}; do
  echo ">> build_runner build ($pkg)"
  (
    cd "$pkg"
    dart run build_runner build
  )
done

echo ">> cookbook format check"
dart format --output=none --set-exit-if-changed "${FORMAT_TARGETS[@]}"

echo ">> cookbook analyze"
dart analyze --fatal-infos --fatal-warnings "${ANALYZE_PKGS[@]}"

echo ">> cookbook entry points call runStack / runEnvironments"
missing=$(grep -LE '\b(runStack|runEnvironments)\(' "${INFRA_PKGS[@]/%//bin/infra.dart}" || true)
if [[ -n "$missing" ]]; then
  echo "error: call runStack (or runEnvironments) in:" >&2
  echo "$missing" >&2
  exit 1
fi

for pkg in ${TEST_PKGS[@]+"${TEST_PKGS[@]}"}; do
  echo ">> dart test ($pkg)"
  (
    cd "$pkg"
    dart test --reporter=expanded
  )
done

echo ">> compile Lunch Concierge server"
server_tmp_dir="$(mktemp -d)"
CLEANUP_DIRS+=("$server_tmp_dir")
(
  cd cookbook/lunch-concierge/server
  dart compile exe bin/server.dart -o "$server_tmp_dir/lunch_concierge_server"
)

for pkg in "${INFRA_PKGS[@]}"; do
  echo ">> synth $pkg"
  (
    cd "$pkg"
    GCP_PROJECT_ID="$COOKBOOK_GCP_PROJECT_ID" \
      IMAGE_URI="$COOKBOOK_IMAGE_URI" \
      INVOKER_EMAIL="$COOKBOOK_INVOKER_EMAIL" \
      DB_PASSWORD="$COOKBOOK_DB_PASSWORD" \
      ALERT_EMAIL="$COOKBOOK_ALERT_EMAIL" \
      dart run bin/infra.dart
  )
done

if command -v terraform >/dev/null 2>&1; then
  if [[ -z "${TF_PLUGIN_CACHE_DIR:-}" ]]; then
    plugin_cache_dir="$(mktemp -d)"
    CLEANUP_DIRS+=("$plugin_cache_dir")
    export TF_PLUGIN_CACHE_DIR="$plugin_cache_dir"
  fi
  export TF_PLUGIN_CACHE_MAY_BREAK_DEPENDENCY_LOCK_FILE="${TF_PLUGIN_CACHE_MAY_BREAK_DEPENDENCY_LOCK_FILE:-1}"

  for pkg in "${INFRA_PKGS[@]}"; do
    echo ">> terraform validate $pkg"
    (
      cd "$pkg/tf-out"
      terraform init -backend=false -input=false
      terraform validate
    )
  done
else
  echo ">> terraform not found; skipping terraform validate"
fi
