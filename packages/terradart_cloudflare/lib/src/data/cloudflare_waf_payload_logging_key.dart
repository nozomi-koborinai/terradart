// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../security/cloudflare_waf_payload_logging_key.dart';
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_waf_payload_logging_key`.
const Set<String> _cloudflareWafPayloadLoggingKeySensitive = <String>{};

/// Exactly one of `account_id`, `zone_id` on `data.cloudflare_waf_payload_logging_key`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.accountId(...)`.
sealed class DataWafPayloadLoggingKeyScope {
  const DataWafPayloadLoggingKeyScope();

  /// Sets `account_id`.
  const factory DataWafPayloadLoggingKeyScope.accountId(
    RefTo<CloudflareAccount> accountId,
  ) = DataWafPayloadLoggingKeyScopeAccountId;

  /// Sets `zone_id`.
  const factory DataWafPayloadLoggingKeyScope.zoneId(
    RefTo<CloudflareZone> zoneId,
  ) = DataWafPayloadLoggingKeyScopeZoneId;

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

/// The [DataWafPayloadLoggingKeyScope.accountId] choice: sets `account_id`.
final class DataWafPayloadLoggingKeyScopeAccountId
    extends DataWafPayloadLoggingKeyScope {
  const DataWafPayloadLoggingKeyScopeAccountId(this.accountId);

  final RefTo<CloudflareAccount> accountId;

  @internal
  @override
  String get blockKey => 'account_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'account_id': accountId.encodeAs('id').toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'account_id': accountId.encodeAs('id'),
  };
}

/// The [DataWafPayloadLoggingKeyScope.zoneId] choice: sets `zone_id`.
final class DataWafPayloadLoggingKeyScopeZoneId
    extends DataWafPayloadLoggingKeyScope {
  const DataWafPayloadLoggingKeyScopeZoneId(this.zoneId);

  final RefTo<CloudflareZone> zoneId;

  @internal
  @override
  String get blockKey => 'zone_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'zone_id': zoneId.encodeAs('id').toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'zone_id': zoneId.encodeAs('id')};
}

/// Factory wrapper for `cloudflare_waf_payload_logging_key`.
final class DataCloudflareWafPayloadLoggingKey extends Data {
  DataCloudflareWafPayloadLoggingKey(
    super.localName, {
    required DataWafPayloadLoggingKeyScope scope,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {...scope.argMap});

  static const String tfType = 'cloudflare_waf_payload_logging_key';

  @override
  Set<String> get sensitiveFields => _cloudflareWafPayloadLoggingKeySensitive;

  /// A reference to the `cloudflare_waf_payload_logging_key` this data source reads, for
  /// arguments typed `RefTo<CloudflareWafPayloadLoggingKey>`.
  RefTo<CloudflareWafPayloadLoggingKey> get ref =>
      refAs<CloudflareWafPayloadLoggingKey>();

  /// Reference to `public_key` attribute.
  TfRef<String> get publicKey => TfRef.attribute<String>(this, 'public_key');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
