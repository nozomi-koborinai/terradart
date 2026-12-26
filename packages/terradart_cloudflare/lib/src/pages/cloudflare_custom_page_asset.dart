// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_custom_page_asset`.
const Set<String> _cloudflareCustomPageAssetSensitive = <String>{};

/// Exactly one of `account_id`, `zone_id` on `cloudflare_custom_page_asset`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.accountId(...)`.
sealed class CustomPageAssetScope {
  const CustomPageAssetScope();

  /// Sets `account_id`.
  const factory CustomPageAssetScope.accountId(
    RefTo<CloudflareAccount> accountId,
  ) = CustomPageAssetScopeAccountId;

  /// Sets `zone_id`.
  const factory CustomPageAssetScope.zoneId(RefTo<CloudflareZone> zoneId) =
      CustomPageAssetScopeZoneId;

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

/// The [CustomPageAssetScope.accountId] choice: sets `account_id`.
final class CustomPageAssetScopeAccountId extends CustomPageAssetScope {
  const CustomPageAssetScopeAccountId(this.accountId);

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

/// The [CustomPageAssetScope.zoneId] choice: sets `zone_id`.
final class CustomPageAssetScopeZoneId extends CustomPageAssetScope {
  const CustomPageAssetScopeZoneId(this.zoneId);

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

/// Factory wrapper for `cloudflare_custom_page_asset`.
///
/// Accepted Permissions
///
/// - `Account Custom Asset Read` - `Account Custom Asset Write` - `Account
/// Custom Error Rules Read` - `Account Custom Error Rules Write` - `Account
/// Custom Pages Read` - `Account Custom Pages Write`
final class CloudflareCustomPageAsset extends Resource {
  CloudflareCustomPageAsset(
    super.localName, {
    required CustomPageAssetScope scope,
    required TfArg<String> description,
    required TfArg<String> name,
    required TfArg<String> url,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...scope.argMap,
           'description': description,
           'name': name,
           'url': url,
         },
       );

  static const String tfType = 'cloudflare_custom_page_asset';

  @override
  Set<String> get sensitiveFields => _cloudflareCustomPageAssetSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareCustomPageAsset>`.
  RefTo<CloudflareCustomPageAsset> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `last_updated` attribute.
  TfRef<String> get lastUpdated =>
      TfRef.attribute<String>(this, 'last_updated');

  /// Reference to `size_bytes` attribute.
  TfRef<num> get sizeBytes => TfRef.attribute<num>(this, 'size_bytes');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `url` attribute.
  TfRef<String> get url => TfRef.attribute<String>(this, 'url');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
