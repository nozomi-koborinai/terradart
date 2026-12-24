---
title: Supabase
description: terradart_supabase — the supabase/supabase provider as typed Dart, starting with project API keys.
---

[`terradart_supabase`](https://github.com/nozomi-koborinai/terradart/tree/main/packages/terradart_supabase) wraps the official `supabase/supabase` provider at a pinned version. Its first factory is `SupabaseApikey`, which manages a project's secret and publishable API keys.

## Install

`terradart_supabase` is not on pub.dev until the next release. From that release on:

```yaml
# pubspec.yaml
dependencies:
  terradart_core: ^0.39.0
  terradart_supabase: ^0.39.0
```

## Credentials

`SupabaseProvider` has no access token parameter, so the token never enters the synthesized JSON, and synth needs none. `terradart plan` and `terradart apply` authenticate with `SUPABASE_ACCESS_TOKEN`. With it set, [`terradart apply`](/docs/cli/) synthesizes the Stack and applies it.

## API keys for an existing project

```dart
// lib/api_keys_stack.dart
import 'package:terradart_supabase/project.dart';
import 'package:terradart_supabase/provider.dart';

final class ApiKeysStack extends Stack {
  ApiKeysStack() : super(providers: [const SupabaseProvider()]) {
    final server = add(SupabaseApikey(
      'server',
      name: .literal('server'),
      projectRef: .literal('abcdefghijklmnopqrst'),
      type: .secret, // or .publishable
    ));
    addOutput('server_api_key', server.apiKey, sensitive: true);
  }
}
```

A secret key bypasses Row Level Security, so keep it on the server. Supabase creates the key value and the provider stores it in the Terraform state, so keep the state in a backend only your team can read.

## Limitations

TerraDart has no ephemeral resources, so the provider's ephemeral `supabase_branch` has no factory.

## Reference

- [Supabase coverage](/docs/coverage/supabase/) lists every factory, its barrel, and its example
- [`lib/src/_catalog.g.dart`](https://github.com/nozomi-koborinai/terradart/blob/main/packages/terradart_supabase/lib/src/_catalog.g.dart) maps each Terraform type to its Dart class and import
