# Provider enum hints — hashicorp/terraform-provider-aws

One file per resource type: the enum value sets the provider's Go source
enforces (`enum.Validate[T]`, `fwtypes.StringEnumType[T]`,
`validation.StringInSlice` and `stringvalidator.OneOf` in the resource
and data source schemas under `internal/service/`, with `T`'s members
read from the aws-sdk-go-v2 `types/enums.go` at the version the
provider's `go.mod` requires), as a Magic Modules YAML subset
(`properties[].api_name` / `enum_values`). `terradart wrap
--provider-enums` merges them into the schema IR (top-level attributes)
and the nested helper types. `provider_version` must match
`../provider_version.txt`; `wrap` fails otherwise.

`exactly_one_of_groups` lists the input sets the provider requires
exactly one of (`ExactlyOneOf` in SDKv2 schemas, `*validator.ExactlyOneOf`
in framework schemas and `ConfigValidators`, or an `AtLeastOneOf` set
whose members all pairwise `ConflictsWith` / `Conflicting`), as dotted
paths that share one parent block; `wrap` turns each into a required
sealed type. `at_most_one_of_groups` lists the other sets of one
block's inputs that pairwise `ConflictsWith` / `Conflicting` (and
conflict with nothing else): the provider accepts none of them, so
`wrap` turns each into a nullable sealed type. A conflict neither
expresses is listed on stdout.

`required_blocks` and `single_blocks` list the plugin-framework blocks,
as dotted paths, that `<kind>validator.IsRequired` makes required and
that `<kind>validator.SizeAtMost(1)` or `SizeBetween(n, 1)` limits to
one. `schema.json` shows neither. `wrap` makes the first a required
parameter and gives the second one helper in place of a `List`.
`SizeAtLeast` makes no block required: it accepts an absent block.

Never hand-edit. Re-extract at the fixture's pin with:

```bash
dart tool/extract_provider_hints.dart \
  --repo=hashicorp/terraform-provider-aws \
  --version="$(cat packages/terradart_codegen/test/fixtures/wrap/source_aws/provider_version.txt)" \
  --schema-dir=packages/terradart_codegen/test/fixtures/wrap/source_aws
```
