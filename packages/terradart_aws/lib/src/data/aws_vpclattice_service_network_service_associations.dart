// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_vpclattice_service_network_service_associations`.
const Set<String> _awsVpclatticeServiceNetworkServiceAssociationsSensitive =
    <String>{};

/// Exactly one of `service_identifier`, `service_network_identifier` on `data.aws_vpclattice_service_network_service_associations`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.serviceIdentifier(...)`.
sealed class DataVpclatticeServiceNetworkServiceAssociationsLookup {
  const DataVpclatticeServiceNetworkServiceAssociationsLookup();

  /// Sets `service_identifier`.
  const factory DataVpclatticeServiceNetworkServiceAssociationsLookup.serviceIdentifier(
    TfArg<String> serviceIdentifier,
  ) = DataVpclatticeServiceNetworkServiceAssociationsLookupServiceIdentifier;

  /// Sets `service_network_identifier`.
  const factory DataVpclatticeServiceNetworkServiceAssociationsLookup.serviceNetworkIdentifier(
    TfArg<String> serviceNetworkIdentifier,
  ) = DataVpclatticeServiceNetworkServiceAssociationsLookupServiceNetworkIdentifier;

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

/// The [DataVpclatticeServiceNetworkServiceAssociationsLookup.serviceIdentifier] choice: sets `service_identifier`.
final class DataVpclatticeServiceNetworkServiceAssociationsLookupServiceIdentifier
    extends DataVpclatticeServiceNetworkServiceAssociationsLookup {
  const DataVpclatticeServiceNetworkServiceAssociationsLookupServiceIdentifier(
    this.serviceIdentifier,
  );

  final TfArg<String> serviceIdentifier;

  @internal
  @override
  String get blockKey => 'service_identifier';

  @internal
  @override
  Map<String, Object?> encode() => {
    'service_identifier': serviceIdentifier.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'service_identifier': serviceIdentifier,
  };
}

/// The [DataVpclatticeServiceNetworkServiceAssociationsLookup.serviceNetworkIdentifier] choice: sets `service_network_identifier`.
final class DataVpclatticeServiceNetworkServiceAssociationsLookupServiceNetworkIdentifier
    extends DataVpclatticeServiceNetworkServiceAssociationsLookup {
  const DataVpclatticeServiceNetworkServiceAssociationsLookupServiceNetworkIdentifier(
    this.serviceNetworkIdentifier,
  );

  final TfArg<String> serviceNetworkIdentifier;

  @internal
  @override
  String get blockKey => 'service_network_identifier';

  @internal
  @override
  Map<String, Object?> encode() => {
    'service_network_identifier': serviceNetworkIdentifier.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'service_network_identifier': serviceNetworkIdentifier,
  };
}

/// Factory wrapper for `aws_vpclattice_service_network_service_associations`.
final class DataAwsVpclatticeServiceNetworkServiceAssociations extends Data {
  DataAwsVpclatticeServiceNetworkServiceAssociations(
    super.localName, {
    TfArg<String>? region,
    required DataVpclatticeServiceNetworkServiceAssociationsLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'region': ?region, ...lookup.argMap},
       );

  static const String tfType =
      'aws_vpclattice_service_network_service_associations';

  @override
  Set<String> get sensitiveFields =>
      _awsVpclatticeServiceNetworkServiceAssociationsSensitive;

  /// Reference to `items` attribute.
  TfRef<List<Map<String, Object?>>> get items =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'items');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `service_identifier` attribute.
  TfRef<String> get serviceIdentifier =>
      TfRef.attribute<String>(this, 'service_identifier');

  /// Reference to `service_network_identifier` attribute.
  TfRef<String> get serviceNetworkIdentifier =>
      TfRef.attribute<String>(this, 'service_network_identifier');
}
