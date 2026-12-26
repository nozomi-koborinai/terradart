// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../postgresql/azurerm_postgresql_flexible_server.dart'
    show AzurermPostgresqlFlexibleServer;

/// Sensitive field paths for `azurerm_postgresql_flexible_server_configuration`.
const Set<String> _azurermPostgresqlFlexibleServerConfigurationSensitive =
    <String>{};

/// Factory wrapper for `azurerm_postgresql_flexible_server_configuration`.
///
/// Sets a PostgreSQL Configuration value on an Azure PostgreSQL Flexible
/// Server.
final class AzurermPostgresqlFlexibleServerConfiguration extends Resource {
  AzurermPostgresqlFlexibleServerConfiguration(
    super.localName, {
    required TfArg<String> name,
    required RefTo<AzurermPostgresqlFlexibleServer> serverId,
    required TfArg<String> value,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'server_id': serverId.encodeAs('id'),
           'value': value,
         },
       );

  static const String tfType =
      'azurerm_postgresql_flexible_server_configuration';

  @override
  Set<String> get sensitiveFields =>
      _azurermPostgresqlFlexibleServerConfigurationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermPostgresqlFlexibleServerConfiguration>`.
  RefTo<AzurermPostgresqlFlexibleServerConfiguration> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `server_id` attribute.
  TfRef<String> get serverId => TfRef.attribute<String>(this, 'server_id');

  /// Reference to `value` attribute.
  TfRef<String> get value => TfRef.attribute<String>(this, 'value');
}
