// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../project/supabase_project.dart' show SupabaseProject;

/// Sensitive field paths for `supabase_edge_function`.
const Set<String> _supabaseEdgeFunctionSensitive = <String>{};

/// Factory wrapper for `supabase_edge_function`.
///
/// Deploys a [Supabase Edge
/// Function](https://supabase.com/docs/guides/functions) from source files on
/// the machine running Terraform. Terraform bundles the entrypoint, import map
/// and static files, uploads them to the project, and redeploys whenever their
/// contents change.
///
/// Relative paths resolve against the directory Terraform is run from, not the
/// module's directory. Use `${path.module}` to make them independent of where
/// Terraform runs. The files must exist when Terraform plans, so a plan fails
/// if one is missing. If a path comes from another resource and isn't known
/// until apply, the file only has to exist when the function is deployed.
///
/// Terraform doesn't check the deployment `status` after uploading.
final class SupabaseEdgeFunction extends Resource {
  SupabaseEdgeFunction(
    super.localName, {
    required TfArg<String> entrypoint,
    TfArg<String>? importMap,
    TfArg<String>? name,
    required RefTo<SupabaseProject> projectRef,
    required TfArg<String> slug,
    TfArg<List<String>>? staticFiles,
    TfArg<bool>? verifyJwt,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'entrypoint': entrypoint,
           'import_map': ?importMap,
           'name': ?name,
           'project_ref': projectRef.encodeAs('id'),
           'slug': slug,
           'static_files': ?staticFiles,
           'verify_jwt': ?verifyJwt,
         },
       );

  static const String tfType = 'supabase_edge_function';

  @override
  Set<String> get sensitiveFields => _supabaseEdgeFunctionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<SupabaseEdgeFunction>`.
  RefTo<SupabaseEdgeFunction> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `checksum` attribute.
  TfRef<String> get checksum => TfRef.attribute<String>(this, 'checksum');

  /// Reference to `created_at` attribute.
  TfRef<num> get createdAt => TfRef.attribute<num>(this, 'created_at');

  /// Reference to `local_checksum` attribute.
  TfRef<String> get localChecksum =>
      TfRef.attribute<String>(this, 'local_checksum');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `updated_at` attribute.
  TfRef<num> get updatedAt => TfRef.attribute<num>(this, 'updated_at');

  /// Reference to `version` attribute.
  TfRef<num> get version => TfRef.attribute<num>(this, 'version');

  /// Reference to `entrypoint` attribute.
  TfRef<String> get entrypoint => TfRef.attribute<String>(this, 'entrypoint');

  /// Reference to `import_map` attribute.
  TfRef<String> get importMap => TfRef.attribute<String>(this, 'import_map');

  /// Reference to `project_ref` attribute.
  TfRef<String> get projectRef => TfRef.attribute<String>(this, 'project_ref');

  /// Reference to `slug` attribute.
  TfRef<String> get slug => TfRef.attribute<String>(this, 'slug');

  /// Reference to `static_files` attribute.
  TfRef<List<String>> get staticFiles =>
      TfRef.attribute<List<String>>(this, 'static_files');

  /// Reference to `verify_jwt` attribute.
  TfRef<bool> get verifyJwt => TfRef.attribute<bool>(this, 'verify_jwt');
}
