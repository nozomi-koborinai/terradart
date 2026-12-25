// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_network.dart' show GoogleComputeNetwork;
import '../compute/google_compute_subnetwork.dart' show GoogleComputeSubnetwork;

/// Sensitive field paths for `google_vpc_access_connector`.
const Set<String> _googleVpcAccessConnectorSensitive = <String>{};

/// `subnet` block — pin the connector to an existing subnetwork instead of
/// allocating a dedicated `/28` via [GoogleVpcAccessConnector.ipCidrRange].
@immutable
class VpcAccessConnectorSubnet {
  const VpcAccessConnectorSubnet({this.name, this.projectId});

  /// The subnetwork, by its bare name (not the full self_link).
  final RefTo<GoogleComputeSubnetwork>? name;

  /// Host project when the subnet lives in a Shared VPC host project.
  final TfArg<String>? projectId;

  @internal
  Map<String, Object?> encode() => {
    if (name != null) 'name': name!.encodeAs('name').toTfJson(),
    if (projectId != null) 'project_id': projectId!.toTfJson(),
  };
}

/// At most one of `min_throughput`, `min_instances` on `google_vpc_access_connector`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.minThroughput(...)`.
sealed class VpcAccessConnectorMinCapacity {
  const VpcAccessConnectorMinCapacity();

  /// Sets `min_throughput`.
  const factory VpcAccessConnectorMinCapacity.minThroughput(
    TfArg<num> minThroughput,
  ) = VpcAccessConnectorMinCapacityMinThroughput;

  /// Sets `min_instances`.
  const factory VpcAccessConnectorMinCapacity.minInstances(
    TfArg<num> minInstances,
  ) = VpcAccessConnectorMinCapacityMinInstances;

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

/// The [VpcAccessConnectorMinCapacity.minThroughput] choice: sets `min_throughput`.
final class VpcAccessConnectorMinCapacityMinThroughput
    extends VpcAccessConnectorMinCapacity {
  const VpcAccessConnectorMinCapacityMinThroughput(this.minThroughput);

  final TfArg<num> minThroughput;

  @internal
  @override
  String get blockKey => 'min_throughput';

  @internal
  @override
  Map<String, Object?> encode() => {'min_throughput': minThroughput.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'min_throughput': minThroughput};
}

/// The [VpcAccessConnectorMinCapacity.minInstances] choice: sets `min_instances`.
final class VpcAccessConnectorMinCapacityMinInstances
    extends VpcAccessConnectorMinCapacity {
  const VpcAccessConnectorMinCapacityMinInstances(this.minInstances);

  final TfArg<num> minInstances;

  @internal
  @override
  String get blockKey => 'min_instances';

  @internal
  @override
  Map<String, Object?> encode() => {'min_instances': minInstances.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'min_instances': minInstances};
}

/// At most one of `max_instances`, `max_throughput` on `google_vpc_access_connector`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.maxInstances(...)`.
sealed class VpcAccessConnectorMaxCapacity {
  const VpcAccessConnectorMaxCapacity();

  /// Sets `max_instances`.
  const factory VpcAccessConnectorMaxCapacity.maxInstances(
    TfArg<num> maxInstances,
  ) = VpcAccessConnectorMaxCapacityMaxInstances;

  /// Sets `max_throughput`.
  const factory VpcAccessConnectorMaxCapacity.maxThroughput(
    TfArg<num> maxThroughput,
  ) = VpcAccessConnectorMaxCapacityMaxThroughput;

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

/// The [VpcAccessConnectorMaxCapacity.maxInstances] choice: sets `max_instances`.
final class VpcAccessConnectorMaxCapacityMaxInstances
    extends VpcAccessConnectorMaxCapacity {
  const VpcAccessConnectorMaxCapacityMaxInstances(this.maxInstances);

  final TfArg<num> maxInstances;

  @internal
  @override
  String get blockKey => 'max_instances';

  @internal
  @override
  Map<String, Object?> encode() => {'max_instances': maxInstances.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'max_instances': maxInstances};
}

/// The [VpcAccessConnectorMaxCapacity.maxThroughput] choice: sets `max_throughput`.
final class VpcAccessConnectorMaxCapacityMaxThroughput
    extends VpcAccessConnectorMaxCapacity {
  const VpcAccessConnectorMaxCapacityMaxThroughput(this.maxThroughput);

  final TfArg<num> maxThroughput;

  @internal
  @override
  String get blockKey => 'max_throughput';

  @internal
  @override
  Map<String, Object?> encode() => {'max_throughput': maxThroughput.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'max_throughput': maxThroughput};
}

/// Factory wrapper for `google_vpc_access_connector`.
///
/// Serverless VPC Access connector resource.
///
/// Serverless VPC Access connector — a managed proxy that lets Cloud Run,
/// Cloud Functions, and App Engine reach resources on a VPC (private IPs,
/// Memorystore, Cloud SQL private IP, etc.) without public endpoints.
///
/// Two placement modes (mutually exclusive at the provider level):
///
/// 1. **Dedicated CIDR** — set [ipCidrRange] (a `/28` RFC 4632 range) and
///    [network] (VPC name or self_link). GCP creates a connector subnet.
/// 2. **Existing subnet** — set [subnet] ([VpcAccessConnectorSubnet]) with
///    the subnetwork's `ref` (and optional host [projectId] for Shared VPC).
///
/// Downstream serverless resources reference the connector's [selfLink]
/// (full `projects/.../locations/.../connectors/...` path). For example,
/// [GoogleCloudRunV2Service] accepts it on
/// `template.vpcAccess.connector` via [CloudRunV2ServiceVpcAccess].
///
/// Required identity:
/// - [localName]: Terraform local name (the address segment after
///   `google_vpc_access_connector.`).
/// - [name]: connector ID (max 25 characters).
///
/// Example (CIDR mode — see also `cloud_run_quickstart`):
/// ```dart
/// final connector = GoogleVpcAccessConnector(
///   'run_vpc',
///   name: TfArg.literal('run-vpc'),
///   region: TfArg.literal('asia-northeast1'),
///   ipCidrRange: TfArg.literal('10.8.0.0/28'),
///   network: .literal('default'),
/// );
/// ```
final class GoogleVpcAccessConnector extends Resource {
  GoogleVpcAccessConnector(
    super.localName, {
    required TfArg<String> name,
    TfArg<String>? region,
    TfArg<String>? ipCidrRange,
    RefTo<GoogleComputeNetwork>? network,
    VpcAccessConnectorSubnet? subnet,
    TfArg<String>? machineType,
    VpcAccessConnectorMinCapacity? minCapacity,
    VpcAccessConnectorMaxCapacity? maxCapacity,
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
           'region': ?region,
           'ip_cidr_range': ?ipCidrRange,
           'network': ?network?.encodeAs('id'),
           if (subnet != null) 'subnet': TfArg.literal([subnet.encode()]),
           'machine_type': ?machineType,
           ...?minCapacity?.argMap,
           ...?maxCapacity?.argMap,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_vpc_access_connector';

  @override
  Set<String> get sensitiveFields => _googleVpcAccessConnectorSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleVpcAccessConnector>`.
  RefTo<GoogleVpcAccessConnector> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `connected_projects` attribute.
  TfRef<List<String>> get connectedProjects =>
      TfRef.attribute<List<String>>(this, 'connected_projects');

  /// Reference to `self_link` attribute.
  TfRef<String> get selfLink => TfRef.attribute<String>(this, 'self_link');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `ip_cidr_range` attribute.
  TfRef<String> get ipCidrRange =>
      TfRef.attribute<String>(this, 'ip_cidr_range');

  /// Reference to `machine_type` attribute.
  TfRef<String> get machineType =>
      TfRef.attribute<String>(this, 'machine_type');

  /// Reference to `max_instances` attribute.
  TfRef<num> get maxInstances => TfRef.attribute<num>(this, 'max_instances');

  /// Reference to `max_throughput` attribute.
  TfRef<num> get maxThroughput => TfRef.attribute<num>(this, 'max_throughput');

  /// Reference to `min_instances` attribute.
  TfRef<num> get minInstances => TfRef.attribute<num>(this, 'min_instances');

  /// Reference to `min_throughput` attribute.
  TfRef<num> get minThroughput => TfRef.attribute<num>(this, 'min_throughput');

  /// Reference to `network` attribute.
  TfRef<String> get network => TfRef.attribute<String>(this, 'network');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
