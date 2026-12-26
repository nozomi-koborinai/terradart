// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../kubernetes/azurerm_kubernetes_cluster.dart'
    show AzurermKubernetesCluster;
import '../kubernetes/azurerm_kubernetes_fleet_manager.dart'
    show AzurermKubernetesFleetManager;

/// Sensitive field paths for `azurerm_kubernetes_fleet_member`.
const Set<String> _azurermKubernetesFleetMemberSensitive = <String>{};

/// Factory wrapper for `azurerm_kubernetes_fleet_member`.
final class AzurermKubernetesFleetMember extends Resource {
  AzurermKubernetesFleetMember(
    super.localName, {
    TfArg<String>? group,
    required RefTo<AzurermKubernetesCluster> kubernetesClusterId,
    required RefTo<AzurermKubernetesFleetManager> kubernetesFleetId,
    required TfArg<String> name,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'group': ?group,
           'kubernetes_cluster_id': kubernetesClusterId.encodeAs('id'),
           'kubernetes_fleet_id': kubernetesFleetId.encodeAs('id'),
           'name': name,
         },
       );

  static const String tfType = 'azurerm_kubernetes_fleet_member';

  @override
  Set<String> get sensitiveFields => _azurermKubernetesFleetMemberSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermKubernetesFleetMember>`.
  RefTo<AzurermKubernetesFleetMember> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `group` attribute.
  TfRef<String> get group => TfRef.attribute<String>(this, 'group');

  /// Reference to `kubernetes_cluster_id` attribute.
  TfRef<String> get kubernetesClusterId =>
      TfRef.attribute<String>(this, 'kubernetes_cluster_id');

  /// Reference to `kubernetes_fleet_id` attribute.
  TfRef<String> get kubernetesFleetId =>
      TfRef.attribute<String>(this, 'kubernetes_fleet_id');
}
