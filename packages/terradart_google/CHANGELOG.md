# Changelog

## 0.40.1 - 2027-01-02

- No API changes and no provider pin moves (`hashicorp/google` 8.12.0). Requires `terradart_core` 0.40.1, whose synth issues `terradart --json` lists in `error.issues`.

## 0.40.0 - 2026-12-26

- First beta release. [Upgrading](https://terradart.dev/docs/upgrading/) shows each kind of edit with an example. No provider pin moves (`hashicorp/google` 8.12.0).
- **Breaking:** 1,014 inputs that name another resource take its `RefTo<R>` instead of a string. Pass the `ref` where you passed an attribute, and wrap any other `TfArg<String>` in `.arg(...)`. See [MIGRATING.md](../../MIGRATING.md#google-inputs-that-name-another-resource-take-reftor).
- **Breaking:** a list of references, enum members or principals is a plain Dart list: `[a.ref, b.ref]`. Drop the `.literal(...)` around it, and pass a whole list that Terraform resolves as `[.allOf(handle)]`. See [MIGRATING.md](../../MIGRATING.md#a-list-of-references-enum-members-principals-or-permissions-is-a-plain-dart-list).
- **Breaking:** enum member names keep the word breaks of the Terraform value: `ReadWrite` is `.readWrite`, not `.readwrite`. See [MIGRATING.md](../../MIGRATING.md#enum-member-names-keep-word-breaks).
- **Breaking:** write-only inputs, such as `passwordWo` on `GoogleSqlUser`, take `Sensitive<T>`. Pass a sensitive variable, because a `.literal(...)` no longer compiles there. See [MIGRATING.md](../../MIGRATING.md#write-only-inputs-take-sensitivet).
- **Breaking:** six types take an enum, a sealed argument or a required parent, among them `CloudRunV2InstanceEnv` and `GoogleDataflowFlexTemplateJob`. See [MIGRATING.md](../../MIGRATING.md#curated-google-backlog-factories).
- 397 inputs that no constructor took are optional arguments, on 288 resources and one data source. The Terraform JSON of an existing Stack does not change.
  - 208 of them are `deletionPolicy`.
  - The other 189 follow the types of the package: an enum where the provider or the Google API lists the values (`accessMode` on `GoogleComputeDisk`), a `RefTo` where the input names another resource (`customerManagedKey` on `GoogleRedisInstance` takes a `GoogleKmsCryptoKey`), and `TfArg` otherwise.
  - `organization` on `GoogleCloudSecurityComplianceCloudControl`, `GoogleCloudSecurityComplianceFramework` and `GoogleCloudSecurityComplianceFrameworkDeployment` is deprecated upstream and carries `@Deprecated`. Use `parent`.

## 0.39.0 - 2026-12-24

- No API changes and no provider pin moves (`hashicorp/google` 8.12.0). The generated files are reordered and carry no `// ignore:` comments.

## 0.38.1 - 2026-11-28

- No API changes from 0.38.0. Lockstep recovery release that publishes all twelve packages together. The 0.38.0 publish workflow stopped in Phase 3, so only `terradart_core`, `terradart_hcl`, `terradart_codegen` and `terradart_time` reached pub.dev at 0.38.0. The workflow now verifies each provider package with the wrap gate that PR CI runs ([#1036](https://github.com/nozomi-koborinai/terradart/pull/1036)).
- This package did not reach pub.dev at 0.38.0, so 0.38.1 is its first release with the 0.38.0 changes below.

## 0.38.0 - 2026-11-28

- **Breaking:** `package:terradart_google/google_beta.dart` is removed, and `terradart_google` no longer exports `kBetaProviderSource`. Their `GoogleBetaProvider`, `GoogleProjectServiceIdentity` and `kBetaProviderSource` duplicated the ones `terradart_google_beta` generates, so a library could not import both packages. Import `package:terradart_google_beta/provider.dart` and `project.dart`. See [MIGRATING.md](../../MIGRATING.md#provider-packages-export-each-public-name-once).
- **Breaking:** `catalog.dart` names its list `terradartGoogleCatalog` instead of `terradartCatalog`, and re-exports `CatalogEntry` and `CatalogKind` from `package:terradart_core/catalog.dart`.
- **Breaking:** `kProviderSource` and `kProviderVersionConstraint` are renamed `kGoogleProviderSource` and `kGoogleProviderVersionConstraint`. See [MIGRATING.md](../../MIGRATING.md#google-provider-constants-are-prefixed).
- **Breaking:** every sensitive input takes `Sensitive<T>`, so a literal secret no longer compiles. That covers `metadataStartupScript` on `GoogleComputeInstance` and `GoogleComputeInstanceTemplate`, the secret version `.plaintext` payload, storage object `.content` and `encryptionKey`, the BigQuery connection `.password` and `plaintext`, and the trust config `pemCertificate` of trust anchors and intermediate CAs. See [MIGRATING.md](../../MIGRATING.md#secrets-take-sensitive).
- **Breaking:** the hand-written helpers take their arguments as generated ones do. The 25 bare `List<String>` / `Map<String, String>` fields (security policy source ranges, managed SSL certificate domains, DNS response policy records, BigQuery routine Spark options, ...) take `TfArg`, so write `.literal([...])`. The image and snapshot sources, the route's instance and VPN tunnel next hops, and the internal load balancer network of a DNS routing policy take `RefTo`, so pass the resource's `ref`. `GoogleApigeeSecurityMonitoringCondition` requires `includeAllResources`. See [MIGRATING.md](../../MIGRATING.md#hand-written-google-helpers-take-tfarg-and-refto).
- **Breaking:** `enableApis`, `Apis.required` and `Barrels` are removed, so no helper adds resources a Stack does not declare. A Stack adds each `GoogleProjectService` and its `TimeSleep` propagation wait itself, and `terradart_google` no longer depends on `terradart_time`. See [MIGRATING.md](../../MIGRATING.md#api-enablement-is-explicit).
- **Breaking:** the `service` of `GoogleProjectService` and `DataGoogleProjectService` takes a `GoogleApi`, so a misspelled API name no longer compiles. `GoogleApi` has one constant per Google API a wrapped resource type needs (`GoogleApi.compute` is `compute.googleapis.com`), `GoogleApi.custom` takes any other `<name>.googleapis.com` API, and `GoogleApi.arg` takes a variable, another resource's attribute or a service outside `googleapis.com`. `terradart wrap` generates the constants and `requiredApiForTerraformType` from one ledger, `tool/required_apis.yaml`, so the two cannot drift apart. See [MIGRATING.md](../../MIGRATING.md#google-api-names-are-typed).
- `package:terradart_google/project.dart` exports `requiredApiForTerraformType`, the `GoogleApi` a wrapped resource type needs. Every answer for a type with a Google API Discovery document now matches that document: BigQuery connections, data transfers and Analytics Hub, Pub/Sub Lite and Storage FTP get their own APIs, and the types of 53 more services that had no answer (App Engine, IAP, Vertex AI and Dataflow among them), plus the IAM API's workload identity pools, custom roles and service account keys, get one. An IAM adjunct needs the API of the resource it grants on, so an IAP grant needs `GoogleApi.iap`.
- Every data source takes `dependsOn`, which synth writes as `depends_on`.
- No provider pin moves (`hashicorp/google` 8.12.0).

## 0.37.0 - 2026-11-23

- **Breaking:** requires Dart 3.12 (`sdk: ^3.12.0`, was `^3.10.0`). See [MIGRATING.md](../../MIGRATING.md#dart-312-is-the-minimum-sdk).
- **Breaking (provider 8.12.0):** `GoogleComputeGlobalForwardingRule.target` now takes the required sealed `ComputeGlobalForwardingRuleTarget` choice (`.target(...)` or `.backendService(...)`). See [MIGRATING.md](../../MIGRATING.md#google-provider-8120).
- **Breaking (provider 8.11.0):** `GoogleAppEngineStandardAppVersion.vpcAccessConnector` moves onto the nullable sealed `connectivity` choice (`.vpcAccessConnector(...)` or `.vpcAccess(...)`), `CesDeploymentWebWidgetConfig.modality` takes `CesDeploymentWebWidgetConfigModality`, and 46 unused output-only enum types are removed. See [MIGRATING.md](../../MIGRATING.md#google-provider-8110).
- **Breaking (provider 8.10.0):** Magic Modules 8.10.0 removed `exactly_one_of` from 23 resources (returning those arguments and blocks to plain fields and helper classes), `DataLossPreventionDeidentifyTemplateDeidentifyConfig` becomes a helper class with a sealed `transformation` field, and `SqlDatabaseInstanceIpConfiguration.pscConfig` takes a single `SqlDatabaseInstancePscConfig`. See [MIGRATING.md](../../MIGRATING.md#google-provider-8100).
- **Breaking (provider 8.9.0):** `GoogleBigqueryReservationAssignment.jobType` is replaced by the required sealed `workload` choice, and `ColabNotebookExecutionWorkbenchRuntime` is sealed. See [MIGRATING.md](../../MIGRATING.md#google-provider-890).
- Follows `hashicorp/google` 8.12.0 (was 8.8.1). Adds 42 resource factories and 4 data sources, including 13 promoted from `terradart_google_beta` (`GoogleDataflowFlexTemplateJob`, `GoogleNetworkServicesServiceLbPolicies`, `GoogleDataformConfig`, `GoogleDataformRepositoryReleaseConfig`, `GoogleDataformRepositoryWorkflowConfig`, `GoogleCloudIdentityPolicy`, and seven `GoogleSaasRuntime*` resources) and `GoogleVertexAiEvaluationItem` (with sealed `source` and golden-response `content`). The catalog is **1422 curated resource factories + 476 data sources**.

## 0.36.0 - 2026-11-01

- **Breaking:** exclusive groups are one sealed argument named for the concept. Database Migration Service private connections take `connectivity`, Dialogflow generators `context`, regional secret versions `payload`, BigQuery Cloud SQL credentials `password`, Spanner instances `capacity` and Developer Connect insights configs `scope`. Seven groups Magic Modules wrote from another block's path seal in their own block, such as `event` and `revision` on Cloud Build Developer Connect triggers. `CloudbuildTriggerBitbucketServerTriggerConfigPush` is `CloudbuildTriggerPush`, which every `push` block of the trigger shares. See [MIGRATING.md](../../MIGRATING.md#exclusive-groups-are-one-sealed-argument).
- **Breaking:** 737 inputs that took a string, or a list of strings, take an enum of the set Magic Modules lists, else the set of the API's Discovery document. Some enums lose members their API does not list, 29 `*_UNSPECIFIED` sentinels among them. `MigrationCenterAssetsExportJobFileFormat` has `csv` and `xlsx`, so a CSV export writes `CSV` instead of `FILE_FORMAT_CSV`, which the API rejects. `GoogleNetappVolume.protocols` takes `GoogleNetappVolumeProtocols`. See [MIGRATING.md](../../MIGRATING.md#fixed-value-sets-are-enums).
- **Breaking:** derived type names over 80 characters, or that repeated words of their resource name, are shorter. Only the type name moves. See [MIGRATING.md](../../MIGRATING.md#long-and-repeated-type-names-are-shorter).
- **Breaking:** ten inputs take the shape `terradart migrate` writes. `selectedRegions`, `eventTypes`, `targetTypes` and `daysOfWeek` are `EnumList`. Firewall `rulePolicy` takes lists of `ComputeFirewallAllow` or `ComputeFirewallDeny`. Autoscaler `scalingSchedules` is a list whose entries take `name`. Chronicle `axisType` becomes `xAxes` and `yAxes`. The security policy rule `match` is sealed. See [MIGRATING.md](../../MIGRATING.md#google-inputs-the-migrator-could-not-build-are-typed).
- **Breaking:** `ComputeDiskEncryptionKey` and `ComputeRegionDiskEncryptionKey` take `rawKey` and `rsaEncryptedKey` as sealed choices between the plaintext input and its write-only sibling. See [MIGRATING.md](../../MIGRATING.md#disk-encryption-keys-are-sealed).
- **Breaking:** the IAM folder, organization and project policy bindings take `target: .principalSet(...)` or `.resource(...)`. See [MIGRATING.md](../../MIGRATING.md#iam-policy-binding-targets-are-a-sealed-choice).
- **Breaking:** provider 8.7.0 dropped the conflict on thirteen groups, so their members are plain fields again, and `NetworkSecurityAuthzPolicyNotOperations` is `NetworkSecurityAuthzPolicyHttpRulesNotOperations`. See [MIGRATING.md](../../MIGRATING.md#provider-870-dropped-conflicts-on-thirteen-slots).
- **Breaking:** provider 8.8.1 seals the CA pool issuance policy `notBefore`. See [MIGRATING.md](../../MIGRATING.md#ca-pool-issuance-policy-seals-not-before).
- **Breaking:** region URL map route rules take their own `urlRewrite` helper, which adds `regexRewrite`. See [MIGRATING.md](../../MIGRATING.md#region-url-map-route-rule-rewrites-use-their-own-helper).
- **Breaking:** `GoogleDataLossPreventionContentPolicy` blocks that name an info type share `DataLossPreventionContentPolicyInfoType`. See [MIGRATING.md](../../MIGRATING.md#dlp-content-policy-info-types-share-one-helper).
- **Breaking:** `GoogleStorageFtpUser.userCredentials` is a list, and synth writes `user_credentials` as a JSON list. See [MIGRATING.md](../../MIGRATING.md#ftp-user-credentials-are-a-list).
- Pub/Sub subscription `delivery` gains `.bigtableConfig`. See [MIGRATING.md](../../MIGRATING.md#pubsub-subscription-delivery-gains-bigtable).
- Five factories take a block that had no constructor argument: `GoogleAgenticApplicationsAnalystAgentPersona` (`webSearchConfig`), `GoogleBigqueryAnalyticsHubQueryTemplate` (`encryptionConfiguration`), `GoogleCesAgent` (`remoteA2aAgent`), `GoogleContainerCluster` (`managedOpentelemetryConfig`) and `GoogleContainerNodePool` (`bestEffortProvisioning`). The security policy rule rate-limit helpers take `exceedAction`.
- The last 41 resources gain their output getters, 312 in all. `GoogleProjectServiceIdentity` in `google_beta.dart` gains `member`, `project` and `service`.
- Follows `hashicorp/google` 8.8.1 (was 8.4.0). New factories include `GoogleCloudRunV2Instance` and its IAM adjuncts, `GoogleGeminiDataAnalyticsDataAgent` and its IAM adjuncts, `GoogleDialogflowTool`, `GoogleDnsOutboundEndpoint`, `GoogleDocumentAiSchemaVersion`, `GoogleResourceManagerCapabilityConfig`, `GoogleVertexAiOnlineEvaluator` and `GoogleVertexAiSemanticGovernancePolicy`. The catalog is **1380 curated resource factories + 472 data sources**.

## 0.35.0 - 2026-10-03

- No API changes. Lockstep release with the `terradart` command's `--json` output, fixed exit codes, `--no-input`, `--dry-run`, `terradart help <topic>` and bundled agent skill; no provider pin moves.

## 0.34.0 - 2026-10-03

- No API changes. Lockstep release with the `terradart` command's `init`, `validate` and `state migrate`; no provider pin moves.

## 0.33.0 - 2026-10-02

- No API changes. Lockstep release with the new `terradart_cli` package (the `terradart` command); no provider pin moves.

## 0.32.1 - 2026-10-02

- No API changes. Republishes the 0.32.0 workspace so `terradart_appwrite`, `terradart_cloudflare`, `terradart_aws` and `terradart_migrate` reach pub.dev; the 0.32.0 publish workflow stopped them at a wrapper-count check that also counted hand-written files, and now counts only generated wrappers ([#877](https://github.com/nozomi-koborinai/terradart/pull/877)).

## 0.32.0 - 2026-10-02

- **Breaking:** attribute getters drop the `Ref` suffix and pass straight into an argument: `topic.name` instead of `topic.nameRef`, `labels: other.labels` instead of `.ref(other.labels)`. A name that is a Dart reserved word or a `Resource` / `Data` member takes an `Attr` suffix (`kindAttr`, `defaultAttr`). See [MIGRATING.md](../../MIGRATING.md#attribute-getters-are-plain-tfargs).
- **Breaking:** every Magic Modules `ResourceRef` input is typed `RefTo<R>`, and the reference ledger gained rules for the parents MM does not describe (Cloud SQL, Bigtable, Firestore, KMS key rings, DNS zones, Data Catalog, Dataplex, Private CA, Oracle Database, Tags, ...): typed reference slots go from 522 to 851. Write `instance: primary.ref` instead of `instance: .ref(primary.nameRef)`. Synth output changes where the reference emits the attribute the provider expects instead of the one an example passed (Private CA `pool`, Filestore snapshot `instance`, Workload Identity provider `workload_identity_pool_id`, the Logging bucket inputs). See [MIGRATING.md](../../MIGRATING.md#more-arguments-take-reftor).
- **Breaking:** every `*IamMember` / `*IamBinding` / `*IamPolicy` factory takes its parent as one `RefTo<R>` argument named after it (`GoogleCloudRunV2ServiceIamMember(service: api.ref, ...)`) instead of `name:` plus `location:` / `project:` copied from the parent. Those keys stay optional and default to the parent's attribute, so synth output now carries the parent's `project` (and `location` / `region` / `zone`). CES resources absorb `location` and `project` the same way. See [MIGRATING.md](../../MIGRATING.md#iam-adjuncts-take-their-parent).
- **Breaking:** IAM grant inputs — `member` / `members` on the IAM adjuncts, audit-config `exemptedMembers`, `GoogleIamPolicy` bindings, Privileged Access Manager `principals` — are typed `IamPrincipal`: `member: sa.principal`, `.user('a@example.com')`, `.serviceAccount(...)`, `.group(...)`, `.domain(...)`, `.allUsers`, `.principalSet(...)`, `.literal(...)`. Every block with a computed `member` has an `IamPrincipal get principal`, which replaces `GoogleServiceAccount.iamMember`. Synth output is unchanged. See [MIGRATING.md](../../MIGRATING.md#iam-grants-take-an-iamprincipal).
- `enableApis` (`Apis.enable` before this release) selects the only aliased `TimeProvider` for its propagation `TimeSleep`. Several time aliases and no default throw `StateError` before the stack changes.
- `GoogleProvider` and `GoogleBetaProvider` take `userProjectOverride` (`user_project_override`).
- **Breaking:** `Apis.enable(stack, barrels: [...])` is the `Stack` extension method `enableApis([...])` (`StackApis`, exported from `project.dart`), so a Stack writes `final apiDeps = enableApis([.cloudRun, .redis]);`. `Apis.required` is unchanged. A sealed variant of a block with no fields takes no argument (`format: .avroFormat()`), and the 29 hand-written variants with one field take it positionally (`nextHop: .gateway(.literal('default-internet-gateway'))`, `source: .disk(disk.ref)`). See [MIGRATING.md](../../MIGRATING.md#stack-settings-and-timeouts).
- **Breaking:** the `google_project` data source is `DataGoogleProject`. Every barrel re-exports `terradart_core`, and a data source is also exported from its service barrel (`DataGoogleComputeNetwork` from `compute.dart`). Helper `encode()` / `blockKey` are `@internal`. See [MIGRATING.md](../../MIGRATING.md#fewer-imports).
- **Breaking:** `provider:` on every factory and data source takes the registered `StackProvider` (`provider: eu`, from `final eu = addProvider(GoogleProvider(alias: 'eu'))`) instead of `'google.eu'`; `GoogleProjectServiceIdentity` overrides `defaultProvider` and takes `provider:` too. See [MIGRATING.md](../../MIGRATING.md#providers-are-instances).
- **Breaking:** an argument the provider schema marks sensitive is `Sensitive<T>` — a variable, an expression or an attribute getter, never `.literal(...)` (`GoogleSqlUser(password: dbPassword)`). See [MIGRATING.md](../../MIGRATING.md#sensitive-arguments-take-no-literal).
- **Breaking:** every generated enum is an extension type implementing `TfArg<String>`, so an enum slot takes a member bare — `routingMode: .regional` instead of `.literal(.regional)`, and a list-of-enum slot is a `List<E>` of members. `.variable(...)`, `.expression(...)` and `.arg(...)` cover values not known at synth time; `switch`, `.name`, `.index` and `.terraformValue` are gone. Synth output is unchanged. See [MIGRATING.md](../../MIGRATING.md#enums-are-arguments).
- **Breaking:** every factory takes its local name as the first positional argument: `GooglePubsubTopic('orders', name: .literal('orders'))`. See [MIGRATING.md](../../MIGRATING.md#the-local-name-is-the-first-argument).
- **Breaking:** `enableApis` (`Apis.enable` before this release) returns `List<TfAddressed>`, which spreads into `dependsOn` (`dependsOn: [db, ...apiDeps]`). See [MIGRATING.md](../../MIGRATING.md#dependson-takes-the-blocks).
- Every Dart example in a generated doc comment compiles (`tool/doc_snippets.dart`): `GoogleSqlUser` passes its password as a sensitive variable instead of a literal synth rejects, `GoogleServiceAccount` reads its `principal`, and the Compute and Cloud SQL diagrams are `text` fences. Doc comments only; the API and synth output are unchanged.

## 0.31.0 - 2026-10-01

- **Breaking** — generated type names are short: a derived helper, enum or nested sealed type is named after its resource and its own block or attribute instead of the whole block path, a name two blocks would share takes the nearest parent that tells them apart, identical blocks share one helper, and no name repeats the words its resource stem ends with. 5,364 types are renamed (`CloudRunV2ServiceSecretKeyRef`, not `CloudRunV2ServiceTemplateContainersEnvValueSourceSecretKeyRef`), and the hand-written override classes that said their resource twice drop the repeat (`ComputeSecurityPolicySecurityPolicyRule<Block>` → `ComputeSecurityPolicyRules<Block>`, `FirestoreIndexIndex<Block>` → `FirestoreIndex<Block>`, ...). Arguments, variant constructors and synth output are unchanged; `dart analyze` lists the old names. See [MIGRATING.md](../../MIGRATING.md#generated-type-names-are-short).
- **Breaking** — the last `TfArg<Map>` blocks take derived helper types: `GoogleBiglakeIcebergTable` `schema` / `partitionSpec` / `sortOrder`, `GoogleClouddeployDeployPolicy` `selectors` / `rules`, `GoogleDataLossPreventionInspectTemplate.inspectConfig`, `GoogleLustreInstance`'s three option blocks, `GoogleComputeOrganizationSecurityPolicy.advancedOptionsConfig` and `GoogleDataprocGdcServiceInstance.sparkServiceInstanceConfig`. `GoogleDataplexDatascan.scanSpec` is `DataplexDatascanScanSpec`, sealed from the Magic Modules group, whose variants take the block helper (`.dataProfileSpec(DataplexDatascanDataProfileSpec(...))`). No `terradart_google` input takes a map literal for a block any more. Synth output is unchanged. See [MIGRATING.md](../../MIGRATING.md#the-last-google-tfargmap-blocks-use-derived-helper-types).
- 9,164 new `<name>Ref` getters, one per input a resource or data source takes (`TfRef<String> get scopeIdRef`), so another argument, an output or a constant reads what the input is set to with `.ref(...)`.
- **Breaking** — 1,047 value-list fields in helper classes take their element type: `TfArg<List<String>>` / `TfArg<List<num>>` instead of `TfArg<List<Object?>>` (`StorageFtpServerExternalConfig.allowedCidrBlocks` is a string list again). Synth output is unchanged. See `MIGRATING.md`.
- **Breaking** — the parent setting id of the seven Gemini setting bindings, `codeRepositoryIndex` / `repositoryGroupId` on `GoogleGeminiRepositoryGroup` and its IAM adjuncts, and `GoogleObservabilityLink.bucket` take `RefTo<R>` (`tool/reference_targets.yaml`): pass `setting.ref`, or `.literal('id')` for a value outside the Stack. See `MIGRATING.md`.
- **Breaking** — Certificate Manager, Private CA, Secret Manager, IAM workload / workforce identity, Sensitive Data Protection (DLP), Cloud Monitoring, Cloud Logging, OS Config, Network Security TLS policy, Identity Platform, Access Context Manager and Chronicle factories derive their nested helper types from the provider schema instead of hand-written helpers and `TfArg<Map>` blocks: helpers are named `<Resource><BlockPath>` (`MonitoringAlertPolicyConditions`, `SecretManagerSecretReplicationUserManagedReplicas`, `IamWorkloadIdentityPoolProviderOidc`), and sealed variants take the member's helper (`definition: .regex(DataLossPreventionStoredInfoTypeRegex(...))`, `trustSource: .oidc(...)`). A Magic Modules `write_only` input and its plaintext sibling are one sealed argument (`password: .passwordWo(...)`, `privateKey: .privateKeyWo(...)`), and `GoogleDataLossPreventionDeidentifyTemplate.deidentifyConfig`, `GoogleAccessContextManagerGcpUserAccessBinding.subject` and the SLO / alert-policy / TLS-policy / patch-schedule blocks gain sealed arguments. Inputs hidden by the hand-written overrides are exposed (Identity Platform sign-in and MFA, Private CA subordinate config, regional secret rotation and CMEK, ...). A `max_items = 1` block synthesizes as an object instead of a one-element list. See [MIGRATING.md](../../MIGRATING.md#security-and-operations-nested-blocks-use-derived-helper-types).
- **Breaking** — Cloud Run v2, Cloud Functions, Cloud Build, Cloud Scheduler, Cloud Tasks, Pub/Sub, Eventarc, Artifact Registry, Cloud Deploy, App Engine, Colab, Discovery Engine, Apigee and Vertex AI factories derive their nested helper types from the provider schema instead of hand-written helpers and `TfArg<Map>` blocks: helpers are named `<Resource><BlockPath>` (`CloudRunV2ServiceTemplateContainers`, `CloudSchedulerJobRetryConfig`, `ClouddeployTargetRun`), inputs naming a service account, topic, bucket or network take `RefTo<R>`, and the exactly-one / at-most-one groups inside them are sealed arguments whose variants take the member's helper (`target: .pubsubTarget(CloudSchedulerJobPubsubTarget(...))`, `event: .push(...)`, `updatePolicy: .automaticUpdatePolicy(...)`). A Cloud Run volume takes one `source` and an environment variable one `source` (`.value(...)` / `.valueSource(...)`), a rule the Cloud Run API enforces. Inputs hidden by the hand-written overrides are exposed. See [MIGRATING.md](../../MIGRATING.md#serverless-and-application-platform-nested-blocks-use-derived-helper-types).
- **Breaking** — AlloyDB, BigQuery, Bigtable, Cloud SQL, Data Catalog, Dataplex, Dataproc Metastore, Filestore, Firestore, Healthcare and Cloud Storage factories derive their nested helper types from the provider schema instead of hand-written helpers and `TfArg<Map>` blocks: helpers are named `<Resource><BlockPath>` (`SqlDatabaseInstanceSettingsIpConfiguration`, `StorageBucketLifecycleRuleAction`, `FilestoreInstanceFileShares`), inputs naming a network, KMS key, dataset, bucket or topic take `RefTo<R>`, and the exactly-one / at-most-one groups inside them are sealed arguments (`GoogleBigqueryJob(configuration: .query(...))`, `GoogleDataprocMetastoreService(capacity: .tier(...))`, `GoogleDatastreamConnectionProfile(endpoint: ...)`, `GoogleDatabaseMigrationServiceConnectionProfile(engine: ...)`). Inputs hidden by the hand-written overrides are exposed. A `max_items = 1` block synthesizes as an object instead of a one-element list. See [MIGRATING.md](../../MIGRATING.md#data-and-storage-nested-blocks-use-derived-helper-types).
- **Breaking** — Compute Engine nested blocks use derived helper types: `GoogleComputeInstance`, `GoogleComputeInstanceTemplate`, `GoogleComputeRegionInstanceTemplate`, `GoogleComputeInstanceFromTemplate`, `GoogleComputeBackendService`, `GoogleComputeRegionBackendService`, `GoogleComputeUrlMap`, `GoogleComputeRegionUrlMap` and `GoogleComputeResourcePolicy` drop their hand-written helpers and `TfArg<Map>` blocks, so their exactly-one groups are sealed and their network / subnetwork / KMS key / service account inputs take `RefTo<R>`. Helpers lose the doubled resource segment (`ComputeBackendServiceBackend`), list-block parameters take the block name (`backend`, `hostRule`, `pathMatcher`, `test`), `GoogleComputeResourcePolicy`'s policy blocks are one sealed `kind`, and `GoogleComputeRouter`'s `network` / `nccGateway` are one sealed `network`. Disks, images, snapshots, storage pools, interconnect attachments, router NATs / peers and instances expose the blocks their overrides left out (encryption keys, `params`, NAT `rules`, BGP `bfd`, ...). See [MIGRATING.md](../../MIGRATING.md).
- **Breaking** — `GoogleComputeRegionNetworkEndpointGroup`'s `cloudRun`, `cloudFunction` and `appEngine` are one nullable sealed argument, `serverless: .cloudRun(...)`. See [MIGRATING.md](../../MIGRATING.md).
- Every resource has a `ref` getter returning `RefTo<ItsClass>`, and so does every data source that reads a resource of this package — the reference the arguments naming another resource take.
- **Breaking** — 318 arguments that name another resource (network, subnetwork, service account, KMS crypto key, bucket, Pub/Sub topic and BigQuery dataset) take a `RefTo<Target>` instead of a `TfArg<String>`: `GoogleComputeSubnetwork(network: vpc.ref)`, `GooglePubsubSubscription(topic: topic.ref)`. The argument picks the attribute it emits; `.literal(...)`, `.variable(...)`, `.expression(...)` and `.arg(...)` take a value outside the Stack, and `.pinned('attr')` keeps emitting another attribute. See `MIGRATING.md`.
- **Breaking** — compute and networking input groups the Magic Modules YAML declares mutually exclusive are sealed types: 16 groups on 13 resources (`exactly_one_of` → a required sealed argument or helper field, `conflicts` → a nullable one), e.g. `GoogleComputeTargetHttpsProxy(certificates: .sslCertificates(...))`. Every compute / network / DNS / service-networking / certificate-manager / VMware Engine / edge override sets `deriveExactlyOne`, so a later MM group seals on the weekly bump. See [MIGRATING.md](../../MIGRATING.md).

- **Breaking** — data, storage, database and observability input groups the Magic Modules YAML declares mutually exclusive are sealed types: 35 groups on 20 resources, e.g. `GooglePubsubSubscription(delivery: .pushConfig(...))`, and `GoogleBigqueryDatasetAccess`'s eight principal / target inputs become one required argument whose `view` / `dataset` / `routine` variants keep their helper classes. Every data, storage, database, analytics and observability override (391 of them, BigQuery through Pub/Sub, Spanner, Dataplex, Dataproc, Healthcare, Logging and Monitoring) sets `deriveExactlyOne`, so a later MM group seals on the weekly bump. See [MIGRATING.md](../../MIGRATING.md).

- **Breaking** — AI / ML, serverless, Firebase, container / GKE, CI/CD and API-platform input groups the Magic Modules YAML declares mutually exclusive are sealed types: 35 groups on 25 resources, e.g. `GoogleFirebaseAppHostingTraffic(routing: .target(...))`. `GoogleGkeBackupBackupPlan`, `GoogleClouddeployCustomTargetType`, `GoogleCloudRunV2WorkerPool` and `GoogleVertexAiRagCorpus` derive typed nested helpers (their groups sit in blocks that were map literals). 357 more overrides set `deriveExactlyOne`. See [MIGRATING.md](../../MIGRATING.md).

- **Breaking** — security, identity, billing and operations input groups the Magic Modules YAML declares mutually exclusive are sealed types: 13 groups on 8 resources, e.g. `GoogleAccessContextManagerAccessLevel(definition: .basic(...))` and `GooglePrivatecaCertificate(request: ...)`. Every resource override now sets `deriveExactlyOne`. `GoogleChronicleFeed`'s 75-member `details` group seals too: `ChronicleFeedDetails(source: .amazonS3Settings(...))`. See [MIGRATING.md](../../MIGRATING.md).

- **Breaking** — requires Dart 3.10 (`sdk: ^3.10.0`, was `^3.6.0`). The generated wrappers were already formatted in the Dart 3.7+ tall style, so the constraint now matches them (pub.dev static analysis no longer reports a formatter mismatch).
- **Breaking** — no sealed type name repeats a block segment. A block holding nothing but one sealed group is the sealed type itself (`amount: .lastPeriodAmount(...)` on `GoogleBillingBudget`, `data: .resource(...)` on `GoogleDataplexDatascan`), several derived groups take clearer names (`GoogleLoggingSavedQuery(definition: ...)`, `DatastreamStreamSourceConfig(system: ...)`), and the variants of five hand-written sealed types are renamed: `StorageBucketObjectBody` (+ `Source` / `Content`), `ColabNotebookExecutionIdentity*`, `ComputeImageSource{Disk,Image,Snapshot}`, `ComputeRegionHealthCheck<Protocol>HealthCheckConfig`, `FirebaseAppHostingBuildSource*`. See [MIGRATING.md](../../MIGRATING.md).
- **Breaking** — `GoogleStorageFtpServer`'s `config` is the sealed argument derived from the Magic Modules `internal_config` / `external_config` group instead of a hand-written `StorageFtpServerConfig`: `config: .internalConfig(StorageFtpServerInternalConfig(...))`, and the consumer-list entries are `StorageFtpServerInternalConfigConsumerAcceptList` / `...RejectList`. `GoogleStorageFtpServer`, `GoogleStorageFtpUser`, `GoogleBigqueryDataTransferDataSourceEnrollment`, `GoogleVertexAiRagCorpus` and `GoogleNetworkServicesAgentConnectivityTemplate` take their identity arguments first and expose their output attributes as getters. See [MIGRATING.md](../../MIGRATING.md#googlestorageftpserver-config-uses-derived-helper-types).
- **Breaking** — `GoogleMonitoringSnooze`'s `criteria` / `interval` and `GoogleGeminiGdaObservabilitySetting` / `GoogleGeminiGibqObservabilitySetting`'s `conversationalAnalyticsSetting` take derived helper types instead of `TfArg<Map>` (`MonitoringSnoozeCriteria`, `GeminiGdaObservabilitySettingConversationalAnalyticsSetting`). The Observability, Monitoring snooze, Network Management monitoring provider and Gemini observability factories take their identity arguments first and expose their output attributes as getters; `GoogleNetworkManagementNetworkMonitoringProvider` reads its Magic Modules YAML. See [MIGRATING.md](../../MIGRATING.md#monitoring-snooze-and-gemini-observability-settings-use-derived-helper-types).
- Generated wrappers encode optional inputs as null-aware map elements (`'k': ?x`, `'k': ?x?.toTfJson()`) instead of `if (x != null) 'k': x` guards, regenerated with `terradart wrap`. No API change; synth output is unchanged.
- Seven `hashicorp/google` resources that were never wrapped get factories: `GoogleIamProjectAccessPolicy`, `GoogleIamFolderAccessPolicy` and `GoogleIamOrganizationAccessPolicy` (IAM v3 access policies), `GoogleMemorystoreAclPolicy`, `GoogleRedisClusterAclPolicy`, `GoogleVertexAiEvaluationMetric` and `GoogleFirestoreChangeStream`, whose database / collection-group scope is one sealed argument (`scope: .collectionGroupScope(...)`).

## 0.30.0 - 2026-09-28

- **Breaking** — targets `hashicorp/google` 8.x: the wrap fixture moves from `7.46.1` to `8.4.0` and `GoogleProvider` pins `~> 8.0`, so an existing root module needs `terraform init -upgrade`. The Dart API follows the provider (`secretDataWoVersion` / `secretAccessKeyWoVersion` are strings, `GoogleWorkflowsWorkflow.sourceContents` and `GoogleIamWorkforcePoolProviderScimTenant.claimMapping` are required, a handful of removed fields are gone). See [MIGRATING.md](../../MIGRATING.md) for the upgrade steps and the defaults 8.0 changes without a Dart signal.
- **Breaking** — the 22 factories for the types 8.0 removes are gone: 16 resources (`google_beyondcorp_app_*`, `google_iap_{brand,client}`, `google_ml_engine_model`, `google_notebooks_*` with their IAM factories, `google_vertex_ai_schedule`) and 6 data sources, with the `notebooks` barrel. Take those resources out of state before upgrading.
- **Breaking** — write-only secret choices are sealed: `GoogleSecretManagerSecretVersion(payload:)`, `BigqueryDataTransferConfigSensitiveParams(secretAccessKey:)` and `MonitoringUptimeCheckConfigHttpAuthInfo(password:)` take a required sealed value with a write-only and a plaintext variant.
- 16 types promoted from beta in 8.2 / 8.3 move here from `terradart_google_beta` (`google_biglake_hive_*` + IAM, `google_observability_*_settings`, `google_compute_network_edge_security_service`), without the `google-beta` provider pin.
- New factories for the 21 GA types 8.1–8.4 add, and for 13 data sources that had none (8 new in 8.1–8.4, 5 older), scaffolded by the weekly bump and queued in `tool/curation_backlog.yaml`. The catalog is now 1359 curated resource factories + 468 data sources (1827 entries).

## 0.29.0 - 2026-09-27

- `GoogleChronicleSoarNetwork` (`google_chronicle_soar_network`), exercised by the gated `chronicle_quickstart`. The catalog is now 1338 curated resource factories + 461 data sources (1799 entries).
- Weekly schema bumps 2026-09-13 and 2026-09-20 (Magic Modules YAML; `hashicorp/google` stays at `7.46.1`) change generated doc comments only.
- **Breaking** — `TimeProvider` / `TimeSleep` moved to the new `terradart_time` package; `package:terradart_google/time.dart` is gone. `Apis.enable` still inserts the propagation `TimeSleep` (now through a `terradart_time` dependency) and still requires `const TimeProvider()` on the stack, imported from `package:terradart_time/terradart_time.dart`. See [MIGRATING.md](../../MIGRATING.md).

## 0.28.1 - 2026-09-13

Lockstep release with `terradart_migrate` 0.28.1 (passthrough emission fix — a bare `Map` / `List` parameter no longer comes out as `TfArg.literal`). No `terradart_google` API changes.

## 0.28.0 - 2026-09-13

- **`GoogleProvider.alias`** (`provider "google" { alias = "eu" }`) and a **`provider:`** parameter on every resource factory and data source, for Terraform's `provider` meta-argument: `provider: 'google.eu'` selects an aliased configuration registered beside the default one, `provider: 'google-beta'` puts a GA type on the beta provider. `TimeProvider` takes `alias` too (#666).

## 0.27.0 - 2026-08-30

Lockstep release with `terradart_core` 0.27.0 (`TfVariable` / `Stack.addVariable` and `S3Backend`). No `terradart_google` API changes.
## 0.26.0 - 2026-08-24

Lockstep release. **Breaking** for `terradart_cloudflare` — see [MIGRATING.md](../../MIGRATING.md). No `terradart_google` API changes — the filled catalog and the `CloudflareZone.account` type change ship in `terradart_cloudflare`. Wrap fixture pin is `hashicorp/google` 7.45.0; generated wrappers are unchanged.

## 0.25.3 - 2026-08-23

Lockstep release. **No breaking changes** vs `0.25.2`. No `terradart_google` API changes — the new curated surface ships in `terradart_appwrite`.

## 0.25.2 - 2026-08-22

Lockstep release. **No breaking changes** vs `0.25.1`. No `terradart_google` API changes — the new curated surface ships in `terradart_cloudflare`.

## 0.25.1 - 2026-08-19

Lockstep release. **No breaking changes** vs `0.25.0`. No `terradart_google` API changes — the beta-only catalog fill ships in `terradart_google_beta`.

## 0.25.0 - 2026-08-15

Lockstep release. **No breaking changes** vs `0.24.0`.

The GA HashiCorp `google` provider catalog is filled. `google-beta` is coming soon.

### Added

- Remaining GA `hashicorp/google` resources and data sources. Catalog: **1332 curated resource factories + 461 data sources** (1793 catalog entries; 131 service barrels).
- Leftover and data-source examples on the apply-excluded path (`deferred_leftover_quickstart`, `data_source_leftover_quickstart`, and related skip-listed quickstarts).

## 0.24.0 - 2026-07-03

Lockstep release. **Breaking** — see [MIGRATING.md](../../MIGRATING.md).

### Breaking

- 19 resources' top-level nested blocks changed from `TfArg<Map<String, dynamic>>?` to generated typed helper classes (`deriveNestedTypes`): the app_engine surface (flexible/standard app versions, domain mapping, service network settings / split traffic), access_context_manager (access_level, service_perimeter), os_config (patch_deployment, os_policy_assignment), dataplex (asset, datascan, entry_link, task, zone), binary_authorization policy, compute (router_nat, router_peer), network_management connectivity_test, and recaptcha_enterprise_key. 49 nested enum sites are now typed `TerraformEnum`s. Serialized Terraform JSON is semantically unchanged (JSON key order may differ; `map(string)` attributes now require string values at compile time).
- Intentionally frozen subtrees stay `TfArg<Map>` via `nestedTypeExcludes`: os_policy_assignment's OS-policy resources DSL and datascan's scan-spec/profile subtrees.

## 0.23.0 - 2026-07-02

Lockstep release. **Breaking** — see [MIGRATING.md](../../MIGRATING.md).

### Breaking

- Six string fields became typed enums (serialized JSON unchanged): `GoogleAccessContextManagerServicePerimeter.perimeterType`, `GoogleComputeHaVpnGateway.gatewayIpVersion` / `.stackType`, `GoogleComputeNetworkPeering.stackType` / `.updateStrategy`, `GoogleComputeRouterPeer.advertiseMode`.
- `GoogleProvider.toTfJson()` / `TimeProvider.toTfJson()` (mirrors of the removed `StackProvider` shim) are gone; read `configArgs`.

## 0.22.0 - 2026-06-30

Lockstep release. **No breaking changes** vs `0.21.0`.

### Added

- Wave 76 — OS Config + Binary Authorization (5 factories): OS policy assignment, patch deployment, project policy, attestor, attestor IAM member. New `os_config` and `binary_authorization` barrels.
- Wave 77 — API security (3 factories): API Keys key, reCAPTCHA Enterprise key, Network Management connectivity test. New `apikeys` and `recaptcha` barrels. Catalog: **380 curated resource factories + 1 data source** (381 entries; 65 service barrels).
- [`vm_compliance_quickstart`](../../examples/vm_compliance_quickstart/) and [`api_security_quickstart`](../../examples/api_security_quickstart/).

## 0.21.0 - 2026-06-28

Lockstep release. **No breaking changes** vs `0.20.0`.

### Added

- Wave 74 — Dataplex lake operations (3 factories): zone, asset, zone IAM member. Catalog: **347 curated resource factories + 1 data source** (348 entries; 60 service barrels).
- [`dataplex_quickstart`](../../examples/dataplex_quickstart/) extended with zone + asset + zone IAM member.

## 0.20.0 - 2026-06-21

Lockstep release. **No breaking changes** vs `0.19.0`.

### Added

- Wave 73 — Cloud Bigtable (10 factories): instance, table, app profile, GC policy, authorized/logical/materialized views, schema bundle, instance/table IAM members. New `bigtable` barrel. Catalog: **343 curated resource factories + 1 data source** (344 entries; 60 service barrels).
- [`bigtable_quickstart`](../../examples/bigtable_quickstart/) exercises every Wave 73 factory.

## 0.19.0 - 2026-06-21

Lockstep release. **No breaking changes** vs `0.18.0`.

### Added

- Wave 72 — IAP App Engine IAM (3 `*_iam_member` factories): service, version, and app-wide App Engine IAP access. Catalog: **333 curated resource factories + 1 data source** (334 entries; 59 service barrels).
- [`iam_quickstart`](../../examples/iam_quickstart/) extended to exercise all three factories.

## 0.18.0 - 2026-06-21

Lockstep release. **No breaking changes** vs `0.17.1`.

### Added

- Wave 71 — App Engine (8 factories): application, URL dispatch rules, domain mapping, firewall rule, flexible/standard app versions, service network settings, service split traffic. New `app` barrel. Catalog: **330 curated resource factories + 1 data source** (331 entries; 59 service barrels).
- [`app_engine_quickstart`](../../examples/app_engine_quickstart/) exercises every Wave 71 factory.

## 0.17.1 - 2026-06-21

Lockstep release. No catalog or API changes vs `0.17.0`.

## 0.17.0 - 2026-06-21

Lockstep release. No catalog or API changes vs `0.16.0`.

## 0.16.0 - 2026-06-21

Lockstep release. **No breaking changes** vs `0.15.0`.

### Added

- Catalog grows to **322 curated resource factories + 1 data source** (323 entries; 58 service barrels).
- New service barrels and factories across Waves 42–70: Tags, Essential Contacts, Service Directory, Dataplex UC / glossary / lake, Workflows, Compute route / metadata / firewall policy / resource policy / disk attachment, Secret Manager / Parameter Manager, Document AI, Observability, Network Security lists, Healthcare (4 store types + IAM), GKE Hub, Cloud Deploy, BigLake, Gemini settings, Vertex AI dataset / Tensorboard / cache config, Network Connectivity hub, and BigQuery `dataset_access` (sealed access variants).
- Quickstarts and docs exercise every added catalog entry.

## 0.15.0 - 2026-06-20

Lockstep release. **No breaking changes** vs `0.14.0`.

### Added

- Catalog grows to **256 curated resource factories + 1 data source** (257 entries; 46 service barrels).
- BigQuery: `google_bigquery_routine_iam_member` plus authoritative routine IAM binding / policy adjuncts.
- Compute: zonal disk, regional instant snapshot, and regional instant snapshot IAM member / binding / policy adjuncts.
- New and extended service coverage: Apigee data collector / datastore, Dataplex data product / IAM member, License Manager configuration, Discovery Engine data store / search engine / IAM member / binding / policy, Config Deployment, Contact Center Insights encryption spec, Dialogflow SIP trunk, Network Connectivity service connection token transport, Chronicle custom list / native dashboard / dashboard chart, Migration Center wave, and Network Security ULL mirroring wave.
- Oracle Database@Google Cloud Waves 36–40: GoldenGate deployment / connection / assignment, ODB network / subnet, Autonomous Database, Base Database DB System, and Exadata / ExaDB infrastructure factories.
- Wave 41 IAM binding/policy adjuncts for BigQuery routine, Compute regional instant snapshot, and Discovery Engine search engine.

### Changed

- Quickstarts and docs now exercise every added catalog entry; examples include Apigee, Dataplex, Config Deployment, Network Connectivity, Network Security ULL, Migration Center, Chronicle, Oracle, and IAM binding/policy adjunct coverage.

### Fixed

- Backfilled `GoogleFilestoreSnapshot` in `compute_quickstart`.
- Aligned the Contact Center Insights barrel output directory with the wrap-init anchor.
- Added Config Deployment Gate 6 thunks for blueprint source variants.

## 0.14.0 - 2026-06-16

- Provider 7.36.0: `google_compute_address` gains the computed `address_id`
  getter.
- **Breaking**: `google_compute_region_backend_service.connection_tracking_policy`
  is now a typed `ComputeRegionBackendServiceRegionBackendServiceConnectionTrackingPolicy`
  (with `RegionBackendServiceConnectionPersistence` /
  `RegionBackendServiceTrackingMode` enums) instead of `TfArg<Map>`. See
  [MIGRATING.md](../../MIGRATING.md).

## 0.13.0 - 2026-06-14

Lockstep release. Folds in the unreleased 0.12.20 (Waves 33–35) plus the
AI-autonomous-maintenance design pass and harness work. **Breaking** — see
[MIGRATING.md](../../MIGRATING.md).

### Breaking

- `Apis.enable(stack, barrels: ...)` replaces `ApisEnablement.enable(...).registerOn(stack)` and the `ApiEnablement` bundle — one call registers the services plus the propagation `TimeSleep` and returns the dependency list.
- `TimeProvider` / `TimeSleep` moved here from `terradart_core` — import `package:terradart_google/time.dart`.
- `GoogleProvider.providerAlias` removed (a silent no-op: synth never emitted the alias).
- `google_certificate_manager_certificate_map_entry` — `hostname` / `matcher` replaced by a required sealed `match` (`CertificateManagerCertificateMapEntryMatch.hostname(...)` / `.matcher(...)`).
- `google_logging_saved_query` — `LoggingSavedQueryVisibility.privateVisibility` renamed to `.private` (now derived from Magic Modules).

### Added

- Wave 33 AlloyDB: `google_alloydb_cluster` / `google_alloydb_instance` / `google_alloydb_user`; new `alloydb` barrel.
- Wave 34 Cloud Filestore: `google_filestore_instance` / `google_filestore_backup` / `google_filestore_snapshot`; new `filestore` barrel.
- Wave 35: `google_alloydb_backup`; Memorystore for Memcached `google_memcache_instance` (new `memcache` barrel); Spanner `google_spanner_instance` / `google_spanner_database` (new `spanner` barrel).
- `GoogleRedisInstance` — `authEnabled`, `transitEncryptionMode`, `replicaCount`, `readReplicasMode` (+ `RedisInstanceTransitEncryptionMode` / `RedisInstanceReadReplicasMode` / `RedisInstancePersistenceMode` / `RedisInstanceMaintenanceStartTime`), `deletionProtection`, and reachable `maintenancePolicy` / `persistenceConfig`.
- `GoogleComputeUrlMap` / `GoogleComputeRegionUrlMap` — `defaultRouteAction` parameter.
- `TimeSleep.id` — typed ref to the completed-wait timestamp.
- Extended quickstarts: `cloud_sql_quickstart` (AlloyDB), `cloud_run_quickstart` (Redis cache + `Apis.enable` propagation).

### Fixed

- `GoogleRedisInstance` — the Wave 32 `maintenancePolicy` / `persistenceConfig` customSlots were silently dropped (missing from `paramOrder`); both now reach the constructor, are schema-complete (`start_time`, `persistence_mode`), and fully exported from the `redis` barrel.
- `secret_manager` barrel exports the sealed replication variants (`SecretManagerSecretAutoReplication` / `SecretManagerSecretUserManagedReplication`) the catalog already advertised.
- `google_alloydb_cluster` / `google_memcache_instance` — `deletionProtection` input wired (caught by the new parity gate).
- `google_vpc_access_connector` / `google_storage_hmac_key` / `google_storage_managed_folder` — class docs now carry the upstream Magic Modules descriptions (their MM fixtures were synced for the first time).
- `cloud_run_quickstart` — enables `secretmanager.googleapis.com` via `Barrels.secretManager` and wires `REDIS_HOST` into the service env from the cache's typed `host` ref.
- pubspec description no longer hardcodes a resource count (was stale at 118).

### Added (maintainer)

- New machine gates: barrel completeness (`per_service_barrel_test`), `deletion_protection` parity invariant, dead-customSlots `lint-override` rules, MM upstream fingerprint gate, the example API-enablement ratchet, pre-merge `pub publish --dry-run`, and `dart analyze tool/`. MM fixtures synced (73; zero enum drift). Catalog counts derived from `_catalog.g.dart`.

Catalog: **209 curated resource factories + 1 data source** (210 entries; 35 service barrels).

## 0.12.19 - 2026-06-12

### Added

- `ApiEnablement` / `ApisEnablement.enable` — wraps `Apis.required` with optional `TimeSleep` propagation delay (requires `TimeProvider` on the stack).
- Wave 32 Memorystore: `google_redis_instance` (`RedisInstanceTier`, `RedisInstanceConnectMode`); new `redis` barrel.
- Extended `cloud_run_quickstart` — Redis cache + `ApisEnablement` with 60s propagation sleep.

Catalog: **199 curated resource factories + 1 data source** (200 entries; 31 service barrels).

## 0.12.18 - 2026-06-12

### Added

- Wave 31 Private CA (2): `google_privateca_certificate_template` (identity constraints helpers), `google_privateca_ca_pool_iam_member`.
- Extended `compute_lb_quickstart` — ENTERPRISE pool tier, template + IAM member wired into CAS chain.

Catalog: **198 curated resource factories + 1 data source** (199 entries).

## 0.12.17 - 2026-06-12

### Added

- `Apis.required(barrels: [...])` — derives distinct `GoogleProjectService` resources from [Barrels] catalog names.
- `Barrels` enum — typed barrel selectors aligned with per-service `package:terradart_google/<barrel>.dart` imports.
- Shared `requiredApiForTerraformType` moved into the package (re-exported for `tool/` gates).

## 0.12.16 - 2026-06-12

### Added

- Wave 30 Private CA (1): `google_privateca_certificate` with `PrivatecaCertificateConfig`, `PrivatecaCertificateX509Config.serverTls()`, and CSR / inline-config issuance paths.
- Extended `compute_lb_quickstart` (CAS leaf cert after root CA).

Catalog: **196 curated resource factories + 1 data source** (197 entries).

## 0.12.15 - 2026-06-12

### Added

- Wave 29 Private CA (1): `google_privateca_certificate_authority` with `PrivatecaCertificateAuthorityConfig`, `PrivatecaCertificateAuthorityKeySpec`, and X.509 / key-algorithm enums.
- Extended `compute_lb_quickstart` (root CA → pool → issuance chain).

Catalog: **195 curated resource factories + 1 data source** (196 entries).

## 0.12.14 - 2026-06-12

### Added

- Wave 28 Private CA (1): `google_privateca_ca_pool` (`PrivatecaCaPoolTier`).
- New barrel: `privateca.dart` (30 service barrels total).
- Extended `compute_lb_quickstart` — `GooglePrivatecaCaPool` referenced by issuance config.

Catalog: **194 curated resource factories + 1 data source** (195 entries).

## 0.12.13 - 2026-06-12

### Added

- Wave 27 Certificate Manager (2): trust config (`CertificateManagerTrustConfigTrustStore` helpers), certificate issuance config (`CertificateManagerCertificateIssuanceConfigCertificateAuthorityConfig` for CAS `ca_pool` references).
- Extended `compute_lb_quickstart` and `pubsub_quickstart` (`GoogleProject` data source).

Catalog: **193 curated resource factories + 1 data source** (194 entries).

## 0.12.12 - 2026-06-12

### Breaking

Seven existing factories now use **required sealed virtual slots** instead of
optional per-block constructor params, enforcing GCP `exactly_one_of` at compile
time:

| Factory | New required param | Sealed type |
| --- | --- | --- |
| `GoogleComputeFirewall` | `rulePolicy` | `ComputeFirewallRulePolicy` |
| `GoogleComputeHealthCheck` | `protocol` | `ComputeHealthCheckProtocol` |
| `GoogleComputeRegionHealthCheck` | `protocol` | `ComputeRegionHealthCheckProtocol` |
| `GoogleMonitoringUptimeCheckConfig` | `target` | `MonitoringUptimeCheckConfigTarget` |
| `GoogleBigqueryJob` | `jobConfiguration` | `BigqueryJobConfiguration` |
| `GoogleBigqueryConnection` | `backend` | `BigqueryConnectionBackend` |
| `GoogleCloudbuildTrigger` | `buildSpec` | `CloudbuildTriggerBuildSpec` |

Migration guide: [MIGRATING.md](../../MIGRATING.md) (`0.12.11 → 0.12.12`).

Updated quickstarts: `compute_lb_quickstart`, `monitoring_quickstart`,
`bigquery_quickstart`, `cloud_build_quickstart`.

Catalog unchanged: **191 curated resource factories + 1 data source** (192 entries).

## 0.12.11 - 2026-06-09

### Added

- Wave 25 Service Networking (1): VPC Access connector (`VpcAccessConnectorSubnet` helper for subnet mode).
- Wave 26 Certificate Manager (4): DNS authorization, certificate (`CertificateManagerCertificateProvisioningSource` sealed managed/self-managed), certificate map, certificate map entry.

New barrel: `certificate_manager.dart` (29 service barrels total).

Catalog: **191 curated resource factories + 1 data source** (192 entries).

### Changed

- `GoogleArtifactRegistryRepository` — `remoteRepositoryConfig` now exposes typed `dockerRepository`, `mavenRepository`, and `npmRepository` blocks with public-registry enums (`ArtifactRegistryDockerPublicRepository`, `ArtifactRegistryMavenPublicRepository`, `ArtifactRegistryNpmPublicRepository`) and a shared deprecated `ArtifactRegistryRepositoryArtifactRegistryRemoteCustomRepository` helper. `advancedExtra` remains for `python_repository` and other rare upstreams.

## 0.12.10 - 2026-06-09

### Breaking

Finite schema fields across many existing factories now use typed enums and
nested helpers instead of `TfArg<String>` / raw maps. New Wave 23–24 factories
ship with enums from day one. Full migration table:
[MIGRATING.md](../../MIGRATING.md) (`0.12.9 → 0.12.10`).

Highlights:

- Top-level enum conversions (e.g. `ServiceAttachmentConnectionPreference`,
  `RegionSecurityPolicyType`, `BigqueryDatapolicyDataPolicyType`, …).
- Nested helper conversions (Armor WAF/rate-limit blocks, URL map cache policy /
  metadata filters, DNS routing policy, Pub/Sub schema settings, GKE backup
  restore config, Cloud Run worker pool template, Artifact Registry APT/YUM
  remote bases, …).
- `GoogleComputeRegionSecurityPolicy` now requires embedded `rules` (standalone
  `GoogleComputeRegionSecurityPolicyRule` remains for additional rules).

### Added

- Wave 23 DNS (2): record set, project policy.
- Wave 23 Eventarc (1): Google channel config.
- Wave 23 Cloud Run (1): v2 worker pool.
- Wave 23 IAP (1): web backend service IAM member.
- Wave 24 DNS (2): response policy, response policy rule.
- Wave 24 Cloud Run (1): v2 worker pool IAM member.
- Wave 24 Compute (1): Cloud Router.
- Wave 24 BigQuery (1): datapolicy data policy IAM member.

Catalog: **186 curated resource factories + 1 data source** (187 entries).

## 0.12.9 - 2026-06-09

### Added

- Wave 22 BigQuery (4): Analytics Hub data-exchange IAM member, listing IAM member, listing subscription, connection IAM member.
- Wave 22 Compute (1): regional security policy rule.

Catalog: **176 curated resource factories + 1 data source** (177 entries). Additive; no breaking API changes vs `0.12.8`.

## 0.12.8 - 2026-06-10

### Added

- Wave 17 Eventarc (5): channel, enrollment, google API source, message bus, pipeline.
- Wave 18 Compute LB internals (9): target SSL/TCP proxies, regional TCP proxy, service attachment, regional SSL/Armor policies, global/regional network endpoints, security policy rule.
- Wave 19 BigQuery governance (6): reservation assignment, row access policy, data policy, Analytics Hub exchange/listing, BI reservation.
- Wave 20 Storage + Cloud SQL (3): managed folder, SSL cert, source representation instance.
- Wave 21 Firebase App Check (1): reCAPTCHA v3 config.

Catalog: **171 curated resource factories + 1 data source** (172 entries). Additive; no breaking API changes vs `0.12.7`.

## 0.12.7 - 2026-06-10

**ADDED** — Waves 12–15:

- **Wave 12 (Monitoring):** `google_monitoring_slo`, `google_monitoring_group`, `google_monitoring_custom_service`, `google_monitoring_monitored_project`; `monitoring.dart` extended (10 factories total).
- **Wave 13 (Compute LB):** `google_compute_region_ssl_certificate`, `google_compute_network_endpoint`.
- **Wave 14 (KMS):** `google_kms_crypto_key_version`.
- **Wave 15:** `google_pubsub_schema_iam_member`, `google_storage_hmac_key`.
- **Wave 16 (Logging analytics):** `google_logging_log_scope`, `google_logging_linked_dataset`; `logging.dart` extended (11 factories total).

Catalog: **147 curated resource factories + 1 data source** (148 entries). Additive; no breaking API changes vs `0.12.6`.

## 0.12.6 - 2026-06-09

**ADDED** — Wave 10 (GKE Backup):

- `google_gke_backup_backup_plan` / `google_gke_backup_restore_plan`
- `google_gke_backup_backup_channel` / `google_gke_backup_restore_channel`
- Plan-scoped IAM: `*_iam_member` (×2; binding/policy stay uncurated — member-only IAM policy)
- New `package:terradart_google/gke_backup.dart` barrel (28 service barrels total).

**ADDED** — Wave 11 (Logging project ops):

- `google_logging_project_bucket_config` — project log bucket (retention, analytics).
- `google_logging_log_view` — filtered view into a log bucket.
- `google_logging_log_view_iam_member` — additive IAM on a log view (`*_binding` / `*_policy` stay uncurated).
- `google_logging_project_exclusion` — project-wide log exclusion.
- `google_logging_saved_query` — saved Logs Explorer / Ops Analytics query.
- `logging.dart` barrel extended (9 factories total).

Catalog: **136 curated resource factories + 1 data source** (137 entries). Additive; no breaking API changes vs `0.12.5`.

## 0.12.5 - 2026-06-09

**ADDED** — Wave 9 (GKE Hub):

- `google_gke_hub_fleet` — project default fleet.
- `google_gke_hub_membership` — enroll a [GoogleContainerCluster] in the fleet.
- `container.dart` barrel extended (4 factories total).

Catalog: **125 curated resource factories + 1 data source** (126 entries). Additive; no breaking API changes vs `0.12.4`.

## 0.12.4 - 2026-06-09

**ADDED** — Wave 8 (GKE core):

- `google_container_cluster` — GKE cluster on an existing VPC / subnetwork.
- `google_container_node_pool` — node pool attached to a cluster.
- New `package:terradart_google/container.dart` barrel.

Catalog: **123 curated resource factories + 1 data source** (124 entries). Additive; no breaking API changes vs `0.12.3`.

## 0.12.3 - 2026-06-09

**CHANGED** — breaking API fix for WIF provider oneof typing:

- `GoogleIamWorkloadIdentityPoolProvider` now takes required
  `trustSource: IamWorkloadIdentityPoolProviderTrustSource` (sealed) instead
  of optional `oidc` / `aws` / `saml` / `x509` constructor params.
- Trust helper types renamed: `IamWorkloadIdentityPoolProviderOidcTrust`,
  `…AwsTrust`, `…SamlTrust`, `…X509Trust` (+ `IamWorkloadIdentityPoolProviderTrustSource`).

See root `MIGRATING.md` (0.12.2 → 0.12.3). Catalog size unchanged (122 entries).

## 0.12.2 - 2026-06-09

**ADDED** — two curated factories for external HTTPS LB + GitHub Actions federation paths:

- `google_iam_workload_identity_pool_provider` — OIDC / AWS / SAML / X.509 trust bindings for [GoogleIamWorkloadIdentityPool].
- `google_iap_web_backend_service_iam_binding` — authoritative IAP access on external HTTPS load balancer backend services.
- New `package:terradart_google/iap.dart` barrel.

Catalog: **121 curated resource factories + 1 data source** (122 entries). Additive; no breaking API changes vs `0.12.1`.

## 0.12.1

No user-facing changes. Lockstep version bump alongside the `terradart_agent` v0.12.1 fix. The generated catalog and public surface are unchanged from 0.12.0.

## 0.12.0

**ADDED** — ships a generated static catalog of the curated factory surface. Additive change; no breaking modifications to the v0.11.0 API and no resource additions or removals (still 118 curated GCP factories + 1 data source).

- Bumped `terradart_core` constraint to `^0.12.0` (and `terradart_codegen` dev-dep to `^0.12.0`).
- **New `package:terradart_google/catalog.dart` barrel** — the introspection entry point, separate from the umbrella so existing consumers are unaffected.
- **New hand-written `CatalogEntry` / `CatalogKind` types** (`lib/src/catalog_entry.dart`) — the public catalog API. `CatalogEntry` describes one curated factory (tfType, Dart class name, per-service barrel, kind, summary, constructor params, nested helper types, sensitive fields, doc comment); `CatalogKind` distinguishes a managed `resource` from a read-only `dataSource`.
- **New generated `terradartCatalog`** (`lib/src/_catalog.g.dart`) — a `const List<CatalogEntry>` with one entry per curated resource and data source, regenerated by `terradart wrap` (verified under `wrap --check`; never hand-edited). Consumed by `terradart-mcp` (the `terradart_agent` package) to answer catalog queries without analyzing the wrapper source.

## 0.11.0 - 2026-MM-DD

**BREAKING** — pre-1.0 polish wave consuming the `terradart_core` 0.11.0 / `terradart_codegen` 0.11.0 changes (ADR-0016, ADR-0017). v0.x permits breaking changes. See [MIGRATING.md](../../MIGRATING.md) for before / after snippets.

- Bumped `terradart_core` constraint to `^0.11.0` (and `terradart_codegen` dev-dep to `^0.11.0`).
- **118 curated GCP factories + 1 data source retained** — no resource additions or removals in this release. The polish wave focuses on identifier-rename propagation and pubspec hygiene.
- **All 118 wrappers regenerated with unprefixed identifiers.** Every emitted wrapper now exposes `static const String tfType` (was `$tfType`), `Set<String> get sensitiveFields` (was `$sensitiveFields`), and `bool get supportsDeletionProtection` where applicable (was `$supportsDeletionProtection`). External code that read these by `$`-prefixed name must drop the prefix. The two getters are annotated `@protected`; non-subclass reads require an `// ignore: invalid_use_of_protected_member` directive with rationale.
- **All emitted enums implement `TerraformEnum`.** Every enum declaration emitted by `terradart_codegen` 0.11.0 carries the `implements TerraformEnum` clause and `@override final String terraformValue;`. Mostly invisible to direct users; matters when authoring custom hand-rolled enums (must add the `implements` clause to satisfy `TfArg<MyEnum>.literal`).
- **Hosted pubspec carets.** Examples no longer carry `path:` deps to sibling packages; they are workspace members of the monorepo and resolve against the published versions on pub.dev.

## 0.10.0 - 2026-MM-DD

**ADDED** — small Firestore master-data IaC support. Additive change; no breaking modifications to v0.9.0 API.

- `google_firestore_document` curated. Manages a single Firestore document as a Terraform resource. Intended for **small fixed master-data sets** (feature flags, pricing tiers, lookup tables, regional config).
- `FirestoreFields.encode(Map<String, Object?>)` static method added — converts a Dart map to the Firestore wire-format JSON string expected by `fields`. 11-type coverage: `null`, `bool`, `int` (string-encoded for 64-bit precision), `double`, `String`, `DateTime` (UTC-ISO-8601), `Uint8List` (base64), `List` (recursive), `Map<String, Object?>` (recursive), `FirestoreReference`, `FirestoreGeoPoint`. Unsupported types throw `ArgumentError` at synth time.
- `FirestoreReference(String path)` sentinel for `referenceValue` (document-path) Firestore values.
- `FirestoreGeoPoint({latitude, longitude})` sentinel for `geoPointValue` Firestore values.

### Supersedes 0.3.0-dev note

The 0.3.0-dev CHANGELOG entry listed `google_firestore_document` as "intentionally not curated (IaC anti-pattern at production scale)". That assessment holds for production-scale datasets (1000s of documents with frequent app-side writes drifting from Terraform state). For **small fixed master-data sets** (feature flags, pricing tiers, lookup tables, regional config) the IaC pattern is appropriate and reproducible — v0.10.0 enables this case.

Use `FirestoreFields.encode(...)` for the `fields` argument; the helper handles the type-discriminated Firestore wire format automatically. See `recipes/firestore-seeded-data/` in `terradart-cookbook` for a worked example.

## 0.9.0 - 2026-05-21

**BREAKING** — pre-1.0 polish wave. Coordinated rename pass + behaviour fixes consuming Plans 1-3 from terradart_core / terradart_codegen (0.9.x staging for the 1.0 surface; breaking changes still permitted within 0.9.x → 1.0):

- Bumped `terradart_core` constraint to `^0.9.0`.
- 118 curated GCP factories + 1 data source retained — no resource additions or removals in this release. The polish wave focuses on naming consistency, sensitive-field correctness, and Stack-level devMode.
- **Service-prefixed nested helpers**: every nested helper class is `<Service><Resource><HelperName>` shape. Affects logging, bigquery, secret_manager, sql, cloud_run, monitoring, pubsub, and other barrels with formerly unprefixed helpers. See MIGRATING.md for the full table.
- **`TfArg<T>`-wrapped nested-helper fields** — uniform across all barrels. Monitoring uptime check's previously plain `String` fields are now `TfArg<String>`.
- **`.iamMember`** getter (was `.member`) on `GoogleServiceAccount` and analogous IAM-member-emitting resources.
- **`.locationRef`** added on `GoogleCloudRunV2Service` + `GoogleCloudRunV2Job`.
- **Enum values verbose-natural** — `Comparison.lessThan` (was `.lt`), `Aligner.alignNextOlder` (was `.nextOlder`), etc. See MIGRATING.md for the per-barrel table.
- **`deletion_protection` synth-time devMode** — when `Stack(devMode: true)`, the 6 curated resources with a `deletion_protection` schema attribute emit `deletion_protection: false`. Production stacks leave `devMode: false` (default).
- **Sensitive masking removed in favour of `SensitiveLiteralError`** — see `terradart_core` CHANGELOG entry.

See [MIGRATING.md](../../MIGRATING.md) for the migration guide with `find` + `sed` recipes.

## 0.8.0-dev - 2026-05-19

### Wave 7 — Data ops + observability + CI/CD (Plan 5.H, final wave before v1.0.0)

Adds **23 GA resources** covering Data operations + observability + CI/CD on Google Cloud. terradart_google now ships **118 curated resource factories + 1 data source** across **27 per-service barrels**.

**Cloud Build CI/CD (4):**

- `google_cloudbuild_trigger`
- `google_cloudbuild_worker_pool`
- `google_cloudbuildv2_connection` (SCM — GitHub App / Bitbucket / GitLab v2)
- `google_cloudbuildv2_repository`

**Artifact Registry (2):**

- `google_artifact_registry_repository` (Docker / Maven / npm / Python / Apt / Yum / Go / Generic / KFP)
- `google_artifact_registry_repository_iam_member`

**Logging (3):**

- `google_logging_metric` (corrected from the plan's `google_logging_log_metric` — the actual Terraform provider resource is `google_logging_metric`)
- `google_logging_folder_sink`
- `google_logging_organization_sink`

(`google_logging_project_sink` was already curated since Wave 2 and is unchanged.)

**Monitoring (5):**

- `google_monitoring_notification_channel`
- `google_monitoring_uptime_check_config`
- `google_monitoring_dashboard`
- `google_monitoring_metric_descriptor`
- `google_monitoring_service` (SLO — only `basic_service` variant is exposed by the provider schema; the other 8 SLO service-type variants listed in the original spec are not present and cannot be set via Terraform)

**BigQuery Data ops (6):**

- `google_bigquery_job` (one-of: `query` / `load` / `extract` / `copy`; ephemeral — for scheduled work use `data_transfer_config`)
- `google_bigquery_routine`
- `google_bigquery_data_transfer_config`
- `google_bigquery_reservation`
- `google_bigquery_capacity_commitment`
- `google_bigquery_connection` (one-of with 7 schema-present variants: `cloud_sql` / `cloud_spanner` / `aws` / `azure` / `cloud_resource` / `spark` / `configuration`; `vertex_ai` and `salesforce_data_cloud` listed in the original spec are not in the GA provider schema)

**Adjacent event-driven Data ops (3):**

- `google_eventarc_trigger` (destination one-of: `cloud_run_service` / `cloud_function` / `workflow` / `http_endpoint` / `gke`; `gke` and `retry_policy` block are schema-required additions not in the original spec)
- `google_pubsub_schema` (`PROTOCOL_BUFFER` / `AVRO`)
- `google_storage_notification`

**New per-service barrels:** `cloud_build.dart`, `artifact_registry.dart`, `eventarc.dart` (24 → 27 barrels).

**Quickstart:** `examples/cloud_build_quickstart/` — full CI/CD pipeline end-to-end.

**Constraint bump:** `terradart_core: ^0.8.0-dev` (lockstep).

**Note on Wave 7 final count vs original spec:** the original Plan 5.H spec targeted 25 new resources (96 → 121). Schema-of-truth verification during execution removed 2 from scope: the plan's `google_logging_log_metric` was a misnaming (already covered by the existing `google_logging_project_sink` curation since Wave 2 means logging adds 3 not 4 new), and `google_artifact_registry_vpcsc_config` is beta-only and not in the GA schema. Final delivery: 23 new resources (96 → 119 = 118 factories + 1 data source).

## 0.7.0-dev - 2026-05-19

### Wave 6 — Compute LB stack (Plan 5.G)

Adds **25 GA resources** covering the L7 Application Load Balancer stack on Google Cloud. terradart_google now ships **96 curated resources** across **24 per-service barrels**.

**L7 Global Application LB core (8):**

- `google_compute_global_forwarding_rule`
- `google_compute_target_http_proxy`, `google_compute_target_https_proxy`
- `google_compute_url_map`
- `google_compute_backend_service` (global)
- `google_compute_managed_ssl_certificate`, `google_compute_ssl_certificate`
- `google_compute_backend_bucket`

**L7 Regional/Internal Application LB core (5):**

- `google_compute_forwarding_rule` (regional)
- `google_compute_region_target_http_proxy`, `google_compute_region_target_https_proxy`
- `google_compute_region_url_map`
- `google_compute_region_backend_service`

**Health checks (2):**

- `google_compute_health_check`, `google_compute_region_health_check` (unified HTTP/HTTPS/TCP/SSL/HTTP2/GRPC)

**MIG / Autoscaler (5):**

- `google_compute_instance_template`
- `google_compute_instance_group_manager`, `google_compute_region_instance_group_manager`
- `google_compute_autoscaler`, `google_compute_region_autoscaler`

**NEG (3):**

- `google_compute_network_endpoint_group` (zonal)
- `google_compute_global_network_endpoint_group` (Internet)
- `google_compute_region_network_endpoint_group` (Cloud Run / Cloud Functions Gen 2 / App Engine flex)

**Cloud Armor + SSL Policy (2):**

- `google_compute_security_policy` (Cloud Armor; rules inline; CEL expressions as raw `String`)
- `google_compute_ssl_policy` (TLS profile + min_tls_version)

**Quickstart:** `examples/compute_lb_quickstart/` — full L7 Global Application LB chain end-to-end.

**Constraint bump:** `terradart_core: ^0.7.0-dev` (lockstep).

## 0.6.0-dev - 2026-05-18

Wave 5: adds 22 new GA resources across IAM completion + Cloud SQL + `*_iam_member` fill. terradart_google now 71 resources, 24 per-service barrels.

### Added — resources

- **IAM** (5): `google_project_iam_member`, `google_project_iam_custom_role`, `google_service_account_iam_member`, `google_service_account_key`, `google_iam_workload_identity_pool`.
- **Cloud SQL** (3 + 2 network adjuncts): `google_sql_database_instance`, `google_sql_database`, `google_sql_user`, `google_service_networking_connection`, `google_compute_global_address`.
- **Cloud Run v2** (1 + 2 IAM): `google_cloud_run_v2_job`, `google_cloud_run_v2_service_iam_member`, `google_cloud_run_v2_job_iam_member`.
- **`*_iam_member` fill** (9): `google_bigquery_dataset_iam_member`, `google_bigquery_table_iam_member`, `google_storage_bucket_iam_member`, `google_kms_crypto_key_iam_member`, `google_kms_key_ring_iam_member`, `google_compute_instance_iam_member`, `google_compute_disk_iam_member`, `google_compute_subnetwork_iam_member`, `google_dns_managed_zone_iam_member`.

### Added — per-service barrels

2 new barrels: `cloud_sql.dart`, `service_networking.dart`. The umbrella `terradart_google.dart` re-exports them transitively.

### Added — quickstart examples

1 new end-to-end stack: `cloud_sql_quickstart` (Cloud SQL instance + database + user with private-IP wiring through `service_networking_connection` + `compute_global_address`). 7 existing quickstarts (iam, cloud_run, bigquery, storage, kms, compute, dns) extended with `*_iam_member` showcases.

### Notes

- IAM-binding variants remain `*_iam_member` only (additive / safe). `_iam_binding` (authoritative per role) and `_iam_policy` (authoritative for resource) are out of scope; demand-driven follow-up tracked under GitHub label `wave-5-followup`.
- WIF pool shipped without its provider sibling (`iam_workload_identity_pool_provider`); the pool alone is meaningful for identity grouping. Provider deferred to a future wave.
- Cloud SQL replicas / read pools deferred to a future wave; `sql_database_instance` covers the single-primary case which is the dominant deployment shape.
- Spec originally targeted `google_compute_network_iam_member`, but Google Cloud does not expose VPC-network-level IAM at that granularity. Substituted with `google_compute_disk_iam_member` — same rationale (resource-scoped grants without project-wide compute admin) and a real production pattern (backup SAs scoped to specific data disks).
- Plan 5.E weekly drift PR cron remained active during Wave 5 as the automation's first real-world evaluation vehicle. See `docs/superpowers/notes/2026-05-18-plan5e-vehicle-eval.md` (local) for operational findings; Task 8 will produce that note.

## 0.5.0-dev

**BREAKING** — Plan 5.X: schemantic removal.

- Dropped `package:schemantic` runtime dep.
- Dropped `package:terradart_annotations` runtime dep.
- Deleted all 48 `.schema.dart` + 48 `.schema.g.dart` files under `lib/src/generated/`.
- 96 wrapper files regenerated: no `_<Resource>SchemaInstance` stub, no `extends Resource<$<R>>` (now `extends Resource`), no `schema:` constructor arg, file-private `_<resource>Sensitive` const inline (previously imported as public const from `.schema.dart`).
- Sensitive masking unchanged — IR-derived const Set → wrapper `$sensitiveFields` getter → `JsonEncoder.encodeArgMapWithSensitive`.
- Dropped `build_runner` dev_dep (no more schemantic generation).
- Dart SDK floor restored to `^3.6.0` (was `^3.10.0` solely for schemantic).
- See [ADR-0013](../../docs/decisions/0013-drop-schemantic-and-flatten-resource-type.md) for full rationale.

## 0.4.0-dev - 2026-05-17

### Added

- `BucketObjectContent` sealed class (in `storage/google_storage_bucket_object.dart`) now exposes an `encode()` method for parity with other sealed-class encoders. No production behavior change — the parent factory still wires `blockKey + value` directly into the argMap.
- Gate 6 (`test/synth/encode_round_trip_test.dart`) — 34 sealed-class members across 11 sealed classes now exercise encode round-trip structural assertions (see `terradart_codegen` 0.4.0-dev for the gate's contract).

## 0.3.0-dev - 2026-05-16

Wave 4: adds 21 new GA resources across 6 Firebase / Cloud Functions / Firestore services. terradart_google now 49 resources, 22 per-service barrels.

### Added — resources

- **Cloud Functions Gen 2** (2): `google_cloudfunctions2_function`, `google_cloudfunctions2_function_iam_member`.
- **Firestore** (5): `google_firestore_database`, `google_firestore_field`, `google_firestore_index`, `google_firestore_backup_schedule`, `google_firestore_user_creds`.
- **Firebase App Hosting** (5): `google_firebase_app_hosting_backend`, `_build`, `_default_domain`, `_domain`, `_traffic`.
- **Firebase App Check** (7): `_recaptcha_enterprise_config`, `_play_integrity_config`, `_app_attest_config`, `_device_check_config`, `_service_config`, `_debug_token`, `_resource_policy`.
- **Firebase Data Connect** (1): `google_firebase_data_connect_service`.
- **Firebase Remote Config** (1): `google_firebase_remote_config_remote_config`.

### Added — per-service barrels

6 new barrels following Plan 5.B convention: `cloud_functions.dart`, `firestore.dart`, `firebase_app_hosting.dart`, `firebase_app_check.dart`, `firebase_data_connect.dart`, `firebase_remote_config.dart`. The umbrella `terradart_google.dart` re-exports them transitively — existing umbrella consumers see all new resources without code change.

### Added — quickstart examples

6 new end-to-end stacks under `examples/`: `cloud_functions_quickstart`, `firestore_quickstart`, `firebase_app_hosting_quickstart`, `firebase_app_check_quickstart`, `firebase_data_connect_quickstart`, `firebase_remote_config_quickstart`. Each validated by CI `terraform_validate` matrix.

### Notes

- `google-beta` provider integration intentionally out of scope; tracked at GitHub Issue with `wave-4.5-candidate` label for demand-driven promotion.
- `google_firestore_document` intentionally not curated (IaC anti-pattern at production scale).
- IAM pattern remains `*_iam_member` only; `_iam_binding` / `_iam_policy` deferred to a future universal IAM spec.
- `AppCheckEnforcementMode` enum is declared once in `firebase_app_check_service_config` and re-imported by `firebase_app_check_resource_policy` — single source of truth for the shared enum.

## 0.2.1-dev - 2026-05-16

No API change since the 0.2.0-dev attempt. Neither 0.1.0-dev nor 0.2.0-dev reached pub.dev for this package — 0.1.0-dev was blocked by an unrelated `terradart_google` job failure, and 0.2.0-dev was blocked by the upstream `terradart_codegen` failure in the parallel matrix. 0.2.1-dev ships through a re-ordered publish pipeline (`publish-google` now waits for `publish-codegen` instead of the parallel `publish-leaves` matrix) and is the first version of this package to land on pub.dev.

## 0.2.0-dev - 2026-05-16

No API change since the 0.1.0-dev attempt. The 0.1.0-dev publish run did not reach pub.dev for this package (the leaf packages succeeded but `terradart_google` did not); 0.2.0-dev is the first version to ship the full surface documented below.

## 0.1.0-dev - 2026-05-14

Adds 15 new GCP resource factories. Total surface: **28 resources + 1 data source**.

### Added — resources

- **Compute** (5): `google_compute_network`, `google_compute_address`, `google_compute_subnetwork`, `google_compute_firewall`, `google_compute_instance`.
- **BigQuery** (2): `google_bigquery_dataset`, `google_bigquery_table`.
- **KMS** (2): `google_kms_key_ring`, `google_kms_crypto_key`.
- **Cloud Storage** (2): `google_storage_bucket`, `google_storage_bucket_object`.
- **DNS** (1): `google_dns_managed_zone`.
- **Cloud Run v2** (1): `google_cloud_run_v2_service`.
- **Logging** (1): `google_logging_project_sink`.
- **Monitoring** (1): `google_monitoring_alert_policy`.

### Added — typed enums

Each new resource ships typed Dart enums for every schema field with a fixed value set — `TfArg<MyEnum>.literal(MyEnum.foo)` encodes to the Terraform string via the new `.terraformValue` convention (see `terradart_core` 0.1.0-dev). Examples: `RoutingMode`, `AddressType`, `NetworkTier`, `BucketStorageClass`, `LifecycleActionType`, `DatasetStorageBillingModel`, `KmsKeyPurpose`, `KmsProtectionLevel`, `DnsZoneVisibility`, `DnssecState`, `DnssecKeyAlgorithm`, `Ingress`, `LaunchStage`, `ScalingMode`, `ExecutionEnvironment`, `OnHostMaintenance`, `ProvisioningModel`, `AlertCombiner`, `AlertSeverity`, `Comparison`, `Aligner`, `Reducer`.

### Added — sealed types for exactly-one-of nested blocks

- `Access` (`google_bigquery_dataset.access`) — 8 variants: `AccessUserByEmail`, `AccessGroupByEmail`, `AccessSpecialGroup`, `AccessDomain`, `AccessIamMember`, `AccessView`, `AccessDataset`, `AccessRoutine`.
- `BucketObjectContent` (`google_storage_bucket_object`) — `BucketObjectFromSource`, `BucketObjectFromContent`.
- `EnvVarSource` (`google_cloud_run_v2_service.template.containers.env`) — `EnvVarFromLiteral`, `EnvVarFromSecret`.
- `VolumeSource` (`google_cloud_run_v2_service.template.volumes`) — `VolumeSecret`, `CloudSqlVolume`, `EmptyDirVolume`, `GcsVolume`, `NfsVolume`.

### Added — nested-block helpers

Each resource that has nested blocks exposes them as typed Dart classes (e.g. `BootDisk`, `NetworkInterface`, `Scheduling`, `Versioning`, `LifecycleRule`, `LifecycleAction`, `LifecycleCondition`, `PrivateVisibilityConfig`, `DnssecConfig`, `Template`, `ServiceContainer`, `ContainerResources`, `ContainerPort`, `VolumeMount`, `AlertCondition`, `ConditionThreshold`, `Aggregation`, `AlertStrategy`, `Documentation`, ...). All helpers carry `toArgMap()` and serialize via the standard `TfArg.literal([...])` pattern.

### Added — per-service barrels

- Per-service barrels (`package:terradart_google/<service>.dart`) for every
  curated service. Example: `import 'package:terradart_google/pubsub.dart';`
  re-exports `GooglePubsubTopic`, `GooglePubsubSubscription`, both IAM
  bindings, and their nested helpers — and nothing else.
- `package:terradart_google/provider.dart` exports `GoogleProvider` and the
  pinned-version constants for the `hashicorp/google` provider.
- `package:terradart_google/data.dart` exports the `GoogleProject` data
  source.

### Changed

- `package:terradart_google/terradart_google.dart` umbrella now re-exports
  the per-service barrels instead of inlining every symbol export. Every
  previously-exported symbol is still available through the umbrella —
  zero migration required for existing consumers.

### Quickstart examples

9 new end-to-end stacks under `examples/` showing every new resource: `compute_quickstart`, `kms_quickstart`, `storage_quickstart`, `bigquery_quickstart`, `dns_quickstart`, `ops_quickstart`, `cloud_run_quickstart`, `monitoring_quickstart` (+ extensions to existing ones). Total examples: 14.

### Notes

- Pre-alpha. Pin tightly.
- One cross-resource collision was resolved by renaming the helper class for cloud_run_v2_service's `template.vpc_access.network_interfaces` entry to `VpcNetworkInterface`; the canonical `NetworkInterface` belongs to `google_compute_instance`.
- See `terradart_core` 0.1.0-dev for the underlying enum-serialization runtime change.

## 0.0.4-dev - 2026-05-11

- chore: the 13 wrapper files under `lib/src/{pubsub,cloud_tasks,secret_manager,cloud_scheduler,iam,project,data}/` are now produced by `terradart wrap` (run from `packages/terradart_codegen/`). Output is byte-identical with the Wave 0 handwritten_baseline goldens; no behavioural changes for consumers.
- feat: new Layer 1 schema carrier at `lib/src/generated/data_google_project.schema.dart` (reserved for future ResourceRef placeholder migration; not yet imported by Layer 2).

## 0.0.3-dev - 2026-05-09

- Fix: rename terradart_core main library file to match package name.

## 0.0.2-dev - 2026-05-09

- CI automated publishing via OIDC trusted publisher.
- Fix: prepare_publish.sh now syncs version from tag name.

## 0.0.1-dev - 2026-05-09

### Added

- Initial pre-alpha release of `terradart_google` curated GCP factory wrappers.
- 12 hand-written factories: Pub/Sub (4), Cloud Tasks (2), Secret Manager (3), Cloud Scheduler (1), `google_project_service`, `google_service_account`. Plus the `google_project` data source.
- Schema carriers (`<resource>.schema.dart` + `.g.dart`) generated and committed; consumers do not need `build_runner`.
- `disableOnDestroy` / write-only `secret_data_wo` / `IamMember` helper patterns.

### Notes

- Pre-alpha — factory APIs and emitted Terraform JSON may change between 0.0.x releases. Pin tightly.
