// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../project/supabase_project.dart' show SupabaseProject;

/// Sensitive field paths for `supabase_edge_function_secrets`.
const Set<String> _supabaseEdgeFunctionSecretsSensitive = <String>{
  'secrets.value',
};

/// Typed helper for the `secrets` block of
/// `supabase_edge_function_secrets` (derived from provider schema).
@immutable
final class EdgeFunctionSecrets {
  const EdgeFunctionSecrets({required this.name, required this.value});

  final TfArg<String> name;

  final Sensitive<String> value;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'value': value.toTfJson(),
  };
}

/// Factory wrapper for `supabase_edge_function_secrets`.
///
/// Manages the secrets of a project's [Edge
/// Functions](https://supabase.com/docs/guides/functions/secrets). Each secret
/// becomes an environment variable that every function in the project can read
/// with `Deno.env.get("NAME")`.
///
/// Terraform manages only the secrets it tracks: the ones you list, plus any
/// you import. Secrets added in the dashboard or CLI that Terraform doesn't
/// track are left alone, and removing a tracked secret from the list deletes it
/// from the project. Declare all of a project's secrets in one resource.
final class SupabaseEdgeFunctionSecrets extends Resource {
  SupabaseEdgeFunctionSecrets(
    super.localName, {
    required RefTo<SupabaseProject> projectRef,
    required List<EdgeFunctionSecrets> secrets,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'project_ref': projectRef.encodeAs('id'),
           'secrets': TfArg.literal([for (final e in secrets) e.encode()]),
         },
       );

  static const String tfType = 'supabase_edge_function_secrets';

  @override
  Set<String> get sensitiveFields => _supabaseEdgeFunctionSecretsSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<SupabaseEdgeFunctionSecrets>`.
  RefTo<SupabaseEdgeFunctionSecrets> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `secret_digests` attribute.
  TfRef<Map<String, String>> get secretDigests =>
      TfRef.attribute<Map<String, String>>(this, 'secret_digests');

  /// Reference to `project_ref` attribute.
  TfRef<String> get projectRef => TfRef.attribute<String>(this, 'project_ref');
}
