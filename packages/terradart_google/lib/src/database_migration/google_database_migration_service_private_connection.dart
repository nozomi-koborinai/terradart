// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_network_attachment.dart'
    show GoogleComputeNetworkAttachment;

/// Sensitive field paths for `google_database_migration_service_private_connection`.
const Set<String> _googleDatabaseMigrationServicePrivateConnectionSensitive =
    <String>{};

/// Exactly one of `psc_interface_config`, `reserved_public_ip_config`, `vpc_peering_config` on `google_database_migration_service_private_connection`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.pscInterfaceConfig(...)`.
sealed class DatabaseMigrationServicePrivateConnectionConnectivity {
  const DatabaseMigrationServicePrivateConnectionConnectivity();

  /// Sets `psc_interface_config`.
  const factory DatabaseMigrationServicePrivateConnectionConnectivity.pscInterfaceConfig(
    DatabaseMigrationServicePrivateConnectionPscInterfaceConfig
    pscInterfaceConfig,
  ) = DatabaseMigrationServicePrivateConnectionConnectivityPscInterfaceConfig;

  /// Sets `reserved_public_ip_config`.
  const factory DatabaseMigrationServicePrivateConnectionConnectivity.reservedPublicIpConfig(
    DatabaseMigrationServicePrivateConnectionReservedPublicIpConfig
    reservedPublicIpConfig,
  ) = DatabaseMigrationServicePrivateConnectionConnectivityReservedPublicIpConfig;

  /// Sets `vpc_peering_config`.
  const factory DatabaseMigrationServicePrivateConnectionConnectivity.vpcPeeringConfig(
    DatabaseMigrationServicePrivateConnectionVpcPeeringConfig vpcPeeringConfig,
  ) = DatabaseMigrationServicePrivateConnectionConnectivityVpcPeeringConfig;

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

/// The [DatabaseMigrationServicePrivateConnectionConnectivity.pscInterfaceConfig] choice: sets `psc_interface_config`.
final class DatabaseMigrationServicePrivateConnectionConnectivityPscInterfaceConfig
    extends DatabaseMigrationServicePrivateConnectionConnectivity {
  const DatabaseMigrationServicePrivateConnectionConnectivityPscInterfaceConfig(
    this.pscInterfaceConfig,
  );

  final DatabaseMigrationServicePrivateConnectionPscInterfaceConfig
  pscInterfaceConfig;

  @internal
  @override
  String get blockKey => 'psc_interface_config';

  @internal
  @override
  Map<String, Object?> encode() => {
    'psc_interface_config': pscInterfaceConfig.encode(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'psc_interface_config': TfArg.literal(pscInterfaceConfig.encode()),
  };
}

/// The [DatabaseMigrationServicePrivateConnectionConnectivity.reservedPublicIpConfig] choice: sets `reserved_public_ip_config`.
final class DatabaseMigrationServicePrivateConnectionConnectivityReservedPublicIpConfig
    extends DatabaseMigrationServicePrivateConnectionConnectivity {
  const DatabaseMigrationServicePrivateConnectionConnectivityReservedPublicIpConfig(
    this.reservedPublicIpConfig,
  );

  final DatabaseMigrationServicePrivateConnectionReservedPublicIpConfig
  reservedPublicIpConfig;

  @internal
  @override
  String get blockKey => 'reserved_public_ip_config';

  @internal
  @override
  Map<String, Object?> encode() => {
    'reserved_public_ip_config': reservedPublicIpConfig.encode(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'reserved_public_ip_config': TfArg.literal(reservedPublicIpConfig.encode()),
  };
}

/// The [DatabaseMigrationServicePrivateConnectionConnectivity.vpcPeeringConfig] choice: sets `vpc_peering_config`.
final class DatabaseMigrationServicePrivateConnectionConnectivityVpcPeeringConfig
    extends DatabaseMigrationServicePrivateConnectionConnectivity {
  const DatabaseMigrationServicePrivateConnectionConnectivityVpcPeeringConfig(
    this.vpcPeeringConfig,
  );

  final DatabaseMigrationServicePrivateConnectionVpcPeeringConfig
  vpcPeeringConfig;

  @internal
  @override
  String get blockKey => 'vpc_peering_config';

  @internal
  @override
  Map<String, Object?> encode() => {
    'vpc_peering_config': vpcPeeringConfig.encode(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'vpc_peering_config': TfArg.literal(vpcPeeringConfig.encode()),
  };
}

/// Typed helper for the `psc_interface_config` block of
/// `google_database_migration_service_private_connection` (derived from provider schema).
@immutable
final class DatabaseMigrationServicePrivateConnectionPscInterfaceConfig {
  const DatabaseMigrationServicePrivateConnectionPscInterfaceConfig({
    required this.networkAttachment,
  });

  final RefTo<GoogleComputeNetworkAttachment> networkAttachment;

  @internal
  Map<String, Object?> encode() => {
    'network_attachment': networkAttachment.encodeAs('id').toTfJson(),
  };
}

/// Typed helper for the `reserved_public_ip_config` block of
/// `google_database_migration_service_private_connection` (derived from provider schema).
@immutable
final class DatabaseMigrationServicePrivateConnectionReservedPublicIpConfig {
  const DatabaseMigrationServicePrivateConnectionReservedPublicIpConfig({
    this.natIpsCount,
  });

  final TfArg<num>? natIpsCount;

  @internal
  Map<String, Object?> encode() => {'nat_ips_count': ?natIpsCount?.toTfJson()};
}

/// Typed helper for the `vpc_peering_config` block of
/// `google_database_migration_service_private_connection` (derived from provider schema).
@immutable
final class DatabaseMigrationServicePrivateConnectionVpcPeeringConfig {
  const DatabaseMigrationServicePrivateConnectionVpcPeeringConfig({
    required this.subnet,
    required this.vpcName,
  });

  final TfArg<String> subnet;

  final TfArg<String> vpcName;

  @internal
  Map<String, Object?> encode() => {
    'subnet': subnet.toTfJson(),
    'vpc_name': vpcName.toTfJson(),
  };
}

/// Factory wrapper for `google_database_migration_service_private_connection`.
///
/// The PrivateConnection resource is used to establish private connectivity
/// between Database Migration Service and a customer's network.
///
/// Leftover factory on the apply-excluded path
/// (synth + `terraform validate` only).
///
/// Needs an organization / folder / billing account /
/// external artifact that standalone terradart-validate
/// cannot supply. Do not apply.
final class GoogleDatabaseMigrationServicePrivateConnection extends Resource {
  GoogleDatabaseMigrationServicePrivateConnection(
    super.localName, {
    TfArg<bool>? createWithoutValidation,
    TfArg<String>? deletionPolicy,
    TfArg<String>? displayName,
    TfArg<Map<String, String>>? labels,
    required TfArg<String> location,
    required TfArg<String> privateConnectionId,
    TfArg<String>? project,
    required DatabaseMigrationServicePrivateConnectionConnectivity connectivity,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'create_without_validation': ?createWithoutValidation,
           'deletion_policy': ?deletionPolicy,
           'display_name': ?displayName,
           'labels': ?labels,
           'location': location,
           'private_connection_id': privateConnectionId,
           'project': ?project,
           ...connectivity.argMap,
         },
       );

  static const String tfType =
      'google_database_migration_service_private_connection';

  @override
  Set<String> get sensitiveFields =>
      _googleDatabaseMigrationServicePrivateConnectionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleDatabaseMigrationServicePrivateConnection>`.
  RefTo<GoogleDatabaseMigrationServicePrivateConnection> get ref =>
      RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `error` attribute.
  TfRef<List<Map<String, Object?>>> get error =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'error');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `create_without_validation` attribute.
  TfRef<bool> get createWithoutValidation =>
      TfRef.attribute<bool>(this, 'create_without_validation');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `display_name` attribute.
  TfRef<String> get displayName =>
      TfRef.attribute<String>(this, 'display_name');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `private_connection_id` attribute.
  TfRef<String> get privateConnectionId =>
      TfRef.attribute<String>(this, 'private_connection_id');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
