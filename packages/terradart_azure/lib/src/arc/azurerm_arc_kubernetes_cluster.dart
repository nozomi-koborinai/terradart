// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_arc_kubernetes_cluster`.
const Set<String> _azurermArcKubernetesClusterSensitive = <String>{};

/// Typed helper for the `identity` block of
/// `azurerm_arc_kubernetes_cluster` (derived from provider schema).
@immutable
final class ArcKubernetesClusterIdentity {
  const ArcKubernetesClusterIdentity({required this.type});

  final ArcKubernetesClusterType type;

  @internal
  Map<String, Object?> encode() => {'type': type.toTfJson()};
}

/// `type` — derived from the provider schema description.
extension type const ArcKubernetesClusterType._(TfArg<String> _)
    implements TfArg<String> {
  ArcKubernetesClusterType.variable(String name) : this._(TfArg.variable(name));
  ArcKubernetesClusterType.expression(String template)
    : this._(TfArg.expression(template));
  const ArcKubernetesClusterType.arg(TfArg<String> arg) : this._(arg);

  static const systemAssigned = ArcKubernetesClusterType._(
    TfArgLiteral('SystemAssigned'),
  );

  static const List<ArcKubernetesClusterType> values = [systemAssigned];
}

/// Factory wrapper for `azurerm_arc_kubernetes_cluster`.
///
/// Manages an Arc Kubernetes Cluster.
final class AzurermArcKubernetesCluster extends Resource {
  AzurermArcKubernetesCluster(
    super.localName, {
    required TfArg<String> agentPublicKeyCertificate,
    required TfArg<String> location,
    required TfArg<String> name,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    TfArg<Map<String, String>>? tags,
    required ArcKubernetesClusterIdentity identity,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'agent_public_key_certificate': agentPublicKeyCertificate,
           'location': location,
           'name': name,
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'tags': ?tags,
           'identity': TfArg.literal(identity.encode()),
         },
       );

  static const String tfType = 'azurerm_arc_kubernetes_cluster';

  @override
  Set<String> get sensitiveFields => _azurermArcKubernetesClusterSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermArcKubernetesCluster>`.
  RefTo<AzurermArcKubernetesCluster> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `agent_version` attribute.
  TfRef<String> get agentVersion =>
      TfRef.attribute<String>(this, 'agent_version');

  /// Reference to `distribution` attribute.
  TfRef<String> get distribution =>
      TfRef.attribute<String>(this, 'distribution');

  /// Reference to `infrastructure` attribute.
  TfRef<String> get infrastructure =>
      TfRef.attribute<String>(this, 'infrastructure');

  /// Reference to `kubernetes_version` attribute.
  TfRef<String> get kubernetesVersion =>
      TfRef.attribute<String>(this, 'kubernetes_version');

  /// Reference to `offering` attribute.
  TfRef<String> get offering => TfRef.attribute<String>(this, 'offering');

  /// Reference to `total_core_count` attribute.
  TfRef<num> get totalCoreCount =>
      TfRef.attribute<num>(this, 'total_core_count');

  /// Reference to `total_node_count` attribute.
  TfRef<num> get totalNodeCount =>
      TfRef.attribute<num>(this, 'total_node_count');

  /// Reference to `agent_public_key_certificate` attribute.
  TfRef<String> get agentPublicKeyCertificate =>
      TfRef.attribute<String>(this, 'agent_public_key_certificate');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
