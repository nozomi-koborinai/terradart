// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../private_dns/azurerm_private_dns_zone.dart'
    show AzurermPrivateDnsZone;

/// Sensitive field paths for `azurerm_private_dns_cname_record`.
const Set<String> _azurermPrivateDnsCnameRecordSensitive = <String>{};

/// Factory wrapper for `azurerm_private_dns_cname_record`.
///
/// Enables you to manage DNS CNAME Records within Azure Private DNS.
final class AzurermPrivateDnsCnameRecord extends Resource {
  AzurermPrivateDnsCnameRecord(
    super.localName, {
    required TfArg<String> name,
    required RefTo<AzurermPrivateDnsZone> privateDnsZoneId,
    required TfArg<String> record,
    TfArg<Map<String, String>>? tags,
    required TfArg<num> ttl,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'private_dns_zone_id': privateDnsZoneId.encodeAs('id'),
           'record': record,
           'tags': ?tags,
           'ttl': ttl,
         },
       );

  static const String tfType = 'azurerm_private_dns_cname_record';

  @override
  Set<String> get sensitiveFields => _azurermPrivateDnsCnameRecordSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermPrivateDnsCnameRecord>`.
  RefTo<AzurermPrivateDnsCnameRecord> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `fqdn` attribute.
  TfRef<String> get fqdn => TfRef.attribute<String>(this, 'fqdn');

  /// Reference to `private_dns_zone_id` attribute.
  TfRef<String> get privateDnsZoneId =>
      TfRef.attribute<String>(this, 'private_dns_zone_id');

  /// Reference to `record` attribute.
  TfRef<String> get record => TfRef.attribute<String>(this, 'record');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `ttl` attribute.
  TfRef<num> get ttl => TfRef.attribute<num>(this, 'ttl');
}
