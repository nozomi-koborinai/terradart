# terradart_google

[![pub: terradart_google](https://img.shields.io/pub/v/terradart_google.svg?label=pub%3A%20google)](https://pub.dev/packages/terradart_google)
[![Dart SDK](https://img.shields.io/badge/Dart-%E2%89%A53.12-blue.svg)](https://dart.dev)
[![License: Apache-2.0](https://img.shields.io/badge/License-Apache%202.0-blue.svg)](https://github.com/nozomi-koborinai/terradart/blob/main/LICENSE)

Google Cloud resources for [Terradart](https://terradart.dev) — define Cloud Run, Storage, Pub/Sub, BigQuery, Compute, and every other [`hashicorp/google`](https://registry.terraform.io/providers/hashicorp/google) resource in typed Dart.

Ships **1422 curated resource factories + 476 data sources** (1898 catalog entries), split into per-service imports (`cloud_run.dart`, `storage.dart`, `pubsub.dart`, …) so IDE completion stays fast. Beta-only Google Cloud resources live in [`terradart_google_beta`](https://pub.dev/packages/terradart_google_beta) (99 resource factories). Full list: [Google Cloud coverage](https://terradart.dev/docs/coverage/google/). Programmatic catalog: `package:terradart_google/catalog.dart` (`terradartGoogleCatalog`).

## Installation

```yaml
dependencies:
  terradart_core: ^0.40.0
  terradart_google: ^0.40.0
```

## Usage example

```dart
// lib/assets_stack.dart
import 'package:terradart_google/provider.dart';
import 'package:terradart_google/storage.dart';

final class AssetsStack extends Stack {
  AssetsStack({required String projectId})
    : super(
        providers: [
          GoogleProvider(project: projectId, region: 'asia-northeast1'),
        ],
        appExports: AppExports('lib/generated/assets_stack.app.dart'),
      ) {
    final assets = add(GoogleStorageBucket(
      'assets',
      name: .literal('my-app-assets-prod'),
      location: .literal('ASIA-NORTHEAST1'),
      storageClass: .standard,
    ));
    addOutput('assets_bucket_url', assets.url);
  }
}
```

```dart
// bin/infra.dart
import 'package:my_app/assets_stack.dart';
import 'package:terradart_core/terradart_core.dart';

Future<void> main(List<String> args) =>
    runStack(args, () => AssetsStack(projectId: 'my-project-id'));
```

Fetch dependencies, install the `terradart` CLI, and apply the Stack (OpenTofu is downloaded automatically if neither `tofu` nor `terraform` is on your `PATH`):

```bash
dart pub get
dart install terradart_cli
terradart apply
```

Make sure `$DART_DATA_HOME/install/bin` is on your `PATH` (see [Install](https://terradart.dev/docs/cli/#install) for per-platform defaults and `dart uninstall terradart_cli`).

Register a second configuration, a `GoogleProvider` with an `alias`, through `addProvider`, and select it on a resource with its `provider` argument — every factory and data source takes a `provider` (Terraform's `provider` meta-argument), a provider instance the Stack registers; a registered `GoogleBetaProvider` puts a GA type on the beta provider.

```dart
final eu = addProvider(GoogleProvider(alias: 'eu', region: 'europe-west1'));
add(GooglePubsubTopic('eu-orders', name: .literal('eu-orders'), provider: eu));
```

See the [Google Cloud guide](https://terradart.dev/docs/providers/google/), [`examples/`](https://github.com/nozomi-koborinai/terradart/tree/main/examples), and the [pubsub quickstart](https://github.com/nozomi-koborinai/terradart/tree/main/examples/pubsub_quickstart) for more examples and client output wiring.

## How resources are built

Factory wrappers under `lib/src/<service>/` are emitted by `terradart-codegen wrap` from curated overrides in [`terradart_codegen`](https://pub.dev/packages/terradart_codegen). They are committed so consumers depend on `terradart_google` without running codegen locally.

CI verifies determinism via `terradart-codegen wrap --check`. Runtime primitives (`Stack`, `TfArg`, `runStack`) live in [`terradart_core`](https://pub.dev/packages/terradart_core).
