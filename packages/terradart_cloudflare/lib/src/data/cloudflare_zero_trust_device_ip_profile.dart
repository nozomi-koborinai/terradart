// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_device_ip_profile.dart';

/// Sensitive field paths for `cloudflare_zero_trust_device_ip_profile`.
const Set<String> _cloudflareZeroTrustDeviceIpProfileSensitive = <String>{};

/// Exactly one of `profile_id`, `filter` on `data.cloudflare_zero_trust_device_ip_profile`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.profileId(...)`.
sealed class DataZeroTrustDeviceIpProfileLookup {
  const DataZeroTrustDeviceIpProfileLookup();

  /// Sets `profile_id`.
  const factory DataZeroTrustDeviceIpProfileLookup.profileId(
    TfArg<String> profileId,
  ) = DataZeroTrustDeviceIpProfileLookupProfileId;

  /// Sets `filter`.
  const factory DataZeroTrustDeviceIpProfileLookup.filter(
    DataZeroTrustDeviceIpProfileFilter filter,
  ) = DataZeroTrustDeviceIpProfileLookupFilter;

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

/// The [DataZeroTrustDeviceIpProfileLookup.profileId] choice: sets `profile_id`.
final class DataZeroTrustDeviceIpProfileLookupProfileId
    extends DataZeroTrustDeviceIpProfileLookup {
  const DataZeroTrustDeviceIpProfileLookupProfileId(this.profileId);

  final TfArg<String> profileId;

  @internal
  @override
  String get blockKey => 'profile_id';

  @internal
  @override
  Map<String, Object?> encode() => {'profile_id': profileId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'profile_id': profileId};
}

/// The [DataZeroTrustDeviceIpProfileLookup.filter] choice: sets `filter`.
final class DataZeroTrustDeviceIpProfileLookupFilter
    extends DataZeroTrustDeviceIpProfileLookup {
  const DataZeroTrustDeviceIpProfileLookupFilter(this.filter);

  final DataZeroTrustDeviceIpProfileFilter filter;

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
/// `cloudflare_zero_trust_device_ip_profile` (derived from provider schema).
@immutable
final class DataZeroTrustDeviceIpProfileFilter {
  const DataZeroTrustDeviceIpProfileFilter({this.perPage});

  final TfArg<num>? perPage;

  @internal
  Map<String, Object?> encode() => {'per_page': ?perPage?.toTfJson()};
}

/// Factory wrapper for `cloudflare_zero_trust_device_ip_profile`.
///
/// Accepted Permissions
///
/// - `Zero Trust Read` - `Zero Trust Write`
final class DataCloudflareZeroTrustDeviceIpProfile extends Data {
  DataCloudflareZeroTrustDeviceIpProfile(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    required DataZeroTrustDeviceIpProfileLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': ?accountId?.encodeAs('id'), ...lookup.argMap},
       );

  static const String tfType = 'cloudflare_zero_trust_device_ip_profile';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustDeviceIpProfileSensitive;

  /// A reference to the `cloudflare_zero_trust_device_ip_profile` this data source reads, for
  /// arguments typed `RefTo<CloudflareZeroTrustDeviceIpProfile>`.
  RefTo<CloudflareZeroTrustDeviceIpProfile> get ref =>
      refAs<CloudflareZeroTrustDeviceIpProfile>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `match` attribute.
  TfRef<String> get match => TfRef.attribute<String>(this, 'match');

  /// Reference to `precedence` attribute.
  TfRef<num> get precedence => TfRef.attribute<num>(this, 'precedence');

  /// Reference to `subnet_id` attribute.
  TfRef<String> get subnetId => TfRef.attribute<String>(this, 'subnet_id');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `profile_id` attribute.
  TfRef<String> get profileId => TfRef.attribute<String>(this, 'profile_id');
}
