// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../logs/cloudflare_logpush_job.dart';
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_logpush_job`.
const Set<String> _cloudflareLogpushJobSensitive = <String>{'destination_conf'};

/// Exactly one of `account_id`, `zone_id` on `data.cloudflare_logpush_job`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.accountId(...)`.
sealed class DataLogpushJobScope {
  const DataLogpushJobScope();

  /// Sets `account_id`.
  const factory DataLogpushJobScope.accountId(
    RefTo<CloudflareAccount> accountId,
  ) = DataLogpushJobScopeAccountId;

  /// Sets `zone_id`.
  const factory DataLogpushJobScope.zoneId(RefTo<CloudflareZone> zoneId) =
      DataLogpushJobScopeZoneId;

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

/// The [DataLogpushJobScope.accountId] choice: sets `account_id`.
final class DataLogpushJobScopeAccountId extends DataLogpushJobScope {
  const DataLogpushJobScopeAccountId(this.accountId);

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

/// The [DataLogpushJobScope.zoneId] choice: sets `zone_id`.
final class DataLogpushJobScopeZoneId extends DataLogpushJobScope {
  const DataLogpushJobScopeZoneId(this.zoneId);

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

/// Factory wrapper for `cloudflare_logpush_job`.
///
/// Accepted Permissions
///
/// - `Logs Write`
final class DataCloudflareLogpushJob extends Data {
  DataCloudflareLogpushJob(
    super.localName, {
    required DataLogpushJobScope scope,
    required TfArg<num> jobId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {...scope.argMap, 'job_id': jobId});

  static const String tfType = 'cloudflare_logpush_job';

  @override
  Set<String> get sensitiveFields => _cloudflareLogpushJobSensitive;

  /// A reference to the `cloudflare_logpush_job` this data source reads, for
  /// arguments typed `RefTo<CloudflareLogpushJob>`.
  RefTo<CloudflareLogpushJob> get ref => refAs<CloudflareLogpushJob>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `kind` attribute.
  TfRef<String> get kindAttr => TfRef.attribute<String>(this, 'kind');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `dataset` attribute.
  TfRef<String> get dataset => TfRef.attribute<String>(this, 'dataset');

  /// Reference to `destination_conf` attribute.
  TfRef<String> get destinationConf =>
      TfRef.attribute<String>(this, 'destination_conf');

  /// Reference to `destination_name` attribute.
  TfRef<String> get destinationName =>
      TfRef.attribute<String>(this, 'destination_name');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `error_message` attribute.
  TfRef<String> get errorMessage =>
      TfRef.attribute<String>(this, 'error_message');

  /// Reference to `filter_attack_traffic` attribute.
  TfRef<bool> get filterAttackTraffic =>
      TfRef.attribute<bool>(this, 'filter_attack_traffic');

  /// Reference to `frequency` attribute.
  TfRef<String> get frequency => TfRef.attribute<String>(this, 'frequency');

  /// Reference to `last_complete` attribute.
  TfRef<String> get lastComplete =>
      TfRef.attribute<String>(this, 'last_complete');

  /// Reference to `last_error` attribute.
  TfRef<String> get lastError => TfRef.attribute<String>(this, 'last_error');

  /// Reference to `logpull_options` attribute.
  TfRef<String> get logpullOptions =>
      TfRef.attribute<String>(this, 'logpull_options');

  /// Reference to `max_upload_bytes` attribute.
  TfRef<num> get maxUploadBytes =>
      TfRef.attribute<num>(this, 'max_upload_bytes');

  /// Reference to `max_upload_interval_seconds` attribute.
  TfRef<num> get maxUploadIntervalSeconds =>
      TfRef.attribute<num>(this, 'max_upload_interval_seconds');

  /// Reference to `max_upload_records` attribute.
  TfRef<num> get maxUploadRecords =>
      TfRef.attribute<num>(this, 'max_upload_records');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `job_id` attribute.
  TfRef<num> get jobId => TfRef.attribute<num>(this, 'job_id');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
