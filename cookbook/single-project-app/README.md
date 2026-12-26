> Part of the [Terradart cookbook](../README.md). Library: [terradart](https://github.com/nozomi-koborinai/terradart).
>
> **Status:** Last applied end to end on terradart v0.11.0, when recipes still ran `terraform` directly; the steps below use the `terradart` command. See [FRICTIONS.md](./FRICTIONS.md) for dogfood findings.

# single-project-app

Pattern demonstrated: **single GCP project, end-to-end app surface**. Resources span Cloud Run (compute) + Cloud SQL (datastore) + Pub/Sub (messaging) + Monitoring (observability) + Secret Manager + IAM + Service Networking. Internal sample uses "coffee shop" naming (visit `lib/main.dart` for the actual resource names) but the recipe's identity is the PATTERN, not the imagined app domain. The dogfood session surfaced 13 friction entries (logged in FRICTIONS.md) that fed v0.9 polish issues on the terradart repo — see [`terradart#52`](https://github.com/nozomi-koborinai/terradart/issues/52) and adjacent.

Webhook-driven coffee order tracker. Demonstrates terradart end-to-end with a real-world stack on Google Cloud.

## Architecture

- Cloud Run v2 service receives webhook POSTs at `/order`.
- Cloud SQL (Postgres, private IP) persists orders.
- Secret Manager stores the DB password.
- Pub/Sub topic emits `order.created` events; a Pub/Sub push subscription invokes the same Cloud Run service.
- Cloud Monitoring covers an uptime check + alert policy + email notification channel.

~30 resources across 8 terradart barrels: `project`, `iam`, `service_networking`, `compute`, `cloud_sql`, `secret_manager`, `cloud_run`, `pubsub`, `monitoring`.

## Required APIs

The recipe enables the following APIs via `google_project_service` resources — you do not need to enable them manually first:

- `compute.googleapis.com` (Compute Engine — VPC, addresses)
- `iam.googleapis.com` (IAM)
- `monitoring.googleapis.com` (Cloud Monitoring)
- `pubsub.googleapis.com` (Pub/Sub)
- `run.googleapis.com` (Cloud Run)
- `secretmanager.googleapis.com` (Secret Manager)
- `servicenetworking.googleapis.com` (Service Networking — Cloud SQL private peering)
- `sqladmin.googleapis.com` (Cloud SQL)

Storage is typically already enabled on a fresh GCP project. If any of the above are missing on first apply, `terradart plan` will surface a clear 403 error pointing to the missing API.

## Cost notes

This recipe provisions billable resources. Rough estimates if left running 24h in `asia-northeast1`:

- Cloud SQL `db-f1-micro` (Postgres): ~$8-12 / day
- Cloud Run v2 (min-instances=0, idle): negligible until traffic arrives
- Reserved /16 private services range + VPC peering: free
- Pub/Sub + Monitoring + Secret Manager: negligible at this volume

**Always end your dogfood session with `terradart destroy`**. The recipe is structured so destroy fully cleans up — including the SQL instance (`deletion_protection = false` is explicit in the Stack).

## Run

Prerequisites: `gcloud auth application-default login` for an account with Owner on the target project, and the [`terradart` command](https://terradart.dev/docs/cli/#install) (`dart install terradart_cli`, with `$DART_DATA_HOME/install/bin` on your `PATH`). It plans and applies with the OpenTofu release it pins, which supports the write-only attributes this recipe uses.

```bash
export GCP_PROJECT_ID=terradart-validate
export TF_VAR_db_password=$(openssl rand -base64 24)
export ALERT_EMAIL=kobofender@gmail.com

dart pub get
terradart plan
terradart apply
```

`TF_VAR_db_password` supplies the sensitive `db_password` Terraform variable to Cloud SQL's `password_wo` and Secret Manager's `secret_data_wo` write-only attributes, so the password never enters `main.tf.json` or Terraform state. `terradart apply` ends by printing the `coffee_service_uri` output; smoke-test it, then tear everything down:

```bash
curl -i "$(gcloud run services describe coffee-shop --region=asia-northeast1 --project="$GCP_PROJECT_ID" --format='value(uri)')"
terradart destroy
```

### Teardown gotcha

If your Cloud SQL instance used a private-services-access peering (this recipe does — via `service_networking_connection`), `terradart destroy` will partially succeed and then hang on the PSA connection with `Producer services (e.g. CloudSQL, Cloud Memstore, etc.) are still using this connection.` even though Cloud SQL itself is already gone. GCP's tenant-side cleanup can take hours.

**Workaround**: force-delete the consumer-side peering, then retry destroy:

```bash
gcloud compute networks peerings delete servicenetworking-googleapis-com \
  --network=coffee-shop-vpc \
  --project=terradart-validate \
  --quiet
terradart destroy
```

The second `terradart destroy` sees the peering is gone and finishes the VPC and `global_address` cleanup.

See [FRICTIONS.md](./FRICTIONS.md) for the full context. This is a GCP / Terraform google provider behavior, not a terradart bug.

## Outputs as the service's environment

`main.dart` registers the Cloud SQL connection name and database as outputs
(`db_instance`, `db_name`) before the Cloud Run service, and passes
`outputEnvironment()` to the service as its `env`. Synth writes the matching
typed reader to `lib/generated/single_project_app.app.dart`, so an app built
into the container reads the same values without repeating a variable name:

```dart
import 'dart:io';

import 'generated/single_project_app.app.dart';

final outputs = SingleProjectAppStackOutputs.fromEnvironment(
  Platform.environment,
);
final instance = outputs.dbInstance; // DB_INSTANCE
```

The generated file imports only `dart:convert`, so the app can copy it or
depend on a small shared package that holds it, without depending on
`terradart_google`. `coffee_service_uri` is registered after the service:
a service's environment cannot reference the service itself.

## API patterns

The recipe uses these parts of the API:

- **`LocalBackend`**: `const LocalBackend()` as the Stack's backend emits `terraform.backend.local: {}` in `main.tf.json`.
- **Deletion protection**: Cloud Run, Cloud SQL and Secret Manager each set `deletionProtection` to `false` in their builders, so `terraform destroy` tears the recipe down.
- **`synth()`**: `Stack.synth()` writes `tf-out/main.tf.json`; the Stack subclass does not override it.
- **Secrets**: the database password stays in Secret Manager and reaches the service through `secretKeyRef`. A value the Stack must take from outside goes through a `variable<String>` declared sensitive.
- **`.principal`**: `GoogleServiceAccount.principal` is the account as an `IamPrincipal`, so an IAM binding's member is the runtime account's `principal`.
- **Service-prefixed helper classes**: `SqlDatabaseInstanceSettings`, `SqlDatabaseInstanceIpConfiguration`, `SecretManagerSecretReplication`, `CloudRunV2ServiceTemplate`, `CloudRunV2ServiceContainers`, `CloudRunV2ServiceEnv`, `PubsubSubscriptionPushConfig`, `MonitoringUptimeCheckConfigMonitoredResource`, `MonitoringAlertPolicyConditions`, and others, so importing several barrels causes no name collision.
- **Enums**: the alert's comparison (`.lessThan`) and its per-series aligner (`.alignNextOlder`) are enum members.

## D1b — GCS backend

To move this recipe's state into a GCS bucket for the second dogfood phase, follow the [remote-backend recipe](../remote-backend/README.md).
