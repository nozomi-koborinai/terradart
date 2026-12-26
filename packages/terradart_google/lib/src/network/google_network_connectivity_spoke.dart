// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_instance.dart' show GoogleComputeInstance;
import '../compute/google_compute_interconnect_attachment.dart'
    show GoogleComputeInterconnectAttachment;
import '../compute/google_compute_network.dart' show GoogleComputeNetwork;
import '../compute/google_compute_vpn_tunnel.dart' show GoogleComputeVpnTunnel;
import '../network/google_network_connectivity_group.dart'
    show GoogleNetworkConnectivityGroup;
import '../network/google_network_connectivity_hub.dart'
    show GoogleNetworkConnectivityHub;

/// Sensitive field paths for `google_network_connectivity_spoke`.
const Set<String> _googleNetworkConnectivitySpokeSensitive = <String>{};

/// Exactly one of `gateway`, `linked_interconnect_attachments`, `linked_producer_vpc_network`, `linked_router_appliance_instances`, `linked_vpc_network`, `linked_vpn_tunnels` on `google_network_connectivity_spoke`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.gateway(...)`.
sealed class NetworkConnectivitySpokeAttachment {
  const NetworkConnectivitySpokeAttachment();

  /// Sets `gateway`.
  const factory NetworkConnectivitySpokeAttachment.gateway(
    NetworkConnectivitySpokeGateway gateway,
  ) = NetworkConnectivitySpokeAttachmentGateway;

  /// Sets `linked_interconnect_attachments`.
  const factory NetworkConnectivitySpokeAttachment.linkedInterconnectAttachments(
    NetworkConnectivitySpokeLinkedInterconnectAttachments
    linkedInterconnectAttachments,
  ) = NetworkConnectivitySpokeAttachmentLinkedInterconnectAttachments;

  /// Sets `linked_producer_vpc_network`.
  const factory NetworkConnectivitySpokeAttachment.linkedProducerVpcNetwork(
    NetworkConnectivitySpokeLinkedProducerVpcNetwork linkedProducerVpcNetwork,
  ) = NetworkConnectivitySpokeAttachmentLinkedProducerVpcNetwork;

  /// Sets `linked_router_appliance_instances`.
  const factory NetworkConnectivitySpokeAttachment.linkedRouterApplianceInstances(
    NetworkConnectivitySpokeLinkedRouterApplianceInstances
    linkedRouterApplianceInstances,
  ) = NetworkConnectivitySpokeAttachmentLinkedRouterApplianceInstances;

  /// Sets `linked_vpc_network`.
  const factory NetworkConnectivitySpokeAttachment.linkedVpcNetwork(
    NetworkConnectivitySpokeLinkedVpcNetwork linkedVpcNetwork,
  ) = NetworkConnectivitySpokeAttachmentLinkedVpcNetwork;

  /// Sets `linked_vpn_tunnels`.
  const factory NetworkConnectivitySpokeAttachment.linkedVpnTunnels(
    NetworkConnectivitySpokeLinkedVpnTunnels linkedVpnTunnels,
  ) = NetworkConnectivitySpokeAttachmentLinkedVpnTunnels;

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

/// The [NetworkConnectivitySpokeAttachment.gateway] choice: sets `gateway`.
final class NetworkConnectivitySpokeAttachmentGateway
    extends NetworkConnectivitySpokeAttachment {
  const NetworkConnectivitySpokeAttachmentGateway(this.gateway);

  final NetworkConnectivitySpokeGateway gateway;

  @internal
  @override
  String get blockKey => 'gateway';

  @internal
  @override
  Map<String, Object?> encode() => {'gateway': gateway.encode()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'gateway': TfArg.literal(gateway.encode()),
  };
}

/// The [NetworkConnectivitySpokeAttachment.linkedInterconnectAttachments] choice: sets `linked_interconnect_attachments`.
final class NetworkConnectivitySpokeAttachmentLinkedInterconnectAttachments
    extends NetworkConnectivitySpokeAttachment {
  const NetworkConnectivitySpokeAttachmentLinkedInterconnectAttachments(
    this.linkedInterconnectAttachments,
  );

  final NetworkConnectivitySpokeLinkedInterconnectAttachments
  linkedInterconnectAttachments;

  @internal
  @override
  String get blockKey => 'linked_interconnect_attachments';

  @internal
  @override
  Map<String, Object?> encode() => {
    'linked_interconnect_attachments': linkedInterconnectAttachments.encode(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'linked_interconnect_attachments': TfArg.literal(
      linkedInterconnectAttachments.encode(),
    ),
  };
}

/// The [NetworkConnectivitySpokeAttachment.linkedProducerVpcNetwork] choice: sets `linked_producer_vpc_network`.
final class NetworkConnectivitySpokeAttachmentLinkedProducerVpcNetwork
    extends NetworkConnectivitySpokeAttachment {
  const NetworkConnectivitySpokeAttachmentLinkedProducerVpcNetwork(
    this.linkedProducerVpcNetwork,
  );

  final NetworkConnectivitySpokeLinkedProducerVpcNetwork
  linkedProducerVpcNetwork;

  @internal
  @override
  String get blockKey => 'linked_producer_vpc_network';

  @internal
  @override
  Map<String, Object?> encode() => {
    'linked_producer_vpc_network': linkedProducerVpcNetwork.encode(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'linked_producer_vpc_network': TfArg.literal(
      linkedProducerVpcNetwork.encode(),
    ),
  };
}

/// The [NetworkConnectivitySpokeAttachment.linkedRouterApplianceInstances] choice: sets `linked_router_appliance_instances`.
final class NetworkConnectivitySpokeAttachmentLinkedRouterApplianceInstances
    extends NetworkConnectivitySpokeAttachment {
  const NetworkConnectivitySpokeAttachmentLinkedRouterApplianceInstances(
    this.linkedRouterApplianceInstances,
  );

  final NetworkConnectivitySpokeLinkedRouterApplianceInstances
  linkedRouterApplianceInstances;

  @internal
  @override
  String get blockKey => 'linked_router_appliance_instances';

  @internal
  @override
  Map<String, Object?> encode() => {
    'linked_router_appliance_instances': linkedRouterApplianceInstances
        .encode(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'linked_router_appliance_instances': TfArg.literal(
      linkedRouterApplianceInstances.encode(),
    ),
  };
}

/// The [NetworkConnectivitySpokeAttachment.linkedVpcNetwork] choice: sets `linked_vpc_network`.
final class NetworkConnectivitySpokeAttachmentLinkedVpcNetwork
    extends NetworkConnectivitySpokeAttachment {
  const NetworkConnectivitySpokeAttachmentLinkedVpcNetwork(
    this.linkedVpcNetwork,
  );

  final NetworkConnectivitySpokeLinkedVpcNetwork linkedVpcNetwork;

  @internal
  @override
  String get blockKey => 'linked_vpc_network';

  @internal
  @override
  Map<String, Object?> encode() => {
    'linked_vpc_network': linkedVpcNetwork.encode(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'linked_vpc_network': TfArg.literal(linkedVpcNetwork.encode()),
  };
}

/// The [NetworkConnectivitySpokeAttachment.linkedVpnTunnels] choice: sets `linked_vpn_tunnels`.
final class NetworkConnectivitySpokeAttachmentLinkedVpnTunnels
    extends NetworkConnectivitySpokeAttachment {
  const NetworkConnectivitySpokeAttachmentLinkedVpnTunnels(
    this.linkedVpnTunnels,
  );

  final NetworkConnectivitySpokeLinkedVpnTunnels linkedVpnTunnels;

  @internal
  @override
  String get blockKey => 'linked_vpn_tunnels';

  @internal
  @override
  Map<String, Object?> encode() => {
    'linked_vpn_tunnels': linkedVpnTunnels.encode(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'linked_vpn_tunnels': TfArg.literal(linkedVpnTunnels.encode()),
  };
}

/// Typed helper for the `gateway` block of
/// `google_network_connectivity_spoke` (derived from provider schema).
@immutable
final class NetworkConnectivitySpokeGateway {
  const NetworkConnectivitySpokeGateway({
    required this.capacity,
    required this.ipRangeReservations,
  });

  final NetworkConnectivitySpokeCapacity capacity;

  final List<NetworkConnectivitySpokeIpRangeReservations> ipRangeReservations;

  @internal
  Map<String, Object?> encode() => {
    'capacity': capacity.toTfJson(),
    'ip_range_reservations': [for (final e in ipRangeReservations) e.encode()],
  };
}

/// `capacity` — derived from the provider schema description.
extension type const NetworkConnectivitySpokeCapacity._(TfArg<String> _)
    implements TfArg<String> {
  NetworkConnectivitySpokeCapacity.variable(String name)
    : this._(TfArg.variable(name));
  NetworkConnectivitySpokeCapacity.expression(String template)
    : this._(TfArg.expression(template));
  const NetworkConnectivitySpokeCapacity.arg(TfArg<String> arg) : this._(arg);

  static const capacity1Gbps = NetworkConnectivitySpokeCapacity._(
    TfArgLiteral('CAPACITY_1_GBPS'),
  );
  static const capacity10Gbps = NetworkConnectivitySpokeCapacity._(
    TfArgLiteral('CAPACITY_10_GBPS'),
  );
  static const capacity100Gbps = NetworkConnectivitySpokeCapacity._(
    TfArgLiteral('CAPACITY_100_GBPS'),
  );

  static const List<NetworkConnectivitySpokeCapacity> values = [
    capacity1Gbps,
    capacity10Gbps,
    capacity100Gbps,
  ];
}

/// Typed helper for the `gateway.ip_range_reservations` block of
/// `google_network_connectivity_spoke` (derived from provider schema).
@immutable
final class NetworkConnectivitySpokeIpRangeReservations {
  const NetworkConnectivitySpokeIpRangeReservations({required this.ipRange});

  final TfArg<String> ipRange;

  @internal
  Map<String, Object?> encode() => {'ip_range': ipRange.toTfJson()};
}

/// Typed helper for the `linked_interconnect_attachments` block of
/// `google_network_connectivity_spoke` (derived from provider schema).
@immutable
final class NetworkConnectivitySpokeLinkedInterconnectAttachments {
  const NetworkConnectivitySpokeLinkedInterconnectAttachments({
    this.excludeExportRanges,
    this.excludeImportRanges,
    this.includeExportRanges,
    this.includeImportRanges,
    required this.siteToSiteDataTransfer,
    required this.uris,
  });

  final TfArg<List<String>>? excludeExportRanges;

  final TfArg<List<String>>? excludeImportRanges;

  final TfArg<List<String>>? includeExportRanges;

  final TfArg<List<String>>? includeImportRanges;

  final TfArg<bool> siteToSiteDataTransfer;

  final TfArg<List<RefTo<GoogleComputeInterconnectAttachment>>> uris;

  @internal
  Map<String, Object?> encode() => {
    'exclude_export_ranges': ?excludeExportRanges?.toTfJson(),
    'exclude_import_ranges': ?excludeImportRanges?.toTfJson(),
    'include_export_ranges': ?includeExportRanges?.toTfJson(),
    'include_import_ranges': ?includeImportRanges?.toTfJson(),
    'site_to_site_data_transfer': siteToSiteDataTransfer.toTfJson(),
    'uris': uris.encodeAs('self_link').toTfJson(),
  };
}

/// Typed helper for the `linked_producer_vpc_network` block of
/// `google_network_connectivity_spoke` (derived from provider schema).
@immutable
final class NetworkConnectivitySpokeLinkedProducerVpcNetwork {
  const NetworkConnectivitySpokeLinkedProducerVpcNetwork({
    this.excludeExportRanges,
    this.includeExportRanges,
    required this.network,
    required this.peering,
  });

  final TfArg<List<String>>? excludeExportRanges;

  final TfArg<List<String>>? includeExportRanges;

  final RefTo<GoogleComputeNetwork> network;

  final TfArg<String> peering;

  @internal
  Map<String, Object?> encode() => {
    'exclude_export_ranges': ?excludeExportRanges?.toTfJson(),
    'include_export_ranges': ?includeExportRanges?.toTfJson(),
    'network': network.encodeAs('id').toTfJson(),
    'peering': peering.toTfJson(),
  };
}

/// Typed helper for the `linked_router_appliance_instances` block of
/// `google_network_connectivity_spoke` (derived from provider schema).
@immutable
final class NetworkConnectivitySpokeLinkedRouterApplianceInstances {
  const NetworkConnectivitySpokeLinkedRouterApplianceInstances({
    this.excludeExportRanges,
    this.excludeImportRanges,
    this.includeExportRanges,
    this.includeImportRanges,
    required this.siteToSiteDataTransfer,
    required this.instances,
  });

  final TfArg<List<String>>? excludeExportRanges;

  final TfArg<List<String>>? excludeImportRanges;

  final TfArg<List<String>>? includeExportRanges;

  final TfArg<List<String>>? includeImportRanges;

  final TfArg<bool> siteToSiteDataTransfer;

  final List<NetworkConnectivitySpokeInstances> instances;

  @internal
  Map<String, Object?> encode() => {
    'exclude_export_ranges': ?excludeExportRanges?.toTfJson(),
    'exclude_import_ranges': ?excludeImportRanges?.toTfJson(),
    'include_export_ranges': ?includeExportRanges?.toTfJson(),
    'include_import_ranges': ?includeImportRanges?.toTfJson(),
    'site_to_site_data_transfer': siteToSiteDataTransfer.toTfJson(),
    'instances': [for (final e in instances) e.encode()],
  };
}

/// Typed helper for the `linked_router_appliance_instances.instances` block of
/// `google_network_connectivity_spoke` (derived from provider schema).
@immutable
final class NetworkConnectivitySpokeInstances {
  const NetworkConnectivitySpokeInstances({
    required this.ipAddress,
    required this.virtualMachine,
  });

  final TfArg<String> ipAddress;

  final RefTo<GoogleComputeInstance> virtualMachine;

  @internal
  Map<String, Object?> encode() => {
    'ip_address': ipAddress.toTfJson(),
    'virtual_machine': virtualMachine.encodeAs('self_link').toTfJson(),
  };
}

/// Typed helper for the `linked_vpc_network` block of
/// `google_network_connectivity_spoke` (derived from provider schema).
@immutable
final class NetworkConnectivitySpokeLinkedVpcNetwork {
  const NetworkConnectivitySpokeLinkedVpcNetwork({
    this.excludeExportRanges,
    this.includeExportRanges,
    required this.uri,
  });

  final TfArg<List<String>>? excludeExportRanges;

  final TfArg<List<String>>? includeExportRanges;

  final RefTo<GoogleComputeNetwork> uri;

  @internal
  Map<String, Object?> encode() => {
    'exclude_export_ranges': ?excludeExportRanges?.toTfJson(),
    'include_export_ranges': ?includeExportRanges?.toTfJson(),
    'uri': uri.encodeAs('id').toTfJson(),
  };
}

/// Typed helper for the `linked_vpn_tunnels` block of
/// `google_network_connectivity_spoke` (derived from provider schema).
@immutable
final class NetworkConnectivitySpokeLinkedVpnTunnels {
  const NetworkConnectivitySpokeLinkedVpnTunnels({
    this.excludeExportRanges,
    this.excludeImportRanges,
    this.includeExportRanges,
    this.includeImportRanges,
    required this.siteToSiteDataTransfer,
    required this.uris,
  });

  final TfArg<List<String>>? excludeExportRanges;

  final TfArg<List<String>>? excludeImportRanges;

  final TfArg<List<String>>? includeExportRanges;

  final TfArg<List<String>>? includeImportRanges;

  final TfArg<bool> siteToSiteDataTransfer;

  final TfArg<List<RefTo<GoogleComputeVpnTunnel>>> uris;

  @internal
  Map<String, Object?> encode() => {
    'exclude_export_ranges': ?excludeExportRanges?.toTfJson(),
    'exclude_import_ranges': ?excludeImportRanges?.toTfJson(),
    'include_export_ranges': ?includeExportRanges?.toTfJson(),
    'include_import_ranges': ?includeImportRanges?.toTfJson(),
    'site_to_site_data_transfer': siteToSiteDataTransfer.toTfJson(),
    'uris': uris.encodeAs('self_link').toTfJson(),
  };
}

/// Factory wrapper for `google_network_connectivity_spoke`.
///
/// The NetworkConnectivity Spoke resource
///
/// Network Connectivity Center **spoke** attached to a
/// [GoogleNetworkConnectivityHub]. Provide exactly one [attachment]
/// variant (VPC, VPN tunnels, interconnect, router appliance, producer VPC,
/// or NCC gateway).
///
/// Example (VPC spoke):
/// ```dart
/// final hub = add(GoogleNetworkConnectivityHub('hub'));
/// final vpc = add(GoogleComputeNetwork('vpc', name: .literal('vpc')));
/// GoogleNetworkConnectivitySpoke(
///   'vpc_spoke',
///   name: .literal('vpc-spoke'),
///   location: .literal('global'),
///   hub: hub.ref,
///   attachment: .linkedVpcNetwork(
///     .new(uri: vpc.ref),
///   ),
/// );
/// ```
final class GoogleNetworkConnectivitySpoke extends Resource {
  GoogleNetworkConnectivitySpoke(
    super.localName, {
    required TfArg<String> name,
    required TfArg<String> location,
    required RefTo<GoogleNetworkConnectivityHub> hub,
    required NetworkConnectivitySpokeAttachment attachment,
    RefTo<GoogleNetworkConnectivityGroup>? group,
    TfArg<String>? description,
    TfArg<Map<String, String>>? labels,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'location': location,
           'hub': hub.encodeAs('id'),
           ...attachment.argMap,
           'group': ?group?.encodeAs('id'),
           'description': ?description,
           'labels': ?labels,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_network_connectivity_spoke';

  @override
  Set<String> get sensitiveFields => _googleNetworkConnectivitySpokeSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleNetworkConnectivitySpoke>`.
  RefTo<GoogleNetworkConnectivitySpoke> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `reasons` attribute.
  TfRef<List<Map<String, Object?>>> get reasons =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'reasons');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `unique_id` attribute.
  TfRef<String> get uniqueId => TfRef.attribute<String>(this, 'unique_id');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `group` attribute.
  TfRef<String> get group => TfRef.attribute<String>(this, 'group');

  /// Reference to `hub` attribute.
  TfRef<String> get hub => TfRef.attribute<String>(this, 'hub');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
