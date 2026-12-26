# terradart_core

[![pub: terradart_core](https://img.shields.io/pub/v/terradart_core.svg?label=pub%3A%20core)](https://pub.dev/packages/terradart_core)
[![Dart SDK](https://img.shields.io/badge/Dart-%E2%89%A53.12-blue.svg)](https://dart.dev)
[![License: Apache-2.0](https://img.shields.io/badge/License-Apache%202.0-blue.svg)](https://github.com/nozomi-koborinai/terradart/blob/main/LICENSE)

Core runtime for [Terradart](https://terradart.dev) — define cloud infrastructure in typed Dart, deploy it with OpenTofu or Terraform (the `terradart` command downloads a pinned OpenTofu automatically; Appwrite requires Terraform on your `PATH`), and read the outputs in your Flutter or Dart app as generated Dart code.

Most projects start by installing the CLI and scaffolding a Stack with a provider package such as [`terradart_google`](https://pub.dev/packages/terradart_google) or [`terradart_aws`](https://pub.dev/packages/terradart_aws):

```bash
dart install terradart_cli
terradart init
```

```dart
// lib/network_stack.dart
import 'package:terradart_google/compute.dart';
import 'package:terradart_google/provider.dart';

final class NetworkStack extends Stack {
  NetworkStack({required String projectId})
    : super(
        providers: [GoogleProvider(project: projectId)],
        appExports: AppExports('lib/generated/network_stack.app.dart'),
      ) {
    final region = variable<String>('region');
    final vpc = add(
      GoogleComputeNetwork(
        'vpc',
        name: .literal('app-vpc'),
        autoCreateSubnetworks: .literal(false),
      ),
    );
    add(
      GoogleComputeSubnetwork(
        'app',
        name: .literal('app'),
        network: vpc.ref,
        region: region,
        ipCidrRange: .literal('10.0.0.0/24'),
      ),
    );
    addConstant('vpcName', .ref(vpc.name));
    addOutput('vpc_id', vpc.id);
  }
}
```

This package is the **runtime layer only** (`package:meta` is its sole dependency).

## Companion packages

| Package | Description |
| :--- | :--- |
| [`terradart_google`](https://pub.dev/packages/terradart_google) | Curated factory wrappers for Google Cloud resources (`hashicorp/google`). |
| [`terradart_google_beta`](https://pub.dev/packages/terradart_google_beta) | Curated factory wrappers for beta-only Google Cloud resources (`hashicorp/google-beta`). |
| [`terradart_aws`](https://pub.dev/packages/terradart_aws) | Curated factory wrappers for AWS resources (`hashicorp/aws`). |
| [`terradart_azure`](https://pub.dev/packages/terradart_azure) | Curated factory wrappers for Azure Resource Manager resources (`hashicorp/azurerm`). |
| [`terradart_cloudflare`](https://pub.dev/packages/terradart_cloudflare) | Curated factory wrappers for Cloudflare resources (`cloudflare/cloudflare`). |
| [`terradart_appwrite`](https://pub.dev/packages/terradart_appwrite) | Curated factory wrappers for Appwrite resources (`appwrite/appwrite`). |
| [`terradart_supabase`](https://pub.dev/packages/terradart_supabase) | Curated factory wrappers for Supabase resources (`supabase/supabase`). |
| [`terradart_time`](https://pub.dev/packages/terradart_time) | `TimeSleep` (`hashicorp/time`), the propagation wait a Stack on any provider can use. |
| [`terradart_cli`](https://pub.dev/packages/terradart_cli) | The `terradart` command: synth, plan, apply, destroy, outputs and migrate, with OpenTofu or Terraform. |
| [`terradart_migrate`](https://pub.dev/packages/terradart_migrate) | The HCL → Dart migrator library behind `terradart migrate`. |
| [`terradart_hcl`](https://pub.dev/packages/terradart_hcl) | A pure Dart HCL / `*.tf.json` parser — the migrator's input side. |
| [`terradart_codegen`](https://pub.dev/packages/terradart_codegen) | Maintainer generation tooling and CLI (`terradart-codegen wrap`). |

For full guides, see [terradart.dev/docs](https://terradart.dev/docs/getting-started/) and the [Terradart repo README](https://github.com/nozomi-koborinai/terradart#readme).

## Core primitives

- `Stack` — base class for a Terraform root module; register `Resource` and `Data` nodes with `add(...)`.
- `runStack` / `runEnvironments` — `bin/infra.dart` entry points that synthesize one Stack or one per Dart enum environment for the `terradart` CLI.
- `TfArg<T>` — typed input value: `.literal(...)`, an attribute getter (`vpc.id`), a `variable<T>()` handle, or `.expression(...)`. See [Writing arguments](https://terradart.dev/docs/arguments/).
- `RefTo<R>` — typed reference to another resource (`vpc.ref`), or `.literal(...)` / `.variable(...)` / `.expression(...)` / `.arg(...)` for external values.
- `LifecycleOptions` — `create_before_destroy`, `prevent_destroy`, `ignore_changes`, `replace_triggered_by`, and `precondition` / `postcondition`.
- `addOutput` / `addConstant` / `addDartDefineOutput` — export Terraform outputs and synth-time constants into a generated `<Stack>Constants` / `<Stack>Outputs` Dart file (`appExports`) for Flutter, web, CLI, or server apps (`fromDartDefine`, `fromEnvironment`, `outputEnvironment`).
- `Stack.synth()` / `Stack.writeTo(outDir)` — in-memory synthesis (`SynthResult`) or file output of `main.tf.json` and the generated app file.

## Installation

```yaml
dependencies:
  terradart_core: ^0.40.0
```

Check [pub.dev](https://pub.dev/packages/terradart_core) for the latest patch. Read [MIGRATING.md](https://github.com/nozomi-koborinai/terradart/blob/main/MIGRATING.md) before minor bumps.
