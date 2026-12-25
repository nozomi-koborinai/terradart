# Artifact Registry quickstart

End-to-end terradart example for Artifact Registry: per-location platform logs
(`google_artifact_registry_project_config`), an empty Docker repository, a
repository-level DENY DOWNLOAD rule, and a location-scoped tag binding on the
repo (`google_tags_location_tag_binding`). Enables
`artifactregistry.googleapis.com`, and `cloudresourcemanager.googleapis.com`
for the tag key and value.

## Prerequisites

- Dart SDK >= 3.12
- The [`terradart` command](https://terradart.dev/docs/cli/): `dart install terradart_cli`. It brings its own OpenTofu, so there is no Terraform to install
- A GCP project with credentials configured (`gcloud auth application-default login`). The stack enables the Artifact Registry and Cloud Resource Manager APIs.

## Layout

```text
examples/artifact_registry_quickstart/
├── lib/main.dart       # ArtifactRegistryStack (API + config + repo + rule + tag)
├── bin/infra.dart      # Synth: runStack → tf-out/
├── tf-out/             # (created on synth) main.tf.json
└── pubspec.yaml
```

## Usage

```bash
# 1. From repo root (workspace member):
dart pub get
cd examples/artifact_registry_quickstart && dart pub get

# 2. Set your GCP project:
export GCP_PROJECT_ID=my-project-123

# 3. Synthesize Terraform JSON:
terradart synth

# 4. Plan:
terradart plan
```

The project config is a metadata resource; destroy removes it from Terraform
state but leaves the live GCP config in place (per provider docs). The Docker
repository is empty (≈ $0 storage). The rule is policy metadata only. The
location tag binding unbinds on destroy and does not delete the repository.
