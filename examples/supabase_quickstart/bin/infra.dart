/// Synth entry point. Run `dart run bin/infra.dart` to emit
/// `tf-out/main.tf.json`.
///
/// Synth needs no Supabase credentials. Plan and apply read
/// `SUPABASE_ACCESS_TOKEN`.
library;

import 'package:terradart_core/terradart_core.dart';
import 'package:terradart_example_supabase_quickstart/main.dart';

Future<void> main(List<String> args) async {
  await runStack(args, () => SupabaseDemoStack());
}
