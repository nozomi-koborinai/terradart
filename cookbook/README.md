# Terradart cookbook

Real-world Google Cloud recipes for [Terradart](https://github.com/nozomi-koborinai/terradart) — cloud infrastructure in typed Dart.

Each recipe is a self-contained Dart project under `cookbook/<name>/` that uses the monorepo workspace packages and ships a working Stack you can `terradart plan` and `terradart apply` against a real GCP project.

## Recipes

| Recipe | Pattern | Status | Barrels |
|---|---|---|---|
| [`lunch-concierge`](lunch-concierge/README.md) | Flutter Web + Dart server + Genkit Vertex AI + Cloud Run sidecar + private Cloud SQL | Demo recipe | 9 |
| [`single-project-app`](single-project-app/README.md) | Single GCP project, end-to-end app surface (Cloud Run + Cloud SQL + Pub/Sub + Monitoring + Secret Manager + IAM) | Imported | 8 |
| [`firebase-app-backend`](firebase-app-backend/README.md) | Full-stack Firebase (beta) + Google Cloud (GA) backend (Firebase Web App + Firestore + Cloud Storage + Cloud Run v2 API) | Ready | 4 |
| [`remote-backend`](remote-backend/README.md) | GCS-backed remote state with `GcsBackend` (Stage 0 bootstrap + state migration) | Imported | 1 |
| [`firestore-seeded-data`](firestore-seeded-data/README.md) | Cloud Firestore master-data seeding (11 docs across 4 collections + composite index + daily backup) via `GoogleFirestoreDocument` + `FirestoreFields.encode` | Imported | 3 |

(Coming in future iterations: `multi-env-dev-prod` for env separation and `dynamic-iam-for-each` for `locals`/`for_each` patterns.)

## Usage

```bash
dart install terradart_cli
cd cookbook/<name>
dart pub get
terradart plan
terradart apply
terradart destroy
```

Make sure `$DART_DATA_HOME/install/bin` is on your `PATH` (see [Install](https://terradart.dev/docs/cli/#install) for per-platform defaults and `dart uninstall terradart_cli`). `terradart` synthesizes the Stack into `tf-out/` and runs OpenTofu there (or the `tofu` / `terraform` on your `PATH`), so there is no Terraform to install.

Each recipe's README documents required env vars (e.g. `GCP_PROJECT_ID`, secrets).

## Versions

Recipes in this monorepo use Dart workspace resolution against the checked-out Terradart packages. Published cookbook snippets should still follow the current `terradart_core` / `terradart_google` release line documented in the root README.

## How recipes feed back into terradart

Each recipe's `FRICTIONS.md` is the canonical log of "things the recipe author hit that should be cleaner in terradart core / cookbook docs". Each friction entry is classified (P0 / P1 / P2 / P3) and consolidated into upstream issues on the [terradart repo](https://github.com/nozomi-koborinai/terradart). The cookbook is the dogfood vehicle: the more real-world recipes we ship, the more strategic input lands on terradart's roadmap.
