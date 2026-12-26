// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../mssql/azurerm_mssql_server.dart' show AzurermMssqlServer;

/// Sensitive field paths for `azurerm_mssql_server_dns_alias`.
const Set<String> _azurermMssqlServerDnsAliasSensitive = <String>{};

/// Factory wrapper for `azurerm_mssql_server_dns_alias`.
final class AzurermMssqlServerDnsAlias extends Resource {
  AzurermMssqlServerDnsAlias(
    super.localName, {
    required RefTo<AzurermMssqlServer> mssqlServerId,
    required TfArg<String> name,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'mssql_server_id': mssqlServerId.encodeAs('id'),
           'name': name,
         },
       );

  static const String tfType = 'azurerm_mssql_server_dns_alias';

  @override
  Set<String> get sensitiveFields => _azurermMssqlServerDnsAliasSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermMssqlServerDnsAlias>`.
  RefTo<AzurermMssqlServerDnsAlias> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `dns_record` attribute.
  TfRef<String> get dnsRecord => TfRef.attribute<String>(this, 'dns_record');

  /// Reference to `mssql_server_id` attribute.
  TfRef<String> get mssqlServerId =>
      TfRef.attribute<String>(this, 'mssql_server_id');
}
