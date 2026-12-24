/// Provider block factory and version constants for `supabase/supabase`.
///
/// Import this alongside one or more per-service barrels:
/// ```dart
/// import 'package:terradart_supabase/provider.dart';
/// import 'package:terradart_supabase/project.dart';
/// ```
library;

export 'package:terradart_core/terradart_core.dart';
export 'src/supabase_provider.dart'
    show
        SupabaseProvider,
        kSupabaseProviderSource,
        kSupabaseProviderVersionConstraint;
