# Agent Guide

Terradart turns a Dart Stack into Terraform JSON. `terradart-codegen wrap` generates the provider packages from the checked-in provider schemas and the YAML overrides. The repository's checks cover its other rules and say how to fix a failure. This file holds only what no check can catch.

## Work

- Run `tool/agent_verify.sh` before you open or update a PR, and report anything that did not run.
- Check a command's own exit code. In `cmd | tail && next`, a failure of `cmd` is lost.
- Keep one concern per PR. Never mix new factories, a version bump, a CI fix and guide edits.
- Never enable auto-merge, push a tag or publish a GitHub release. The maintainer does.
- Polish backlog factories, or add a new beta-only type, only when asked, and only the ones named.
- Use the checked-in scripts and fixtures, never an ad hoc download. If an input is missing or stale, stop and report it.
- Read the generated diff for API changes you did not intend.
- A line in a `tool/*_debt.yaml` ledger is a reviewed decision with a reason, never a way to get a check green. A new round-trip failure is usually a generator bug: fix that, and ask before you ledger it.
- A `tool/curation_backlog.yaml` entry that needs a design decision stays there, with a `note:` that says so.
- When a review finds a mistake, close it with a check, not with prose.
- Toolchain changes for cloud agents go in `.cursor/install.sh`.
- To recover a failed release, re-run the failed jobs on the tag's workflow run.

## Schema bump

- A new `awaiting-review:` line in `tool/reference_debt.yaml` turns auto-merge off. Before you merge that bump, type the input in `tool/reference_targets.yaml` or replace the line with the reason it stays a string: typing it after a release breaks the API. The drift report's other guesses block nothing, so read them.
- When a rule in `tool/reference_targets.yaml` matches a new input of an existing type, the bump adds it to the override's `paramOrder` and lists it in the drift report. An input that `tool/dropped_input_debt.yaml` already lists is not new: add that one by hand.

## API design

- An override holds human API decisions only, never a fact the schema or Magic Modules already states.
- `wrap` derives sealed arguments. Hand-write one only to reshape an API, and leave a group unsealed only when sealing would misstate it.
- Name a sealed argument after the concept its members are alternatives of (`code`, `scope`), not after the members.
- When two packages want one type name, keep the published name and rename the newcomer.
- An input that matches a reference pattern but names something else goes in that rule's `exclude`, with the reason.
- An `inputs:` entry of `tool/reference_targets.yaml` takes its attribute from the provider's docs, source or tests, never from the input's name.
- A utility provider that several packages use gets its own small package.
- Cloudflare covers the edge around a Dart app, not Dart on Workers.
- Nothing needs backward compatibility before 1.0. When a doc names something that was removed, fix the doc, never a CHANGELOG or a released `MIGRATING.md` section.

## Examples

- Cost, an entitlement or an organization never excuses a missing example. Those matter only at apply time.
- Extend the product's own quickstart before you add a new one.
- Wire resources through `ref`s, not repeated strings. Everything except a leaf (forwarding rule, IAM member, one-shot job) should be referenced by a sibling.
- Prefer `*_iam_member`. A binding or a policy overwrites grants made elsewhere.

These pass `terraform validate` and fail only at a real apply:

- An IAM member must exist. Grant to a service account the Stack creates.
- Some APIs want the project number, not the ID: use `DataGoogleProject`'s `number`.
- Some predefined roles are rejected on a single resource. Use a basic role there.
- A Dataplex data asset takes the full name of the underlying resource, and a Spark SQL Dataplex task needs `output_location`.
- Some operations race even in order, such as two-way VPC peering. Apply again instead of adding `dependsOn`.
