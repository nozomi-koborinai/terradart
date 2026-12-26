// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../project/appwrite_project.dart' show AppwriteProject;

/// Sensitive field paths for `appwrite_analytics_property`.
const Set<String> _appwriteAnalyticsPropertySensitive = <String>{};

/// Analytics Property enum for `type`.
extension type const AnalyticsPropertyType._(TfArg<String> _)
    implements TfArg<String> {
  AnalyticsPropertyType.variable(String name) : this._(TfArg.variable(name));
  AnalyticsPropertyType.expression(String template)
    : this._(TfArg.expression(template));
  const AnalyticsPropertyType.arg(TfArg<String> arg) : this._(arg);

  static const web = AnalyticsPropertyType._(TfArgLiteral('web'));
  static const mobile = AnalyticsPropertyType._(TfArgLiteral('mobile'));
  static const agent = AnalyticsPropertyType._(TfArgLiteral('agent'));

  static const List<AnalyticsPropertyType> values = [web, mobile, agent];
}

/// Factory wrapper for `appwrite_analytics_property`.
///
/// Manages an analytics property on an Appwrite Cloud project: one website, app
/// or agent whose events the project collects.
final class AppwriteAnalyticsProperty extends Resource {
  AppwriteAnalyticsProperty(
    super.localName, {
    required TfArg<String> name,
    AnalyticsPropertyType? type,
    TfArg<String>? domain,
    TfArg<List<String>>? allowedOrigins,
    TfArg<bool>? enabled,
    TfArg<bool>? identifyUsers,
    RefTo<AppwriteProject>? projectId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'type': ?type,
           'domain': ?domain,
           'allowed_origins': ?allowedOrigins,
           'enabled': ?enabled,
           'identify_users': ?identifyUsers,
           'project_id': ?projectId?.encodeAs('id'),
         },
       );

  static const String tfType = 'appwrite_analytics_property';

  @override
  Set<String> get sensitiveFields => _appwriteAnalyticsPropertySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AppwriteAnalyticsProperty>`.
  RefTo<AppwriteAnalyticsProperty> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `allowed_origins` attribute.
  TfRef<List<String>> get allowedOrigins =>
      TfRef.attribute<List<String>>(this, 'allowed_origins');

  /// Reference to `domain` attribute.
  TfRef<String> get domain => TfRef.attribute<String>(this, 'domain');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `identify_users` attribute.
  TfRef<bool> get identifyUsers =>
      TfRef.attribute<bool>(this, 'identify_users');

  /// Reference to `project_id` attribute.
  TfRef<String> get projectId => TfRef.attribute<String>(this, 'project_id');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');
}
