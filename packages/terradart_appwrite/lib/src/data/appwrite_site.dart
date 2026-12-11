// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';
import '../sites/appwrite_site.dart';
import '../project/appwrite_project.dart' show AppwriteProject;

/// Sensitive field paths for `appwrite_site`.
const Set<String> _appwriteSiteSensitive = <String>{};

/// Factory wrapper for `appwrite_site`.
///
/// Fetches an Appwrite site by ID.
final class DataAppwriteSite extends Data {
  static const String tfType = 'appwrite_site';

  DataAppwriteSite(
    super.localName, {
    required TfArg<String> id,
    RefTo<AppwriteProject>? projectId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'id': id, 'project_id': ?projectId?.encodeAs('id')},
       );

  @override
  Set<String> get sensitiveFields => _appwriteSiteSensitive;

  /// A reference to the `appwrite_site` this data source reads, for
  /// arguments typed `RefTo<AppwriteSite>`.
  RefTo<AppwriteSite> get ref =>
      RefTo.read(this); // ignore: invalid_use_of_internal_member

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `analytics` attribute.
  TfRef<bool> get analytics => TfRef.attribute<bool>(this, 'analytics');

  /// Reference to `build_command` attribute.
  TfRef<String> get buildCommand =>
      TfRef.attribute<String>(this, 'build_command');

  /// Reference to `build_runtime` attribute.
  TfRef<String> get buildRuntime =>
      TfRef.attribute<String>(this, 'build_runtime');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `deployment_id` attribute.
  TfRef<String> get deploymentId =>
      TfRef.attribute<String>(this, 'deployment_id');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `framework` attribute.
  TfRef<String> get framework => TfRef.attribute<String>(this, 'framework');

  /// Reference to `install_command` attribute.
  TfRef<String> get installCommand =>
      TfRef.attribute<String>(this, 'install_command');

  /// Reference to `logging` attribute.
  TfRef<bool> get logging => TfRef.attribute<bool>(this, 'logging');

  /// Reference to `output_directory` attribute.
  TfRef<String> get outputDirectory =>
      TfRef.attribute<String>(this, 'output_directory');

  /// Reference to `timeout` attribute.
  TfRef<num> get timeout => TfRef.attribute<num>(this, 'timeout');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `project_id` attribute.
  TfRef<String> get projectId => TfRef.attribute<String>(this, 'project_id');
}
