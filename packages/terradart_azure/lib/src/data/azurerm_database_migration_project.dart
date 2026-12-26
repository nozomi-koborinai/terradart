// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../database/azurerm_database_migration_project.dart';
import '../database/azurerm_database_migration_service.dart'
    show AzurermDatabaseMigrationService;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_database_migration_project`.
const Set<String> _azurermDatabaseMigrationProjectSensitive = <String>{};

/// Factory wrapper for `azurerm_database_migration_project`.
///
/// Use this data source to access information about an existing Database
/// Migration Project.
final class DataAzurermDatabaseMigrationProject extends Data {
  DataAzurermDatabaseMigrationProject(
    super.localName, {
    required TfArg<String> name,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    required RefTo<AzurermDatabaseMigrationService> serviceName,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'service_name': serviceName.encodeAs('name'),
         },
       );

  static const String tfType = 'azurerm_database_migration_project';

  @override
  Set<String> get sensitiveFields => _azurermDatabaseMigrationProjectSensitive;

  /// A reference to the `azurerm_database_migration_project` this data source reads, for
  /// arguments typed `RefTo<AzurermDatabaseMigrationProject>`.
  RefTo<AzurermDatabaseMigrationProject> get ref =>
      refAs<AzurermDatabaseMigrationProject>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `source_platform` attribute.
  TfRef<String> get sourcePlatform =>
      TfRef.attribute<String>(this, 'source_platform');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `target_platform` attribute.
  TfRef<String> get targetPlatform =>
      TfRef.attribute<String>(this, 'target_platform');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `service_name` attribute.
  TfRef<String> get serviceName =>
      TfRef.attribute<String>(this, 'service_name');
}
