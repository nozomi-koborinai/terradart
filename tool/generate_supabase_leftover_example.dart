import 'leftover_example_generator.dart';

const supabaseLeftoverStack = LeftoverStackGenerator(
  slug: 'supabase_leftover',
  lane: 'supabase',
  providerLabel: 'Supabase',
  packageImport: 'package:terradart_supabase/terradart_supabase.dart',
  srcRoot: 'packages/terradart_supabase/lib/src',
  tfPrefix: 'supabase_',
  stackClassName: 'SupabaseLeftoverStack',
  providerExpr: 'const SupabaseProvider()',
  bindings: {'leftover'},
  bindingDecls: ["    const leftover = 'leftover';"],
);
