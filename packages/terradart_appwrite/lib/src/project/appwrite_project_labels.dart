// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../project/appwrite_project.dart' show AppwriteProject;

/// Sensitive field paths for `appwrite_project_labels`.
const Set<String> _appwriteProjectLabelsSensitive = <String>{};

/// Factory wrapper for `appwrite_project_labels`.
///
/// Manages a project's labels, which the Console and the organization's project
/// list can filter projects by. Every project has a list of labels, empty at
/// first, so creating this resource replaces it rather than creating anything,
/// and destroying it empties it. Use one per project: two would overwrite each
/// other.
final class AppwriteProjectLabels extends Resource {
  AppwriteProjectLabels(
    super.localName, {
    required TfArg<List<String>> labels,
    RefTo<AppwriteProject>? projectId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'labels': labels, 'project_id': ?projectId?.encodeAs('id')},
       );

  static const String tfType = 'appwrite_project_labels';

  @override
  Set<String> get sensitiveFields => _appwriteProjectLabelsSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AppwriteProjectLabels>`.
  RefTo<AppwriteProjectLabels> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `labels` attribute.
  TfRef<List<String>> get labels =>
      TfRef.attribute<List<String>>(this, 'labels');

  /// Reference to `project_id` attribute.
  TfRef<String> get projectId => TfRef.attribute<String>(this, 'project_id');
}
