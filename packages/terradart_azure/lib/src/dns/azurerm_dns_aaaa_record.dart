// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../dns/azurerm_dns_zone.dart' show AzurermDnsZone;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_dns_aaaa_record`.
const Set<String> _azurermDnsAaaaRecordSensitive = <String>{};

/// At most one of `records`, `target_resource_id` on `azurerm_dns_aaaa_record`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.records(...)`.
sealed class DnsAaaaRecordTarget {
  const DnsAaaaRecordTarget();

  /// Sets `records`.
  const factory DnsAaaaRecordTarget.records(TfArg<List<String>> records) =
      DnsAaaaRecordTargetRecords;

  /// Sets `target_resource_id`.
  const factory DnsAaaaRecordTarget.targetResourceId(
    TfArg<String> targetResourceId,
  ) = DnsAaaaRecordTargetResourceId;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();

  /// The resource arguments behind [encode], as the caller's
  /// [TfArg]s.
  @internal
  Map<String, TfArg<Object?>> get argMap;
}

/// The [DnsAaaaRecordTarget.records] choice: sets `records`.
final class DnsAaaaRecordTargetRecords extends DnsAaaaRecordTarget {
  const DnsAaaaRecordTargetRecords(this.records);

  final TfArg<List<String>> records;

  @internal
  @override
  String get blockKey => 'records';

  @internal
  @override
  Map<String, Object?> encode() => {'records': records.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'records': records};
}

/// The [DnsAaaaRecordTarget.targetResourceId] choice: sets `target_resource_id`.
final class DnsAaaaRecordTargetResourceId extends DnsAaaaRecordTarget {
  const DnsAaaaRecordTargetResourceId(this.targetResourceId);

  final TfArg<String> targetResourceId;

  @internal
  @override
  String get blockKey => 'target_resource_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'target_resource_id': targetResourceId.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'target_resource_id': targetResourceId,
  };
}

/// Factory wrapper for `azurerm_dns_aaaa_record`.
///
/// Enables you to manage DNS AAAA Records within Azure DNS.
final class AzurermDnsAaaaRecord extends Resource {
  AzurermDnsAaaaRecord(
    super.localName, {
    required TfArg<String> name,
    DnsAaaaRecordTarget? target,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    TfArg<Map<String, String>>? tags,
    required TfArg<num> ttl,
    required RefTo<AzurermDnsZone> zoneName,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           ...?target?.argMap,
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'tags': ?tags,
           'ttl': ttl,
           'zone_name': zoneName.encodeAs('name'),
         },
       );

  static const String tfType = 'azurerm_dns_aaaa_record';

  @override
  Set<String> get sensitiveFields => _azurermDnsAaaaRecordSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermDnsAaaaRecord>`.
  RefTo<AzurermDnsAaaaRecord> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `fqdn` attribute.
  TfRef<String> get fqdn => TfRef.attribute<String>(this, 'fqdn');

  /// Reference to `records` attribute.
  TfRef<List<String>> get records =>
      TfRef.attribute<List<String>>(this, 'records');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `target_resource_id` attribute.
  TfRef<String> get targetResourceId =>
      TfRef.attribute<String>(this, 'target_resource_id');

  /// Reference to `ttl` attribute.
  TfRef<num> get ttl => TfRef.attribute<num>(this, 'ttl');

  /// Reference to `zone_name` attribute.
  TfRef<String> get zoneName => TfRef.attribute<String>(this, 'zone_name');
}
