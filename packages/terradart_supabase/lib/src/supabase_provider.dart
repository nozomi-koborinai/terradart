import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '_provider_version.g.dart';

/// Provider source identifier — `supabase/supabase` (the official
/// Supabase Terraform provider).
const String kSupabaseProviderSource = 'supabase/supabase';

/// Exact version pin: the provider release the wrappers were generated
/// against. `terradart wrap` emits it from the schema fixture's
/// `provider_version.txt`, so the pin and the wrapper surface move together.
const String kSupabaseProviderVersionConstraint = terradartProviderVersion;

/// Concrete `StackProvider` for `supabase/supabase`.
///
/// **Credentials never enter synth output by design**: this class exposes
/// no `access_token` parameter, so a synthesized `main.tf.json` cannot
/// contain one. Authenticate at apply time through the provider's
/// `SUPABASE_ACCESS_TOKEN` environment variable instead.
///
/// All configuration fields are plain Dart types (not `TfArg`) — provider
/// blocks in Terraform JSON do not interpolate references to resources.
@immutable
final class SupabaseProvider implements StackProvider {
  const SupabaseProvider({this.alias, this.endpoint});

  /// Provider alias (`provider "supabase" { alias = "staging" }`), or `null`
  /// for the default configuration. Select it on a resource by passing the
  /// instance as `provider:`; `Stack.addProvider` registers it and returns
  /// it for that.
  @override
  final String? alias;

  /// Supabase API endpoint. Falls back to `SUPABASE_API_ENDPOINT`, then to
  /// `https://api.supabase.com`.
  final String? endpoint;

  @override
  String get providerName => 'supabase';

  /// Provider registry source — `supabase/supabase`.
  @override
  String get source => kSupabaseProviderSource;

  /// Version constraint — the exact [kSupabaseProviderVersionConstraint] pin.
  @override
  String get versionConstraint => kSupabaseProviderVersionConstraint;

  @override
  Map<String, Object?> get configArgs => {
    if (endpoint != null) 'endpoint': endpoint,
  };
}
