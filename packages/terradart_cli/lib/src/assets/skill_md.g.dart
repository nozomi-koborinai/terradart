// GENERATED FILE - DO NOT EDIT
// `dart tool/sync_bundled_skill.dart --fix` copies skills/terradart/SKILL.md here;
// tool/bundled_skill_test.dart fails when the two differ.

/// `skills/terradart/SKILL.md`, byte for byte: the agent skill
/// `terradart skill install` writes.
const String bundledSkillMd = r'''
---
name: terradart
description: Write Terradart infrastructure code (Dart that synthesizes Terraform JSON). Use when a task mentions Terradart, a Dart `Stack`, `terradart_google` / `terradart_aws` / `terradart_azure` / `terradart_cloudflare` / `terradart_appwrite` / `terradart_supabase` / `terradart_google_beta`, or translating Terraform (`.tf`) into Dart.
metadata:
  terradart-version: "0.40.0"
  terradart-sha256: "02b0773d18abfb1e75df80de0f70bb247b6d2039e9642b15f551db5d074947a2"
---

# Terradart

Terradart factories are generated Dart classes, one per Terraform resource or data source. They are committed to the provider packages, so you can read the exact constructor, its doc comment and a runnable example instead of guessing a name.

## Start a new project

`terradart init` (from `dart install terradart_cli` — with `$DART_DATA_HOME/install/bin` on `PATH`, see [Install](https://terradart.dev/docs/cli/#install) — or one-off `dart run terradart_cli:terradart@ init ...`) writes a project that plans as it is. Without a terminal it never asks and never picks a provider, the environments or the state backend for you. **Ask the human for all three before you run it**, then pass them as flags:

```bash
terradart init --provider google --env dev,prd --backend local --agent-skill
terradart init --dry-run --provider aws --env dev,prd --backend s3   # list the files first
```

For a bucket that already holds the state, pass `--state-bucket <name>` (or `<env>=<name>` pairs) instead of `--backend`: the backend follows the provider (GCS, S3, Cloudflare R2). `--defaults` stands for `--env dev,prd --backend local`; pass it only when the human chose those. `--agent-skill` copies this skill into the project (`.agents/skills/`, `.claude/skills/`), so the next agent there has it at the CLI's version. Project and account IDs you leave out become placeholders marked `TODO` in `lib/env.dart`. A directory that already holds `*.tf` files is a migration (see [Existing Terraform](#existing-terraform)), not a new project.

## 1. Pick the package

| Terraform type | Package | Import |
|----------------|---------|--------|
| `google_*` | `terradart_google` | `package:terradart_google/<barrel>.dart` |
| `google_*` that exists only in `hashicorp/google-beta` | `terradart_google_beta` | `package:terradart_google_beta/<barrel>.dart` |
| `aws_*` | `terradart_aws` | `package:terradart_aws/<barrel>.dart` |
| `azurerm_*` | `terradart_azure` | `package:terradart_azure/<barrel>.dart` |
| `cloudflare_*` | `terradart_cloudflare` | `package:terradart_cloudflare/<barrel>.dart` |
| `appwrite_*` | `terradart_appwrite` | `package:terradart_appwrite/<barrel>.dart` |
| `supabase_*` | `terradart_supabase` | `package:terradart_supabase/<barrel>.dart` |
| `time_sleep` (`TimeSleep`, with `TimeProvider`) | `terradart_time` | `package:terradart_time/terradart_time.dart` |

Every barrel re-exports `terradart_core` (`Stack`, `TfArg`, synth), so a Stack imports only barrels. A data source is exported from the `data` barrel of its package and, when one matches, from its service barrel too (`DataGoogleComputeNetwork` from `compute.dart`). `terradart_time` is hand-written and has no catalog.

## 2. Find the class and its barrel

Each package's `lib/src/_catalog.g.dart` has one entry per factory: its Terraform type, class name, barrel and kind. Look the Terraform type up there:

```bash
# After `dart pub get`, package_config.json points at the package in the pub
# cache (a file:// URI; inside the Terradart repo it is a relative path).
PKG=$(jq -r '.packages[] | select(.name=="terradart_google") | .rootUri' \
  .dart_tool/package_config.json | sed 's#^file://##')

rg -A3 "tfType: 'google_pubsub_topic'" "$PKG/lib/src/_catalog.g.dart"
#   tfType: 'google_pubsub_topic',
#   className: 'GooglePubsubTopic',
#   barrel: 'pubsub',
#   kind: CatalogKind.resource,
#   ...
#   className: 'DataGooglePubsubTopic',   # the data source of the same type
#   barrel: 'data',
#   kind: CatalogKind.dataSource,
```

Then read the wrapper itself (`$PKG/lib/src/<barrel>/<tf_type>.dart`). Its constructor is the API, and its doc comment lists the required and optional arguments. Resource classes are the Terraform type in PascalCase (`google_pubsub_topic` → `GooglePubsubTopic`). Data sources add a `Data` prefix (`DataGoogleComputeNetwork`).

Without a checkout, the same information is online:

- [terradart.dev/llms.txt](https://terradart.dev/llms.txt): the docs, condensed for LLMs.
- [terradart.dev/docs/coverage/](https://terradart.dev/docs/coverage/): every `google_*` factory with its barrel and the examples that use it.
- The generated sources under [`packages/`](https://github.com/nozomi-koborinai/terradart/tree/main/packages) on GitHub.

## 3. Start from an example

[`examples/`](https://github.com/nozomi-koborinai/terradart/tree/main/examples) has more than 100 quickstarts that CI synthesizes and runs `terraform validate` against. Search them for the class you need and copy the shape (`examples/<name>/lib/main.dart` for the `Stack`, `bin/infra.dart` for the entry point):

```bash
rg -l "GooglePubsubTopic\(" examples/*/lib/main.dart
```

## 4. Write the stack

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
    type: .secureString, // one of a fixed set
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

- A dot shorthand needs a context type. Spell out the class only where there is none: `final x = TfArg.literal('a');`. A reference makes Terraform order the blocks, so add `dependsOn` only for an ordering no argument shows.
- Prefer Dart values (constructor parameters, environment variables read in `bin/infra.dart`) to Terraform variables, and never write `${var.x}` into a literal. Declare a variable with `variable<T>()` only for a value Terraform must take at plan time, such as the secret a `Sensitive<T>` input needs, declared sensitive as the rules above show.
- Do not put provider credentials in the stack. The provider classes leave them out on purpose; `terradart apply` reads them from the environment.
- Hand values to the app instead of re-typing them there. `addOutput('service_url', service.uri)` declares a Terraform output for a value known after apply. `addConstant('topicName', .ref(topic.name))` writes a `static const` into the file the `appExports` argument of the `super(...)` call names (a path of your choosing); `.ref` reads the literal the attribute is set to (every input has a getter named after its attribute, e.g. `topic.name`, so the literal is written once), and synth fails when it is not one, so use `addOutput` for apply-time values. The same file has a `<Stack>Outputs` reader: the app reads an output with `<Stack>Outputs.fromEnvironment(Platform.environment).ordersTopicId` (variable `ORDERS_TOPIC_ID`) or `.fromTerraformJson(...)`, never by re-typing it. Give a Cloud Run service those variables by turning each entry of `outputEnvironment()` into an `env` entry of its container, or pass `outputEnvironment().variables` to a map-shaped environment (an AWS Lambda's `environment` block; `environmentVariables` on a Cloud Function), registering outputs that read the service itself after it. For a Flutter, web or CLI client, call `addDartDefineOutput()` (one output, `dart_defines`; `only:` and `name:` give each client its own) and read the values with `const <Stack>Outputs.fromDartDefine()`; `terradart apply` and `terradart outputs` write them to the define file the client builds with (section 6). It carries the non-sensitive outputs only, so never build a client from every output of the Stack.

```dart
// lib/orders_stack.dart
final class OrdersStack extends Stack {
  OrdersStack({required String projectId})
    : super(
        providers: [GoogleProvider(project: projectId)],
        appExports: AppExports('lib/generated/orders_stack.app.dart'),
      ) {
    final topic = add(GooglePubsubTopic('orders', name: .literal('orders')));
    addConstant('topicName', .ref(topic.name));
    addOutput('orders_topic_id', topic.id);
    final service = add(
      GoogleCloudRunV2Service(
        'api',
        name: .literal('orders-api'),
        location: .literal('asia-northeast1'),
        template: CloudRunV2ServiceTemplate(
          containers: [
            .new(
              image: .literal('us-docker.pkg.dev/cloudrun/container/hello'),
              env: [
                for (final (:name, :value) in outputEnvironment())
                  .new(name: .literal(name), source: .value(value)),
              ],
            ),
          ],
        ),
      ),
    );
    addOutput('service_url', service.uri);
    addDartDefineOutput();
  }
}
```

## 5. Check it

```bash
dart analyze
terradart synth                    # runs bin/infra.dart, which writes tf-out/
terradart validate [--env <member>]  # synth, init -backend=false, validate
```

Synth reports every issue that keeps the Stack from synthesizing (an unregistered reference, a sensitive literal, a missing provider) at once, and with `--json` lists them in `error.issues`. `terradart validate` is the next check: it needs no credentials, backend, or state. `terradart plan` (section 6) is the one that does, once those credentials are in the environment. With several environments, pass `--env` or set `TERRADART_ENV` (section 6).

## 6. Deploy

The `terradart` command runs the whole loop: the entry point, then `init` and `plan` or `apply` in the directory it wrote. It runs the `tofu` or `terraform` on `PATH`; with neither, it downloads the OpenTofu release it pins and checks its SHA-256, so the user installs nothing but Dart. Never tell the user to install Terraform or to run it by hand.

```bash
dart install terradart_cli   # or one-off: dart run terradart_cli:terradart@ <command>
                             # or per project: dart pub add --dev terradart_cli, then dart run terradart_cli:terradart <command>
terradart synth      # the entry point only: writes tf-out/
terradart validate   # synth, init -backend=false, validate — no credentials, backend or state
terradart plan       # synth, init, plan
terradart apply      # synth, init, apply, then writes the define file (--auto-approve skips the prompt)
terradart destroy    # synth, init, destroy
terradart outputs    # synth, init, then writes the define file from the applied state; no plan, no apply
```

`dart install` puts `terradart` in `$DART_DATA_HOME/install/bin`, which must be on `PATH` (see [Install](https://terradart.dev/docs/cli/#install) for macOS, Linux, and Windows defaults, the macOS zsh snippet, and `dart uninstall terradart_cli`). Arguments after `--` go to the engine (`terradart plan -- -target=...`), and `--no-synth` reuses the last synth.

Run every `terradart` command with `--no-input --json`: it then never waits for an answer (it also stops asking in `CI` and in an agent's shell it recognizes), and stdout is one JSON object — read `ok`, `error.code`, `error.choices`, `error.issues` and `next` from it instead of parsing the log on stderr. Where it needs an answer, it exits 3 (`apply` / `destroy` without `--auto-approve`) or 64 (no `--env`) and `next` holds the command to run; never add `--auto-approve` unless the user asked for the apply. `terradart migrate` is the exception: it never asks, it rejects `--no-input` after `migrate` (exit 64), and its `--json` prints the `--report` as JSON instead of this result. `terradart help agents` and `terradart help exit-codes` print the same rules in the terminal. `terradart apply --dry-run` (and `destroy --dry-run`) stops after the plan, and `terradart outputs --dry-run` lists the define keys without writing them. `terradart plan --detailed-exitcode` exits 2 when there are changes; 10 is the entry point failing (fix the Dart: `error.issues` lists each problem synth found with its `code`, `address` and a `message` that says how to fix it; without `error.issues` the reason is on stderr), 12 the engine (`error.engineExitCode`).

**Environments are declared in Dart**, never in `pubspec.yaml`: an enum of your own, any member names, each carrying that environment's values. The Stack takes a member and `bin/infra.dart` hands the members to `runEnvironments`:

```dart
// lib/env.dart
enum Env {
  dev(projectId: 'acme-dev', stateBucket: null),
  prod(projectId: 'acme-prod', stateBucket: 'acme-prod-tfstate');

  const Env({required this.projectId, required this.stateBucket});

  final String projectId;

  /// The GCS bucket of the state; `null` keeps a local file.
  final String? stateBucket;
}
```

```dart
// lib/app_stack.dart
import 'package:my_app/env.dart';
import 'package:terradart_google/provider.dart';

final class AppStack extends Stack {
  AppStack({required Env env})
    : super(
        providers: [GoogleProvider(project: env.projectId)],
        backend: switch (env.stateBucket) {
          final bucket? => GcsBackend(bucket: bucket, prefix: 'app'),
          null => LocalBackend(path: 'state/${env.name}.tfstate'),
        },
      ) {
    addOutput('api_url', .literal('https://api.${env.projectId}.example.com'));
    addDartDefineOutput();
  }
}
```

```dart
// bin/infra.dart
import 'package:my_app/app_stack.dart';
import 'package:my_app/env.dart';
import 'package:terradart_core/terradart_core.dart';

Future<void> main(List<String> args) => runEnvironments(
  args,
  Env.values,
  (env) => AppStack(env: env),
  defaultEnv: Env.dev,
);
```

With environments, `validate`, `plan`, `apply`, `destroy` and `outputs` run against one member: the one `--env <name>` (`-e`) names, else the `TERRADART_ENV` environment variable, else the `defaultEnv` passed to `runEnvironments`, else the only member. With none of these the command stops and lists the names. An entry point that calls `runStack` ignores `TERRADART_ENV` and takes no `--env`. When `TERRADART_ENV` or `defaultEnv` chose the environment, `apply` and `destroy` ask first unless `--auto-approve` is set; `validate` does not ask. `terradart synth` without `--env` writes every environment. Pick where each environment's state lives:

- **A directory per environment** (the default): `tf-out/<env>`, each with the backend its Stack derives from the member (a `GcsBackend`, `S3Backend`, `AzurermBackend` or `LocalBackend`), as in `AppStack`.
- **One directory, partial backend configuration**: the Stack sets `const GcsBackend()` (or `const S3Backend()` or `const AzurermBackend()`), and `runEnvironments` gets a `dir` that puts every environment in `tf-out` and a `backendConfig` that names a `-backend-config` file (`backend/<env>.gcs.tfbackend`) or `key=value` pairs per environment; `terradart` runs `init -reconfigure` with them.
- **One directory, workspaces**: `runEnvironments` gets a `dir` that puts every environment in `tf-out` and a `workspace` per environment (its name); `terradart` selects the workspace after `init`, creating it on the first `plan` or `apply`.

Two environments may share a directory only when `backendConfig` or `workspace` tells them apart; `runEnvironments` throws otherwise. `--backend-config` on the command line adds to them for one run. `--workspace` replaces the `workspace` that `runEnvironments` gives an environment for one run; the next run selects the environment's own again. Without a `workspace` from `runEnvironments` (and with `runStack`), `terradart` selects none, so the directory stays in the last workspace `--workspace` selected (`.terraform/environment`): pass `--workspace` on every run there, or `--workspace default` to go back.

**Hand the outputs to a client** through the define file, one per environment:

```bash
terradart apply --env dev        # writes .terradart/dart_defines.dev.json
flutter run --dart-define-from-file=.terradart/dart_defines.dev.json

terradart outputs --env prod     # a client build job: reads the applied state, never plans or applies
flutter build web --dart-define-from-file=.terradart/dart_defines.prod.json
```

The environment's name goes into the file name however the command chose it (`--env`, `TERRADART_ENV`, `defaultEnv` or the only member). Without an environment the file is `.terradart/dart_defines.json`, or `.terradart/dart_defines.<workspace>.json` with `--workspace`. `.terradart/` gets its own `.gitignore`. A Stack with several define outputs takes `--define-output <name>`, and `--define-file <path>` writes to that exact path, with no name added. Run `apply` and `destroy` only when the user asks for them.

## Existing Terraform

Do not rewrite an existing Terraform tree by hand. Run the migrator first; it translates every block it can, keeps the rest in Terraform verbatim, and preserves every resource address. Your job is the part it left behind.

1. **Size it.** `terradart migrate --report --dir infra` writes nothing. It lists every `resource` / `data` type with how many blocks translate and how many stay in Terraform, and why.

2. **Migrate.**

   ```bash
   dart install terradart_cli
   terradart migrate --dir infra --out infra_dart
   ```

   Make sure `$DART_DATA_HOME/install/bin` is on `PATH` ([Install](https://terradart.dev/docs/cli/#install)). The package has one `Stack` per module directory (`lib/`) and a `tf-out/` tree that mirrors the source. Beside each `main.tf.json` is the **sidecar**: `terradart_leftover.tf`, `backend.tf`, `variables.tf`, `locals.tf` and `outputs.tf`, holding what did not translate. `MIGRATION.md` lists every kept block with its reason.

3. **Port the leftovers, one block at a time.** For each block in `MIGRATION.md` whose reason you can resolve (an argument the migrator had no typed slot for, a `depends_on` on a block you have since ported), look the factory up (sections 1–2), add it to the Stack with the **same `localName`** so the address does not change, and delete the block from the sidecar, along with its `addExternalBlock('<address>')` line when the Stack has one (the migrator declares every kept block the Stack reads external, or synth would report the reference as unregistered). A `locals` entry with a literal value can become a Dart `final`; drop it from `locals.tf` only once nothing left in the sidecar reads it. Leave a block in the sidecar when it has no factory (`not in any catalog`). Never copy a sensitive literal into Dart; pass it as a variable instead.

4. **Synthesize.** `cd infra_dart && dart pub get && dart analyze && terradart synth`

5. **Plan.** `terradart plan` for a single Stack; for several roots, `terradart plan --env <name>` per root (a `--merge-envs` member, or the root's directory name: `--env dev` plans `tf-out/envs/dev`). It must report *No changes*. A diff means the port changed something, so fix the Dart rather than the plan. Do not run `terradart apply` for the user.

See [Migrating from HCL](https://terradart.dev/docs/migrate-from-hcl/) for the flags (`--merge-envs` folds `envs/dev` and `envs/prod` into one Stack; `--lift-workspace` turns `terraform.workspace` into a Stack parameter, so `terradart plan --workspace prod` synthesizes for that workspace).
''';
