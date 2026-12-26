// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../kubernetes/azurerm_kubernetes_cluster.dart'
    show AzurermKubernetesCluster;

/// Sensitive field paths for `azurerm_kubernetes_cluster_trusted_access_role_binding`.
const Set<String> _azurermKubernetesClusterTrustedAccessRoleBindingSensitive =
    <String>{};

/// Factory wrapper for `azurerm_kubernetes_cluster_trusted_access_role_binding`.
final class AzurermKubernetesClusterTrustedAccessRoleBinding extends Resource {
  AzurermKubernetesClusterTrustedAccessRoleBinding(
    super.localName, {
    required RefTo<AzurermKubernetesCluster> kubernetesClusterId,
    required TfArg<String> name,
    required TfArg<List<String>> roles,
    required TfArg<String> sourceResourceId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'kubernetes_cluster_id': kubernetesClusterId.encodeAs('id'),
           'name': name,
           'roles': roles,
           'source_resource_id': sourceResourceId,
         },
       );

  static const String tfType =
      'azurerm_kubernetes_cluster_trusted_access_role_binding';

  @override
  Set<String> get sensitiveFields =>
      _azurermKubernetesClusterTrustedAccessRoleBindingSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermKubernetesClusterTrustedAccessRoleBinding>`.
  RefTo<AzurermKubernetesClusterTrustedAccessRoleBinding> get ref =>
      RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `kubernetes_cluster_id` attribute.
  TfRef<String> get kubernetesClusterId =>
      TfRef.attribute<String>(this, 'kubernetes_cluster_id');

  /// Reference to `roles` attribute.
  TfRef<List<String>> get roles => TfRef.attribute<List<String>>(this, 'roles');

  /// Reference to `source_resource_id` attribute.
  TfRef<String> get sourceResourceId =>
      TfRef.attribute<String>(this, 'source_resource_id');
}
