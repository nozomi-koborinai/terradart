# Supabase quickstart

The backend of one app on Supabase, covering every `terradart_supabase` factory at the current provider pin:

- a project with its API and Auth settings and a publishable API key
- Firebase Auth as a third-party sign-in provider
- an Edge Function (`supabase/functions/hello/index.ts`) and the secrets it reads
- a `develop` database branch, and the pooler connection strings of that branch
- the data sources that list the project's keys, branches and network bans

## Before you apply

- Replace `terradart-demo-org` with your organization's slug and `my-firebase-project` with your Firebase project ID in `lib/main.dart`.
- Apply creates a real project in that organization. The branch needs the Pro plan and is billed as a project of its own. Remove `SupabaseBranch` and the `DataSupabasePooler` that reads it to stay on the Free plan.
- `terradart destroy` deletes the project's database and everything in it.

## Prerequisites

- Dart SDK >= 3.12
- The [`terradart` command](https://terradart.dev/docs/cli/): `dart install terradart_cli`. It brings its own OpenTofu, so there is no Terraform to install
- For plan and apply, a Supabase access token in `SUPABASE_ACCESS_TOKEN`; synth needs none

## Usage

```bash
dart pub get
terradart synth          # writes tf-out/main.tf.json, no credentials needed
export SUPABASE_ACCESS_TOKEN=...
export TF_VAR_db_password=... TF_VAR_resend_api_key=...
terradart plan
```

Neither the access token nor the two secrets appear in `tf-out/main.tf.json`. The database password is write-only, so it stays out of the Terraform state too. The API keys, the function secret and the branch's generated database credentials are stored in the state, so keep it in a backend only your team can read.

## Next steps

- See [Supabase on terradart.dev](https://terradart.dev/docs/providers/supabase/) for the provider package.
