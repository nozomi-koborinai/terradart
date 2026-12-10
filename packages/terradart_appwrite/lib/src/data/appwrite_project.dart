// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';
import '../project/appwrite_project.dart';

/// Sensitive field paths for `appwrite_project`.
const Set<String> _appwriteProjectSensitive = <String>{};

/// Factory wrapper for `appwrite_project`.
///
/// Fetches an Appwrite project within an organization by ID.
final class DataAppwriteProject extends Data {
  static const String tfType = 'appwrite_project';

  DataAppwriteProject(
    super.localName, {
    required TfArg<String> id,
    TfArg<String>? organizationId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'id': id, 'organization_id': ?organizationId},
       );

  @override
  Set<String> get sensitiveFields => _appwriteProjectSensitive;

  /// A reference to the `appwrite_project` this data source reads, for
  /// arguments typed `RefTo<AppwriteProject>`.
  RefTo<AppwriteProject> get ref =>
      RefTo.read(this); // ignore: invalid_use_of_internal_member

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `team_id` attribute.
  TfRef<String> get teamId => TfRef.attribute<String>(this, 'team_id');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `organization_id` attribute.
  TfRef<String> get organizationId =>
      TfRef.attribute<String>(this, 'organization_id');
}
