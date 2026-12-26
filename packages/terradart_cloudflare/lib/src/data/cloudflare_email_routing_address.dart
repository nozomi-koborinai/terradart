// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../email/cloudflare_email_routing_address.dart';

/// Sensitive field paths for `cloudflare_email_routing_address`.
const Set<String> _cloudflareEmailRoutingAddressSensitive = <String>{};

/// Exactly one of `destination_address_identifier`, `filter` on `data.cloudflare_email_routing_address`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.destinationAddressIdentifier(...)`.
sealed class DataEmailRoutingAddressLookup {
  const DataEmailRoutingAddressLookup();

  /// Sets `destination_address_identifier`.
  const factory DataEmailRoutingAddressLookup.destinationAddressIdentifier(
    TfArg<String> destinationAddressIdentifier,
  ) = DataEmailRoutingAddressLookupDestinationAddressIdentifier;

  /// Sets `filter`.
  const factory DataEmailRoutingAddressLookup.filter(
    DataEmailRoutingAddressFilter filter,
  ) = DataEmailRoutingAddressLookupFilter;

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

/// The [DataEmailRoutingAddressLookup.destinationAddressIdentifier] choice: sets `destination_address_identifier`.
final class DataEmailRoutingAddressLookupDestinationAddressIdentifier
    extends DataEmailRoutingAddressLookup {
  const DataEmailRoutingAddressLookupDestinationAddressIdentifier(
    this.destinationAddressIdentifier,
  );

  final TfArg<String> destinationAddressIdentifier;

  @internal
  @override
  String get blockKey => 'destination_address_identifier';

  @internal
  @override
  Map<String, Object?> encode() => {
    'destination_address_identifier': destinationAddressIdentifier.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'destination_address_identifier': destinationAddressIdentifier,
  };
}

/// The [DataEmailRoutingAddressLookup.filter] choice: sets `filter`.
final class DataEmailRoutingAddressLookupFilter
    extends DataEmailRoutingAddressLookup {
  const DataEmailRoutingAddressLookupFilter(this.filter);

  final DataEmailRoutingAddressFilter filter;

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
/// `cloudflare_email_routing_address` (derived from provider schema).
@immutable
final class DataEmailRoutingAddressFilter {
  const DataEmailRoutingAddressFilter({this.direction, this.verified});

  final DataEmailRoutingAddressDirection? direction;

  final TfArg<bool>? verified;

  @internal
  Map<String, Object?> encode() => {
    'direction': ?direction?.toTfJson(),
    'verified': ?verified?.toTfJson(),
  };
}

/// `direction` — derived from the provider schema description.
extension type const DataEmailRoutingAddressDirection._(TfArg<String> _)
    implements TfArg<String> {
  DataEmailRoutingAddressDirection.variable(String name)
    : this._(TfArg.variable(name));
  DataEmailRoutingAddressDirection.expression(String template)
    : this._(TfArg.expression(template));
  const DataEmailRoutingAddressDirection.arg(TfArg<String> arg) : this._(arg);

  static const asc = DataEmailRoutingAddressDirection._(TfArgLiteral('asc'));
  static const desc = DataEmailRoutingAddressDirection._(TfArgLiteral('desc'));

  static const List<DataEmailRoutingAddressDirection> values = [asc, desc];
}

/// Factory wrapper for `cloudflare_email_routing_address`.
///
/// Accepted Permissions
///
/// - `Email Routing Addresses Read` - `Email Routing Addresses Write`
final class DataCloudflareEmailRoutingAddress extends Data {
  DataCloudflareEmailRoutingAddress(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    required DataEmailRoutingAddressLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': ?accountId?.encodeAs('id'), ...lookup.argMap},
       );

  static const String tfType = 'cloudflare_email_routing_address';

  @override
  Set<String> get sensitiveFields => _cloudflareEmailRoutingAddressSensitive;

  /// A reference to the `cloudflare_email_routing_address` this data source reads, for
  /// arguments typed `RefTo<CloudflareEmailRoutingAddress>`.
  RefTo<CloudflareEmailRoutingAddress> get ref =>
      refAs<CloudflareEmailRoutingAddress>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created` attribute.
  TfRef<String> get created => TfRef.attribute<String>(this, 'created');

  /// Reference to `email` attribute.
  TfRef<String> get email => TfRef.attribute<String>(this, 'email');

  /// Reference to `modified` attribute.
  TfRef<String> get modified => TfRef.attribute<String>(this, 'modified');

  /// Reference to `tag` attribute.
  TfRef<String> get tag => TfRef.attribute<String>(this, 'tag');

  /// Reference to `verified` attribute.
  TfRef<String> get verified => TfRef.attribute<String>(this, 'verified');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `destination_address_identifier` attribute.
  TfRef<String> get destinationAddressIdentifier =>
      TfRef.attribute<String>(this, 'destination_address_identifier');
}
