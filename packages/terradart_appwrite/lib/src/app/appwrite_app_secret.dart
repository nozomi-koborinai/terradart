// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../app/appwrite_app.dart' show AppwriteApp;
import '../project/appwrite_project.dart' show AppwriteProject;

/// Sensitive field paths for `appwrite_app_secret`.
const Set<String> _appwriteAppSecretSensitive = <String>{'secret'};

/// Factory wrapper for `appwrite_app_secret`.
///
/// Manages a client secret of an Appwrite Cloud app, which a confidential app
/// presents as its client_secret to the project's OAuth2 token endpoint.
/// Destroying it revokes it.
///
/// The client secret in [secret] is stored in Terraform state.
final class AppwriteAppSecret extends Resource {
  AppwriteAppSecret(
    super.localName, {
    required RefTo<AppwriteApp> appId,
    RefTo<AppwriteProject>? projectId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'app_id': appId.encodeAs('id'),
           'project_id': ?projectId?.encodeAs('id'),
         },
       );

  static const String tfType = 'appwrite_app_secret';

  @override
  Set<String> get sensitiveFields => _appwriteAppSecretSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AppwriteAppSecret>`.
  RefTo<AppwriteAppSecret> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `hint` attribute.
  TfRef<String> get hint => TfRef.attribute<String>(this, 'hint');

  /// Reference to `secret` attribute.
  TfRef<String> get secret => TfRef.attribute<String>(this, 'secret');

  /// Reference to `app_id` attribute.
  TfRef<String> get appId => TfRef.attribute<String>(this, 'app_id');

  /// Reference to `project_id` attribute.
  TfRef<String> get projectId => TfRef.attribute<String>(this, 'project_id');
}
