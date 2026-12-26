// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_custom_pages_list`.
const Set<String> _cloudflareCustomPagesListSensitive = <String>{};

/// Exactly one of `account_id`, `zone_id` on `data.cloudflare_custom_pages_list`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.accountId(...)`.
sealed class DataCustomPagesListScope {
  const DataCustomPagesListScope();

  /// Sets `account_id`.
  const factory DataCustomPagesListScope.accountId(
    RefTo<CloudflareAccount> accountId,
  ) = DataCustomPagesListScopeAccountId;

  /// Sets `zone_id`.
  const factory DataCustomPagesListScope.zoneId(RefTo<CloudflareZone> zoneId) =
      DataCustomPagesListScopeZoneId;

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

/// The [DataCustomPagesListScope.accountId] choice: sets `account_id`.
final class DataCustomPagesListScopeAccountId extends DataCustomPagesListScope {
  const DataCustomPagesListScopeAccountId(this.accountId);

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

/// The [DataCustomPagesListScope.zoneId] choice: sets `zone_id`.
final class DataCustomPagesListScopeZoneId extends DataCustomPagesListScope {
  const DataCustomPagesListScopeZoneId(this.zoneId);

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

/// Factory wrapper for `cloudflare_custom_pages_list`.
///
/// Accepted Permissions
///
/// - `Account Custom Pages Read` - `Account Custom Pages Write` - `Account
/// Settings Read` - `Account Settings Write` - `Zero Trust: PII Read`
final class DataCloudflareCustomPagesList extends Data {
  DataCloudflareCustomPagesList(
    super.localName, {
    required DataCustomPagesListScope scope,
    TfArg<num>? maxItems,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...scope.argMap, 'max_items': ?maxItems},
       );

  static const String tfType = 'cloudflare_custom_pages_list';

  @override
  Set<String> get sensitiveFields => _cloudflareCustomPagesListSensitive;

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `max_items` attribute.
  TfRef<num> get maxItems => TfRef.attribute<num>(this, 'max_items');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
