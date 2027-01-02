# Changelog

## 0.40.1 - 2027-01-02

- No API changes and no provider pin moves (`hashicorp/azurerm` 5.16.0). Requires `terradart_core` 0.40.1, whose synth issues `terradart --json` lists in `error.issues`.

## 0.40.0 - 2026-12-26

- First beta release. [Upgrading](https://terradart.dev/docs/upgrading/) shows each kind of edit with an example. No provider pin moves (`hashicorp/azurerm` 5.16.0).
- **Breaking:** 2,240 inputs that name another resource, inside nested blocks too, take its `RefTo<R>` instead of a string. Pass the `ref` where you passed an attribute, and wrap any other `TfArg<String>` in `.arg(...)`. See [MIGRATING.md](../../MIGRATING.md#azure-inputs-that-name-another-resource-take-reftor).
- **Breaking:** a list of references or enum members is a plain Dart list: `[a.ref, b.ref]`. Drop the `.literal(...)` around it, and pass a whole list that Terraform resolves as `[.allOf(handle)]`. See [MIGRATING.md](../../MIGRATING.md#a-list-of-references-enum-members-principals-or-permissions-is-a-plain-dart-list).
- **Breaking:** enum member names keep the word breaks of the Terraform value: `ReadWrite` is `.readWrite`, not `.readwrite`. See [MIGRATING.md](../../MIGRATING.md#enum-member-names-keep-word-breaks).
- **Breaking:** `type` of every managed `identity` block is an enum, such as `.systemAssigned`. So are 87 more inputs, and four exclusive pairs are one sealed argument. See [MIGRATING.md](../../MIGRATING.md#azure-managed-identity-identitytype-inputs-are-enums) and [MIGRATING.md](../../MIGRATING.md#azure-delegated-schema-enums-and-sealed-groups).
- **Breaking:** write-only inputs, such as `valueWo` on `KeyVaultSecretValue`, take `Sensitive<T>`. Pass a sensitive variable, because a `.literal(...)` no longer compiles there. See [MIGRATING.md](../../MIGRATING.md#write-only-inputs-take-sensitivet).

## 0.39.0 - 2026-12-24

- **Breaking (provider 5.16.0):** `AzurermOracleCloudVmCluster.licenseModel` takes `OracleCloudVmClusterLicenseModel`, and `OracleExadataInfrastructureMaintenanceWindow.patchingMode` takes `OracleExadataInfrastructurePatchingMode`, instead of a string. The Terraform JSON for the same values is unchanged. See [MIGRATING.md](../../MIGRATING.md#azure-provider-5160).
- Follows `hashicorp/azurerm` 5.16.0 (was 5.15.0), and synth output pins that version. Adds `AzurermMachineLearningRegistry` and `DataAzurermMachineLearningRegistry` (1115 resources + 399 data sources).
- `AzurermPublicIpPrefix` takes `edgeZone`, and `DataFactoryGithubConfiguration` takes `lastCommitId`.

## 0.38.1 - 2026-11-28

- No API changes from 0.38.0. Lockstep recovery release that publishes all twelve packages together. The 0.38.0 publish workflow stopped in Phase 3, so only `terradart_core`, `terradart_hcl`, `terradart_codegen` and `terradart_time` reached pub.dev at 0.38.0. The workflow now verifies each provider package with the wrap gate that PR CI runs ([#1036](https://github.com/nozomi-koborinai/terradart/pull/1036)).
- This package did not reach pub.dev at 0.38.0, so 0.38.1 is its first release with the 0.38.0 changes below.

## 0.38.0 - 2026-11-28

- **Breaking:** `AzureProvider.environment` takes `AzureEnvironment` and `AzureProvider.resourceProviderRegistrations` takes `AzureResourceProviderRegistrations` instead of a string, and `features` no longer takes `null`. The new `AzureProvider.unconfigured` emits no provider block, for a child-module Stack and for `addConfigurationAlias`, which threw for every `AzureProvider` before. See [MIGRATING.md](../../MIGRATING.md#azure-provider-enums-and-azureproviderunconfigured).
- **Breaking (provider 5.15.0):** adding `managed_rules.exception` to `azurerm_web_application_firewall_policy` splits three exclusion types. `WebApplicationFirewallPolicyRuleGroup` becomes `WebApplicationFirewallPolicyExcludedRuleSetRuleGroup`, `WebApplicationFirewallPolicyMatchVariable` becomes `WebApplicationFirewallPolicyExclusionMatchVariable`, and `WebApplicationFirewallPolicySelectorMatchOperator` becomes `WebApplicationFirewallPolicyExclusionSelectorMatchOperator`. Dot shorthands and Terraform JSON output are unchanged, and only explicit references to the old type names break. See [MIGRATING.md](../../MIGRATING.md#azure-provider-5150).
- **Breaking:** `catalog.dart` names its list `terradartAzureCatalog` instead of `terradartCatalog`, and re-exports `CatalogEntry` and `CatalogKind` from `package:terradart_core/catalog.dart`. See [MIGRATING.md](../../MIGRATING.md#provider-packages-export-each-public-name-once).
- Every data source takes `dependsOn`, which synth writes as `depends_on`.
- Follows `hashicorp/azurerm` 5.15.0 (was 5.14.0), and synth output pins that version. Adds `AzurermCdnFrontdoorEdgeAction`, `AzurermDataProtectionBackupVaultResourceGuardAssociation`, `AzurermHorizondbCluster`, `AzurermHorizondbFirewallRule`, and `AzurermSearchServiceDatasourceBlob` (1114 resources + 398 data sources). `AzurermHorizondbCluster` takes the required sealed `creation` argument (`.postgresqlVersion(...)` or `.pointInTimeRestore(...)`).

## 0.37.0 - 2026-11-23

- **Breaking:** requires Dart 3.12 (`sdk: ^3.12.0`, was `^3.10.0`). See [MIGRATING.md](../../MIGRATING.md#dart-312-is-the-minimum-sdk).
- **Breaking (provider 5.14.0):** local schema-map hint extraction types validated enums on `azurerm_consumption_budget_management_group`, `azurerm_sentinel_automation_rule`, and the five `azurerm_hdinsight_*_cluster` resources, and merges `AzurermStorageShareFile.source` and `sourceContent` into the sealed `StorageShareFileSource` choice. See [MIGRATING.md](../../MIGRATING.md#azure-provider-5140).
- Follows `hashicorp/azurerm` 5.14.0 (was 5.12.0), and synth output pins that version. Adds `AzurermDataProtectionBackupInstanceCosmosdbAccount` and `AzurermCognitiveAccountProjectConnectionEntraId` (1109 resources + 398 data sources).

## 0.36.0 - 2026-11-01

First release on pub.dev, in lockstep with the other packages.

- Initial catalog for `hashicorp/azurerm` at the pin recorded by
  `kAzureProviderVersionConstraint`. Every resource and data source at that
  pin has a factory. `AzureProvider` takes no credential parameters; apply
  authenticates through `ARM_*` environment variables. The package synth test
  fails if a credential argument is emitted.
- Inputs with a fixed value set take an enum. The sets come from the
  provider's `validation.StringInSlice` calls and its vendored
  `PossibleValuesFor*` helpers, and a list of them takes `EnumList<E>`.
- Exclusive groups are one sealed argument named for the concept. An
  exactly-one group is required, and a group the provider rejects more than
  one member of is nullable. Linux and Windows virtual machines take
  `osSource: .image(adminUsername: ..., sourceImage: ...)` or
  `.osManagedDiskId(...)`, AKS node pool upgrade settings take
  `upgradeCapacity: .maxSurge(...)` or `.maxUnavailable(...)`, and
  `AzurermMssqlManagedDatabase` takes
  `recovery: .pointInTimeRestore(...)` or `.recoverDatabaseId(...)`.
- Inputs that name another resource take a `RefTo`
  (`resourceGroupName: group.ref`), and every resource has its output getters.
- Data sources read their own hint files, so seventeen of them take an enum
  or a sealed argument (`DataAzurermPolicyDefinition` takes
  `identifier: .displayName(...)` or `.name(...)`).
- `azurerm_netapp_volume` takes `AzurermNetappVolumeSecurityStyle` and
  `AzurermNetappVolumeTieringPolicy`, so a Stack that imports the
  `netapp.dart` barrels of both this package and `terradart_google` compiles.
- `AzurermBackend` in `terradart_core` keeps state in an Azure storage
  container, and `terradart init --provider azure` in `terradart_cli`
  scaffolds a project on this package. `terradart migrate` translates
  `azurerm` resources, the provider and the backend into it.
- [`examples/azure_dns_quickstart`](../../examples/azure_dns_quickstart/)
  points a Cloudflare A record at an Azure public IP, and
  `examples/azure_leftover_quickstart` builds the catalog's factories with
  placeholder values. Both are synth and `terraform validate` only.
- A weekly schema bump moves the pin on Thursdays.
