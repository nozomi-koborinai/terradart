// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../elb/aws_load_balancer_policy.dart' show AwsLoadBalancerPolicy;

/// Sensitive field paths for `aws_load_balancer_backend_server_policy`.
const Set<String> _awsLoadBalancerBackendServerPolicySensitive = <String>{};

/// Factory wrapper for `aws_load_balancer_backend_server_policy`.
final class AwsLoadBalancerBackendServerPolicy extends Resource {
  AwsLoadBalancerBackendServerPolicy(
    super.localName, {
    required TfArg<num> instancePort,
    required TfArg<String> loadBalancerName,
    TfArg<List<RefTo<AwsLoadBalancerPolicy>>>? policyNames,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'instance_port': instancePort,
           'load_balancer_name': loadBalancerName,
           'policy_names': ?policyNames?.encodeAs('policy_name'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_load_balancer_backend_server_policy';

  @override
  Set<String> get sensitiveFields =>
      _awsLoadBalancerBackendServerPolicySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsLoadBalancerBackendServerPolicy>`.
  RefTo<AwsLoadBalancerBackendServerPolicy> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `instance_port` attribute.
  TfRef<num> get instancePort => TfRef.attribute<num>(this, 'instance_port');

  /// Reference to `load_balancer_name` attribute.
  TfRef<String> get loadBalancerName =>
      TfRef.attribute<String>(this, 'load_balancer_name');

  /// Reference to `policy_names` attribute.
  TfRef<List<String>> get policyNames =>
      TfRef.attribute<List<String>>(this, 'policy_names');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
