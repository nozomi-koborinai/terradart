# Secret Manager quickstart

Demonstrates the **write-only** field pattern (`secret_data_wo` + `secret_data_wo_version`) on `google_secret_manager_secret_version`. The cleartext value never lands in state. Write-only arguments need OpenTofu or Terraform 1.11 or later; the OpenTofu release `terradart` downloads qualifies.

## Prerequisites

- Dart SDK >= 3.12
- The [`terradart` command](https://terradart.dev/docs/cli/): `dart install terradart_cli`. It brings its own OpenTofu, so there is no Terraform to install
- A GCP project with the Secret Manager API enabled.

## Usage

```bash
dart pub get

export GCP_PROJECT_ID=your-project-id

# Pass the cleartext as a Terraform variable. Never commit this.
export TF_VAR_db_password='your-real-password-here'
terradart apply
```

## What gets created

- A Secret Manager secret `db-password` with auto replication and a `managed-by: terradart` label.
- The first secret version, supplied via `secret_data_wo` (write-only) from the sensitive `db_password` Terraform variable.
- An IAM grant of `roles/secretmanager.secretAccessor` to the application service account.

## Rotation

To rotate the value:

1. Update `TF_VAR_db_password` in your environment.
2. Bump the `secretVersion` argument in `bin/infra.dart` (e.g. `1` -> `2`).
3. Re-synth and re-apply:
   ```bash
export TF_VAR_db_password='new-value'
terradart apply
   ```

The version field tells Terraform "the upstream value changed -- push a new SecretVersion" without exposing the cleartext in `main.tf.json` or state.

## Expected `tf-out/main.tf.json` (excerpt)

```json
{
  "terraform": {
    "required_version": ">= 1.11.0"
  },
  "variable": {
    "db_password": {
      "type": "string",
      "sensitive": true
    }
  },
  "resource": {
    "google_secret_manager_secret": {
      "db_password": {
        "secret_id": "db-password",
        "replication": {
          "auto": {}
        },
        "labels": {
          "managed-by": "terradart"
        }
      }
    },
    "google_secret_manager_secret_version": {
      "db_password_v1": {
        "secret": "${google_secret_manager_secret.db_password.id}",
        "secret_data_wo": "${var.db_password}",
        "secret_data_wo_version": "1"
      }
    },
    "google_secret_manager_secret_iam_member": {
      "db_password_accessor": {
        "secret_id": "${google_secret_manager_secret.db_password.secret_id}",
        "role": "roles/secretmanager.secretAccessor",
        "member": "${google_service_account.app.member}",
        "project": "${google_secret_manager_secret.db_password.project}"
      }
    }
  }
}
```

The `db_password_secret_id` Terraform output is the **secret's resource path** (the lookup key). It is only known after apply, so it is an output rather than a Dart constant; the application resolves the live value at runtime via the Secret Manager client library.
