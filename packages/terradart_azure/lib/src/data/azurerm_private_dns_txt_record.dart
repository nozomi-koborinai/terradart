// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../private_dns/azurerm_private_dns_txt_record.dart';
import '../private_dns/azurerm_private_dns_zone.dart'
    show AzurermPrivateDnsZone;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_private_dns_txt_record`.
const Set<String> _azurermPrivateDnsTxtRecordSensitive = <String>{};

/// Factory wrapper for `azurerm_private_dns_txt_record`.
///
/// Use this data source to access information about an existing Private DNS TXT
/// Record within Azure DNS.
final class DataAzurermPrivateDnsTxtRecord extends Data {
  DataAzurermPrivateDnsTxtRecord(
    super.localName, {
    required TfArg<String> name,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    required RefTo<AzurermPrivateDnsZone> zoneName,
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

  static const String tfType = 'azurerm_private_dns_txt_record';

  @override
  Set<String> get sensitiveFields => _azurermPrivateDnsTxtRecordSensitive;

  /// A reference to the `azurerm_private_dns_txt_record` this data source reads, for
  /// arguments typed `RefTo<AzurermPrivateDnsTxtRecord>`.
  RefTo<AzurermPrivateDnsTxtRecord> get ref =>
      refAs<AzurermPrivateDnsTxtRecord>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `fqdn` attribute.
  TfRef<String> get fqdn => TfRef.attribute<String>(this, 'fqdn');

  /// Reference to `record` attribute.
  TfRef<List<Map<String, Object?>>> get record =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'record');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `ttl` attribute.
  TfRef<num> get ttl => TfRef.attribute<num>(this, 'ttl');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `zone_name` attribute.
  TfRef<String> get zoneName => TfRef.attribute<String>(this, 'zone_name');
}
