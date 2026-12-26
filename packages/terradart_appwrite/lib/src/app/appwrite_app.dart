// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../auth/appwrite_auth_team.dart' show AppwriteAuthTeam;
import '../project/appwrite_project.dart' show AppwriteProject;

/// Sensitive field paths for `appwrite_app`.
const Set<String> _appwriteAppSensitive = <String>{};

/// App enum for `type`.
extension type const AppType._(TfArg<String> _) implements TfArg<String> {
  AppType.variable(String name) : this._(TfArg.variable(name));
  AppType.expression(String template) : this._(TfArg.expression(template));
  const AppType.arg(TfArg<String> arg) : this._(arg);

  static const confidential = AppType._(TfArgLiteral('confidential'));
  static const public = AppType._(TfArgLiteral('public'));

  static const List<AppType> values = [confidential, public];
}

/// Factory wrapper for `appwrite_app`.
///
/// Manages an app on an Appwrite Cloud project: an OAuth2 client the project's
/// users can sign in to, and that teams can install.
final class AppwriteApp extends Resource {
  AppwriteApp(
    super.localName, {
    TfArg<String>? clientUri,
    TfArg<List<String>>? contacts,
    TfArg<String>? dataDeletionUrl,
    TfArg<String>? description,
    TfArg<bool>? deviceFlow,
    TfArg<bool>? enabled,
    TfArg<List<String>>? images,
    TfArg<String>? installationRedirectUrl,
    TfArg<List<String>>? installationScopes,
    TfArg<List<String>>? labels,
    TfArg<String>? logoUri,
    required TfArg<String> name,
    TfArg<List<String>>? postLogoutRedirectUris,
    TfArg<String>? privacyPolicyUrl,
    RefTo<AppwriteProject>? projectId,
    required TfArg<List<String>> redirectUris,
    TfArg<String>? supportUrl,
    TfArg<String>? tagline,
    TfArg<List<String>>? tags,
    RefTo<AppwriteAuthTeam>? teamId,
    TfArg<String>? termsUrl,
    AppType? type,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'client_uri': ?clientUri,
           'contacts': ?contacts,
           'data_deletion_url': ?dataDeletionUrl,
           'description': ?description,
           'device_flow': ?deviceFlow,
           'enabled': ?enabled,
           'images': ?images,
           'installation_redirect_url': ?installationRedirectUrl,
           'installation_scopes': ?installationScopes,
           'labels': ?labels,
           'logo_uri': ?logoUri,
           'name': name,
           'post_logout_redirect_uris': ?postLogoutRedirectUris,
           'privacy_policy_url': ?privacyPolicyUrl,
           'project_id': ?projectId?.encodeAs('id'),
           'redirect_uris': redirectUris,
           'support_url': ?supportUrl,
           'tagline': ?tagline,
           'tags': ?tags,
           'team_id': ?teamId?.encodeAs('id'),
           'terms_url': ?termsUrl,
           'type': ?type,
         },
       );

  static const String tfType = 'appwrite_app';

  @override
  Set<String> get sensitiveFields => _appwriteAppSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AppwriteApp>`.
  RefTo<AppwriteApp> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `client_uri` attribute.
  TfRef<String> get clientUri => TfRef.attribute<String>(this, 'client_uri');

  /// Reference to `contacts` attribute.
  TfRef<List<String>> get contacts =>
      TfRef.attribute<List<String>>(this, 'contacts');

  /// Reference to `data_deletion_url` attribute.
  TfRef<String> get dataDeletionUrl =>
      TfRef.attribute<String>(this, 'data_deletion_url');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `device_flow` attribute.
  TfRef<bool> get deviceFlow => TfRef.attribute<bool>(this, 'device_flow');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `images` attribute.
  TfRef<List<String>> get images =>
      TfRef.attribute<List<String>>(this, 'images');

  /// Reference to `installation_redirect_url` attribute.
  TfRef<String> get installationRedirectUrl =>
      TfRef.attribute<String>(this, 'installation_redirect_url');

  /// Reference to `installation_scopes` attribute.
  TfRef<List<String>> get installationScopes =>
      TfRef.attribute<List<String>>(this, 'installation_scopes');

  /// Reference to `labels` attribute.
  TfRef<List<String>> get labels =>
      TfRef.attribute<List<String>>(this, 'labels');

  /// Reference to `logo_uri` attribute.
  TfRef<String> get logoUri => TfRef.attribute<String>(this, 'logo_uri');

  /// Reference to `post_logout_redirect_uris` attribute.
  TfRef<List<String>> get postLogoutRedirectUris =>
      TfRef.attribute<List<String>>(this, 'post_logout_redirect_uris');

  /// Reference to `privacy_policy_url` attribute.
  TfRef<String> get privacyPolicyUrl =>
      TfRef.attribute<String>(this, 'privacy_policy_url');

  /// Reference to `project_id` attribute.
  TfRef<String> get projectId => TfRef.attribute<String>(this, 'project_id');

  /// Reference to `redirect_uris` attribute.
  TfRef<List<String>> get redirectUris =>
      TfRef.attribute<List<String>>(this, 'redirect_uris');

  /// Reference to `support_url` attribute.
  TfRef<String> get supportUrl => TfRef.attribute<String>(this, 'support_url');

  /// Reference to `tagline` attribute.
  TfRef<String> get tagline => TfRef.attribute<String>(this, 'tagline');

  /// Reference to `tags` attribute.
  TfRef<List<String>> get tags => TfRef.attribute<List<String>>(this, 'tags');

  /// Reference to `team_id` attribute.
  TfRef<String> get teamId => TfRef.attribute<String>(this, 'team_id');

  /// Reference to `terms_url` attribute.
  TfRef<String> get termsUrl => TfRef.attribute<String>(this, 'terms_url');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');
}
