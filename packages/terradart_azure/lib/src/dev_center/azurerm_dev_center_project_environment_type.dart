// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../dev_center/azurerm_dev_center_project.dart'
    show AzurermDevCenterProject;
import '../identity/azurerm_user_assigned_identity.dart'
    show AzurermUserAssignedIdentity;

/// Sensitive field paths for `azurerm_dev_center_project_environment_type`.
const Set<String> _azurermDevCenterProjectEnvironmentTypeSensitive = <String>{};

/// Typed helper for the `identity` block of
/// `azurerm_dev_center_project_environment_type` (derived from provider schema).
@immutable
final class DevCenterProjectEnvironmentTypeIdentity {
  const DevCenterProjectEnvironmentTypeIdentity({
    this.identityIds,
    required this.type,
  });

  final TfArg<List<RefTo<AzurermUserAssignedIdentity>>>? identityIds;

  final DevCenterProjectEnvironmentType type;

  @internal
  Map<String, Object?> encode() => {
    'identity_ids': ?identityIds?.encodeAs('id').toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const DevCenterProjectEnvironmentType._(TfArg<String> _)
    implements TfArg<String> {
  DevCenterProjectEnvironmentType.variable(String name)
    : this._(TfArg.variable(name));
  DevCenterProjectEnvironmentType.expression(String template)
    : this._(TfArg.expression(template));
  const DevCenterProjectEnvironmentType.arg(TfArg<String> arg) : this._(arg);

  static const userAssigned = DevCenterProjectEnvironmentType._(
    TfArgLiteral('UserAssigned'),
  );
  static const systemAssigned = DevCenterProjectEnvironmentType._(
    TfArgLiteral('SystemAssigned'),
  );
  static const systemAssignedUserAssigned = DevCenterProjectEnvironmentType._(
    TfArgLiteral('SystemAssigned, UserAssigned'),
  );

  static const List<DevCenterProjectEnvironmentType> values = [
    userAssigned,
    systemAssigned,
    systemAssignedUserAssigned,
  ];
}

/// Typed helper for the `user_role_assignment` block of
/// `azurerm_dev_center_project_environment_type` (derived from provider schema).
@immutable
final class DevCenterProjectEnvironmentTypeUserRoleAssignment {
  const DevCenterProjectEnvironmentTypeUserRoleAssignment({
    required this.roles,
    required this.userId,
  });

  final TfArg<List<String>> roles;

  final TfArg<String> userId;

  @internal
  Map<String, Object?> encode() => {
    'roles': roles.toTfJson(),
    'user_id': userId.toTfJson(),
  };
}

/// Factory wrapper for `azurerm_dev_center_project_environment_type`.
final class AzurermDevCenterProjectEnvironmentType extends Resource {
  AzurermDevCenterProjectEnvironmentType(
    super.localName, {
    TfArg<List<String>>? creatorRoleAssignmentRoles,
    required TfArg<String> deploymentTargetId,
    required RefTo<AzurermDevCenterProject> devCenterProjectId,
    required TfArg<String> location,
    required TfArg<String> name,
    TfArg<Map<String, String>>? tags,
    required DevCenterProjectEnvironmentTypeIdentity identity,
    List<DevCenterProjectEnvironmentTypeUserRoleAssignment>? userRoleAssignment,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'creator_role_assignment_roles': ?creatorRoleAssignmentRoles,
           'deployment_target_id': deploymentTargetId,
           'dev_center_project_id': devCenterProjectId.encodeAs('id'),
           'location': location,
           'name': name,
           'tags': ?tags,
           'identity': TfArg.literal(identity.encode()),
           if (userRoleAssignment != null)
             'user_role_assignment': TfArg.literal([
               for (final e in userRoleAssignment) e.encode(),
             ]),
         },
       );

  static const String tfType = 'azurerm_dev_center_project_environment_type';

  @override
  Set<String> get sensitiveFields =>
      _azurermDevCenterProjectEnvironmentTypeSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermDevCenterProjectEnvironmentType>`.
  RefTo<AzurermDevCenterProjectEnvironmentType> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `creator_role_assignment_roles` attribute.
  TfRef<List<String>> get creatorRoleAssignmentRoles =>
      TfRef.attribute<List<String>>(this, 'creator_role_assignment_roles');

  /// Reference to `deployment_target_id` attribute.
  TfRef<String> get deploymentTargetId =>
      TfRef.attribute<String>(this, 'deployment_target_id');

  /// Reference to `dev_center_project_id` attribute.
  TfRef<String> get devCenterProjectId =>
      TfRef.attribute<String>(this, 'dev_center_project_id');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
