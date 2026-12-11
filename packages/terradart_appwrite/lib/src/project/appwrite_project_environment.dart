// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../project/appwrite_project.dart' show AppwriteProject;

/// Sensitive field paths for `appwrite_project_environment`.
const Set<String> _appwriteProjectEnvironmentSensitive = <String>{};

/// Factory wrapper for `appwrite_project_environment`.
///
/// Manages an environment of a project, such as staging: a separate project in
/// the same organization and region, with its own resources and users, billed
/// under the project it belongs to. Appwrite Cloud only.
final class AppwriteProjectEnvironment extends Resource {
  AppwriteProjectEnvironment(
    super.localName, {
    required TfArg<String> name,
    RefTo<AppwriteProject>? projectId,
    TfArg<List<String>>? resources,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'project_id': ?projectId?.encodeAs('id'),
           'resources': ?resources,
         },
       );

  static const String tfType = 'appwrite_project_environment';

  @override
  Set<String> get sensitiveFields => _appwriteProjectEnvironmentSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AppwriteProjectEnvironment>`.
  RefTo<AppwriteProjectEnvironment> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `project_id` attribute.
  TfRef<String> get projectId => TfRef.attribute<String>(this, 'project_id');

  /// Reference to `resources` attribute.
  TfRef<List<String>> get resources =>
      TfRef.attribute<List<String>>(this, 'resources');
}
