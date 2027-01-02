# Changelog

## 0.40.1 - 2027-01-02

- No API changes. Lockstep release with `terradart_core` and `terradart_cli` 0.40.1.

## 0.40.0 - 2026-12-26

- First beta release. No API changes.

## 0.39.0 - 2026-12-24

- No API changes. Lockstep release with the provider updates of `terradart_aws`, `terradart_azure`, `terradart_cloudflare` and `terradart_appwrite`.

## 0.38.1 - 2026-11-28

- No API changes from 0.38.0. Lockstep recovery release that publishes all twelve packages together. The 0.38.0 publish workflow stopped in Phase 3, so only `terradart_core`, `terradart_hcl`, `terradart_codegen` and `terradart_time` reached pub.dev at 0.38.0. The workflow now verifies each provider package with the wrap gate that PR CI runs ([#1036](https://github.com/nozomi-koborinai/terradart/pull/1036)).

## 0.38.0 - 2026-11-28

- No API changes. Lockstep release with the pre-beta API changes of `terradart_core`, `terradart_cli` and the provider packages.

## 0.37.0 - 2026-11-23

- **Breaking:** requires Dart 3.12 (`sdk: ^3.12.0`, was `^3.10.0`). See [MIGRATING.md](../../MIGRATING.md#dart-312-is-the-minimum-sdk).
- No API changes.

## 0.36.0 - 2026-11-01

- No API changes. Lockstep release with the first `terradart_azure` and the typed enums and sealed arguments of the provider packages.

## 0.35.0 - 2026-10-03

- No API changes. Lockstep release with the `terradart` command's `--json` output, fixed exit codes, `--no-input`, `--dry-run`, `terradart help <topic>` and bundled agent skill.

## 0.34.0 - 2026-10-03

- No API changes. Lockstep release with the `terradart` command's `init`, `validate` and `state migrate`.

## 0.33.0 - 2026-10-02

- No API changes. Lockstep release with the new `terradart_cli` package (the `terradart` command), whose `terradart migrate` reads existing Terraform through this package.

## 0.32.1 - 2026-10-02

- No API changes. Republishes the 0.32.0 workspace so `terradart_appwrite`, `terradart_cloudflare`, `terradart_aws` and `terradart_migrate` reach pub.dev; the 0.32.0 publish workflow stopped them at a wrapper-count check that also counted hand-written files, and now counts only generated wrappers ([#877](https://github.com/nozomi-koborinai/terradart/pull/877)).

## 0.32.0 - 2026-10-02

- Object keys may be dotted identifiers (`providers = { google.eu = google.eu }`). A quoted key (`"aws.west"`) is unchanged. `HclWriter` writes a dotted identifier key unquoted.

## 0.31.0 - 2026-10-01

- pub.dev: add `example/main.dart` (parse a module, walk its resources, write a block back) and dartdoc on every public member. No API changes.

## 0.30.0 - 2026-09-28

First release on pub.dev, published beside `terradart_migrate` (which reads Terraform through it). No `terradart_hcl` API changes.

## 0.29.0 - 2026-09-27

Lockstep release. No `terradart_hcl` API changes.

## 0.28.1 - 2026-09-13

Lockstep release with `terradart_migrate` 0.28.1 (passthrough emission fix — a bare `Map` / `List` parameter no longer comes out as `TfArg.literal`). No `terradart_hcl` API changes.

## 0.28.0 - 2026-09-13

Initial package (issue #657, part of the `terradart-migrate` epic #80).

- `parseHcl` — HCL native-syntax parser: blocks with ordered, repeatable
  entries, attributes, one-line blocks, quoted-string and heredoc templates
  (`${}` interpolations, `%{}` directives, `<<-` flush indentation), comments
  kept on the entries they precede, and a source range on every node.
- Shallow expressions: literals, tuples, objects, traversals and templates
  are parsed exactly; every other expression (function calls, operators,
  conditionals, `for`, splats) is kept verbatim as `RawExpr` with balanced
  brackets.
- `decodeTfJson` — Terraform JSON syntax (`*.tf.json`) decoder producing the
  same `HclFile` shape.
- `TfModule` — the Terraform module model (terraform settings, providers,
  variables, locals, outputs, resources, data sources, module calls, opaque
  blocks) built from either front-end; `loadTfModule` reads a directory.
- `HclWriter` — serializes files and expressions back to HCL, preserving
  block order and repeats.
