---
title: Supabase
description: terradart_supabase — the supabase/supabase provider as typed Dart, for the backend of a Flutter app.
---

[`terradart_supabase`](https://github.com/nozomi-koborinai/terradart/tree/main/packages/terradart_supabase) wraps the official `supabase/supabase` provider — every resource and data source at its pinned version. A Flutter team on Supabase can declare its projects, settings, API keys, sign-in, Edge Functions and branches in Dart, next to the app that uses them.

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

## A project that accepts Firebase sign-in

```dart
// lib/backend_stack.dart
import 'package:terradart_supabase/auth.dart';
import 'package:terradart_supabase/project.dart';
import 'package:terradart_supabase/provider.dart';

final class BackendStack extends Stack {
  BackendStack() : super(providers: [const SupabaseProvider()]) {
    final dbPassword = variable<String>('db_password', sensitive: true);

    final project = add(SupabaseProject(
      'app',
      name: .literal('my-app'),
      organizationId: .literal('my-org-slug'),
      region: .usEast1,
      databasePassword: .databasePasswordWo(dbPassword),
      databasePasswordWoVersion: .literal(1), // raise it to rotate
    ));
    add(SupabaseThirdPartyAuth(
      'firebase',
      projectRef: project.ref, // only a SupabaseProject fits here
      jwks: .oidcIssuerUrl(
        .literal('https://securetoken.google.com/my-firebase-project'),
      ),
    ));
    final appKey = add(SupabaseApikey(
      'app',
      name: .literal('flutter_app'),
      projectRef: project.ref,
      type: .publishable,
    ));

    addOutput('project_ref', project.id);
    addOutput('publishable_key', appKey.apiKey, sensitive: true);
  }
}
```

The provider takes exactly one of two database passwords, so they are the variants of one argument. `.databasePasswordWo` is write-only and never reaches the Terraform state; it needs the version next to it. `.databasePassword` is stored in the state in plaintext.

Third-party sign-in works the same way: `.oidcIssuerUrl` or `.jwksUrl`. The provider deprecates `.customJwks`, and Supabase does not verify tokens with it.

## An existing project or a branch

A project outside the Stack is its reference ID as a `.literal`. A branch is a project of its own, and its reference ID is `database.id`:

```dart
// lib/preview_stack.dart
import 'package:terradart_supabase/branch.dart';
import 'package:terradart_supabase/project.dart';
import 'package:terradart_supabase/provider.dart';

final class PreviewStack extends Stack {
  PreviewStack() : super(providers: [const SupabaseProvider()]) {
    final develop = add(SupabaseBranch(
      'develop',
      gitBranch: .literal('develop'),
      parentProjectRef: .literal('abcdefghijklmnopqrst'),
    ));
    final server = add(SupabaseApikey(
      'develop_server',
      name: .literal('server'),
      projectRef: .arg(TfRef.attribute<String>(develop, 'database.id')),
      type: .secret,
    ));
    addOutput('develop_server_key', server.apiKey, sensitive: true);
  }
}
```

A secret key bypasses Row Level Security, so keep it on the server. Supabase creates the key value and the provider stores it in the Terraform state, so keep the state in a backend only your team can read.

## Limitations

TerraDart has no ephemeral resources, so the provider's ephemeral `supabase_branch` has no factory.

## Examples

- [`examples/supabase_quickstart`](https://github.com/nozomi-koborinai/terradart/tree/main/examples/supabase_quickstart) — every Supabase factory in one Stack, with placeholders to replace before applying

## Reference

- [Supabase coverage](/docs/coverage/supabase/) lists every factory, its barrel, and its example
- [`lib/src/_catalog.g.dart`](https://github.com/nozomi-koborinai/terradart/blob/main/packages/terradart_supabase/lib/src/_catalog.g.dart) maps each Terraform type to its Dart class and import
