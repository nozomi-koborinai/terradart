// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../project/appwrite_project.dart' show AppwriteProject;

/// Sensitive field paths for `appwrite_project_prefs`.
const Set<String> _appwriteProjectPrefsSensitive = <String>{};

/// Factory wrapper for `appwrite_project_prefs`.
///
/// Manages a project's preferences: a free-form JSON object Appwrite stores for
/// the project and returns as stored. Every project has one, empty at first, so
/// creating this resource replaces it rather than creating anything, and
/// destroying it empties it. Use one per project: two would overwrite each
/// other. Requires Appwrite 2.7.0 or later.
final class AppwriteProjectPrefs extends Resource {
  AppwriteProjectPrefs(
    super.localName, {
    required TfArg<String> prefs,
    RefTo<AppwriteProject>? projectId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'prefs': prefs, 'project_id': ?projectId?.encodeAs('id')},
       );

  static const String tfType = 'appwrite_project_prefs';

  @override
  Set<String> get sensitiveFields => _appwriteProjectPrefsSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AppwriteProjectPrefs>`.
  RefTo<AppwriteProjectPrefs> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `prefs` attribute.
  TfRef<String> get prefs => TfRef.attribute<String>(this, 'prefs');

  /// Reference to `project_id` attribute.
  TfRef<String> get projectId => TfRef.attribute<String>(this, 'project_id');
}
