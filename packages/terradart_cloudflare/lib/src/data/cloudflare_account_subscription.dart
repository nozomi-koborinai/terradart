// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../account/cloudflare_account_subscription.dart';
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_account_subscription`.
const Set<String> _cloudflareAccountSubscriptionSensitive = <String>{};

/// Exactly one of `account_id`, `zone_id` on `data.cloudflare_account_subscription`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.accountId(...)`.
sealed class DataAccountSubscriptionScope {
  const DataAccountSubscriptionScope();

  /// Sets `account_id`.
  const factory DataAccountSubscriptionScope.accountId(
    RefTo<CloudflareAccount> accountId,
  ) = DataAccountSubscriptionScopeAccountId;

  /// Sets `zone_id`.
  const factory DataAccountSubscriptionScope.zoneId(
    RefTo<CloudflareZone> zoneId,
  ) = DataAccountSubscriptionScopeZoneId;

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

/// The [DataAccountSubscriptionScope.accountId] choice: sets `account_id`.
final class DataAccountSubscriptionScopeAccountId
    extends DataAccountSubscriptionScope {
  const DataAccountSubscriptionScopeAccountId(this.accountId);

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

/// The [DataAccountSubscriptionScope.zoneId] choice: sets `zone_id`.
final class DataAccountSubscriptionScopeZoneId
    extends DataAccountSubscriptionScope {
  const DataAccountSubscriptionScopeZoneId(this.zoneId);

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

/// Factory wrapper for `cloudflare_account_subscription`.
///
/// Accepted Permissions
///
/// - `Billing Read` - `Billing Write`
final class DataCloudflareAccountSubscription extends Data {
  DataCloudflareAccountSubscription(
    super.localName, {
    required DataAccountSubscriptionScope scope,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {...scope.argMap});

  static const String tfType = 'cloudflare_account_subscription';

  @override
  Set<String> get sensitiveFields => _cloudflareAccountSubscriptionSensitive;

  /// A reference to the `cloudflare_account_subscription` this data source reads, for
  /// arguments typed `RefTo<CloudflareAccountSubscription>`.
  RefTo<CloudflareAccountSubscription> get ref =>
      refAs<CloudflareAccountSubscription>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `currency` attribute.
  TfRef<String> get currency => TfRef.attribute<String>(this, 'currency');

  /// Reference to `current_period_end` attribute.
  TfRef<String> get currentPeriodEnd =>
      TfRef.attribute<String>(this, 'current_period_end');

  /// Reference to `current_period_start` attribute.
  TfRef<String> get currentPeriodStart =>
      TfRef.attribute<String>(this, 'current_period_start');

  /// Reference to `frequency` attribute.
  TfRef<String> get frequency => TfRef.attribute<String>(this, 'frequency');

  /// Reference to `price` attribute.
  TfRef<num> get price => TfRef.attribute<num>(this, 'price');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
