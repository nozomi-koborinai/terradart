// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../flagship/cloudflare_flagship_app.dart' show CloudflareFlagshipApp;
import '../flagship/cloudflare_flagship_flag.dart';

/// Sensitive field paths for `cloudflare_flagship_flag`.
const Set<String> _cloudflareFlagshipFlagSensitive = <String>{};

/// Exactly one of `flag_key`, `filter` on `data.cloudflare_flagship_flag`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.flagKey(...)`.
sealed class DataFlagshipFlagLookup {
  const DataFlagshipFlagLookup();

  /// Sets `flag_key`.
  const factory DataFlagshipFlagLookup.flagKey(TfArg<String> flagKey) =
      DataFlagshipFlagLookupFlagKey;

  /// Sets `filter`.
  const factory DataFlagshipFlagLookup.filter(DataFlagshipFlagFilter filter) =
      DataFlagshipFlagLookupFilter;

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

/// The [DataFlagshipFlagLookup.flagKey] choice: sets `flag_key`.
final class DataFlagshipFlagLookupFlagKey extends DataFlagshipFlagLookup {
  const DataFlagshipFlagLookupFlagKey(this.flagKey);

  final TfArg<String> flagKey;

  @internal
  @override
  String get blockKey => 'flag_key';

  @internal
  @override
  Map<String, Object?> encode() => {'flag_key': flagKey.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'flag_key': flagKey};
}

/// The [DataFlagshipFlagLookup.filter] choice: sets `filter`.
final class DataFlagshipFlagLookupFilter extends DataFlagshipFlagLookup {
  const DataFlagshipFlagLookupFilter(this.filter);

  final DataFlagshipFlagFilter filter;

  @internal
  @override
  String get blockKey => 'filter';

  @internal
  @override
  Map<String, Object?> encode() => {'filter': filter.encode()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'filter': TfArg.literal(filter.encode()),
  };
}

/// Typed helper for the `filter` block of
/// `cloudflare_flagship_flag` (derived from provider schema).
@immutable
final class DataFlagshipFlagFilter {
  const DataFlagshipFlagFilter({this.limit});

  final TfArg<num>? limit;

  @internal
  Map<String, Object?> encode() => {'limit': ?limit?.toTfJson()};
}

/// Factory wrapper for `cloudflare_flagship_flag`.
///
/// Accepted Permissions
///
/// - `Flagship Read`
final class DataCloudflareFlagshipFlag extends Data {
  DataCloudflareFlagshipFlag(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required RefTo<CloudflareFlagshipApp> appId,
    required DataFlagshipFlagLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'app_id': appId.encodeAs('id'),
           ...lookup.argMap,
         },
       );

  static const String tfType = 'cloudflare_flagship_flag';

  @override
  Set<String> get sensitiveFields => _cloudflareFlagshipFlagSensitive;

  /// A reference to the `cloudflare_flagship_flag` this data source reads, for
  /// arguments typed `RefTo<CloudflareFlagshipFlag>`.
  RefTo<CloudflareFlagshipFlag> get ref => refAs<CloudflareFlagshipFlag>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `default_variation` attribute.
  TfRef<String> get defaultVariation =>
      TfRef.attribute<String>(this, 'default_variation');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `key` attribute.
  TfRef<String> get key => TfRef.attribute<String>(this, 'key');

  /// Reference to `metadata` attribute.
  TfRef<Object?> get metadata => TfRef.attribute<Object?>(this, 'metadata');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `updated_by` attribute.
  TfRef<String> get updatedBy => TfRef.attribute<String>(this, 'updated_by');

  /// Reference to `variations` attribute.
  TfRef<Map<String, String>> get variations =>
      TfRef.attribute<Map<String, String>>(this, 'variations');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `app_id` attribute.
  TfRef<String> get appId => TfRef.attribute<String>(this, 'app_id');

  /// Reference to `flag_key` attribute.
  TfRef<String> get flagKey => TfRef.attribute<String>(this, 'flag_key');
}
