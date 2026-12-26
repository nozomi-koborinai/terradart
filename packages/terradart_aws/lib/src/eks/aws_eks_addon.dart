// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../eks/aws_eks_cluster.dart' show AwsEksCluster;
import '../iam/aws_iam_role.dart' show AwsIamRole;

/// Sensitive field paths for `aws_eks_addon`.
const Set<String> _awsEksAddonSensitive = <String>{};

/// Eks Addon Resolve Conflicts On enum for `resolve_conflicts_on_create`.
extension type const EksAddonResolveConflictsOnCreate._(TfArg<String> _)
    implements TfArg<String> {
  EksAddonResolveConflictsOnCreate.variable(String name)
    : this._(TfArg.variable(name));
  EksAddonResolveConflictsOnCreate.expression(String template)
    : this._(TfArg.expression(template));
  const EksAddonResolveConflictsOnCreate.arg(TfArg<String> arg) : this._(arg);

  static const none = EksAddonResolveConflictsOnCreate._(TfArgLiteral('NONE'));
  static const overwrite = EksAddonResolveConflictsOnCreate._(
    TfArgLiteral('OVERWRITE'),
  );

  static const List<EksAddonResolveConflictsOnCreate> values = [
    none,
    overwrite,
  ];
}

/// Eks Addon Resolve Conflicts On enum for `resolve_conflicts_on_update`.
extension type const EksAddonResolveConflictsOnUpdate._(TfArg<String> _)
    implements TfArg<String> {
  EksAddonResolveConflictsOnUpdate.variable(String name)
    : this._(TfArg.variable(name));
  EksAddonResolveConflictsOnUpdate.expression(String template)
    : this._(TfArg.expression(template));
  const EksAddonResolveConflictsOnUpdate.arg(TfArg<String> arg) : this._(arg);

  static const overwrite = EksAddonResolveConflictsOnUpdate._(
    TfArgLiteral('OVERWRITE'),
  );
  static const none = EksAddonResolveConflictsOnUpdate._(TfArgLiteral('NONE'));
  static const preserve = EksAddonResolveConflictsOnUpdate._(
    TfArgLiteral('PRESERVE'),
  );

  static const List<EksAddonResolveConflictsOnUpdate> values = [
    overwrite,
    none,
    preserve,
  ];
}

/// Typed helper for the `namespace_config` block of
/// `aws_eks_addon` (derived from provider schema).
@immutable
final class EksAddonNamespaceConfig {
  const EksAddonNamespaceConfig({this.namespace});

  final TfArg<String>? namespace;

  @internal
  Map<String, Object?> encode() => {'namespace': ?namespace?.toTfJson()};
}

/// Typed helper for the `pod_identity_association` block of
/// `aws_eks_addon` (derived from provider schema).
@immutable
final class EksAddonPodIdentityAssociation {
  const EksAddonPodIdentityAssociation({
    required this.roleArn,
    required this.serviceAccount,
  });

  final RefTo<AwsIamRole> roleArn;

  final TfArg<String> serviceAccount;

  @internal
  Map<String, Object?> encode() => {
    'role_arn': roleArn.encodeAs('arn').toTfJson(),
    'service_account': serviceAccount.toTfJson(),
  };
}

/// Factory wrapper for `aws_eks_addon`.
final class AwsEksAddon extends Resource {
  AwsEksAddon(
    super.localName, {
    required TfArg<String> addonName,
    TfArg<String>? addonVersion,
    required RefTo<AwsEksCluster> clusterName,
    TfArg<String>? configurationValues,
    TfArg<bool>? preserve,
    TfArg<String>? region,
    EksAddonResolveConflictsOnCreate? resolveConflictsOnCreate,
    EksAddonResolveConflictsOnUpdate? resolveConflictsOnUpdate,
    RefTo<AwsIamRole>? serviceAccountRoleArn,
    TfArg<Map<String, String>>? tags,
    EksAddonNamespaceConfig? namespaceConfig,
    List<EksAddonPodIdentityAssociation>? podIdentityAssociation,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'addon_name': addonName,
           'addon_version': ?addonVersion,
           'cluster_name': clusterName.encodeAs('name'),
           'configuration_values': ?configurationValues,
           'preserve': ?preserve,
           'region': ?region,
           'resolve_conflicts_on_create': ?resolveConflictsOnCreate,
           'resolve_conflicts_on_update': ?resolveConflictsOnUpdate,
           'service_account_role_arn': ?serviceAccountRoleArn?.encodeAs('arn'),
           'tags': ?tags,
           if (namespaceConfig != null)
             'namespace_config': TfArg.literal(namespaceConfig.encode()),
           if (podIdentityAssociation != null)
             'pod_identity_association': TfArg.literal([
               for (final e in podIdentityAssociation) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_eks_addon';

  @override
  Set<String> get sensitiveFields => _awsEksAddonSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsEksAddon>`.
  RefTo<AwsEksAddon> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `modified_at` attribute.
  TfRef<String> get modifiedAt => TfRef.attribute<String>(this, 'modified_at');

  /// Reference to `addon_name` attribute.
  TfRef<String> get addonName => TfRef.attribute<String>(this, 'addon_name');

  /// Reference to `addon_version` attribute.
  TfRef<String> get addonVersion =>
      TfRef.attribute<String>(this, 'addon_version');

  /// Reference to `cluster_name` attribute.
  TfRef<String> get clusterName =>
      TfRef.attribute<String>(this, 'cluster_name');

  /// Reference to `configuration_values` attribute.
  TfRef<String> get configurationValues =>
      TfRef.attribute<String>(this, 'configuration_values');

  /// Reference to `preserve` attribute.
  TfRef<bool> get preserve => TfRef.attribute<bool>(this, 'preserve');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `resolve_conflicts_on_create` attribute.
  TfRef<String> get resolveConflictsOnCreate =>
      TfRef.attribute<String>(this, 'resolve_conflicts_on_create');

  /// Reference to `resolve_conflicts_on_update` attribute.
  TfRef<String> get resolveConflictsOnUpdate =>
      TfRef.attribute<String>(this, 'resolve_conflicts_on_update');

  /// Reference to `service_account_role_arn` attribute.
  TfRef<String> get serviceAccountRoleArn =>
      TfRef.attribute<String>(this, 'service_account_role_arn');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
