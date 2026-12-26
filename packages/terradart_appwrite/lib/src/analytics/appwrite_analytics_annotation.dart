// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../analytics/appwrite_analytics_property.dart'
    show AppwriteAnalyticsProperty;
import '../project/appwrite_project.dart' show AppwriteProject;

/// Sensitive field paths for `appwrite_analytics_annotation`.
const Set<String> _appwriteAnalyticsAnnotationSensitive = <String>{};

/// Factory wrapper for `appwrite_analytics_annotation`.
///
/// Manages an annotation on an Appwrite Cloud analytics property: a note that
/// marks a point in time on the property's charts, such as a release or a
/// campaign launch.
final class AppwriteAnalyticsAnnotation extends Resource {
  AppwriteAnalyticsAnnotation(
    super.localName, {
    required RefTo<AppwriteAnalyticsProperty> propertyId,
    required TfArg<String> content,
    required TfArg<String> date,
    RefTo<AppwriteProject>? projectId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'property_id': propertyId.encodeAs('id'),
           'content': content,
           'date': date,
           'project_id': ?projectId?.encodeAs('id'),
         },
       );

  static const String tfType = 'appwrite_analytics_annotation';

  @override
  Set<String> get sensitiveFields => _appwriteAnalyticsAnnotationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AppwriteAnalyticsAnnotation>`.
  RefTo<AppwriteAnalyticsAnnotation> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `user_id` attribute.
  TfRef<String> get userId => TfRef.attribute<String>(this, 'user_id');

  /// Reference to `content` attribute.
  TfRef<String> get content => TfRef.attribute<String>(this, 'content');

  /// Reference to `date` attribute.
  TfRef<String> get date => TfRef.attribute<String>(this, 'date');

  /// Reference to `project_id` attribute.
  TfRef<String> get projectId => TfRef.attribute<String>(this, 'project_id');

  /// Reference to `property_id` attribute.
  TfRef<String> get propertyId => TfRef.attribute<String>(this, 'property_id');
}
