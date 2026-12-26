# Release Checklist

terradart bumps every workspace package in lockstep (`tool/bump_version.sh`); all share the same version. The pub.dev publish workflow (`publish.yml`) publishes the hosted packages in phases: `terradart_core` and `terradart_hcl`, `terradart_codegen`, `terradart_time`, `terradart_google`, `terradart_google_beta`, `terradart_appwrite`, `terradart_cloudflare`, `terradart_aws`, `terradart_azure`, `terradart_supabase`, `terradart_migrate`, and last `terradart_cli`, whose `terradart` command users install with `dart install terradart_cli`.

## Pre-flight (local)

- [ ] **Pay down the schema-bump ledgers.** No scheduled agent pays them down; release preparation does. The weekly schema bump merges with placeholders a human still owes, and this check reports them (`tool/bump_version.sh` runs it first):

  ```bash
  dart tool/release_ledger_check.dart            # since the last v* tag
  dart tool/release_ledger_check.dart --since v0.X.W
  ```

  - `tool/sealed_name_debt.yaml` must be empty — the check fails otherwise, and so does the bump. A temporary `Or` name must not ship: once it is published, renaming it is a breaking change. Name each group with a `sealedNames` entry in its override and re-run `terradart-codegen wrap`.
  - Every package `publish.yml` ships must be on pub.dev — the check fails otherwise, and so does the bump. Publish a new package by hand first ([Initial publish](#initial-publish-before-the-release)).
  - `awaiting-example:` lines in `tool/example_debt.yaml` and entries in `tool/curation_backlog.yaml` are reported with the ones new since the last tag. Pay them down first (a Wave, or an example backfill) or accept them explicitly by pasting the report into the release PR body. Normal PR CI never fails on a non-empty backlog.
  - `awaiting-review:` lines in `tool/reference_debt.yaml` are string inputs a schema bump added that are named after a factory of their service. Type each in `tool/reference_targets.yaml`, or replace the line with the reason it stays a string.
- [ ] Bump every pubspec to the target version with a single command:

  ```bash
  tool/bump_version.sh 0.X.Y
  ```

  This updates all 13 package pubspecs, the `terradart-migrate --version` const, their inter-package carets, the example pubspec carets, and the README + website pubspec samples in one shot. Idempotent: re-running with the same version is a no-op. Run `git diff --stat` afterwards to review.
- [ ] Add `## <version> - YYYY-MM-DD` entry to root `CHANGELOG.md` and to each package `CHANGELOG.md` file. Release notes are prose — the bump script intentionally does not generate them.
- [ ] If the release is breaking, rename the `## Unreleased` section of `MIGRATING.md` to `## 0.W.x → 0.X.Y`, where `0.W` is the previous release series, under the single `# Migrating terradart` title (`## 0.35.x → 0.36.0`). `tool/migrating_cells_test.dart` checks the top section under either heading, and compiles its Before cells against the newest `0.W` release on pub.dev. A package with no `0.W` release has no upgrading user, so the section has no row about it.
- [ ] Commit the bump + CHANGELOG + MIGRATING.md updates to a feature branch and open a release PR whose body carries the release ledger report.
- [ ] Merge the release PR, then run the check before the tag on `main`:

  ```bash
  dart tool/release_preflight.dart 0.X.Y
  ```

  It checks CI on `main`, the ledgers, the versions, the CHANGELOG entries and the `MIGRATING.md` heading, and runs the publish dry-run and pana (full marks required) on every package. Fix each `UNMET` item before you tag. `--fast` skips the publish dry-run and pana, which take most of the time, and counts them as not met.

  Run it on the release branch as well, to find a dry-run or pana problem before the merge. Only its `Checkout` item stays unmet there.

## Publish (preferred: tag-driven via `publish.yml`)

When everything is met, the pre-flight prints these two commands with the commit it checked. The tag needs no message: neither `publish.yml` nor the release tools read one.

```bash
git tag v0.X.Y <commit>
git push origin v0.X.Y
```

Watch `publish.yml` on GitHub Actions. The workflow ships the 13 packages in 6 phases via `.github/actions/publish-package`; every phase with upstream dependencies waits 5 minutes for pub.dev index propagation first:

1. **`publish-no-deps`** (`terradart_core`) and **`publish-hcl`** (`terradart_hcl`) in parallel — neither has `terradart_*` dependencies (`terradart_hcl` has a job of its own so a failure there holds back only `terradart_migrate`).
2. **`publish-codegen`** (`terradart_codegen`), **`publish-time`** (`terradart_time`), **`publish-appwrite`** (`terradart_appwrite`), **`publish-cloudflare`** (`terradart_cloudflare`), **`publish-aws`** (`terradart_aws`), and **`publish-supabase`** (`terradart_supabase`) in parallel — all depend only on `terradart_core`.
3. **`publish-google`** (`terradart_google`, depends on `terradart_core` and dev-depends on `terradart_codegen`, waiting on `publish-codegen` and `publish-time`) and **`publish-azure`** (`terradart_azure`, depends on `terradart_core` and dev-depends on `terradart_cloudflare`, waiting on `publish-cloudflare`) in parallel.
4. **`publish-google-beta`** (`terradart_google_beta`, depends on `terradart_core` and `terradart_google`, whose GA types its reference inputs name).
5. **`publish-migrate`** (`terradart_migrate`, depends on `terradart_hcl`, `terradart_time`, and every provider package).
6. **`publish-cli`** (`terradart_cli`, depends on `terradart_hcl` and `terradart_migrate`, which `terradart migrate` calls).

`prepare_publish.sh` runs in CI and:

- Verifies `pubspec.yaml` version matches the tag (fails fast if not bumped — this is the guard that caught the premature v0.11.0 tag attempt on 2026-05-23).
- Verifies `CHANGELOG.md` has an entry for the version.
- Strips `publish_to: none` and `resolution: workspace` (pub.dev does not recognise workspace mode).

## Initial publish (before the release)

pub.dev's OIDC trusted publisher only works for **previously published** packages, so the tag run cannot create one. Publish a new package by hand before you prepare the release: `dart tool/release_ledger_check.dart`, and with it `tool/bump_version.sh`, fails until pub.dev has it.

`terradart_supabase` was the last package to take these steps, at 0.39.0, so all 13 packages now have automated publishing.

`dart tool/release_preflight.dart 0.X.Y`, with the version you are about to release, prints the steps for each package that pub.dev lacks: the commit to publish from, the commands to run, and the trusted publisher to set up.

If the tag went out first, the new package's job fails, and `publish-migrate` and `publish-cli` wait for it. Run the same command: it then prints the steps from the tag, and how to re-run the failed jobs afterwards.

Subsequent releases use the tag-driven flow above.

## Manual recovery (`publish.yml` partially failed)

If a phase succeeds for some packages but fails for the next (e.g. `publish-codegen` failed but `publish-no-deps` already shipped `terradart_core`), run `dart tool/release_preflight.dart 0.X.Y` again. It names the packages that pub.dev lacks, and prints the commands that show the error and re-run the failed jobs of the run the tag started. `skip_if_published.sh` skips each package that pub.dev already has at this version, so no version bump is needed.

A re-run uses the tagged commit again. Only when that commit itself is wrong (CHANGELOG, version, lib naming, etc.), fix it on `main` and release the next version: pub.dev rejects re-publishing an existing one, and `tool/bump_version.sh` keeps the packages in lockstep. Do not start `publish.yml` by hand: it checks out the ref you pick, not the tag.

## Post-flight

- [ ] All 13 listings on pub.dev show the correct version
- [ ] GitHub Release created, with the notes the tool writes and only the version as its title:

  ```bash
  dart tool/release_notes.dart 0.X.Y > notes.md
  gh release create v0.X.Y --title v0.X.Y --notes-file notes.md
  ```

- [ ] Verified publisher badge appears on all 13 pub.dev pages
- [ ] `terradart` install verified on a clean machine: `dart install terradart_cli && terradart migrate --version`, then one real tree migrates and plans with *No changes* per [Migrating from HCL](https://terradart.dev/docs/migrate-from-hcl/)
- [ ] No doc still calls a package this release first published unpublished. Search with `rg -n -i 'not on pub\.dev|unpublished|not in the published|arrives in the next release|until its first publish' website/src/content/docs/docs README.md packages/*/README.md skills/` and fix every hit about that package in a docs PR. Leave historical upgrade sections as written.
