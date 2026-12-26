// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../mysql/azurerm_mysql_flexible_database.dart'
    show AzurermMysqlFlexibleDatabase;
import '../mysql/azurerm_mysql_flexible_server.dart'
    show AzurermMysqlFlexibleServer;
import '../spring_cloud/azurerm_spring_cloud_app.dart'
    show AzurermSpringCloudApp;

/// Sensitive field paths for `azurerm_spring_cloud_app_mysql_association`.
const Set<String> _azurermSpringCloudAppMysqlAssociationSensitive = <String>{
  'password',
};

/// Factory wrapper for `azurerm_spring_cloud_app_mysql_association`.
///
/// Associates a [Spring Cloud Application](spring_cloud_app.html) with a MySQL
/// Database.
final class AzurermSpringCloudAppMysqlAssociation extends Resource {
  AzurermSpringCloudAppMysqlAssociation(
    super.localName, {
    required RefTo<AzurermMysqlFlexibleDatabase> databaseName,
    required RefTo<AzurermMysqlFlexibleServer> mysqlServerId,
    required TfArg<String> name,
    required Sensitive<String> password,
    required RefTo<AzurermSpringCloudApp> springCloudAppId,
    required TfArg<String> username,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'database_name': databaseName.encodeAs('name'),
           'mysql_server_id': mysqlServerId.encodeAs('id'),
           'name': name,
           'password': password,
           'spring_cloud_app_id': springCloudAppId.encodeAs('id'),
           'username': username,
         },
       );

  static const String tfType = 'azurerm_spring_cloud_app_mysql_association';

  @override
  Set<String> get sensitiveFields =>
      _azurermSpringCloudAppMysqlAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermSpringCloudAppMysqlAssociation>`.
  RefTo<AzurermSpringCloudAppMysqlAssociation> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `database_name` attribute.
  TfRef<String> get databaseName =>
      TfRef.attribute<String>(this, 'database_name');

  /// Reference to `mysql_server_id` attribute.
  TfRef<String> get mysqlServerId =>
      TfRef.attribute<String>(this, 'mysql_server_id');

  /// Reference to `password` attribute.
  TfRef<String> get password => TfRef.attribute<String>(this, 'password');

  /// Reference to `spring_cloud_app_id` attribute.
  TfRef<String> get springCloudAppId =>
      TfRef.attribute<String>(this, 'spring_cloud_app_id');

  /// Reference to `username` attribute.
  TfRef<String> get username => TfRef.attribute<String>(this, 'username');
}
