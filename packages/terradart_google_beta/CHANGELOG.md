# Changelog

## 0.40.1 - 2027-01-02

- No API changes and no provider pin moves (`hashicorp/google-beta` 8.12.0). Requires `terradart_core` 0.40.1, whose synth issues `terradart --json` lists in `error.issues`.

## 0.40.0 - 2026-12-26

- First beta release. [Upgrading](https://terradart.dev/docs/upgrading/) shows each kind of edit with an example. No provider pin moves (`hashicorp/google-beta` 8.12.0).
- **Breaking:** 33 inputs that name another resource take its `RefTo<R>` instead of a string. Pass the `ref` where you passed an attribute, and wrap any other `TfArg<String>` in `.arg(...)`. See [MIGRATING.md](../../MIGRATING.md#google-inputs-that-name-another-resource-take-reftor).
- **Breaking:** a list of references, enum members or principals is a plain Dart list: `[a.ref, b.ref]`. Drop the `.literal(...)` around it, and pass a whole list that Terraform resolves as `[.allOf(handle)]`. See [MIGRATING.md](../../MIGRATING.md#a-list-of-references-enum-members-principals-or-permissions-is-a-plain-dart-list).
- **Breaking:** write-only inputs, such as `apiKeyWo` on `FirebaseAiLogicConfigApiKey`, take `Sensitive<T>`. Pass a sensitive variable, because a `.literal(...)` no longer compiles there. See [MIGRATING.md](../../MIGRATING.md#write-only-inputs-take-sensitivet).

## 0.39.0 - 2026-12-24

- No API changes and no provider pin moves (`hashicorp/google-beta` 8.12.0). The generated files are reordered and carry no `// ignore:` comments.

## 0.38.1 - 2026-11-28

- No API changes from 0.38.0. Lockstep recovery release that publishes all twelve packages together. The 0.38.0 publish workflow stopped in Phase 3, so only `terradart_core`, `terradart_hcl`, `terradart_codegen` and `terradart_time` reached pub.dev at 0.38.0. The workflow now verifies each provider package with the wrap gate that PR CI runs ([#1036](https://github.com/nozomi-koborinai/terradart/pull/1036)).
- This package did not reach pub.dev at 0.38.0, so 0.38.1 is its first release with the 0.38.0 changes below.

## 0.38.0 - 2026-11-28

- **Breaking:** `catalog.dart` names its list `terradartGoogleBetaCatalog` instead of `terradartCatalog`, and re-exports `CatalogEntry` and `CatalogKind` from `package:terradart_core/catalog.dart`. See [MIGRATING.md](../../MIGRATING.md#provider-packages-export-each-public-name-once).
- `terradart_google` removes `google_beta.dart` and its own `kBetaProviderSource`, so `GoogleBetaProvider`, `GoogleProjectServiceIdentity` and `kBetaProviderSource` come only from this package. Import `package:terradart_google_beta/provider.dart` and `project.dart`.
- No provider pin moves (`hashicorp/google-beta` 8.12.0).

## 0.37.0 - 2026-11-23

- **Breaking:** requires Dart 3.12 (`sdk: ^3.12.0`, was `^3.10.0`). See [MIGRATING.md](../../MIGRATING.md#dart-312-is-the-minimum-sdk).
- **Breaking:** 13 beta-only factories promoted to GA in `hashicorp/google` 8.9.0, 8.11.0, and 8.12.0 move to `terradart_google`: `GoogleDataflowFlexTemplateJob`, `GoogleNetworkServicesServiceLbPolicies`, `GoogleDataformConfig`, `GoogleDataformRepositoryReleaseConfig`, `GoogleDataformRepositoryWorkflowConfig`, `GoogleCloudIdentityPolicy`, and the seven `GoogleSaasRuntime*` resources. `dataflow.dart`, `dataform.dart`, `identity.dart`, and `saas_runtime.dart` are removed from this package. See [MIGRATING.md](../../MIGRATING.md#google-provider-8120).
- **Breaking (provider 8.11.0):** removes 6 unused output-only enum types (`FirebaseDatabaseInstanceState`, `FirebaseExtensionsInstanceState`, `FirebaseHostingCustomDomainOwnershipState`, `NetworkSecuritySacAttachmentState`, `NetworkSecuritySacRealmState`, `VertexAiModelGardenEnableModelEnablementState`). See [MIGRATING.md](../../MIGRATING.md#google-provider-8110).
- Follows `hashicorp/google-beta` 8.12.0 (was 8.8.1). The beta-only catalog is now **99 resource factories**.

## 0.36.0 - 2026-11-01

- **Breaking:** 20 inputs that took a string take an enum of the set Magic Modules lists, else the set of the API's Discovery document. See [MIGRATING.md](../../MIGRATING.md#fixed-value-sets-are-enums).
- Follows `hashicorp/google-beta` 8.8.1 (was 8.4.0). The beta-only catalog stays at 112 resource factories.

## 0.35.0 - 2026-10-03

- No API changes. Lockstep release with the `terradart` command's `--json` output, fixed exit codes, `--no-input`, `--dry-run`, `terradart help <topic>` and bundled agent skill; no provider pin moves.

## 0.34.0 - 2026-10-03

- No API changes. Lockstep release with the `terradart` command's `init`, `validate` and `state migrate`; no provider pin moves.

## 0.33.0 - 2026-10-02

- No API changes. Lockstep release with the new `terradart_cli` package (the `terradart` command); no provider pin moves.

## 0.32.1 - 2026-10-02

- No API changes. Republishes the 0.32.0 workspace so `terradart_appwrite`, `terradart_cloudflare`, `terradart_aws` and `terradart_migrate` reach pub.dev; the 0.32.0 publish workflow stopped them at a wrapper-count check that also counted hand-written files, and now counts only generated wrappers ([#877](https://github.com/nozomi-koborinai/terradart/pull/877)).

## 0.32.0 - 2026-10-02

- **Breaking:** attribute getters drop the `Ref` suffix and pass straight into an argument (`x.name` instead of `x.nameRef`); a Dart reserved word or a `Resource` / `Data` member takes an `Attr` suffix. See [MIGRATING.md](../../MIGRATING.md#attribute-getters-are-plain-tfargs).
- **Breaking:** every Magic Modules `ResourceRef` input is typed `RefTo<R>`, as on `terradart_google` (typed reference slots 22 → 29). See [MIGRATING.md](../../MIGRATING.md#more-arguments-take-reftor).
- **Breaking:** the beta IAM adjuncts take their parent as one `RefTo<R>` argument named after it instead of the identity input plus copied `location` / `project`, which default to the parent's attribute; their `member` / `members` are `IamPrincipal`, and the service-identity blocks have an `IamPrincipal get principal`. See [MIGRATING.md](../../MIGRATING.md#iam-adjuncts-take-their-parent) and [IAM grants](../../MIGRATING.md#iam-grants-take-an-iamprincipal).
- `GoogleBetaProvider` takes `userProjectOverride` (`user_project_override`).
- **Breaking:** every barrel re-exports `terradart_core`, and a data source is also exported from its service barrel. Helper `encode()` / `blockKey` are `@internal`. See [MIGRATING.md](../../MIGRATING.md#fewer-imports).
- **Breaking:** `provider:` takes a registered `GoogleBetaProvider` instance instead of `'google-beta.<alias>'`; the wrappers override `Resource.defaultProvider` to keep `provider = google-beta` by default. See [MIGRATING.md](../../MIGRATING.md#providers-are-instances).
- **Breaking:** an argument the provider schema marks sensitive is `Sensitive<T>` — a variable, an expression or an attribute getter, never `.literal(...)`. See [MIGRATING.md](../../MIGRATING.md#sensitive-arguments-take-no-literal).
- **Breaking:** every generated enum is an extension type implementing `TfArg<String>`, so an enum slot takes a member bare (`.member` instead of `.literal(.member)`). See [MIGRATING.md](../../MIGRATING.md#enums-are-arguments).
- **Breaking:** every factory takes its local name as the first positional argument. See [MIGRATING.md](../../MIGRATING.md#the-local-name-is-the-first-argument).

## 0.31.0 - 2026-10-01

- **Breaking** — generated type names are short: a derived helper, enum or nested sealed type is named after its resource and its own block or attribute instead of the whole block path, a name two blocks would share takes the nearest parent that tells them apart, identical blocks share one helper, and no name repeats the words its resource stem ends with. 170 types are renamed (`ComputeFutureReservationReservationMode` → `ComputeFutureReservationMode`). Arguments, variant constructors and synth output are unchanged; `dart analyze` lists the old names. See [MIGRATING.md](../../MIGRATING.md#generated-type-names-are-short).
- 586 new `<name>Ref` getters, one per input a resource or data source takes (`TfRef<String> get scopeIdRef`), so another argument, an output or a constant reads what the input is set to with `.ref(...)`.
- **Breaking** — 39 value-list fields in helper classes take their element type: `TfArg<List<String>>` / `TfArg<List<num>>` instead of `TfArg<List<Object?>>`. Synth output is unchanged. See `MIGRATING.md`.
- **Breaking** — a Magic Modules `write_only` input and its plaintext sibling are one nullable sealed argument, as the provider rejects setting both: `FirebaseAiLogicConfigGenerativeLanguageConfig(apiKey: .apiKeyWo(...))` instead of separate `apiKey` / `apiKeyWo` fields.
- Every resource has a `ref` getter returning `RefTo<ItsClass>`, and so does every data source that reads a resource of this package — the reference the arguments naming another resource will take. Additive.
- **Breaking** — requires Dart 3.10 (`sdk: ^3.10.0`, was `^3.6.0`). The generated wrappers were already formatted in the Dart 3.7+ tall style, so the constraint now matches them (pub.dev static analysis no longer reports a formatter mismatch).
- **Breaking** — nested blocks take typed helper classes. The 114 inputs that were `TfArg<Map<String, dynamic>>` / `TfArg<List<Map<String, dynamic>>>` now take a generated helper (`ComputeFutureReservationTimeWindow`, `List<ApiGatewayApiConfigGrpcServices>`, ...), for every factory. See [MIGRATING.md](../../MIGRATING.md).
- **Breaking** — inputs with a fixed value set are enums (67 generated enums, top level and inside helpers), read from the resource's Magic Modules YAML: `direction: TfArg.literal(ComputeNetworkFirewallPolicyPacketMirroringRuleDirection.ingress)` instead of `TfArg.literal('INGRESS')`.
- **Breaking** — Magic Modules `exactly_one_of` groups are sealed: `GoogleApiGatewayApiConfig` takes one required `spec` (`.openapiDocuments(...)` / `.grpcServices(...)`), and the `email_notification_settings` block is itself a sealed type (`emailNotificationSettings: .disableAllNotifications(...)`).
- **Breaking** — Magic Modules `conflicts` sets are nullable sealed arguments: 4 groups on 3 resources, e.g. `GoogleFirebaseHostingChannel(expiration: .ttl(...))` and `GoogleTpuV2Vm(accelerator: ...)`. Leave the argument out to set none. See [MIGRATING.md](../../MIGRATING.md).
- Every factory gets typed output getters for its computed attributes.
- The derivation is automatic: the weekly schema bump re-syncs the beta fixture's MM YAML (`tool/sync_lane_mm_yaml.dart`), so a later pin types new or changed inputs without override edits. Synth output is unchanged.
- Generated wrappers encode optional inputs as null-aware map elements (`'k': ?x`, `'k': ?x?.toTfJson()`) instead of `if (x != null) 'k': x` guards, regenerated with `terradart wrap`. No API change; synth output is unchanged.

## 0.30.0 - 2026-09-28

- **Breaking** — targets `hashicorp/google-beta` 8.x (`GoogleBetaProvider` pins `~> 8.0`; the filtered fixture moves to `8.4.0`), so an existing root module needs `terraform init -upgrade`. See [MIGRATING.md](../../MIGRATING.md).
- **Breaking** — the 16 types 8.2 / 8.3 promoted to GA leave this package for `terradart_google` (`GoogleBiglakeHive*` + IAM, `GoogleObservability*Settings`, `GoogleComputeNetworkEdgeSecurityService`); `package:terradart_google_beta/biglake.dart` and `observability.dart` are gone. The catalog is 112 resource factories.

## 0.29.0 - 2026-09-27

Lockstep release. No `terradart_google_beta` API changes.

## 0.28.1 - 2026-09-13

Lockstep release with `terradart_migrate` 0.28.1 (passthrough emission fix — a bare `Map` / `List` parameter no longer comes out as `TfArg.literal`). No `terradart_google_beta` API changes.

## 0.28.0 - 2026-09-13

- **`GoogleBetaProvider.alias`** and a **`provider:`** parameter on every factory and data source. Wrappers keep pinning `provider = google-beta` by default; `provider: 'google-beta.<alias>'` selects an aliased `GoogleBetaProvider(alias: ...)` instead (#666).

## 0.27.0 - 2026-08-30

Lockstep release with `terradart_core` 0.27.0 (`TfVariable` / `Stack.addVariable` and `S3Backend`). No `terradart_google_beta` API changes.
## 0.26.0 - 2026-08-24

Lockstep release with the TerraDart workspace. Schema fixture re-extracted at `hashicorp/google-beta` 7.45.0 (same resource set). No factory or provider API changes.

## 0.25.3 - 2026-08-23

Lockstep release with the TerraDart workspace. No factory or provider changes.

## 0.25.2 - 2026-08-22

- Add an in-package `example/main.dart` (pub.dev pana example check). No
  factory or provider changes; the schema pin now tracks the weekly GA
  bump automatically.

## 0.25.1

- Fill the beta-only `hashicorp/google-beta` catalog: **128 resource
  factories** (74 core + 54 IAM adjuncts) at provider 7.44.0. Wrappers
  pin the `google-beta` provider meta-argument. Coverage is synth +
  `terraform validate` via `beta_leftover_quickstart` (apply-smoke
  skip-listed; beta apply policy is not designed). Data sources stay
  uncurated.

## 0.25.0

- Initial release: `GoogleBetaProvider` and the first curated beta-only
  factory, `GoogleProjectServiceIdentity` (`project` barrel). Versioned in
  lockstep with the TerraDart workspace.
