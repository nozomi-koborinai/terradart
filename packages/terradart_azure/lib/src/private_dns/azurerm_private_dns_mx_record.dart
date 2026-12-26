// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../private_dns/azurerm_private_dns_zone.dart'
    show AzurermPrivateDnsZone;

/// Sensitive field paths for `azurerm_private_dns_mx_record`.
const Set<String> _azurermPrivateDnsMxRecordSensitive = <String>{};

/// Typed helper for the `record` block of
/// `azurerm_private_dns_mx_record` (derived from provider schema).
@immutable
final class PrivateDnsMxRecord {
  const PrivateDnsMxRecord({required this.exchange, required this.preference});

  final TfArg<String> exchange;

  final TfArg<num> preference;

  @internal
  Map<String, Object?> encode() => {
    'exchange': exchange.toTfJson(),
    'preference': preference.toTfJson(),
  };
}

/// Factory wrapper for `azurerm_private_dns_mx_record`.
///
/// Enables you to manage DNS MX Records within Azure Private DNS.
final class AzurermPrivateDnsMxRecord extends Resource {
  AzurermPrivateDnsMxRecord(
    super.localName, {
    TfArg<String>? name,
    required RefTo<AzurermPrivateDnsZone> privateDnsZoneId,
    TfArg<Map<String, String>>? tags,
    required TfArg<num> ttl,
    required List<PrivateDnsMxRecord> record,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': ?name,
           'private_dns_zone_id': privateDnsZoneId.encodeAs('id'),
           'tags': ?tags,
           'ttl': ttl,
           'record': TfArg.literal([for (final e in record) e.encode()]),
         },
       );

  static const String tfType = 'azurerm_private_dns_mx_record';

  @override
  Set<String> get sensitiveFields => _azurermPrivateDnsMxRecordSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermPrivateDnsMxRecord>`.
  RefTo<AzurermPrivateDnsMxRecord> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `fqdn` attribute.
  TfRef<String> get fqdn => TfRef.attribute<String>(this, 'fqdn');

  /// Reference to `private_dns_zone_id` attribute.
  TfRef<String> get privateDnsZoneId =>
      TfRef.attribute<String>(this, 'private_dns_zone_id');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `ttl` attribute.
  TfRef<num> get ttl => TfRef.attribute<num>(this, 'ttl');
}
