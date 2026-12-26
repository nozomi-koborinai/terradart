---
title: Status & versioning
description: Alpha, beta, and 1.0, and how Terradart versions releases.
---

Terradart is in **beta** on the **0.40.x** line. The API shape is settled, and breaking changes land only on minor bumps. Pin `^0.40.0` on [pub.dev](https://pub.dev/packages/terradart_core), take patch releases freely, and read [MIGRATING.md](https://github.com/nozomi-koborinai/terradart/blob/main/MIGRATING.md) before every minor bump.

## Release phases

| Phase | Version line | What we promise |
| --- | --- | --- |
| **Alpha** | before 0.40.0 | Early adoption while user feedback shaped the API. |
| **Beta** | 0.40.x (current) | The API shape is settled and CI checks the [beta criteria](#beta-criteria). No breaking changes within a minor (`^0.N.x`); breaking changes land only on minor bumps with a `MIGRATING.md` section. |
| **1.0.0** | TBD | Stable SemVer for `terradart_core`, every provider package (`terradart_google`, `terradart_google_beta`, `terradart_aws`, `terradart_azure`, `terradart_cloudflare`, `terradart_appwrite`, `terradart_supabase`, `terradart_time`), and `terradart_cli`. `terradart_codegen`, `terradart_migrate`, and `terradart_hcl` stay outside the promise. |

## Versioning & upgrade policy

- **Patch releases (`0.N.x` → `0.N.y`):** safe to take — no intentional breaking changes to the public Dart API or emitted Terraform JSON for `terradart_core`, the provider packages, or `terradart_cli`.
- **Minor releases (`0.N.x` → `0.M.x`):** breaking changes are allowed only with a [MIGRATING.md](https://github.com/nozomi-koborinai/terradart/blob/main/MIGRATING.md) section (summarized on [Upgrading](/docs/upgrading/)). Adding new curated factories is additive; renaming or removing one counts as breaking.
- **Supported surfaces:** use hosted `^0.40.0` carets on [pub.dev](https://pub.dev/packages/terradart_core) (not legacy `0.x.y-dev` tags). Only the curated surfaces are supported: GA `hashicorp/google` in `terradart_google`, beta-only Google types in `terradart_google_beta` (99 resource factories), and full catalogs at their pinned provider versions in `terradart_aws`, `terradart_azure`, `terradart_cloudflare`, `terradart_appwrite`, and `terradart_supabase`.

## Beta criteria

Beta marks a settled API shape across every provider package. 0.40.0 is the first release that meets these six criteria, and CI checks them on every pull request:

- [x] **Exclusive choices are sealed types.** Mutually exclusive Terraform blocks are modeled as one sealed argument named for the concept (unless an override explicitly leaves a group unsealed with a reason), so conflicting options fail to compile.
- [x] **Resource references and outputs are typed.** An input that the provider's docs or tests confirm takes one resource accepts that resource's `RefTo<R>`, and computed attributes are typed getters. [Some reference inputs still take a string](#reference-inputs-that-still-take-a-string).
- [x] **Fixed value sets are enums.** A value set that the provider schema, Magic Modules, Google API Discovery or a provider validator states is an enum. The exceptions are a few nested blocks that take a raw map, such as the inline `rule` of `AwsWafv2WebAcl`, and one block that no argument takes yet: `disks` in the instance flexibility policy of `GoogleComputeRegionInstanceGroupManager`. A set that only prose describes is an enum where a review confirmed it, and a string otherwise.
- [x] **Short, unique type names.** Generated types avoid redundant prefixes and never collide across provider packages.
- [x] **Round-trip HCL migration.** `terradart migrate` covers every public provider factory and round-trips every quickstart and per-lane shape fixture to identical Terraform JSON; blocks it cannot translate stay verbatim in a leftover sidecar.
- [x] **Verified documentation.** Dart code blocks in the README, guides, agent skill, and package docs (outside maintainer tooling and skipped external-package examples) compile against the current API in CI, alongside checks for removed symbols, doc consistency, and synced argument rules.

### Reference inputs that still take a string

About 620 inputs are named after another resource of their service but take a `TfArg<String>`, not a `RefTo<R>`. Most of them accept several resource types or a free value, or need a value that the resource does not export. For a few, no provider doc or test shows which attribute they take. For example, `group` on `AwsIamGroupPolicy` takes the `name` of the `AwsIamGroup`, and the compiler does not check that the name comes from a group.

[`tool/reference_debt.yaml`](https://github.com/nozomi-koborinai/terradart/blob/main/tool/reference_debt.yaml) lists each input with its reason. The check that fills the list goes by the input's name, so an input whose name does not match a resource can be missing from it. Typing one later is a breaking change, so it waits for a minor release and gets a `MIGRATING.md` entry.

Maintainer-side test suites, `terraform validate` gates, and debt ledgers are documented in [How Terradart is built](/docs/how-its-built/).

## Toward 1.0.0

1.0.0 follows once two consecutive minor releases ship with no breaking changes and no new `MIGRATING.md` section (including schema bumps that remove a provider type). A minor release that introduces a breaking change resets that count. Stable SemVer then covers the packages listed in [Release phases](#release-phases).

[Upgrading](/docs/upgrading/) summarizes the current minor; [MIGRATING.md](https://github.com/nozomi-koborinai/terradart/blob/main/MIGRATING.md) keeps the full history.

## What pre-1.0 does *not* mean

- **Not** a freeze on new curated factories.
- **Not** [constructs or composite frameworks](https://github.com/nozomi-koborinai/terradart#non-goals).
- **Not** SemVer until 1.0.0.
- **Not** on-demand generation of arbitrary `google_*` bindings outside the curated surface.

## Reporting issues

Use the [bug or question template](https://github.com/nozomi-koborinai/terradart/issues/new/choose) on GitHub.
