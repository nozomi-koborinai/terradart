import 'dart:convert';

import 'package:terradart_supabase/terradart_supabase.dart';

/// Minimal example: a secret API key for a Supabase project, synthesized to
/// Terraform JSON. Credentials never appear in synth output — authenticate at
/// apply time via the SUPABASE_ACCESS_TOKEN environment variable.
final class HelloStack extends Stack {
  HelloStack() : super(providers: [const SupabaseProvider()]) {
    add(
      SupabaseApikey(
        'server',
        name: .literal('server'),
        projectRef: .literal('abcdefghijklmnopqrst'),
        type: .secret,
      ),
    );
  }
}

void main() {
  final result = HelloStack().synth();
  print(const JsonEncoder.withIndent('  ').convert(result.tfJson));
}
