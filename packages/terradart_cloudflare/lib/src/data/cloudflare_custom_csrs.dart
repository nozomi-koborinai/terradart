// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_custom_csrs`.
const Set<String> _cloudflareCustomCsrsSensitive = <String>{};

/// Exactly one of `account_id`, `zone_id` on `data.cloudflare_custom_csrs`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.accountId(...)`.
sealed class DataCustomCsrsScope {
  const DataCustomCsrsScope();

  /// Sets `account_id`.
  const factory DataCustomCsrsScope.accountId(
    RefTo<CloudflareAccount> accountId,
  ) = DataCustomCsrsScopeAccountId;

  /// Sets `zone_id`.
  const factory DataCustomCsrsScope.zoneId(RefTo<CloudflareZone> zoneId) =
      DataCustomCsrsScopeZoneId;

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

/// The [DataCustomCsrsScope.accountId] choice: sets `account_id`.
final class DataCustomCsrsScopeAccountId extends DataCustomCsrsScope {
  const DataCustomCsrsScopeAccountId(this.accountId);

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

/// The [DataCustomCsrsScope.zoneId] choice: sets `zone_id`.
final class DataCustomCsrsScopeZoneId extends DataCustomCsrsScope {
  const DataCustomCsrsScopeZoneId(this.zoneId);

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

/// Factory wrapper for `cloudflare_custom_csrs`.
///
/// Accepted Permissions
///
/// - `Account: SSL and Certificates Read` - `Account: SSL and Certificates
/// Write`
final class DataCloudflareCustomCsrs extends Data {
  DataCloudflareCustomCsrs(
    super.localName, {
    required DataCustomCsrsScope scope,
    TfArg<num>? maxItems,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...scope.argMap, 'max_items': ?maxItems},
       );

  static const String tfType = 'cloudflare_custom_csrs';

  @override
  Set<String> get sensitiveFields => _cloudflareCustomCsrsSensitive;

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `max_items` attribute.
  TfRef<num> get maxItems => TfRef.attribute<num>(this, 'max_items');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
