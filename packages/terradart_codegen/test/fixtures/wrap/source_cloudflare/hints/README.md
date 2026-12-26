# Provider enum hints — cloudflare/terraform-provider-cloudflare

One file per resource type: the enum value sets the provider's Go source
enforces (`stringvalidator.OneOf` / `OneOfCaseInsensitive` in the resource and
data source schemas under `internal/services/`, and the `switch` over an
attribute in `Create` whose `default:` is an error), as a Magic Modules YAML subset
(`properties[].api_name` / `enum_values`). `terradart wrap
--provider-enums` merges them into the schema IR (top-level attributes)
and the nested helper types. `provider_version` must match
`../provider_version.txt`; `wrap` fails otherwise.

`exactly_one_of_groups` lists the input sets the provider requires
exactly one of (`<kind>validator.ExactlyOneOf` on an attribute or
`resourcevalidator.ExactlyOneOf` in `ConfigValidators`, or an
`AtLeastOneOf` set whose members all pairwise `ConflictsWith` /
`Conflicting`, or the `account_id` / `zone_id` pair that `Create` or
`Read` branches on), as dotted paths that share one parent block; `wrap`
turns each into a required sealed type. `at_most_one_of_groups` lists
the other sets of one block's inputs that pairwise `ConflictsWith` /
`Conflicting` (and conflict with nothing else): the provider accepts
none of them, so `wrap` turns each into a nullable sealed type. A
conflict neither expresses is listed on stdout.

Never hand-edit. Re-extract at the fixture's pin with:

```bash
dart tool/extract_provider_hints.dart \
  --repo=cloudflare/terraform-provider-cloudflare \
  --version="$(cat packages/terradart_codegen/test/fixtures/wrap/source_cloudflare/provider_version.txt)" \
  --schema-dir=packages/terradart_codegen/test/fixtures/wrap/source_cloudflare
```
