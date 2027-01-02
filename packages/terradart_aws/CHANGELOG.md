# Changelog

## 0.40.1 - 2027-01-02

- No API changes and no provider pin moves (`hashicorp/aws` 6.75.0). Requires `terradart_core` 0.40.1, whose synth issues `terradart --json` lists in `error.issues`.

## 0.40.0 - 2026-12-26

- First beta release. [Upgrading](https://terradart.dev/docs/upgrading/) shows each kind of edit with an example. No provider pin moves (`hashicorp/aws` 6.75.0).
- **Breaking:** 2,193 inputs that name another resource take its `RefTo<R>` instead of a string. Pass the `ref` where you passed an attribute, and wrap any other `TfArg<String>` in `.arg(...)`. See [MIGRATING.md](../../MIGRATING.md#aws-inputs-that-name-another-resource-take-reftor).
- **Breaking:** a list of references or enum members is a plain Dart list: `[a.ref, b.ref]`. Drop the `.literal(...)` around it, and pass a whole list that Terraform resolves as `[.allOf(handle)]`. See [MIGRATING.md](../../MIGRATING.md#a-list-of-references-enum-members-principals-or-permissions-is-a-plain-dart-list).
- **Breaking:** enum member names keep the word breaks of the Terraform value: `ReadWrite` is `.readWrite`, not `.readwrite`. See [MIGRATING.md](../../MIGRATING.md#enum-member-names-keep-word-breaks).
- **Breaking:** 1,641 blocks that the provider takes once take one helper, not a list, and 378 blocks that it requires are `required`. See [MIGRATING.md](../../MIGRATING.md#aws-blocks-that-take-one-helper-and-blocks-that-are-required).
- **Breaking:** more fixed value sets are enums, and more exclusive inputs are one sealed argument. `AwsRoute` takes one `destination` and one `target`. See [MIGRATING.md](../../MIGRATING.md#more-aws-inputs-are-enums-or-sealed-choices) and [MIGRATING.md](../../MIGRATING.md#remaining-aws-closed-value-sets-and-package-level-sealed-choices).
- **Breaking:** 121 data source inputs take an enum, and 55 data sources take their exclusive inputs as one sealed argument, mostly `lookup: .name(...)`. 19 more nested blocks of resources are `required`. See [MIGRATING.md](../../MIGRATING.md#aws-data-sources-take-enums-and-one-sealed-lookup).
- **Breaking:** `functionName` of the `AwsLambdaweb*` factories takes an `AwsLambdawebFunction`, not an `AwsLambdaFunction`. See [MIGRATING.md](../../MIGRATING.md#curated-aws-backlog-overrides-and-lambda-web-function-references).
- **Breaking:** write-only inputs, such as `masterPasswordWo` on `DocdbClusterMasterPassword`, take `Sensitive<T>`. Pass a sensitive variable, because a `.literal(...)` no longer compiles there. See [MIGRATING.md](../../MIGRATING.md#write-only-inputs-take-sensitivet).

## 0.39.0 - 2026-12-24

- Follows `hashicorp/aws` 6.75.0 (was 6.74.0), and synth output pins that version. Adds `AwsContinuumCollector`, `AwsContinuumIntegration`, `AwsEventbridgev2EventBus`, `AwsTimestreaminfluxdbDbBackup` and `DataAwsTimestreaminfluxdbDbBackups` (1775 resources + 690 data sources).
- `AwsTimestreaminfluxdbDbCluster` and `AwsTimestreaminfluxdbDbInstance` take `dbBackupConfiguration` and `restore`. `AwsArcregionswitchPlan` takes `serviceQuotaChecksEnabled`, its Lambda step takes `payload`, and its EC2 and ECS capacity steps take `waitElbTargetGroupHealthy`.
- Six data sources take the optional lookup key `id`, which the generator used to leave out: `DataAwsCloudfrontCachePolicy`, `DataAwsCloudfrontOriginRequestPolicy`, `DataAwsOpensearchserverlessCollection`, `DataAwsOpensearchserverlessCollectionGroup`, `DataAwsServicecatalogappregistryAttributeGroupAssociations` and `DataAwsVpcIpamPool`.

## 0.38.1 - 2026-11-28

- No API changes from 0.38.0. Lockstep recovery release that publishes all twelve packages together. The 0.38.0 publish workflow stopped in Phase 3, so only `terradart_core`, `terradart_hcl`, `terradart_codegen` and `terradart_time` reached pub.dev at 0.38.0. The workflow now verifies each provider package with the wrap gate that PR CI runs ([#1036](https://github.com/nozomi-koborinai/terradart/pull/1036)).
- This package did not reach pub.dev at 0.38.0, so 0.38.1 is its first release with the 0.38.0 changes below.

## 0.38.0 - 2026-11-28

- **Breaking:** `AwsProvider.retryMode` takes the `AwsRetryMode` enum (`.standard` or `.adaptive`) instead of a string. See [MIGRATING.md](../../MIGRATING.md#awsproviderretrymode-takes-awsretrymode).
- **Breaking:** `AwsS3ObjectCopy.kmsKeyId` takes `Sensitive<String>` instead of `RefTo<AwsKmsKey>`, because the provider marks it sensitive and a `RefTo` takes the `.literal` synth rejects there. Pass the key's `arn` getter. See [MIGRATING.md](../../MIGRATING.md#secrets-take-sensitive).
- **Breaking:** `catalog.dart` names its list `terradartAwsCatalog` instead of `terradartCatalog`, and re-exports `CatalogEntry` and `CatalogKind` from `package:terradart_core/catalog.dart`. See [MIGRATING.md](../../MIGRATING.md#provider-packages-export-each-public-name-once).
- **Breaking (provider 6.74.0):** `AwsFsxS3AccessPointAttachment.openzfsConfiguration` moves onto the required sealed `volume` argument (`.ontapConfiguration(...)` or `.openzfsConfiguration(...)`). The OpenZFS identity helper becomes `FsxS3AccessPointAttachmentOpenzfsConfigurationFileSystemIdentity`, and its `type` enum becomes `FsxS3AccessPointAttachmentOpenzfsConfigurationType`. See [MIGRATING.md](../../MIGRATING.md#aws-provider-6740).
- Every data source takes `dependsOn`, which synth writes as `depends_on`.
- Follows `hashicorp/aws` 6.74.0 (was 6.73.0), and synth output pins that version. Adds `AwsCloudwatchomniAlert`, `AwsCloudwatchomniOrganizationAccessGrant`, `AwsDevopsagentAssetFile`, `AwsPinpointsmsvoicev2AccountDefaultProtectConfiguration`, and `AwsPinpointsmsvoicev2ProtectConfigurationAssociation` (1771 resources + 689 data sources).

## 0.37.0 - 2026-11-23

- **Breaking:** requires Dart 3.12 (`sdk: ^3.12.0`, was `^3.10.0`). See [MIGRATING.md](../../MIGRATING.md#dart-312-is-the-minimum-sdk).
- **Breaking (provider 6.73.0):** `SecurityhubConnectorV2ConnectorProvider` becomes a plain helper class with optional `azure`, `jiraCloud`, and `serviceNow` fields, and nested `aws_wafv2_web_acl_rule` statement blocks narrow to separate helper types. See [MIGRATING.md](../../MIGRATING.md#aws-provider-6730).
- **Breaking (provider 6.71.0):** `NetworkfirewallFirewallPolicyOverride.action` takes `NetworkfirewallFirewallPolicyOverrideAction` instead of `NetworkfirewallFirewallPolicyAction`. See [MIGRATING.md](../../MIGRATING.md#aws-provider-6710).
- Follows `hashicorp/aws` 6.73.0 (was 6.70.0), and synth output pins that version. Adds 24 resource factories and 4 data sources, including Bedrock Data Automation, Lambda Web, Network Security Manager, CloudWatch Omni, DevOps Agent, DSQL streams, RDS tenant databases, and QuickSight account custom permissions (1766 resources + 689 data sources).

## 0.36.0 - 2026-11-01

- **Breaking:** 9 inputs that took a string take an enum of the set the provider's validators accept. See [MIGRATING.md](../../MIGRATING.md#fixed-value-sets-are-enums).
- **Breaking:** derived type names over 80 characters, or that repeated words of their resource name, are shorter (`Wafv2WebAclRuleRuleLabel` is `Wafv2WebAclRuleNamed`). Only the type name moves. See [MIGRATING.md](../../MIGRATING.md#long-and-repeated-type-names-are-shorter).
- **Breaking:** `AwsS3Bucket` takes `objectLock: .objectLockEnabled(...)` or `.objectLockConfiguration(...)`, and `AwsWafv2WebAcl` takes `rules: .rule(...)` or `.ruleJson(...)`. See [MIGRATING.md](../../MIGRATING.md#exclusive-groups-are-one-sealed-argument).
- **Breaking:** `AwsObservabilityadminTelemetryEvaluationForOrganization` takes `multiRegion: .allRegions(...)` or `.regions(...)` in place of two arguments. See [MIGRATING.md](../../MIGRATING.md#organization-telemetry-evaluation-takes-one-region-choice).
- **Breaking:** `ArcregionswitchPlanUngracefulUngraceful` is removed, and the DocumentDB `ungraceful` input takes `ArcregionswitchPlanDocumentDbConfigUngracefulUngraceful`. See [MIGRATING.md](../../MIGRATING.md#documentdb-ungraceful-enum-takes-its-block-name).
- **Breaking:** the parsing foundation-model helper of `aws_bedrockagent_data_source` is `BedrockagentDataSourceParsingConfigurationBedrockFoundationModelConfiguration`. See [MIGRATING.md](../../MIGRATING.md#bedrock-parsing-foundation-model-helper-takes-its-parent-name).
- **Breaking:** `OpensearchDomainClusterConfig.warmType` is a string, and `OpensearchDomainWarmType` is removed. See [MIGRATING.md](../../MIGRATING.md#opensearch-warm_type-is-a-string).
- `EmrClusterInstanceTypeConfigs` takes `configurations`, the nested blocks of an instance fleet, which the generator used to drop. See [MIGRATING.md](../../MIGRATING.md#emr-instance-fleets-can-set-configuration-blocks).
- Follows `hashicorp/aws` 6.70.0 (was 6.66.0), and synth output pins that version. New factories include Directory Service IP routes, ODB autonomous databases, CloudWatch Omni, DevOps Agent spaces, Pricing Plan Manager subscriptions, and `AwsSagemakerInferenceComponent`, which takes `spec: .specification([...])` or `.specifications([...])`.

## 0.35.0 - 2026-10-03

- No API changes. Lockstep release with the `terradart` command's `--json` output, fixed exit codes, `--no-input`, `--dry-run`, `terradart help <topic>` and bundled agent skill; no provider pin moves.

## 0.34.0 - 2026-10-03

- No API changes. Lockstep release with the `terradart` command's `init`, `validate` and `state migrate`; no provider pin moves.

## 0.33.0 - 2026-10-02

- No API changes. Lockstep release with the new `terradart_cli` package (the `terradart` command); no provider pin moves.

## 0.32.1 - 2026-10-02

- No API changes. Republishes the 0.32.0 workspace so `terradart_appwrite`, `terradart_cloudflare`, `terradart_aws` and `terradart_migrate` reach pub.dev; the 0.32.0 publish workflow stopped them at a wrapper-count check that also counted hand-written files, and now counts only generated wrappers ([#877](https://github.com/nozomi-koborinai/terradart/pull/877)).

## 0.32.0 - 2026-10-02

- **Breaking:** attribute getters drop the `Ref` suffix and pass straight into an argument (`role.arn`, `bucket.bucket`); a Dart reserved word or a `Resource` / `Data` member takes an `Attr` suffix. See [MIGRATING.md](../../MIGRATING.md#attribute-getters-are-plain-tfargs).
- **Breaking:** `policy_arn` / `policy_arns` / `managed_policy_arns` / `permissions_boundary` on the `aws_iam_*` attachments, roles and users (plus Budgets IAM actions, Roles Anywhere profiles and QuickSight policy assignments) take `RefTo<AwsIamPolicy>` and emit its `arn`; an AWS managed policy is `.literal('arn:aws:iam::aws:policy/...')`. CloudFront origin access controls and cache policies, ACM certificates, ECR repositories, ECS clusters and Route 53 zones are typed references too (typed slots 1084 → 1108). Synth output changes for `AwsEcsExpressGatewayService.cluster` (`name` → `arn`); `AwsRoute53Record.zoneId` emits `zone_id`, the same value. See [MIGRATING.md](../../MIGRATING.md#aws-iam-policies-and-cloudflare-user-groups).
- [`examples/aws_serverless_api_quickstart`](../../examples/aws_serverless_api_quickstart/) — a Dart HTTP API on Lambda, API Gateway and DynamoDB, with a least-privilege role. The function uses `aws_client`'s document client, and the API URL and table name are read through the generated outputs reader.
- **Breaking:** every barrel re-exports `terradart_core`, and a data source is also exported from its service barrel (`DataAwsVpc` from `ec2.dart`). Helper `encode()` / `blockKey` are `@internal`. See [MIGRATING.md](../../MIGRATING.md#fewer-imports).
- **Breaking:** `provider:` on every factory and data source takes the registered `AwsProvider` instance instead of `'aws.<alias>'`. See [MIGRATING.md](../../MIGRATING.md#providers-are-instances).
- **Breaking:** an argument the provider schema marks sensitive is `Sensitive<T>` — a variable, an expression or an attribute getter, never `.literal(...)` (`AwsDbInstance(password: .password(dbPassword))`). See [MIGRATING.md](../../MIGRATING.md#sensitive-arguments-take-no-literal).
- **Breaking:** every generated enum is an extension type implementing `TfArg<String>`, so an enum slot takes a member bare — `priceClass: .priceclass100`, `actions: [.getcertificate]` instead of `[.literal(.getcertificate)]`. `.variable(...)`, `.expression(...)` and `.arg(...)` cover values not known at synth time. Synth output is unchanged. See [MIGRATING.md](../../MIGRATING.md#enums-are-arguments).
- **Breaking:** every factory takes its local name as the first positional argument: `AwsIamRole('hello', ...)`. See [MIGRATING.md](../../MIGRATING.md#the-local-name-is-the-first-argument).

## 0.31.0 - 2026-10-01

- **Breaking** — generated type names are short: a derived helper, enum or nested sealed type is named after its resource and its own block or attribute instead of the whole block path, a name two blocks would share takes the nearest parent that tells them apart, identical blocks share one helper, and no name repeats the words its resource stem ends with. 8,671 types are renamed (`QuicksightDashboardThousandsSeparator`, `S3BucketVersioningVersioningConfiguration` → `S3BucketVersioningConfiguration`). Arguments, variant constructors and synth output are unchanged; `dart analyze` lists the old names. See [MIGRATING.md](../../MIGRATING.md#generated-type-names-are-short).
- 11,760 new `<name>Ref` getters, one per input a resource or data source takes (`TfRef<String> get scopeIdRef`), so another argument, an output or a constant reads what the input is set to with `.ref(...)`.
- **Breaking** — 1,142 value-list fields in helper classes take their element type: `TfArg<List<String>>` / `TfArg<List<num>>` instead of `TfArg<List<Object?>>`. Five QuickSight helpers shared by blocks of one shape split where the element type tells the blocks apart (string parameter `defaultValues`, `decimalParameters` / `integerParameters`). Synth output is unchanged. See `MIGRATING.md`.
- Every resource has a `ref` getter returning `RefTo<ItsClass>`, and so does every data source that reads a resource of this package — the reference the arguments naming another resource take.
- **Breaking** — 1,140 arguments that name another resource (IAM role, KMS key, S3 bucket, subnet, security group, VPC, CloudWatch log group, SNS topic and Lambda function) take a `RefTo<Target>` instead of a `TfArg<String>`: `AwsLambdaFunction(role: role.ref)`, `subnetIds: TfArg.literal([a.ref, b.ref])`. The argument picks the attribute it emits; `.literal(...)`, `.variable(...)`, `.expression(...)` and `.arg(...)` take a value outside the Stack, and `.pinned('attr')` keeps emitting another attribute. See `MIGRATING.md`.
- **Breaking** — requires Dart 3.10 (`sdk: ^3.10.0`, was `^3.6.0`). The generated wrappers were already formatted in the Dart 3.7+ tall style, so the constraint now matches them (pub.dev static analysis no longer reports a formatter mismatch).
- **Breaking:** mutually exclusive inputs the provider also accepts none of are nullable sealed types — 229 groups on 160 resources (169 on resource arguments, 60 in nested blocks) take one optional argument (or helper field) whose variants each set one member. The most common is `name` / `name_prefix` (59 resources): `AwsIamRole(name: .name(...))`, `AwsS3Bucket(name: .bucketPrefix(...))`. Leave it out to set none. Synth output is unchanged. See `MIGRATING.md`.
- **Breaking:** 3 more exactly-one groups, 163 on 117 resources now. `AwsDocdbGlobalCluster` takes a required `source`: the provider requires at least one of `engine` / `source_db_cluster_identifier`, and they conflict. `AwsPrometheusAnomalyDetector`'s `ignore_near_expected_from_above` / `_below` blocks take a required `amountOrRatio`: a `float64validator.ExactlyOneOf` the extractor used to skip. See `MIGRATING.md`.
- Generated wrappers encode optional inputs as null-aware map elements (`'k': ?x`, `'k': ?x?.toTfJson()`) instead of `if (x != null) 'k': x` guards, regenerated with `terradart wrap`. No API change; synth output is unchanged.

## 0.30.0 - 2026-09-28

- **Breaking:** inputs with a fixed value set are enums — 2903 string inputs on 811 resources (e.g. `AwsLambdaFunction.runtime` → `LambdaFunctionRuntime`, `AwsRoute53Record.type` → `Route53RecordType`). Synth output is unchanged. See `MIGRATING.md`.
- **Breaking:** inputs the provider requires exactly one of are sealed types — 160 groups on 116 resources take one required argument whose variants each set one member (e.g. `AwsLambdaFunction(filenameOrImageUriOrS3Bucket: LambdaFunctionFilenameOption(filename: ...))`, `AwsRoute53Record(aliasOrRecords: ...)`). Synth output is unchanged. See `MIGRATING.md`.

## 0.29.0 - 2026-09-27

- New package: curated factories for the `hashicorp/aws` provider,
  exact-pinned at `6.66.0`. The seed catalog covers a Dart backend on
  Lambda: `AwsIamRole`, `AwsIamRolePolicyAttachment`, `AwsLambdaFunction`,
  `AwsLambdaFunctionUrl`, `AwsCloudwatchLogGroup`, and the
  `DataAwsIamPolicyDocument` / `DataAwsCallerIdentity` data sources.
- `AwsProvider` exposes the non-secret provider settings, including
  `defaultTags`, `assumeRole` (`AwsAssumeRole`), `ignoreTags`
  (`AwsIgnoreTags`) and `endpoints`. It has no `access_key`, `secret_key`,
  `token` or `assume_role_with_web_identity` parameter, so credentials
  never enter synth output.
- Fill the curated catalog at the `6.66.0` pin: 1725 resource factories
  and 683 data sources across per-service barrels. The inline
  `object_lock_configuration` and `server_side_encryption_configuration`
  blocks on `AwsS3Bucket` stay maps; their typed form lives on the split
  `aws_s3_bucket_*` resources.
- The six depth-14 wafv2 / quicksight resources (`AwsWafv2WebAcl`,
  `AwsWafv2WebAclRule`, `AwsWafv2RuleGroup`, `AwsQuicksightAnalysis`,
  `AwsQuicksightDashboard`, `AwsQuicksightTemplate`) take typed nested
  helpers. A block shape that repeats inside one resource gets one helper,
  named after its shallowest occurrence. The inline `rule` blocks on
  `AwsWafv2WebAcl` stay a map; `AwsWafv2WebAclRule` carries the typed form.
- Coverage: `examples/aws_lambda_quickstart`,
  `examples/aws_static_site_quickstart` (S3 + CloudFront + ACM + Route 53),
  `examples/aws_ecs_express_quickstart` (ECR + ECS Express Mode + IAM) and
  `examples/aws_leftover_quickstart` (synth + `terraform validate`).
