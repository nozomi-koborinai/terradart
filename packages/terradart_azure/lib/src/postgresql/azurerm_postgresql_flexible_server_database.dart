// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../postgresql/azurerm_postgresql_flexible_server.dart'
    show AzurermPostgresqlFlexibleServer;

/// Sensitive field paths for `azurerm_postgresql_flexible_server_database`.
const Set<String> _azurermPostgresqlFlexibleServerDatabaseSensitive =
    <String>{};

/// Factory wrapper for `azurerm_postgresql_flexible_server_database`.
///
/// Manages a PostgreSQL Flexible Server Database.
final class AzurermPostgresqlFlexibleServerDatabase extends Resource {
  AzurermPostgresqlFlexibleServerDatabase(
    super.localName, {
    TfArg<String>? charset,
    TfArg<String>? collation,
    required TfArg<String> name,
    required RefTo<AzurermPostgresqlFlexibleServer> serverId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'charset': ?charset,
           'collation': ?collation,
           'name': name,
           'server_id': serverId.encodeAs('id'),
         },
       );

  static const String tfType = 'azurerm_postgresql_flexible_server_database';

  @override
  Set<String> get sensitiveFields =>
      _azurermPostgresqlFlexibleServerDatabaseSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermPostgresqlFlexibleServerDatabase>`.
  RefTo<AzurermPostgresqlFlexibleServerDatabase> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `charset` attribute.
  TfRef<String> get charset => TfRef.attribute<String>(this, 'charset');

  /// Reference to `collation` attribute.
  TfRef<String> get collation => TfRef.attribute<String>(this, 'collation');

  /// Reference to `server_id` attribute.
  TfRef<String> get serverId => TfRef.attribute<String>(this, 'server_id');
}
