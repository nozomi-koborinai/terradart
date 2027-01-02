# Changelog

## 0.40.1 - 2027-01-02

- No API changes and no provider pin moves. Requires `terradart_core` 0.40.1, whose synth issues `terradart --json` lists in `error.issues`.

## 0.40.0 - 2026-12-26

- First beta release. No API changes and no provider pin moves.

## 0.39.0 - 2026-12-24

- No API changes. Lockstep release with the provider updates of `terradart_aws`, `terradart_azure`, `terradart_cloudflare` and `terradart_appwrite`. No provider pin moves.

## 0.38.1 - 2026-11-28

- No API changes from 0.38.0. Lockstep recovery release that publishes all twelve packages together. The 0.38.0 publish workflow stopped in Phase 3, so only `terradart_core`, `terradart_hcl`, `terradart_codegen` and `terradart_time` reached pub.dev at 0.38.0. The workflow now verifies each provider package with the wrap gate that PR CI runs ([#1036](https://github.com/nozomi-koborinai/terradart/pull/1036)).

## 0.38.0 - 2026-11-28

- `TimeSleep` waits after create, before destroy, or both: `createDuration` is optional, and a sleep with neither duration throws an `ArgumentError`. It gains `tfType`, `ref`, and the `id`, `createDuration`, `destroyDuration`, and `triggers` getters.
- `kTimeProviderSource` names the `hashicorp/time` source.

## 0.37.0 - 2026-11-23

- **Breaking:** requires Dart 3.12 (`sdk: ^3.12.0`, was `^3.10.0`). See [MIGRATING.md](../../MIGRATING.md#dart-312-is-the-minimum-sdk).
- No API changes; no provider pin moves.

## 0.36.0 - 2026-11-01

- No API changes. Lockstep release with the first `terradart_azure` and the typed enums and sealed arguments of the provider packages; no provider pin moves.

## 0.35.0 - 2026-10-03

- No API changes. Lockstep release with the `terradart` command's `--json` output, fixed exit codes, `--no-input`, `--dry-run`, `terradart help <topic>` and bundled agent skill; no provider pin moves.

## 0.34.0 - 2026-10-03

- No API changes. Lockstep release with the `terradart` command's `init`, `validate` and `state migrate`; no provider pin moves.

## 0.33.0 - 2026-10-02

- No API changes. Lockstep release with the new `terradart_cli` package (the `terradart` command); no provider pin moves.

## 0.32.1 - 2026-10-02

- No API changes. Republishes the 0.32.0 workspace so `terradart_appwrite`, `terradart_cloudflare`, `terradart_aws` and `terradart_migrate` reach pub.dev; the 0.32.0 publish workflow stopped them at a wrapper-count check that also counted hand-written files, and now counts only generated wrappers ([#877](https://github.com/nozomi-koborinai/terradart/pull/877)).

## 0.32.0 - 2026-10-02

- `terradart_time.dart` re-exports `terradart_core`. See [MIGRATING.md](../../MIGRATING.md#fewer-imports).
- `TimeSleep` takes `provider:`, the registered `TimeProvider` instance (an aliased `TimeProvider(alias: ...)` from `addProvider`). See [MIGRATING.md](../../MIGRATING.md#providers-are-instances).
- **Breaking:** `TimeSleep` takes its local name as the first positional argument: `TimeSleep('wait', createDuration: ...)`.

## 0.31.0 - 2026-10-01

- **Breaking** — requires Dart 3.10 (`sdk: ^3.10.0`, was `^3.6.0`).
- pub.dev: add `example/main.dart` (a `TimeSleep` synthesized to Terraform JSON) and dartdoc on the `TimeProvider` and `TimeSleep` constructors. No API changes.

## 0.30.0 - 2026-09-28

Lockstep release. No `terradart_time` API changes.

## 0.29.0 - 2026-09-27

Initial package. `TimeProvider` and `TimeSleep` move here from `terradart_google` (`package:terradart_google/time.dart` is gone) so a stack on any provider package can use the `hashicorp/time` wait without depending on `terradart_google`. See [MIGRATING.md](../../MIGRATING.md).

- `kTimeProviderVersionConstraint` — the `hashicorp/time` pin (`~> 0.12`) `TimeProvider` emits, exported so `terradart-migrate` reads it instead of repeating it.
