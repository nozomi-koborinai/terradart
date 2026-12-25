// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../managed/google_managed_kafka_cluster.dart'
    show GoogleManagedKafkaCluster;

/// Sensitive field paths for `google_managed_kafka_acl`.
const Set<String> _googleManagedKafkaAclSensitive = <String>{};

/// Typed helper for the `acl_entries` block of
/// `google_managed_kafka_acl` (derived from provider schema).
@immutable
final class ManagedKafkaAclEntries {
  const ManagedKafkaAclEntries({
    this.host,
    required this.operation,
    this.permissionType,
    required this.principal,
  });

  final TfArg<String>? host;

  final ManagedKafkaAclOperation operation;

  final ManagedKafkaAclPermissionType? permissionType;

  final TfArg<String> principal;

  @internal
  Map<String, Object?> encode() => {
    'host': ?host?.toTfJson(),
    'operation': operation.toTfJson(),
    'permission_type': ?permissionType?.toTfJson(),
    'principal': principal.toTfJson(),
  };
}

/// `operation` — derived from the provider schema description.
extension type const ManagedKafkaAclOperation._(TfArg<String> _)
    implements TfArg<String> {
  ManagedKafkaAclOperation.variable(String name) : this._(TfArg.variable(name));
  ManagedKafkaAclOperation.expression(String template)
    : this._(TfArg.expression(template));
  const ManagedKafkaAclOperation.arg(TfArg<String> arg) : this._(arg);

  static const all = ManagedKafkaAclOperation._(TfArgLiteral('ALL'));
  static const read = ManagedKafkaAclOperation._(TfArgLiteral('READ'));
  static const write = ManagedKafkaAclOperation._(TfArgLiteral('WRITE'));
  static const create = ManagedKafkaAclOperation._(TfArgLiteral('CREATE'));
  static const delete = ManagedKafkaAclOperation._(TfArgLiteral('DELETE'));
  static const alter = ManagedKafkaAclOperation._(TfArgLiteral('ALTER'));
  static const describe = ManagedKafkaAclOperation._(TfArgLiteral('DESCRIBE'));
  static const clusterAction = ManagedKafkaAclOperation._(
    TfArgLiteral('CLUSTER_ACTION'),
  );
  static const describeConfigs = ManagedKafkaAclOperation._(
    TfArgLiteral('DESCRIBE_CONFIGS'),
  );
  static const alterConfigs = ManagedKafkaAclOperation._(
    TfArgLiteral('ALTER_CONFIGS'),
  );
  static const idempotentWrite = ManagedKafkaAclOperation._(
    TfArgLiteral('IDEMPOTENT_WRITE'),
  );

  static const List<ManagedKafkaAclOperation> values = [
    all,
    read,
    write,
    create,
    delete,
    alter,
    describe,
    clusterAction,
    describeConfigs,
    alterConfigs,
    idempotentWrite,
  ];
}

/// `permission_type` — derived from the provider schema description.
extension type const ManagedKafkaAclPermissionType._(TfArg<String> _)
    implements TfArg<String> {
  ManagedKafkaAclPermissionType.variable(String name)
    : this._(TfArg.variable(name));
  ManagedKafkaAclPermissionType.expression(String template)
    : this._(TfArg.expression(template));
  const ManagedKafkaAclPermissionType.arg(TfArg<String> arg) : this._(arg);

  static const allow = ManagedKafkaAclPermissionType._(TfArgLiteral('ALLOW'));
  static const deny = ManagedKafkaAclPermissionType._(TfArgLiteral('DENY'));

  static const List<ManagedKafkaAclPermissionType> values = [allow, deny];
}

/// Factory wrapper for `google_managed_kafka_acl`.
///
/// A Managed Service for Apache Kafka ACL. Apache Kafka is a trademark owned by
/// the Apache Software Foundation.
///
/// Kafka **ACL** entry set on a [GoogleManagedKafkaCluster].
///
/// **Cost:** no separate Cloud Billing Catalog SKU — ACL metadata on the
/// parent cluster. Covered by `managed_kafka_quickstart`.
///
/// [aclId] encodes the resource pattern (see provider docs). Provide at
/// least one [aclEntries] principal/operation.
///
/// Example:
/// ```dart
/// final vpc = add(GoogleComputeNetwork('vpc', name: .literal('vpc')));
/// final subnet = add(GoogleComputeSubnetwork(
///   'subnet',
///   name: .literal('subnet'),
///   network: vpc.ref,
/// ));
/// final cluster = add(GoogleManagedKafkaCluster(
///   'cluster',
///   clusterId: .literal('cluster'),
///   location: .literal('us-central1'),
///   capacityConfig: ManagedKafkaClusterCapacityConfig(
///     memoryBytes: .literal('3221225472'),
///     vcpuCount: .literal('3'),
///   ),
///   gcpConfig: ManagedKafkaClusterGcpConfig(
///     accessConfig: ManagedKafkaClusterAccessConfig(
///       networkConfigs: [
///         ManagedKafkaClusterNetworkConfigs(subnet: subnet.ref),
///       ],
///     ),
///   ),
/// ));
/// GoogleManagedKafkaAcl(
///   'eventsAcl',
///   aclId: TfArg.literal('topic/events'),
///   cluster: cluster.ref,
///   location: TfArg.literal('us-central1'),
///   aclEntries: [
///     ManagedKafkaAclEntries(
///       principal: TfArg.literal('User:sa@proj.iam.gserviceaccount.com'),
///       operation: .all,
///       permissionType: .allow,
///     ),
///   ],
/// );
/// ```
final class GoogleManagedKafkaAcl extends Resource {
  GoogleManagedKafkaAcl(
    super.localName, {
    required TfArg<String> aclId,
    required RefTo<GoogleManagedKafkaCluster> cluster,
    required TfArg<String> location,
    required List<ManagedKafkaAclEntries> aclEntries,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'acl_id': aclId,
           'cluster': cluster.encodeAs('cluster_id'),
           'location': location,
           'acl_entries': TfArg.literal([
             for (final e in aclEntries) e.encode(),
           ]),
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_managed_kafka_acl';

  @override
  Set<String> get sensitiveFields => _googleManagedKafkaAclSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleManagedKafkaAcl>`.
  RefTo<GoogleManagedKafkaAcl> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `pattern_type` attribute.
  TfRef<String> get patternType =>
      TfRef.attribute<String>(this, 'pattern_type');

  /// Reference to `resource_name` attribute.
  TfRef<String> get resourceName =>
      TfRef.attribute<String>(this, 'resource_name');

  /// Reference to `resource_type` attribute.
  TfRef<String> get resourceType =>
      TfRef.attribute<String>(this, 'resource_type');

  /// Reference to `acl_id` attribute.
  TfRef<String> get aclId => TfRef.attribute<String>(this, 'acl_id');

  /// Reference to `cluster` attribute.
  TfRef<String> get cluster => TfRef.attribute<String>(this, 'cluster');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
