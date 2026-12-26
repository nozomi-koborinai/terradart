// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../postgresql/azurerm_postgresql_flexible_server.dart'
    show AzurermPostgresqlFlexibleServer;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_postgresql_flexible_server_active_directory_administrator`.
const Set<String>
_azurermPostgresqlFlexibleServerActiveDirectoryAdministratorSensitive =
    <String>{};

/// Postgresql Flexible Server Active Directory Administrator Principal enum for `principal_type`.
extension type const PostgresqlFlexibleServerActiveDirectoryAdministratorPrincipalType._(
  TfArg<String> _
)
    implements TfArg<String> {
  PostgresqlFlexibleServerActiveDirectoryAdministratorPrincipalType.variable(
    String name,
  ) : this._(TfArg.variable(name));
  PostgresqlFlexibleServerActiveDirectoryAdministratorPrincipalType.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const PostgresqlFlexibleServerActiveDirectoryAdministratorPrincipalType.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const group =
      PostgresqlFlexibleServerActiveDirectoryAdministratorPrincipalType._(
        TfArgLiteral('Group'),
      );
  static const serviceprincipal =
      PostgresqlFlexibleServerActiveDirectoryAdministratorPrincipalType._(
        TfArgLiteral('ServicePrincipal'),
      );
  static const user =
      PostgresqlFlexibleServerActiveDirectoryAdministratorPrincipalType._(
        TfArgLiteral('User'),
      );

  static const List<
    PostgresqlFlexibleServerActiveDirectoryAdministratorPrincipalType
  >
  values = [group, serviceprincipal, user];
}

/// Factory wrapper for `azurerm_postgresql_flexible_server_active_directory_administrator`.
///
/// Allows you to set a user or group as the AD administrator for a PostgreSQL
/// Flexible Server.
final class AzurermPostgresqlFlexibleServerActiveDirectoryAdministrator
    extends Resource {
  AzurermPostgresqlFlexibleServerActiveDirectoryAdministrator(
    super.localName, {
    required TfArg<String> objectId,
    required TfArg<String> principalName,
    required PostgresqlFlexibleServerActiveDirectoryAdministratorPrincipalType
    principalType,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    required RefTo<AzurermPostgresqlFlexibleServer> serverName,
    required TfArg<String> tenantId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'object_id': objectId,
           'principal_name': principalName,
           'principal_type': principalType,
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'server_name': serverName.encodeAs('name'),
           'tenant_id': tenantId,
         },
       );

  static const String tfType =
      'azurerm_postgresql_flexible_server_active_directory_administrator';

  @override
  Set<String> get sensitiveFields =>
      _azurermPostgresqlFlexibleServerActiveDirectoryAdministratorSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermPostgresqlFlexibleServerActiveDirectoryAdministrator>`.
  RefTo<AzurermPostgresqlFlexibleServerActiveDirectoryAdministrator> get ref =>
      RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `object_id` attribute.
  TfRef<String> get objectId => TfRef.attribute<String>(this, 'object_id');

  /// Reference to `principal_name` attribute.
  TfRef<String> get principalName =>
      TfRef.attribute<String>(this, 'principal_name');

  /// Reference to `principal_type` attribute.
  TfRef<String> get principalType =>
      TfRef.attribute<String>(this, 'principal_type');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `server_name` attribute.
  TfRef<String> get serverName => TfRef.attribute<String>(this, 'server_name');

  /// Reference to `tenant_id` attribute.
  TfRef<String> get tenantId => TfRef.attribute<String>(this, 'tenant_id');
}
