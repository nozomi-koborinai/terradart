// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../dns/azurerm_dns_aaaa_record.dart';
import '../dns/azurerm_dns_zone.dart' show AzurermDnsZone;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_dns_aaaa_record`.
const Set<String> _azurermDnsAaaaRecordSensitive = <String>{};

/// Factory wrapper for `azurerm_dns_aaaa_record`.
///
/// Use this data source to access information about an existing DNS AAAA Record
/// within Azure DNS.
final class DataAzurermDnsAaaaRecord extends Data {
  DataAzurermDnsAaaaRecord(
    super.localName, {
    required TfArg<String> name,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    required RefTo<AzurermDnsZone> zoneName,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'zone_name': zoneName.encodeAs('name'),
         },
       );

  static const String tfType = 'azurerm_dns_aaaa_record';

  @override
  Set<String> get sensitiveFields => _azurermDnsAaaaRecordSensitive;

  /// A reference to the `azurerm_dns_aaaa_record` this data source reads, for
  /// arguments typed `RefTo<AzurermDnsAaaaRecord>`.
  RefTo<AzurermDnsAaaaRecord> get ref => refAs<AzurermDnsAaaaRecord>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `fqdn` attribute.
  TfRef<String> get fqdn => TfRef.attribute<String>(this, 'fqdn');

  /// Reference to `records` attribute.
  TfRef<List<String>> get records =>
      TfRef.attribute<List<String>>(this, 'records');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `target_resource_id` attribute.
  TfRef<String> get targetResourceId =>
      TfRef.attribute<String>(this, 'target_resource_id');

  /// Reference to `ttl` attribute.
  TfRef<num> get ttl => TfRef.attribute<num>(this, 'ttl');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `zone_name` attribute.
  TfRef<String> get zoneName => TfRef.attribute<String>(this, 'zone_name');
}
