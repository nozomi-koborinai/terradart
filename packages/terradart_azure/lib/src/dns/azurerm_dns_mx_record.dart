// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../dns/azurerm_dns_zone.dart' show AzurermDnsZone;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_dns_mx_record`.
const Set<String> _azurermDnsMxRecordSensitive = <String>{};

/// Typed helper for the `record` block of
/// `azurerm_dns_mx_record` (derived from provider schema).
@immutable
final class DnsMxRecord {
  const DnsMxRecord({required this.exchange, required this.preference});

  final TfArg<String> exchange;

  final TfArg<String> preference;

  @internal
  Map<String, Object?> encode() => {
    'exchange': exchange.toTfJson(),
    'preference': preference.toTfJson(),
  };
}

/// Factory wrapper for `azurerm_dns_mx_record`.
///
/// Enables you to manage DNS MX Records within Azure DNS.
final class AzurermDnsMxRecord extends Resource {
  AzurermDnsMxRecord(
    super.localName, {
    TfArg<String>? name,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    TfArg<Map<String, String>>? tags,
    required TfArg<num> ttl,
    required RefTo<AzurermDnsZone> zoneName,
    required List<DnsMxRecord> record,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': ?name,
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'tags': ?tags,
           'ttl': ttl,
           'zone_name': zoneName.encodeAs('name'),
           'record': TfArg.literal([for (final e in record) e.encode()]),
         },
       );

  static const String tfType = 'azurerm_dns_mx_record';

  @override
  Set<String> get sensitiveFields => _azurermDnsMxRecordSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermDnsMxRecord>`.
  RefTo<AzurermDnsMxRecord> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `fqdn` attribute.
  TfRef<String> get fqdn => TfRef.attribute<String>(this, 'fqdn');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `ttl` attribute.
  TfRef<num> get ttl => TfRef.attribute<num>(this, 'ttl');

  /// Reference to `zone_name` attribute.
  TfRef<String> get zoneName => TfRef.attribute<String>(this, 'zone_name');
}
