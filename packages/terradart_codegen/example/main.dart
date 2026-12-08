import 'dart:io';

/// Example: invoke the terradart maintainer CLI.
///
/// ```bash
/// dart install terradart_codegen@^0.38.0
/// terradart-codegen wrap \
///   --provider hashicorp/google \
///   --source path/to/schema-dir \
///   --output path/to/output
/// ```
void main() {
  stdout.writeln(
    'Run terradart_codegen via the `terradart-codegen` CLI; see README.',
  );
}
