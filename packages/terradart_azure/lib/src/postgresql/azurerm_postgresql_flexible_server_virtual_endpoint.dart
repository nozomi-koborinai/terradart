// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../postgresql/azurerm_postgresql_flexible_server.dart'
    show AzurermPostgresqlFlexibleServer;

/// Sensitive field paths for `azurerm_postgresql_flexible_server_virtual_endpoint`.
const Set<String> _azurermPostgresqlFlexibleServerVirtualEndpointSensitive =
    <String>{};

/// Postgresql Flexible Server Virtual Endpoint enum for `type`.
extension type const PostgresqlFlexibleServerVirtualEndpointType._(
  TfArg<String> _
)
    implements TfArg<String> {
  PostgresqlFlexibleServerVirtualEndpointType.variable(String name)
    : this._(TfArg.variable(name));
  PostgresqlFlexibleServerVirtualEndpointType.expression(String template)
    : this._(TfArg.expression(template));
  const PostgresqlFlexibleServerVirtualEndpointType.arg(TfArg<String> arg)
    : this._(arg);

  static const readwrite = PostgresqlFlexibleServerVirtualEndpointType._(
    TfArgLiteral('ReadWrite'),
  );

  static const List<PostgresqlFlexibleServerVirtualEndpointType> values = [
    readwrite,
  ];
}

/// Factory wrapper for `azurerm_postgresql_flexible_server_virtual_endpoint`.
final class AzurermPostgresqlFlexibleServerVirtualEndpoint extends Resource {
  AzurermPostgresqlFlexibleServerVirtualEndpoint(
    super.localName, {
    required TfArg<String> name,
    required RefTo<AzurermPostgresqlFlexibleServer> replicaServerId,
    required RefTo<AzurermPostgresqlFlexibleServer> sourceServerId,
    required PostgresqlFlexibleServerVirtualEndpointType type,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'replica_server_id': replicaServerId.encodeAs('id'),
           'source_server_id': sourceServerId.encodeAs('id'),
           'type': type,
         },
       );

  static const String tfType =
      'azurerm_postgresql_flexible_server_virtual_endpoint';

  @override
  Set<String> get sensitiveFields =>
      _azurermPostgresqlFlexibleServerVirtualEndpointSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermPostgresqlFlexibleServerVirtualEndpoint>`.
  RefTo<AzurermPostgresqlFlexibleServerVirtualEndpoint> get ref =>
      RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `replica_server_id` attribute.
  TfRef<String> get replicaServerId =>
      TfRef.attribute<String>(this, 'replica_server_id');

  /// Reference to `source_server_id` attribute.
  TfRef<String> get sourceServerId =>
      TfRef.attribute<String>(this, 'source_server_id');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');
}
