# Magic Modules fixture provenance

The `google_*.yaml` files in this directory are **verbatim, byte-for-byte
copies** of mmv1 resource definitions from
[GoogleCloudPlatform/magic-modules](https://github.com/GoogleCloudPlatform/magic-modules),
which is licensed under the Apache License 2.0 — the same license as this
repository (see the root `LICENSE`). They are Copyright Google LLC, and each
file retains its original license header. No modifications are made on sync:
`tool/sync_mm_yaml.dart` writes the fetched bytes as-is.

- **Per-file upstream URLs** live in the manifest,
  [`tool/mm_yaml_sources.yaml`](../../../../../../../tool/mm_yaml_sources.yaml).
- A manifest row that says `upstream: null` covers a resource that is
  handwritten in terraform-provider-google. It has **no mmv1 counterpart**, so
  there is no file for it here.
- Drift against upstream is audited by
  `tool/check_google_mm_fingerprint.dart` and refreshed by the weekly
  schema-bump workflow.
