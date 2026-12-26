<div align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="branding/png/logo-horizontal-dark-1024.png">
    <img src="branding/png/logo-horizontal-1024.png" alt="Terradart — Cloud infrastructure in typed Dart" width="480">
  </picture>

[![CI](https://github.com/nozomi-koborinai/terradart/actions/workflows/ci.yml/badge.svg)](https://github.com/nozomi-koborinai/terradart/actions/workflows/ci.yml)
[![pub version](https://img.shields.io/pub/v/terradart_core.svg)](https://pub.dev/packages/terradart_core)
[![pub likes](https://img.shields.io/pub/likes/terradart_core.svg)](https://pub.dev/packages/terradart_core/score)
[![Dart SDK](https://img.shields.io/badge/Dart-%E2%89%A53.12-blue.svg)](https://dart.dev)
[![License: Apache-2.0](https://img.shields.io/badge/License-Apache%202.0-blue.svg)](LICENSE)
[![Docs](https://img.shields.io/badge/docs-terradart.dev-blue.svg)](https://terradart.dev)
[![OpenTofu compatibility](https://img.shields.io/badge/OpenTofu-Compatible-FFDA18?logo=opentofu&logoColor=white)](https://awesome-opentofu.com/)

</div>

**Cloud infrastructure in typed Dart (Infrastructure as Code).** Define your cloud resources in Dart, provision them with OpenTofu or Terraform, and read their outputs in your Flutter app as typed code.

Write stacks for Google Cloud, AWS, Azure, Cloudflare, Appwrite, and Supabase in one Dart codebase with compiler-checked resource references, enums, and sealed choices. Terradart synthesizes standard Terraform JSON and runs `plan` and `apply` with the `tofu` or `terraform` on your `PATH`, or downloads a pinned OpenTofu automatically (Appwrite requires Terraform on your `PATH`).

```dart
// lib/app_stack.dart
import 'package:terradart_google/cloud_run.dart';
import 'package:terradart_google/provider.dart';

final class AppStack extends Stack {
  AppStack({required String projectId})
    : super(
        providers: [GoogleProvider(project: projectId)],
        appExports: AppExports('lib/generated/app_stack.app.dart'),
      ) {
    final api = add(GoogleCloudRunV2Service(
      'api',
      name: .literal('app-api'),
      location: .literal('asia-northeast1'),
      ingress: .all, // typed enum
      template: CloudRunV2ServiceTemplate(
        containers: [.new(image: .literal('us-docker.pkg.dev/my-app/web/api'))],
      ),
    ));
    addOutput('api_url', api.uri);
    addDartDefineOutput();
  }
}
```

When provisioned, Terradart writes the outputs to `.terradart/dart_defines.json` for `--dart-define-from-file` and generates the typed Dart reader your Flutter app imports:

```dart
// lib/api_client.dart
import 'generated/app_stack.app.dart';

const outputs = AppStackOutputs.fromDartDefine();
Uri endpoint(String path) => Uri.parse(outputs.apiUrl).resolve(path);
```

```mermaid
flowchart LR
  S["Dart Stack"] -->|synth| J["Terraform JSON"]
  J -->|terradart apply| E["OpenTofu / Terraform"]
  E --> C["Cloud"]
  C -->|outputs| A["Flutter app<br/>(typed outputs)"]
  S -.->|generated reader| A
```

**Get started:** Install the CLI and scaffold a project with `dart install terradart_cli && terradart init`, or jump to [Quickstart](#quickstart), [Start from a Flutter app](https://terradart.dev/docs/start/flutter-app/), or [terradart.dev/docs](https://terradart.dev/docs/).

> **Alpha (0.39.x):** Pre-1.0 — breaking changes land only on minor bumps; pin `^0.39.0` and check [`MIGRATING.md`](MIGRATING.md) ([status](https://terradart.dev/docs/status/)).

---

## Quickstart

Install the `terradart` CLI, scaffold a project (inside a Flutter app, `terradart init` wires `infra/` to the app automatically), and apply the `dev` environment:

```bash
dart install terradart_cli
terradart init
cd infra && terradart apply --env dev
```

`dart install` puts `terradart` in `$DART_DATA_HOME/install/bin`, which must be on your `PATH` ([Install](https://terradart.dev/docs/cli/#install) covers macOS, Linux, Windows, and `dart uninstall terradart_cli`). To wire a Dart package by hand instead, see [Getting started — Build a Stack by hand](https://terradart.dev/docs/getting-started/#build-a-stack-by-hand).

<details>
<summary>Entry point for <code>AppStack</code> above (<code>bin/infra.dart</code>)</summary>

```dart
// bin/infra.dart
import 'package:my_app/app_stack.dart';
import 'package:terradart_core/terradart_core.dart';

Future<void> main(List<String> args) =>
    runStack(args, () => AppStack(projectId: 'my-project'));
```

</details>

`terradart apply` synthesizes `bin/infra.dart` into `tf-out/main.tf.json` and the generated app reader, runs `init` and `apply` with the `tofu` or `terraform` on your `PATH` (or downloads a checksum-verified OpenTofu automatically; Appwrite requires Terraform on your `PATH`), and writes `.terradart/dart_defines.<env>.json` for `flutter run --dart-define-from-file=...`. `terradart plan`, `destroy`, and `outputs` work the same way. See [The terradart command](https://terradart.dev/docs/cli/), [Environments](https://terradart.dev/docs/environments/), and [Outputs in client apps](https://terradart.dev/docs/client-outputs/).

What the compiler checks for you:

- **Typed references.** Inputs mapped to a target resource take its `ref` and emit the right attribute; passing the wrong resource type does not compile. Every attribute also has a getter (`api.uri`) that is itself a `TfArg`.
- **Enums and sealed choices.** Fixed value sets are enums (`.all`) and mutually exclusive blocks are sealed types (`.pushConfig(...)`, see [Full example](#full-example)), using Dart dot shorthands so typos and conflicting options fail at compile time.
- **One source of truth.** Rename an output or constant in the Stack and the generated reader updates on the next synth, so missing fields fail `dart analyze`. Clients read `const AppStackOutputs.fromDartDefine()` via `--dart-define-from-file`, and servers receive the same variables via `outputEnvironment()`.
- **Plain Dart, standard Terraform JSON.** Loops, conditionals, enums, and classes work as usual, and `tf-out/` runs in any OpenTofu or Terraform pipeline.

Runnable examples: [`examples/flutter_client_quickstart`](examples/flutter_client_quickstart/), [`examples/pubsub_quickstart`](examples/pubsub_quickstart/), and the [`single-project-app` cookbook recipe](cookbook/single-project-app/). Full walkthrough: [Getting started](https://terradart.dev/docs/getting-started/).

---

## Providers

Each package wraps an official Terraform provider: one generated factory per resource and data source, with the provider's own docs, enums and exclusive groups.

| Package | Terraform provider | Catalog | Pub |
| :--- | :--- | :--- | :--- |
| [`terradart_google`](packages/terradart_google) | `hashicorp/google` | **1422 curated resource factories + 476 data sources** (1898 catalog entries) | [![pub](https://img.shields.io/pub/v/terradart_google.svg)](https://pub.dev/packages/terradart_google) |
| [`terradart_google_beta`](packages/terradart_google_beta) | `hashicorp/google-beta` | the beta-only types (**99 resource factories**); everything also in GA stays in `terradart_google` | [![pub](https://img.shields.io/pub/v/terradart_google_beta.svg)](https://pub.dev/packages/terradart_google_beta) |
| [`terradart_aws`](packages/terradart_aws) | `hashicorp/aws` | every resource and data source at the pinned provider version | [![pub](https://img.shields.io/pub/v/terradart_aws.svg)](https://pub.dev/packages/terradart_aws) |
| [`terradart_azure`](packages/terradart_azure) | `hashicorp/azurerm` | every resource and data source at the pinned provider version | [![pub](https://img.shields.io/pub/v/terradart_azure.svg)](https://pub.dev/packages/terradart_azure) |
| [`terradart_cloudflare`](packages/terradart_cloudflare) | `cloudflare/cloudflare` | every resource and data source at the pinned provider version | [![pub](https://img.shields.io/pub/v/terradart_cloudflare.svg)](https://pub.dev/packages/terradart_cloudflare) |
| [`terradart_appwrite`](packages/terradart_appwrite) | `appwrite/appwrite` | every resource and data source at the pinned provider version | [![pub](https://img.shields.io/pub/v/terradart_appwrite.svg)](https://pub.dev/packages/terradart_appwrite) |
| [`terradart_supabase`](packages/terradart_supabase) | `supabase/supabase` | every resource and data source at the pinned provider version | [![pub](https://img.shields.io/pub/v/terradart_supabase.svg)](https://pub.dev/packages/terradart_supabase) |
| [`terradart_time`](packages/terradart_time) | `hashicorp/time` | `TimeSleep`, the propagation wait for a stack on any provider | [![pub](https://img.shields.io/pub/v/terradart_time.svg)](https://pub.dev/packages/terradart_time) |

All of them build on [`terradart_core`](packages/terradart_core) ([![pub](https://img.shields.io/pub/v/terradart_core.svg)](https://pub.dev/packages/terradart_core)): `Stack`, `Resource`, `Data`, `TfArg`, `RefTo`, and synth. One Stack can mix providers (for example, a Cloudflare zone in front of a Cloud Run service), and credentials never enter the synthesized JSON — each provider authenticates at apply time through its usual environment variables or credential chain.

Per-provider guides: [Google Cloud](https://terradart.dev/docs/providers/google/), [AWS](https://terradart.dev/docs/providers/aws/) (Lambda, HTTP API + DynamoDB, ECS Express Mode, S3 + CloudFront), [Azure](https://terradart.dev/docs/providers/azure/), [Cloudflare](https://terradart.dev/docs/providers/cloudflare/), [Appwrite](https://terradart.dev/docs/providers/appwrite/), and [Supabase](https://terradart.dev/docs/providers/supabase/).

---

## Already on Terraform?

[`terradart migrate`](packages/terradart_cli/) turns an existing Terraform source tree into a Terradart package: one `Stack` per module directory, a `tf-out/` tree mirroring the source, and a **leftover sidecar** beside each `main.tf.json` holding, verbatim and with a reason, every block it cannot translate yet. Resource addresses are preserved, so `terradart plan` against your existing state reports *No changes* — move one resource at a time, no big-bang rewrite. It reads `.tf` / `.tf.json` only: no Terraform run, no state access.

```sh
dart install terradart_cli
terradart migrate --dir infra --out infra_dart
cd infra_dart && dart pub get && terradart plan
```

Make sure `$DART_DATA_HOME/install/bin` is on your `PATH` ([Install](https://terradart.dev/docs/cli/#install)). `terradart migrate --report` sizes a tree without writing anything. `--merge-envs` folds sibling environments into one Stack, and `terradart plan --env <name>` runs one of them. Guide: [Migrating from HCL](https://terradart.dev/docs/migrate-from-hcl/).

---

## Full example

A fuller stack running a Cloud Run API that publishes to a Pub/Sub topic, wires IAM with typed principals and `RefTo` references, passes outputs to the container via `outputEnvironment()`, and configures a push subscription with a sealed `delivery` choice:

```dart
// lib/orders_stack.dart
import 'package:terradart_google/cloud_run.dart';
import 'package:terradart_google/iam.dart';
import 'package:terradart_google/provider.dart';
import 'package:terradart_google/pubsub.dart';

final class OrdersStack extends Stack {
  OrdersStack({required String projectId})
    : super(
        providers: [GoogleProvider(project: projectId, region: 'asia-northeast1')],
        appExports: AppExports('lib/generated/orders_stack.app.dart'),
      ) {
    final orders = add(GooglePubsubTopic('orders', name: .literal('orders')));
    final apiSa = add(GoogleServiceAccount('api', accountId: .literal('orders-api')));
    add(GooglePubsubTopicIamMember(
      'api_publishes_orders',
      topic: orders.ref, // only a GooglePubsubTopic fits here
      role: .literal('roles/pubsub.publisher'),
      member: apiSa.principal,
    ));

    // Typed in the app: a constant now, an output after apply.
    addConstant('ordersTopic', .ref(orders.name));
    addOutput('orders_topic_id', orders.id);

    final api = add(GoogleCloudRunV2Service(
      'api',
      name: .literal('orders-api'),
      location: .literal('asia-northeast1'),
      ingress: .all, // an enum, not a string
      template: CloudRunV2ServiceTemplate(
        serviceAccount: apiSa.ref,
        containers: [
          .new(
            image: .literal('us-docker.pkg.dev/my-project/app/orders-api'),
            env: [
              for (final (:name, :value) in outputEnvironment())
                .new(name: .literal(name), source: .value(value)),
            ],
          ),
        ],
      ),
    ));

    // Pub/Sub pushes as its own service account, which may invoke the API.
    final pushSa = add(GoogleServiceAccount('push', accountId: .literal('orders-push')));
    add(GoogleCloudRunV2ServiceIamMember(
      'push_invokes_api',
      service: api.ref, // emits the service's name, location and project
      role: .literal('roles/run.invoker'),
      member: pushSa.principal,
    ));
    add(GooglePubsubSubscription(
      'orders_push',
      name: .literal('orders-push'),
      topic: orders.ref,
      // A sealed choice: push, BigQuery or Cloud Storage — exactly one.
      delivery: .pushConfig(.new(
        pushEndpoint: api.uri,
        oidcToken: .new(serviceAccountEmail: pushSa.ref),
      )),
    ));
  }
}
```

The server imports the generated file; constants are plain Dart and outputs are read from the environment the Stack passed to the container:

```dart
// lib/orders_api.dart
import 'dart:io';

import 'generated/orders_stack.app.dart';

/// The topic this service publishes to, passed in as ORDERS_TOPIC_ID.
String ordersTopicId() =>
    OrdersStackOutputs.fromEnvironment(Platform.environment).ordersTopicId;

/// Whether a pushed message came from the orders topic.
bool fromOrders(String topicName) => topicName == OrdersStackConstants.ordersTopic;
```

```dart
// bin/orders_infra.dart
import 'package:my_app/orders_stack.dart';
import 'package:terradart_core/terradart_core.dart';

Future<void> main(List<String> args) =>
    runStack(args, () => OrdersStack(projectId: 'my-project'));
```

### Writing arguments

<details>
<summary>Quick reference table and annotated example</summary>

<!-- argument-rules:start -->
Pick the form by where the value comes from. The argument's type tells you which forms it takes, and a dot shorthand (`.literal`, `.new`, `.providedAl2023`) names the constructor of that type.

| The value is | Write |
|---|---|
| a plain Dart value: a string, a number, a bool, or a list or map of them | `.literal(...)` |
| another resource of this Stack (a `RefTo<R>` input) | its `ref` |
| one attribute of another block | its getter |
| a resource outside this Stack (a `RefTo<R>` input) | `.literal(...)` with its name, ID or ARN |
| one of a fixed set (an enum) | the member |
| one of several exclusive arguments (a sealed type) | the variant |
| a nested block | its helper class; `.new(...)` inside another block or a variant |
| several references, enum members, principals or blocks | a Dart list of them: `[a.ref, .literal('subnet-1')]` |
| a whole list Terraform resolves, in such a list | `[.allOf(handle)]` |
| a Terraform variable | the handle `variable<T>()` returns |
| a variable in an enum or `RefTo<R>` input | `.arg(handle)` |
| a secret (a `Sensitive<T>` input) | a sensitive variable, never a literal |
| a string with a reference inside | `.expression(...)` around the getter's `.interpolation` |
| a reference inside a literal list or map | the getter's `.interpolation` |
| anything else Terraform evaluates | `.expression(...)` |

`type` is always its own argument; inputs of which the provider takes only one are one sealed argument beside it.

Each row is an argument of this Stack body, marked with its row:

```dart
final memory = variable<num>('memory_mb');
final runtimeName = variable<String>('runtime');
final groupIds = variable<List<String>>('security_group_ids');
final dbPassword = variable<String>('db_password', sensitive: true);

final trust = add(
  DataAwsIamPolicyDocument(
    'trust',
    statement: [
      DataIamPolicyDocumentStatement(
        actions: .literal(['sts:AssumeRole']), // a plain Dart value
        principals: [
          // a nested block inside another block
          .new(
            type: .literal('Service'),
            identifiers: .literal(['lambda.amazonaws.com']),
          ),
        ],
      ),
    ],
  ),
);
// one attribute of another block
final role = add(AwsIamRole('hello', assumeRolePolicy: trust.json));
add(
  AwsLambdaFunction(
    'hello',
    functionName: .literal('hello'),
    role: role.ref, // another resource of this Stack
    runtime: .arg(runtimeName), // a variable in an enum input
    code: .filename(.literal('build/fn.zip')), // a variant
    memorySize: memory, // a Terraform variable
    architectures: [.arm64], // several enum members
    // a nested block
    environment: LambdaFunctionEnvironment(
      // a reference inside a literal map
      variables: .literal({'ROLE_ARN': role.arn.interpolation}),
    ),
    vpcConfig: LambdaFunctionVpcConfig(
      // several references
      subnetIds: [.literal('subnet-0a1b'), .literal('subnet-0c2d')],
      securityGroupIds: [.allOf(groupIds)], // a whole list Terraform resolves
    ),
  ),
);
add(
  AwsSsmParameter(
    'db_password',
    // a string with a reference inside
    name: .expression('/${role.name.interpolation}/db_password'),
    type: .securestring, // one of a fixed set
    keyId: .literal('alias/aws/ssm'), // a resource outside this Stack
    value: .value(dbPassword), // a secret
  ),
);
add(
  AwsIamRole(
    'deploy',
    // anything else Terraform evaluates
    assumeRolePolicy: .expression(r'${file("trust.json")}'),
  ),
);
```
<!-- argument-rules:end -->

</details>

More on each row: [Writing arguments](https://terradart.dev/docs/arguments/).

---

## Tools

| Package | What it is | Pub |
| :--- | :--- | :--- |
| [`terradart_cli`](packages/terradart_cli) | The `terradart` command: synth, plan, apply, destroy, outputs, migrate and the client define file, with OpenTofu or Terraform. | [![pub](https://img.shields.io/pub/v/terradart_cli.svg)](https://pub.dev/packages/terradart_cli) |
| [`terradart_migrate`](packages/terradart_migrate) | The HCL → Dart migrator library (`terradart migrate`). | [![pub](https://img.shields.io/pub/v/terradart_migrate.svg)](https://pub.dev/packages/terradart_migrate) |
| [`terradart_hcl`](packages/terradart_hcl) | A pure Dart HCL / `*.tf.json` parser and Terraform module model — the migrator's input side. | [![pub](https://img.shields.io/pub/v/terradart_hcl.svg)](https://pub.dev/packages/terradart_hcl) |
| [`terradart_codegen`](packages/terradart_codegen) | The maintainer generation CLI (`terradart-codegen wrap`) that produces the provider packages. | [![pub](https://img.shields.io/pub/v/terradart_codegen.svg)](https://pub.dev/packages/terradart_codegen) |

**Coding agents.** The factories are generated Dart committed to the provider packages, so an agent can read the exact constructor, its doc comment and a CI-validated example instead of guessing. The [Terradart Agent Skill](skills/terradart/SKILL.md) tells it where to look (each package's `lib/src/_catalog.g.dart`, [`examples/`](examples/), [`/llms.txt`](https://terradart.dev/llms.txt)):

```sh
terradart skill install   # .agents/skills/ and .claude/skills/, the skill of this CLI's release
```

`terradart skill update` keeps it in step with the CLI, and `terradart skill status --check` fails CI when it falls behind. Without the CLI: `npx skills add nozomi-koborinai/terradart#v0.39.0 --skill terradart`, pinned to the release tag.

Docs: [Let an AI agent do it](https://terradart.dev/docs/start/ai-agent/).

---

## Non-goals

- **Not a Terraform replacement.** Terradart synthesizes Terraform JSON, and OpenTofu or Terraform plans and applies it as before. State stays where you already keep it.
- **Not a multi-cloud abstraction layer.** Curated wrappers faithfully mirror provider schemas rather than imposing cross-cloud abstractions.
- **Not a constructs framework.** Composite abstractions are out of scope for the pre-1.0 cycle.
- **Not a module system.** `addModule(ModuleCall(...))` calls an existing Terraform module by its `source`, and HCL files beside the generated `*.tf.json` feed the same apply; Terradart does not turn modules into Dart.

How Terradart compares with HCL, CDKTF and Pulumi: [Why Terradart](https://terradart.dev/docs/why-terradart/).

---

## Status

**Alpha** (0.39.x) is where Terradart gets into people's hands and their feedback shapes the API. There is no SemVer until v1.0.0. Breaking changes land only on **minor** bumps, each with a section in [`MIGRATING.md`](MIGRATING.md). Pin `^0.39.0` and take patch releases freely. **Beta** starts when the API shape is settled. The beta gates are checks the maintainer runs, listed under [path to beta](https://terradart.dev/docs/status/#path-to-beta). **1.0.0** follows beta, after two minor releases in a row ship with no breaking changes. Stable SemVer then covers `terradart_core`, every provider package (`terradart_azure` included) and `terradart_cli`.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). For security issues, use the [GitHub private security advisory flow](SECURITY.md).

## Trademarks

"Terraform" is a registered trademark of HashiCorp, Inc.

Dart™ and the related logo are trademarks of Google LLC. We are not endorsed by or affiliated with Google LLC.

Terradart is an independent open-source project and is not affiliated with, endorsed by, or sponsored by HashiCorp or Google.

## Sponsor

[Terradart is an independent project built by @nozomi-koborinai. If it's useful to you, sponsoring helps me keep pushing it forward.](https://github.com/sponsors/nozomi-koborinai)

## License & acknowledgements

Apache-2.0. See [LICENSE](LICENSE).

The framing draws on prior work in [CDKTF](https://github.com/hashicorp/terraform-cdk) (archived Dec 2025), [AWS CDK](https://aws.amazon.com/cdk/), and [Pulumi](https://www.pulumi.com/).
