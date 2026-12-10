// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';
import '../analytics/appwrite_analytics_property.dart';
import '../project/appwrite_project.dart' show AppwriteProject;

/// Sensitive field paths for `appwrite_analytics_property`.
const Set<String> _appwriteAnalyticsPropertySensitive = <String>{};

/// Factory wrapper for `appwrite_analytics_property`.
///
/// Fetches an analytics property on an Appwrite Cloud project by ID: one
/// website, app or agent whose events the project collects.
final class DataAppwriteAnalyticsProperty extends Data {
  static const String tfType = 'appwrite_analytics_property';

  DataAppwriteAnalyticsProperty(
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
  Set<String> get sensitiveFields => _appwriteAnalyticsPropertySensitive;

  /// A reference to the `appwrite_analytics_property` this data source reads, for
  /// arguments typed `RefTo<AppwriteAnalyticsProperty>`.
  RefTo<AppwriteAnalyticsProperty> get ref =>
      RefTo.read(this); // ignore: invalid_use_of_internal_member

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `allowed_origins` attribute.
  TfRef<List<String>> get allowedOrigins =>
      TfRef.attribute<List<String>>(this, 'allowed_origins');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `domain` attribute.
  TfRef<String> get domain => TfRef.attribute<String>(this, 'domain');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `identify_users` attribute.
  TfRef<bool> get identifyUsers =>
      TfRef.attribute<bool>(this, 'identify_users');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `project_id` attribute.
  TfRef<String> get projectId => TfRef.attribute<String>(this, 'project_id');
}
