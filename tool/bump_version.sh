#!/usr/bin/env bash
# Bump every terradart_* package to a new lockstep version in one shot.
#
# Usage:
#   tool/bump_version.sh <new-version>
#
# Examples:
#   tool/bump_version.sh 0.12.0
#   tool/bump_version.sh 0.12.0-dev
#
# What it touches:
#   - packages/terradart_core/pubspec.yaml        (version: line)
#   - packages/terradart_codegen/pubspec.yaml     (version: + terradart_core caret)
#   - packages/terradart_google/pubspec.yaml      (version: + terradart_core caret + terradart_codegen dev caret)
#   - packages/terradart_google_beta/pubspec.yaml (version: + terradart_{core,google} carets)
#   - packages/terradart_appwrite/pubspec.yaml    (version: + terradart_core caret)
#   - packages/terradart_cloudflare/pubspec.yaml  (version: + terradart_core caret)
#   - packages/terradart_aws/pubspec.yaml         (version: + terradart_core caret)
#   - packages/terradart_azure/pubspec.yaml       (version: + terradart_{core,cloudflare} carets)
#   - packages/terradart_supabase/pubspec.yaml    (version: + terradart_core caret)
#   - packages/terradart_time/pubspec.yaml        (version: + terradart_core caret)
#   - packages/terradart_hcl/pubspec.yaml         (version: line)
#   - packages/terradart_migrate/pubspec.yaml     (version: + terradart_{core,google,google_beta,appwrite,cloudflare,aws,azure,supabase,hcl,time} carets)
#   - packages/terradart_cli/pubspec.yaml         (version: line)
#   - packages/terradart_migrate/lib/src/version.dart (packageVersion const — the caret `terradart init` scaffolds and `terradart migrate` pins into generated pubspecs, and the `--version` it prints)
#   - packages/terradart_cli/lib/src/version.dart (cliVersion const)
#   - skills/terradart/SKILL.md                   (metadata terradart-version; then `dart tool/sync_bundled_skill.dart --fix`
#     + packages/terradart_cli/lib/src/assets/skill_md.g.dart   re-hashes it and regenerates the CLI's bundled copy)
#   - README.md, packages/terradart_cli/README.md, website docs cli.md + start/ai-agent.md (`npx skills add nozomi-koborinai/terradart#vX.Y.Z`)
#   - examples/*/pubspec.yaml                     (terradart_core + terradart_google + terradart_google_beta + terradart_appwrite + terradart_cloudflare + terradart_aws + terradart_azure + terradart_supabase + terradart_time carets)
#   - cookbook/*/pubspec.yaml,                    (terradart_core + terradart_google + terradart_time carets on
#     cookbook/*/*/pubspec.yaml                    workspace-member cookbook recipes)
#   - README.md                                   (Quickstart pubspec sample + status blurb)
#   - CONTRIBUTING.md                             (minor-line caret references)
#   - SECURITY.md                                 (supported-versions pin + table)
#   - packages/terradart_core/README.md           (pubspec sample caret)
#   - packages/terradart_google/README.md         (pubspec sample carets)
#   - packages/terradart_google_beta/README.md    (pubspec sample carets)
#   - packages/terradart_appwrite/README.md       (pubspec sample carets)
#   - packages/terradart_cloudflare/README.md     (pubspec sample carets)
#   - packages/terradart_aws/README.md            (pubspec sample carets)
#   - packages/terradart_azure/README.md          (pubspec sample carets)
#   - packages/terradart_supabase/README.md       (pubspec sample carets)
#   - packages/terradart_time/README.md           (pubspec sample carets)
#   - packages/terradart_codegen/README.md        (`dart install` caret)
#   - packages/terradart_codegen/example/main.dart (`dart install` caret)
#   (doc pins are the minor-line caret ^X.Y.0: minor bumps move them, patch bumps do not)
#   - website/src/content/docs/docs/getting-started.mdx  (pubspec sample caret note + version line)
#   - website/src/content/docs/docs/providers/*.md                (pubspec sample carets)
#   - .github/ISSUE_TEMPLATE/bug.yml              (status banner version)
#   - .github/ISSUE_TEMPLATE/feature.yml          (status banner version)
#   - .github/ISSUE_TEMPLATE/question.yml         (status banner version)
#
# What it does NOT touch (write these by hand after the bump):
#   - CHANGELOG.md (root + per-package) — release notes are prose
#   - MIGRATING.md — migration narrative is prose
#   - RELEASE.md — process doc, not version-coupled
#
# Editing strategy: line-targeted `sed -E` instead of `yq`. Preserves the
# pubspec layout (blank lines between sections, trailing-comment formatting,
# etc.) byte-for-byte except on the touched lines. Cross-platform (BSD sed
# on macOS + GNU sed on Linux).
#
# Idempotent: re-running with the same target version is a no-op.
#
# Runs `dart tool/release_ledger_check.dart` first and stops, touching
# nothing, while tool/sealed_name_debt.yaml has an entry or a package
# publish.yml ships is not on pub.dev yet.

set -euo pipefail

if [ $# -ne 1 ]; then
  echo "usage: $0 <new-version>" >&2
  echo "  example: $0 0.12.0" >&2
  echo "  example: $0 0.12.0-dev" >&2
  exit 64
fi

NEW="$1"

# Sanity-check the version looks like SemVer (X.Y.Z or X.Y.Z-prerelease).
if ! [[ "$NEW" =~ ^[0-9]+\.[0-9]+\.[0-9]+(-[A-Za-z0-9.]+)?$ ]]; then
  echo "error: '$NEW' does not look like a SemVer (expected X.Y.Z or X.Y.Z-suffix)" >&2
  exit 65
fi

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

# Release readiness of the ledgers the weekly schema bump fills (RELEASE.md
# "Pay down the schema-bump ledgers"). Fails before touching any file when
# tool/sealed_name_debt.yaml still holds a temporary `Or` name or pub.dev
# lacks a package publish.yml ships; otherwise prints the awaiting-example /
# backlog report for the release PR body.
echo "==> Release ledger check"
dart tool/release_ledger_check.dart
echo

# Detect current version from terradart_core (the workspace's "leader" package).
OLD="$(sed -n 's/^version: \(.*\)$/\1/p' packages/terradart_core/pubspec.yaml | head -1)"
if [ -z "$OLD" ]; then
  echo "error: could not detect current version from packages/terradart_core/pubspec.yaml" >&2
  exit 67
fi

if [ "$OLD" = "$NEW" ]; then
  echo "==> Already at $NEW; nothing to do."
  exit 0
fi

# Escape regex metacharacters in OLD (only `.` and `-` are realistic in SemVer).
OLD_RE="$(printf '%s' "$OLD" | sed 's/[.]/\\./g')"

echo "==> Bumping $OLD -> $NEW across the workspace"
echo

# Cross-platform sed -i: GNU uses `-i` (no arg), BSD uses `-i ''` (empty arg).
# Using `-i.bak` + `rm` works on both.
sed_inplace() {
  local script="$1"
  local file="$2"
  sed -E -i.bak "$script" "$file"
  rm -f "${file}.bak"
}

# Use `#` as the sed delimiter throughout — `|` is the ERE alternation
# operator and clashes with the more common `s|...|...|` form.

# 1. `version:` field on the package pubspecs.
echo "  Package versions:"
for pkg in terradart_core terradart_codegen terradart_google terradart_google_beta terradart_appwrite terradart_cloudflare terradart_aws terradart_azure terradart_supabase terradart_time terradart_hcl terradart_migrate terradart_cli; do
  sed_inplace "s#^version: ${OLD_RE}\$#version: ${NEW}#" "packages/$pkg/pubspec.yaml"
  echo "    - packages/$pkg/pubspec.yaml -> $NEW"
done

# 2. Inter-package carets between workspace packages.
#    Matches `  terradart_<name>: ^X.Y.Z` (any indent, end-of-line).
echo "  Inter-package carets:"
sed_inplace "s#^( *terradart_core): \\^${OLD_RE}\$#\\1: ^${NEW}#" packages/terradart_codegen/pubspec.yaml
echo "    - terradart_codegen.dependencies.terradart_core: ^${NEW}"
sed_inplace "s#^( *terradart_(core|google|google_beta|appwrite|cloudflare|aws|azure|supabase|hcl|time)): \\^${OLD_RE}\$#\\1: ^${NEW}#" packages/terradart_migrate/pubspec.yaml
echo "    - terradart_migrate.dependencies.terradart_{core,google,google_beta,appwrite,cloudflare,aws,azure,supabase,hcl,time}: ^${NEW}"
sed_inplace "s#^( *terradart_core): \\^${OLD_RE}\$#\\1: ^${NEW}#" packages/terradart_google/pubspec.yaml
echo "    - terradart_google.dependencies.terradart_core: ^${NEW}"
sed_inplace "s#^( *terradart_codegen): \\^${OLD_RE}\$#\\1: ^${NEW}#" packages/terradart_google/pubspec.yaml
echo "    - terradart_google.dev_dependencies.terradart_codegen: ^${NEW}"
sed_inplace "s#^( *terradart_(core|google)): \\^${OLD_RE}\$#\\1: ^${NEW}#" packages/terradart_google_beta/pubspec.yaml
echo "    - terradart_google_beta.dependencies.terradart_{core,google}: ^${NEW}"
sed_inplace "s#^( *terradart_core): \\^${OLD_RE}\$#\\1: ^${NEW}#" packages/terradart_appwrite/pubspec.yaml
echo "    - terradart_appwrite.dependencies.terradart_core: ^${NEW}"
sed_inplace "s#^( *terradart_core): \\^${OLD_RE}\$#\\1: ^${NEW}#" packages/terradart_cloudflare/pubspec.yaml
echo "    - terradart_cloudflare.dependencies.terradart_core: ^${NEW}"
sed_inplace "s#^( *terradart_core): \\^${OLD_RE}\$#\\1: ^${NEW}#" packages/terradart_aws/pubspec.yaml
echo "    - terradart_aws.dependencies.terradart_core: ^${NEW}"
sed_inplace "s#^( *terradart_core): \\^${OLD_RE}\$#\\1: ^${NEW}#" packages/terradart_azure/pubspec.yaml
echo "    - terradart_azure.dependencies.terradart_core: ^${NEW}"
sed_inplace "s#^( *terradart_cloudflare): \\^${OLD_RE}\$#\\1: ^${NEW}#" packages/terradart_azure/pubspec.yaml
echo "    - terradart_azure.dev_dependencies.terradart_cloudflare: ^${NEW}"
sed_inplace "s#^( *terradart_core): \\^${OLD_RE}\$#\\1: ^${NEW}#" packages/terradart_supabase/pubspec.yaml
echo "    - terradart_supabase.dependencies.terradart_core: ^${NEW}"
sed_inplace "s#^( *terradart_core): \\^${OLD_RE}\$#\\1: ^${NEW}#" packages/terradart_time/pubspec.yaml
echo "    - terradart_time.dependencies.terradart_core: ^${NEW}"
sed_inplace "s#^( *terradart_(hcl|migrate)): \\^${OLD_RE}\$#\\1: ^${NEW}#" packages/terradart_cli/pubspec.yaml
echo "    - terradart_cli.dependencies.terradart_{hcl,migrate}: ^${NEW}"

# 2b. terradart_migrate --version const (lockstep with its pubspec).
echo "  terradart-migrate version const:"
sed_inplace "s#^const String packageVersion = '${OLD_RE}';\$#const String packageVersion = '${NEW}';#" packages/terradart_migrate/lib/src/version.dart
echo "    - packages/terradart_migrate/lib/src/version.dart -> $NEW"

# 2c. terradart CLI version const, the agent skill marker it bundles (then
#     the hash and the bundled copy: tool/sync_bundled_skill.dart --fix), and
#     the `npx skills add ...#v<version>` lines pinned to the release tag.
echo "  terradart CLI version + bundled agent skill:"
sed_inplace "s#^const String cliVersion = '${OLD_RE}';\$#const String cliVersion = '${NEW}';#" packages/terradart_cli/lib/src/version.dart
echo "    - packages/terradart_cli/lib/src/version.dart -> $NEW"
sed_inplace "s#^(  terradart-version: )\"${OLD_RE}\"\$#\\1\"${NEW}\"#" skills/terradart/SKILL.md
dart tool/sync_bundled_skill.dart --fix
echo "    - skills/terradart/SKILL.md + packages/terradart_cli/lib/src/assets/skill_md.g.dart -> $NEW"
NPX_SKILL_DOCS=(README.md packages/terradart_cli/README.md website/src/content/docs/docs/cli.md website/src/content/docs/docs/start/ai-agent.md)
for f in "${NPX_SKILL_DOCS[@]}"; do
  [ -f "$f" ] || continue
  sed_inplace "s#(nozomi-koborinai/terradart)\\#v${OLD_RE}([^0-9A-Za-z.-]|\$)#\\1\\#v${NEW}\\2#g" "$f"
  echo "    - $f (npx skills add ...#v$NEW)"
done

# 3. Every example pubspec: terradart_* carets.
STACK_CARET_SED="s#^( *terradart_(core|google|google_beta|appwrite|cloudflare|aws|azure|supabase|time)): \\^${OLD_RE}\$#\\1: ^${NEW}#"
echo "  Example pubspecs:"
EXAMPLE_COUNT=0
for f in examples/*/pubspec.yaml; do
  sed_inplace "$STACK_CARET_SED" "$f"
  EXAMPLE_COUNT=$((EXAMPLE_COUNT + 1))
done
echo "    - bumped $EXAMPLE_COUNT examples to terradart_{core,google,google_beta,appwrite,cloudflare,aws,azure,supabase,time}: ^$NEW"

# 3b. Cookbook recipe pubspecs (workspace members under cookbook/, one or two
#     levels deep — e.g. cookbook/single-project-app/ and
#     cookbook/lunch-concierge/infra/). Not every recipe depends on
#     terradart_core/terradart_google (e.g. lunch-concierge/shared,server are
#     Genkit-only), so the sed is a harmless no-op on those.
echo "  Cookbook recipe pubspecs:"
COOKBOOK_COUNT=0
for f in cookbook/*/pubspec.yaml cookbook/*/*/pubspec.yaml; do
  [ -f "$f" ] || continue
  sed_inplace "$STACK_CARET_SED" "$f"
  COOKBOOK_COUNT=$((COOKBOOK_COUNT + 1))
done
echo "    - scanned $COOKBOOK_COUNT cookbook pubspecs for terradart_{core,google,google_beta,appwrite,cloudflare,aws,azure,supabase,time}: ^$NEW"

# Extract old/new minor for plain x.y.x-style references (e.g. "0.13.x").
OLD_MINOR="$(printf '%s' "$OLD" | sed 's/\.[^.]*$//')"
NEW_MINOR="$(printf '%s' "$NEW" | sed 's/\.[^.]*$//')"
OLD_MINOR_RE="$(printf '%s' "$OLD_MINOR" | sed 's/[.]/\\./g')"

# Copy-paste pins in docs are the minor-line caret ^X.Y.0 — the form
# `dart pub get` accepts that takes every patch of the line. Patch bumps leave
# them alone; minor bumps move them. A legacy ^X.Y.x pin (pub rejects it) is
# rewritten to the valid form on the way.
DOC_CARET_SED="s#\\^${OLD_MINOR_RE}\\.(0|x)([^0-9A-Za-z.-]|\$)#^${NEW_MINOR}.0\\2#g"

# 4. Additional doc/template files that reference the minor line.
#    Pattern set per file (only the version token is replaced; surrounding
#    text is left intact so prose stays correct):
#
#   CONTRIBUTING.md  — "X.Y.x today" + "^X.Y.0" caret
#   SECURITY.md      — "^X.Y.0" pin + table rows "**X.Y.x**"
#   website pages    — "**X.Y.x** line" + "^X.Y.0" pins + "X.Y.x (current)"
#   ISSUE_TEMPLATE   — "**X.Y.x** today" in markdown value
echo "  Additional doc/template files:"

# CONTRIBUTING.md: replace ^X.Y.0 and "X.Y.x today" labels.
if [ -f CONTRIBUTING.md ]; then
  sed_inplace "$DOC_CARET_SED" CONTRIBUTING.md
  sed_inplace "s#${OLD_MINOR_RE}\\.x today#${NEW_MINOR}.x today#g" CONTRIBUTING.md
  echo "    - CONTRIBUTING.md"
fi

# SECURITY.md: replace ^X.Y.0 pin and **X.Y.x** table cells and "X.Y.x" upgrade references.
if [ -f SECURITY.md ]; then
  sed_inplace "$DOC_CARET_SED" SECURITY.md
  sed_inplace "s#\\*\\*${OLD_MINOR_RE}\\.x\\*\\*#**${NEW_MINOR}.x**#g" SECURITY.md
  sed_inplace "s#${OLD_MINOR_RE}\\.x; see#${NEW_MINOR}.x; see#g" SECURITY.md
  echo "    - SECURITY.md"
fi

# website pages: "**X.Y.x** line", "^X.Y.0" pins, "X.Y.x (current)" phase row.
for site_md in website/src/content/docs/docs/getting-started.mdx \
               website/src/content/docs/docs/index.md \
               website/src/content/docs/docs/status.md; do
  if [ -f "$site_md" ]; then
    sed_inplace "s#\\*\\*${OLD_MINOR_RE}\\.x\\*\\* line#**${NEW_MINOR}.x** line#g" "$site_md"
    sed_inplace "$DOC_CARET_SED" "$site_md"
    sed_inplace "s#${OLD_MINOR_RE}\\.x \\(current\\)#${NEW_MINOR}.x (current)#g" "$site_md"
    echo "    - $site_md"
  fi
done

# ISSUE_TEMPLATE ymls: "**X.Y.x** today".
for tpl in .github/ISSUE_TEMPLATE/bug.yml \
           .github/ISSUE_TEMPLATE/feature.yml \
           .github/ISSUE_TEMPLATE/question.yml; do
  if [ -f "$tpl" ]; then
    sed_inplace "s#\\*\\*${OLD_MINOR_RE}\\.x\\*\\* today#**${NEW_MINOR}.x** today#g" "$tpl"
    echo "    - $tpl"
  fi
done

# Minor-line caret samples + status banner: the pubspec samples, the
# `dart install` lines and the "Pin `^X.Y.0`" prose in the
# READMEs, the website and the codegen example.
echo "  Minor-line (^X.Y.0) caret samples + banner:"
for f in README.md \
         website/src/content/docs/docs/getting-started.mdx \
         website/src/content/docs/docs/providers/*.md \
         packages/terradart_core/README.md \
         packages/terradart_google/README.md \
         packages/terradart_google_beta/README.md \
         packages/terradart_appwrite/README.md \
         packages/terradart_cloudflare/README.md \
         packages/terradart_aws/README.md \
         packages/terradart_azure/README.md \
         packages/terradart_supabase/README.md \
         packages/terradart_time/README.md \
         packages/terradart_codegen/README.md \
         packages/terradart_codegen/example/main.dart; do
  [ -f "$f" ] || continue
  sed_inplace "$DOC_CARET_SED" "$f"
  sed_inplace "s#pre-1\\.0 \\(${OLD_MINOR_RE}\\.x\\)#pre-1.0 (${NEW_MINOR}.x)#g" "$f"
  echo "    - $f"
done

echo

# 4c. Blanket bare-minor sweep for the pages `tool/check_docs_consistency.dart`
#     strictly scans for ANY stale `0.NN.x` token (its regex has no notion of
#     "today" / "line" / "(current)" — it just flags every bare minor token
#     that doesn't match the current one). The passes above only chase known
#     phrase templates and have already missed new prose once (e.g. "as of
#     0.NN.x" in CONTRIBUTING.md); replacing the literal substring everywhere
#     in exactly the checker's file set closes that whole class of miss.
#     SECURITY.md and MIGRATING.md are deliberately excluded — both carry
#     legitimate historical `0.NN.x` references the checker itself exempts.
echo "  Blanket bare-minor sweep (check_docs_consistency.dart's file set):"
for f in README.md \
         CONTRIBUTING.md \
         website/src/content/docs/docs/index.md \
         website/src/content/docs/docs/status.md \
         website/src/content/docs/docs/getting-started.mdx \
         website/src/content/docs/docs/why-terradart.md \
         website/src/content/docs/docs/how-it-works.mdx \
         website/src/content/docs/docs/how-its-built.mdx \
         website/src/content/docs/docs/providers/*.md \
         cookbook/*/README.md; do
  [ -f "$f" ] || continue
  sed_inplace "$DOC_CARET_SED" "$f"
  sed_inplace "s#${OLD_MINOR_RE}\\.x#${NEW_MINOR}.x#g" "$f"
  echo "    - $f"
done

echo

# 5. Verify no stale OLD carets / version lines remain in the scoped files.
echo "==> Verifying no stale '$OLD' references remain"
set +e
STALE=$(
  grep -nE "^version: ${OLD_RE}\$" packages/*/pubspec.yaml 2>/dev/null
  grep -nE "terradart_(core|codegen|google|google_beta|appwrite|cloudflare|aws|azure|supabase|time|hcl|migrate): \\^${OLD_RE}([^0-9A-Za-z.-]|\$)" \
    packages/*/pubspec.yaml examples/*/pubspec.yaml \
    cookbook/*/pubspec.yaml cookbook/*/*/pubspec.yaml 2>/dev/null
  grep -nE "packageVersion = '${OLD_RE}'" packages/terradart_migrate/lib/src/version.dart 2>/dev/null
  grep -nE "cliVersion = '${OLD_RE}'" packages/terradart_cli/lib/src/version.dart 2>/dev/null
  grep -nE "terradart-version: \"${OLD_RE}\"" skills/terradart/SKILL.md 2>/dev/null
  grep -nE "nozomi-koborinai/terradart#v${OLD_RE}([^0-9A-Za-z.-]|\$)" "${NPX_SKILL_DOCS[@]}" 2>/dev/null
  if [ "$OLD_MINOR" != "$NEW_MINOR" ]; then
    grep -nE "\\^${OLD_MINOR_RE}\\.(0|x)([^0-9A-Za-z.-]|\$)" \
      CONTRIBUTING.md SECURITY.md 2>/dev/null
    grep -nE "\\*\\*${OLD_MINOR_RE}\\.x\\*\\* (today|\\()" \
      CONTRIBUTING.md SECURITY.md \
      .github/ISSUE_TEMPLATE/bug.yml \
      .github/ISSUE_TEMPLATE/feature.yml \
      .github/ISSUE_TEMPLATE/question.yml 2>/dev/null
    grep -nE "\\*\\*${OLD_MINOR_RE}\\.x\\*\\* line" \
      website/src/content/docs/docs/getting-started.mdx 2>/dev/null
    grep -nE "\\^${OLD_MINOR_RE}\\.(0|x)([^0-9A-Za-z.-]|\$)" \
      README.md website/src/content/docs/docs/getting-started.mdx \
      website/src/content/docs/docs/index.md \
      website/src/content/docs/docs/status.md \
      website/src/content/docs/docs/why-terradart.md \
      website/src/content/docs/docs/how-it-works.mdx \
      website/src/content/docs/docs/how-its-built.mdx \
      website/src/content/docs/docs/providers/*.md \
      cookbook/*/README.md \
      packages/terradart_codegen/example/main.dart \
      packages/terradart_core/README.md \
      packages/terradart_google/README.md \
      packages/terradart_google_beta/README.md \
      packages/terradart_appwrite/README.md \
      packages/terradart_cloudflare/README.md \
      packages/terradart_aws/README.md \
      packages/terradart_azure/README.md \
      packages/terradart_supabase/README.md \
      packages/terradart_time/README.md \
      packages/terradart_codegen/README.md 2>/dev/null
    grep -nE "pre-1\\.0 \\(${OLD_MINOR_RE}\\.x\\)" README.md 2>/dev/null
    grep -nE "\\b${OLD_MINOR_RE}\\.x\\b" \
      README.md CONTRIBUTING.md \
      website/src/content/docs/docs/index.md \
      website/src/content/docs/docs/status.md \
      website/src/content/docs/docs/getting-started.mdx \
      website/src/content/docs/docs/why-terradart.md \
      website/src/content/docs/docs/how-it-works.mdx \
      website/src/content/docs/docs/how-its-built.mdx \
      website/src/content/docs/docs/providers/*.md \
      cookbook/*/README.md 2>/dev/null
  fi
)
set -e

if [ -n "$STALE" ]; then
  echo "ERROR: stale '$OLD' references still present:" >&2
  echo "$STALE" >&2
  exit 1
fi

echo "==> Lockstep bump complete: $OLD -> $NEW"
echo
echo "Next:"
echo "  1. Update CHANGELOG.md (root + package changelogs) by hand — release notes are prose."
echo "  2. If breaking, rename the MIGRATING.md '## Unreleased' section to '## ${OLD%.*}.x → $NEW' (RELEASE.md)."
echo "  3. dart pub get && dart analyze packages/terradart_core packages/terradart_codegen packages/terradart_google"
echo "  4. git diff --stat   # review the bump"
echo "  5. Commit + push, open release PR with the release ledger report (printed above) in its body."
