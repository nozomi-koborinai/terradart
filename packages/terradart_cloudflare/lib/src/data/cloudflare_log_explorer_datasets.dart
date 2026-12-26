// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_log_explorer_datasets`.
const Set<String> _cloudflareLogExplorerDatasetsSensitive = <String>{};

/// Exactly one of `account_id`, `zone_id` on `data.cloudflare_log_explorer_datasets`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.accountId(...)`.
sealed class DataLogExplorerDatasetsScope {
  const DataLogExplorerDatasetsScope();

  /// Sets `account_id`.
  const factory DataLogExplorerDatasetsScope.accountId(
    RefTo<CloudflareAccount> accountId,
  ) = DataLogExplorerDatasetsScopeAccountId;

  /// Sets `zone_id`.
  const factory DataLogExplorerDatasetsScope.zoneId(
    RefTo<CloudflareZone> zoneId,
  ) = DataLogExplorerDatasetsScopeZoneId;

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

/// The [DataLogExplorerDatasetsScope.accountId] choice: sets `account_id`.
final class DataLogExplorerDatasetsScopeAccountId
    extends DataLogExplorerDatasetsScope {
  const DataLogExplorerDatasetsScopeAccountId(this.accountId);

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

/// The [DataLogExplorerDatasetsScope.zoneId] choice: sets `zone_id`.
final class DataLogExplorerDatasetsScopeZoneId
    extends DataLogExplorerDatasetsScope {
  const DataLogExplorerDatasetsScopeZoneId(this.zoneId);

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

/// Factory wrapper for `cloudflare_log_explorer_datasets`.
///
/// Accepted Permissions
///
/// - `Logs Read` - `Logs Write`
final class DataCloudflareLogExplorerDatasets extends Data {
  DataCloudflareLogExplorerDatasets(
    super.localName, {
    required DataLogExplorerDatasetsScope scope,
    TfArg<bool>? includeZones,
    TfArg<num>? maxItems,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...scope.argMap,
           'include_zones': ?includeZones,
           'max_items': ?maxItems,
         },
       );

  static const String tfType = 'cloudflare_log_explorer_datasets';

  @override
  Set<String> get sensitiveFields => _cloudflareLogExplorerDatasetsSensitive;

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `include_zones` attribute.
  TfRef<bool> get includeZones => TfRef.attribute<bool>(this, 'include_zones');

  /// Reference to `max_items` attribute.
  TfRef<num> get maxItems => TfRef.attribute<num>(this, 'max_items');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
