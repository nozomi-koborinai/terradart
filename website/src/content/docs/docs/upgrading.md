---
title: Upgrading
description: Upgrade notes for every Terradart package — the 0.39.x → 0.40.0 changes, the 0.31.x to 0.35.0 ones, and where to find the rest.
---

Read this page before every **minor** bump. Breaking changes land only on minor releases, and every one has a section in [MIGRATING.md on GitHub](https://github.com/nozomi-koborinai/terradart/blob/main/MIGRATING.md), which stays the full, canonical history. This page summarizes some of them.

## 0.39.x → 0.40.0

0.40.0 is the first beta, and most Stacks need edits. The compiler finds every place: raise the version, then work through its errors with the steps below. `terradart_supabase` and `terradart_time` have no breaking changes. No provider pin moves.

1. **Raise every Terradart constraint to `^0.40.0` by hand**, then run `dart pub upgrade`, and `dart install terradart_cli` for the new command.
2. **Pass the `ref` of a resource** where you passed its `id`, `name` or `arn`. About 5,700 inputs that took a string now take a `RefTo<R>`. To keep another attribute, or to pass a module output, wrap the value in `.arg(...)`. Drop a `const` around a helper that holds a `.literal(...)` at one of these inputs.
3. **Write a list of references, enum members, principals or permissions as a plain Dart list**, and drop the `.literal(...)` around it. Each string in a list of references needs its own `.literal(...)`. A whole list that Terraform resolves, such as a variable, goes in as `[.allOf(handle)]`. In your own signatures, write `List<E>` where you had the enum list type of 0.39. A list of strings or numbers still takes `.literal([...])`.
4. **Rename enum members to their new spelling.** They keep the word breaks of the Terraform value: `.secureString`, not `.securestring`.
5. **Pass write-only secrets from a sensitive variable.** Inputs such as `passwordWo` take a `Sensitive<T>`, so a `.literal(...)` no longer compiles there.
6. **On AWS, drop the list around a block that the provider takes once**, and pass the blocks that are now `required`. The block that stood inside the list stays as it was.
7. **Use the enum member or the sealed variant** where the compiler reports a string or an argument that is gone. An Azure `identity` takes the enum member `.systemAssigned` as its `type`, many AWS and Cloudflare data sources take one `lookup`, and Cloudflare factories that accept an account or a zone take one `scope`.
8. **Read `terradart plan` before you apply.** The Terraform JSON changes only where a `ref` emits another attribute than the one you passed, or where a secret moved to a variable.

This Stack uses the new forms of steps 2 to 4:

```dart
// lib/worker_stack.dart
import 'package:terradart_aws/cloudwatch.dart';
import 'package:terradart_aws/iam.dart';
import 'package:terradart_aws/lambda.dart';
import 'package:terradart_aws/provider.dart';
import 'package:terradart_aws/ssm.dart';

final class WorkerStack extends Stack {
  WorkerStack({required AwsIamRole role})
    : super(providers: [AwsProvider(region: 'ap-northeast-1')]) {
    final subnetIds = variable<List<String>>('subnet_ids');
    final dbPassword = variable<String>('db_password', sensitive: true);
    add(role);

    final worker = add(
      AwsLambdaFunction(
        'worker',
        functionName: .literal('worker'),
        role: role.ref,
        code: .filename(.literal('build/worker.zip')),
        architectures: [.arm64], // was .literal([.arm64])
        vpcConfig: LambdaFunctionVpcConfig(
          subnetIds: [.allOf(subnetIds)], // was .variable('subnet_ids')
          securityGroupIds: [.literal('sg-0a1b')],
        ),
      ),
    );
    final nightly = add(
      AwsCloudwatchEventRule(
        'nightly',
        scheduleExpression: .literal('cron(0 18 * * ? *)'),
      ),
    );
    add(
      AwsCloudwatchEventTarget(
        'worker',
        rule: nightly.ref, // was nightly.name
        arn: worker.arn,
      ),
    );
    add(
      AwsSsmParameter(
        'db_password',
        name: .literal('/worker/db_password'),
        type: .secureString, // was .securestring
        value: .value(dbPassword),
      ),
    );
  }
}
```

[MIGRATING.md](https://github.com/nozomi-koborinai/terradart/blob/main/MIGRATING.md#039x--0400) lists every changed input, by package and library, with the attribute that its `ref` emits. The file is too large for GitHub to render, so open it with **Raw** and search it for the name of your argument.

0.36.0 through 0.39.0 also have breaking changes. When you upgrade across them, read their sections in [MIGRATING.md](https://github.com/nozomi-koborinai/terradart/blob/main/MIGRATING.md) too.

## 0.34.x → 0.35.0

0.35.0 changes no Stack code: the Dart API, synth output and every provider pin stay as they were. It changes how the `terradart` command behaves in CI and scripts.

1. **Raise every Terradart constraint to `^0.35.0` by hand**, then run `dart pub upgrade`, and `dart install terradart_cli` ([PATH setup](/docs/cli/#install)) for the new command.
2. **Pass `--auto-approve` where nobody can answer.** Without a terminal — or with `--no-input`, `CI`, or in an AI agent's shell — `terradart apply` and `terradart destroy` stop before `init` with exit code 3 instead of starting the engine. A script that piped `yes` into them passes `--auto-approve` instead.
3. **Check exit codes against the new table.** A failed engine step exits 12 (the engine's own code is `error.engineExitCode` under `--json`), a failed entry point 10, an unknown `--env` 65. A script that tested `$? -eq 1` tests `$? -ne 0`, or reads `error.code` from `--json`. See [JSON and exit codes](/docs/cli/#json-and-exit-codes).
4. **Optional: install the agent skill.** `terradart skill install` writes the Terradart Agent Skill of the CLI's release into the project; `terradart skill status --check` keeps it current in CI. See [Let an AI agent do it](/docs/start/ai-agent/).

## 0.33.x → 0.34.0

0.34.0 changes no Stack code: the Dart API, synth output and every provider pin stay as they were.

1. **Raise every Terradart constraint to `^0.34.0` by hand**, then run `dart pub upgrade`, and `dart install terradart_cli` ([PATH setup](/docs/cli/#install)) for the new command.
2. **Optional: name a default environment.** Passing a `defaultEnv` member to `runEnvironments` lets `terradart plan` run without `--env`; `TERRADART_ENV` overrides it. See [Environments](/docs/environments/).
3. **Appwrite Stacks run on Terraform.** The `terradart` command now picks the `terraform` on `PATH` for a Stack that uses `terradart_appwrite`, and stops before `init` when there is none or OpenTofu is asked for.
4. **A state another engine wrote now needs an answer.** When `.terradart/engines.json` has no record (a fresh clone, or right after a migration), `plan`, `apply` and `destroy` read the state first. If the engine the command picked by itself is not the one that wrote the state, they ask on a terminal. Without a terminal they stop with exit code 64; pass `--engine`, or set the `engine` of the `terradart` section in `pubspec.yaml`, in CI.

## 0.32.x → 0.33.0

0.33.0 adds the [`terradart` command](/docs/cli/) (`terradart_cli`) and changes no Stack code: the provider packages keep their Dart API, no provider pin moves, and synth output is unchanged.

1. **Raise every Terradart constraint to `^0.33.0` by hand**, then run `dart pub upgrade`:

   ```yaml
   dependencies:
     terradart_core: ^0.33.0
     terradart_google: ^0.33.0
     # and ^0.33.0 for terradart_google_beta, terradart_aws,
     # terradart_cloudflare, terradart_appwrite or terradart_time
   ```

2. **Switch to the command.** `dart install terradart_cli` ([PATH setup](/docs/cli/#install)), then `terradart apply` replaces `dart run bin/infra.dart`, `cd tf-out`, `terraform init` and `terraform apply`, and writes the define file a client reads its outputs from. An existing `bin/infra.dart` keeps working; calling `runStack` or `runEnvironments` from it lets the command select an environment with `--env <name>`. See [The terradart command](/docs/cli/).
3. **`terradart-migrate` users:** run `terradart migrate` with the same flags. `terradart-migrate` still runs, prints that it is deprecated, and goes away in a later release.
4. **Maintainers only:** `dart install terradart_codegen` now installs `terradart-codegen` (`terradart-codegen wrap ...`), because `terradart` is the user command. Uninstall and reinstall `terradart_codegen` (`dart uninstall terradart_codegen` then `dart install terradart_codegen`) before installing `terradart_cli`; `dart run terradart_codegen:terradart` is unchanged.

## 0.31.x → 0.32.0

0.32.0 makes every argument take what it means — an attribute getter, an enum member, a variable handle, a provider instance, the blocks a resource depends on — so most of the upgrade is deleting wrappers. It breaks the Dart API of every package, not your Terraform: no provider pin moves, and synthesized JSON changes only where a typed reference now emits the attribute the provider expects, an IAM adjunct now carries its parent's `project` / `location`, or an explicit `false` lifecycle flag is now written.

### Upgrade steps

1. **Raise every Terradart constraint to `^0.32.0` by hand**, then run `dart pub upgrade`. The Dart SDK minimum stays 3.10:

   ```yaml
   dependencies:
     terradart_core: ^0.32.0
     terradart_google: ^0.32.0
     # and ^0.32.0 for terradart_google_beta, terradart_aws,
     # terradart_cloudflare, terradart_appwrite or terradart_time
   ```

2. **Drop `import 'package:terradart_core/terradart_core.dart';`** where a file imports a provider barrel: every barrel re-exports it.
3. **Fix the compile errors** with the [upgrade guide in MIGRATING.md](https://github.com/nozomi-koborinai/terradart/blob/main/MIGRATING.md#upgrade-guide), which lists the groups in order of how many stacks they touch, each with a before / after table.
4. **Read `terradart plan` before you apply.** A few typed references emit a different attribute than the one a stack passed ([the list](https://github.com/nozomi-koborinai/terradart/blob/main/MIGRATING.md#more-arguments-take-reftor)); `.ref.pinned('id')` keeps the old one.
5. **`terradart-migrate` users:** `dart install terradart_migrate` installs 0.32.0, which writes the new API.

### The common changes

| Before (0.31) | After (0.32) |
| --- | --- |
| `GooglePubsubTopic(localName: 'orders', ...)` | `GooglePubsubTopic('orders', ...)` |
| `topic.nameRef`, `labels: .ref(topic.labels)` | `topic.name`, and the getter itself (the `orders-dlq` labels below) |
| `routingMode: .literal(.regional)` | the member itself (the network's routing mode below) |
| `addVariable('region', const TfVariable(type: 'string'))`, then `TfArg.variable('region')` | `final region = variable<String>('region');`, then the handle itself (the service's location below) |
| `dependsOn: [ResourceDependency(api)]`, `addData(...)` | the resource itself (the service's `dependsOn` below), `add(...)` |
| `provider: 'google.eu'` | the handle `addProvider` returns for a `GoogleProvider` with the `eu` alias (the EU topic's provider below) |
| `setBackend(...)`, `TfTimeouts(create: '30m')` | the `backend` of the `super(...)` call, and a `Duration` per `TfTimeouts` operation (the service's timeouts below) |
| `Apis.enable(this, barrels: [Barrels.cloudRun])` | one `GoogleProjectService` per API, then a `TimeSleep` ([Enabling APIs](/docs/providers/google/#enabling-apis)) |
| `member: .ref(sa.iamMember)`, `member: .literal('user:a@example.com')` | the account's `principal`, or `.user('a@example.com')` (the two topic IAM members below) |
| `name: .ref(api.nameRef), location: ...` on an IAM member | the parent's `ref` (the service IAM member below) |
| `password: .literal('...')` on a sensitive argument | a variable or an expression; `Sensitive<T>` has no `.literal` |
| `ignoreChanges: ['client']` | `.of([...])` (the service's lifecycle below) |
| `on StateError` / `on SensitiveLiteralError` around `synth()` | `on SynthException`, or `stack.validate()` |

Together:

```dart
// lib/publisher_stack.dart
import 'package:terradart_google/cloud_run.dart';
import 'package:terradart_google/compute.dart';
import 'package:terradart_google/iam.dart';
import 'package:terradart_google/provider.dart';
import 'package:terradart_google/pubsub.dart';

final class PublisherStack extends Stack {
  PublisherStack({required String projectId})
    : super(
        providers: [GoogleProvider(project: projectId)],
        backend: const GcsBackend(bucket: 'my-tf-state', prefix: 'publisher'),
      ) {
    final region = variable<String>('region');
    final eu = addProvider(GoogleProvider(alias: 'eu', region: 'europe-west1'));
    final topic = add(
      GooglePubsubTopic(
        'orders',
        name: .literal('orders'),
        labels: .literal({'team': 'orders'}),
      ),
    );
    add(
      GooglePubsubTopic(
        'orders-dlq',
        name: .literal('orders-dlq'),
        labels: topic.labels, // was .ref(topic.labels)
      ),
    );
    add(
      GooglePubsubTopic(
        'orders-eu',
        name: .literal('orders-eu'),
        provider: eu, // was 'google.eu'
      ),
    );
    final publisher = add(
      GoogleServiceAccount('publisher', accountId: .literal('orders-publisher')),
    );
    add(
      GooglePubsubTopicIamMember(
        'publish',
        topic: topic.ref, // was name: .ref(topic.nameRef)
        role: .literal('roles/pubsub.publisher'),
        member: publisher.principal, // was .ref(publisher.iamMember)
      ),
    );
    add(
      GooglePubsubTopicIamMember(
        'view',
        topic: topic.ref,
        role: .literal('roles/pubsub.viewer'),
        member: .user('a@example.com'), // was .literal('user:a@example.com')
      ),
    );
    final vpc = add(
      GoogleComputeNetwork(
        'vpc',
        name: .literal('orders-vpc'),
        routingMode: .regional, // was .literal(.regional)
      ),
    );
    final api = add(
      GoogleCloudRunV2Service(
        'api',
        name: .literal('orders-api'),
        location: region, // was TfArg.variable('region')
        template: CloudRunV2ServiceTemplate(
          containers: [
            .new(image: .literal('us-docker.pkg.dev/cloudrun/container/hello')),
          ],
        ),
        dependsOn: [vpc],
        timeouts: const TfTimeouts(create: Duration(minutes: 30)),
        lifecycle: .new(ignoreChanges: .of(['client'])), // was ['client']
      ),
    );
    add(
      GoogleCloudRunV2ServiceIamMember(
        'invoke',
        service: api.ref, // was name: .ref(api.nameRef), location: ...
        role: .literal('roles/run.invoker'),
        member: publisher.principal,
      ),
    );
    addOutput('orders_topic_id', topic.id);
  }
}
```

New in 0.32.0 and not breaking: [typed outputs in Flutter and web clients](/docs/client-outputs/) (`addDartDefineOutput`), and provider aliases in migrated child modules.

## Older releases

Every earlier breaking change — sealed arguments, typed references, typed nested helpers and short type names in 0.31.0, `TfArg.expression` and provider aliases in 0.28.0, sealed exactly-one slots in 0.12.12, typed enums in 0.12.10, and more — is documented in [MIGRATING.md](https://github.com/nozomi-koborinai/terradart/blob/main/MIGRATING.md).

## Next steps

- [Status & versioning](/docs/status/) — what beta promises, and the change policy
- [Examples](https://github.com/nozomi-koborinai/terradart/tree/main/examples) — every quickstart is on the current API
