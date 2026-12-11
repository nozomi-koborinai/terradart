// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `appwrite_organization_installation`.
const Set<String> _appwriteOrganizationInstallationSensitive = <String>{};

/// Factory wrapper for `appwrite_organization_installation`.
///
/// Manages the installation of an app registered on the Appwrite Cloud console
/// on an organization, which lets the app act for the organization with the
/// scopes it asks for.
final class AppwriteOrganizationInstallation extends Resource {
  static const String tfType = 'appwrite_organization_installation';

  AppwriteOrganizationInstallation(
    super.localName, {
    required TfArg<String> appId,
    TfArg<String>? authorizationDetails,
    TfArg<String>? organizationId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'app_id': appId,
           'authorization_details': ?authorizationDetails,
           'organization_id': ?organizationId,
         },
       );

  @override
  Set<String> get sensitiveFields => _appwriteOrganizationInstallationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AppwriteOrganizationInstallation>`.
  RefTo<AppwriteOrganizationInstallation> get ref => RefTo.of(this);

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

  /// Reference to `organization_id` attribute.
  TfRef<String> get organizationId =>
      TfRef.attribute<String>(this, 'organization_id');
}
