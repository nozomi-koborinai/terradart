/// Synth entry point. Pass the secret value to OpenTofu / Terraform via
/// `TF_VAR_db_password` at plan/apply time so it never enters `main.tf.json`
/// or Terraform state. Run as:
///
/// ```
/// dart run bin/infra.dart
/// ```
library;

import 'dart:io';

import 'package:terradart_core/terradart_core.dart';
import 'package:terradart_example_secret_manager_quickstart/main.dart';

Future<void> main(List<String> args) async {
  final projectId = Platform.environment['GCP_PROJECT_ID'] ?? 'YOUR-PROJECT-ID';
  await runStack(
    args,
    () => DbCredentialsStack(
      projectId: projectId,
      secretVersion: 1, // bump this on rotation
    ),
  );
}
