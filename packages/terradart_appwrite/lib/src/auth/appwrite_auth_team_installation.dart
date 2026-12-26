// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../app/appwrite_app.dart' show AppwriteApp;
import '../auth/appwrite_auth_team.dart' show AppwriteAuthTeam;
import '../project/appwrite_project.dart' show AppwriteProject;

/// Sensitive field paths for `appwrite_auth_team_installation`.
const Set<String> _appwriteAuthTeamInstallationSensitive = <String>{};

/// Factory wrapper for `appwrite_auth_team_installation`.
///
/// Manages the installation of an Appwrite Cloud app on one of the same
/// project's teams, which lets the app act for the team with the scopes it asks
/// for.
final class AppwriteAuthTeamInstallation extends Resource {
  AppwriteAuthTeamInstallation(
    super.localName, {
    required RefTo<AppwriteAuthTeam> teamId,
    required RefTo<AppwriteApp> appId,
    TfArg<String>? authorizationDetails,
    RefTo<AppwriteProject>? projectId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'team_id': teamId.encodeAs('id'),
           'app_id': appId.encodeAs('id'),
           'authorization_details': ?authorizationDetails,
           'project_id': ?projectId?.encodeAs('id'),
         },
       );

  static const String tfType = 'appwrite_auth_team_installation';

  @override
  Set<String> get sensitiveFields => _appwriteAuthTeamInstallationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AppwriteAuthTeamInstallation>`.
  RefTo<AppwriteAuthTeamInstallation> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `scopes` attribute.
  TfRef<List<String>> get scopes =>
      TfRef.attribute<List<String>>(this, 'scopes');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `app_id` attribute.
  TfRef<String> get appId => TfRef.attribute<String>(this, 'app_id');

  /// Reference to `authorization_details` attribute.
  TfRef<String> get authorizationDetails =>
      TfRef.attribute<String>(this, 'authorization_details');

  /// Reference to `project_id` attribute.
  TfRef<String> get projectId => TfRef.attribute<String>(this, 'project_id');

  /// Reference to `team_id` attribute.
  TfRef<String> get teamId => TfRef.attribute<String>(this, 'team_id');
}
