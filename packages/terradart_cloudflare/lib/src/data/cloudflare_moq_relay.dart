// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../moq/cloudflare_moq_relay.dart';

/// Sensitive field paths for `cloudflare_moq_relay`.
const Set<String> _cloudflareMoqRelaySensitive = <String>{};

/// Exactly one of `relay_id`, `filter` on `data.cloudflare_moq_relay`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.relayId(...)`.
sealed class DataMoqRelayLookup {
  const DataMoqRelayLookup();

  /// Sets `relay_id`.
  const factory DataMoqRelayLookup.relayId(TfArg<String> relayId) =
      DataMoqRelayLookupRelayId;

  /// Sets `filter`.
  const factory DataMoqRelayLookup.filter(DataMoqRelayFilter filter) =
      DataMoqRelayLookupFilter;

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

/// The [DataMoqRelayLookup.relayId] choice: sets `relay_id`.
final class DataMoqRelayLookupRelayId extends DataMoqRelayLookup {
  const DataMoqRelayLookupRelayId(this.relayId);

  final TfArg<String> relayId;

  @internal
  @override
  String get blockKey => 'relay_id';

  @internal
  @override
  Map<String, Object?> encode() => {'relay_id': relayId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'relay_id': relayId};
}

/// The [DataMoqRelayLookup.filter] choice: sets `filter`.
final class DataMoqRelayLookupFilter extends DataMoqRelayLookup {
  const DataMoqRelayLookupFilter(this.filter);

  final DataMoqRelayFilter filter;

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
/// `cloudflare_moq_relay` (derived from provider schema).
@immutable
final class DataMoqRelayFilter {
  const DataMoqRelayFilter({
    this.asc,
    this.createdAfter,
    this.createdBefore,
    this.perPage,
  });

  final TfArg<bool>? asc;

  final TfArg<String>? createdAfter;

  final TfArg<String>? createdBefore;

  final TfArg<num>? perPage;

  @internal
  Map<String, Object?> encode() => {
    'asc': ?asc?.toTfJson(),
    'created_after': ?createdAfter?.toTfJson(),
    'created_before': ?createdBefore?.toTfJson(),
    'per_page': ?perPage?.toTfJson(),
  };
}

/// Factory wrapper for `cloudflare_moq_relay`.
final class DataCloudflareMoqRelay extends Data {
  DataCloudflareMoqRelay(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required DataMoqRelayLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': accountId.encodeAs('id'), ...lookup.argMap},
       );

  static const String tfType = 'cloudflare_moq_relay';

  @override
  Set<String> get sensitiveFields => _cloudflareMoqRelaySensitive;

  /// A reference to the `cloudflare_moq_relay` this data source reads, for
  /// arguments typed `RefTo<CloudflareMoqRelay>`.
  RefTo<CloudflareMoqRelay> get ref => refAs<CloudflareMoqRelay>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created` attribute.
  TfRef<String> get created => TfRef.attribute<String>(this, 'created');

  /// Reference to `modified` attribute.
  TfRef<String> get modified => TfRef.attribute<String>(this, 'modified');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `uid` attribute.
  TfRef<String> get uid => TfRef.attribute<String>(this, 'uid');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `relay_id` attribute.
  TfRef<String> get relayId => TfRef.attribute<String>(this, 'relay_id');
}
