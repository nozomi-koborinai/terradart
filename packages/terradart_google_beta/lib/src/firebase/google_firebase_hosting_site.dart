// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../firebase/google_firebase_web_app.dart' show GoogleFirebaseWebApp;

/// Sensitive field paths for `google_firebase_hosting_site`.
const Set<String> _googleFirebaseHostingSiteSensitive = <String>{};

/// Factory wrapper for `google_firebase_hosting_site`.
///
/// A `Site` represents a Firebase Hosting site.
final class GoogleFirebaseHostingSite extends Resource {
  GoogleFirebaseHostingSite(
    super.localName, {
    RefTo<GoogleFirebaseWebApp>? appId,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    TfArg<String>? siteId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'app_id': ?appId?.encodeAs('app_id'),
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
           'site_id': ?siteId,
         },
       );

  static const String tfType = 'google_firebase_hosting_site';

  @override
  Set<String> get sensitiveFields => _googleFirebaseHostingSiteSensitive;

  @override
  String get defaultProvider => 'google-beta';

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleFirebaseHostingSite>`.
  RefTo<GoogleFirebaseHostingSite> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `default_url` attribute.
  TfRef<String> get defaultUrl => TfRef.attribute<String>(this, 'default_url');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');

  /// Reference to `app_id` attribute.
  TfRef<String> get appId => TfRef.attribute<String>(this, 'app_id');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `site_id` attribute.
  TfRef<String> get siteId => TfRef.attribute<String>(this, 'site_id');
}
