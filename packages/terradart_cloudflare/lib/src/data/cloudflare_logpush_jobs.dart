// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_logpush_jobs`.
const Set<String> _cloudflareLogpushJobsSensitive = <String>{
  'result.destination_conf',
};

/// Exactly one of `account_id`, `zone_id` on `data.cloudflare_logpush_jobs`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.accountId(...)`.
sealed class DataLogpushJobsScope {
  const DataLogpushJobsScope();

  /// Sets `account_id`.
  const factory DataLogpushJobsScope.accountId(
    RefTo<CloudflareAccount> accountId,
  ) = DataLogpushJobsScopeAccountId;

  /// Sets `zone_id`.
  const factory DataLogpushJobsScope.zoneId(RefTo<CloudflareZone> zoneId) =
      DataLogpushJobsScopeZoneId;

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

/// The [DataLogpushJobsScope.accountId] choice: sets `account_id`.
final class DataLogpushJobsScopeAccountId extends DataLogpushJobsScope {
  const DataLogpushJobsScopeAccountId(this.accountId);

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

/// The [DataLogpushJobsScope.zoneId] choice: sets `zone_id`.
final class DataLogpushJobsScopeZoneId extends DataLogpushJobsScope {
  const DataLogpushJobsScopeZoneId(this.zoneId);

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

/// Factory wrapper for `cloudflare_logpush_jobs`.
///
/// Accepted Permissions
///
/// - `Logs Write`
final class DataCloudflareLogpushJobs extends Data {
  DataCloudflareLogpushJobs(
    super.localName, {
    required DataLogpushJobsScope scope,
    TfArg<num>? maxItems,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...scope.argMap, 'max_items': ?maxItems},
       );

  static const String tfType = 'cloudflare_logpush_jobs';

  @override
  Set<String> get sensitiveFields => _cloudflareLogpushJobsSensitive;

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `max_items` attribute.
  TfRef<num> get maxItems => TfRef.attribute<num>(this, 'max_items');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
