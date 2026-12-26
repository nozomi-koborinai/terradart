// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../dsql/aws_dsql_cluster.dart' show AwsDsqlCluster;

/// Sensitive field paths for `aws_dsql_cluster_policy`.
const Set<String> _awsDsqlClusterPolicySensitive = <String>{};

/// Factory wrapper for `aws_dsql_cluster_policy`.
final class AwsDsqlClusterPolicy extends Resource {
  AwsDsqlClusterPolicy(
    super.localName, {
    TfArg<bool>? bypassPolicyLockoutSafetyCheck,
    required RefTo<AwsDsqlCluster> identifier,
    required TfArg<String> policy,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'bypass_policy_lockout_safety_check':
               ?bypassPolicyLockoutSafetyCheck,
           'identifier': identifier.encodeAs('identifier'),
           'policy': policy,
           'region': ?region,
         },
       );

  static const String tfType = 'aws_dsql_cluster_policy';

  @override
  Set<String> get sensitiveFields => _awsDsqlClusterPolicySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsDsqlClusterPolicy>`.
  RefTo<AwsDsqlClusterPolicy> get ref => RefTo.of(this);

  /// Reference to `policy_version` attribute.
  TfRef<String> get policyVersion =>
      TfRef.attribute<String>(this, 'policy_version');

  /// Reference to `bypass_policy_lockout_safety_check` attribute.
  TfRef<bool> get bypassPolicyLockoutSafetyCheck =>
      TfRef.attribute<bool>(this, 'bypass_policy_lockout_safety_check');

  /// Reference to `identifier` attribute.
  TfRef<String> get identifier => TfRef.attribute<String>(this, 'identifier');

  /// Reference to `policy` attribute.
  TfRef<String> get policy => TfRef.attribute<String>(this, 'policy');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
