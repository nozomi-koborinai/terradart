// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../securityhub/aws_securityhub_configuration_policy.dart'
    show AwsSecurityhubConfigurationPolicy;

/// Sensitive field paths for `aws_securityhub_configuration_policy_association`.
const Set<String> _awsSecurityhubConfigurationPolicyAssociationSensitive =
    <String>{};

/// Factory wrapper for `aws_securityhub_configuration_policy_association`.
final class AwsSecurityhubConfigurationPolicyAssociation extends Resource {
  AwsSecurityhubConfigurationPolicyAssociation(
    super.localName, {
    required RefTo<AwsSecurityhubConfigurationPolicy> policyId,
    TfArg<String>? region,
    required TfArg<String> targetId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'policy_id': policyId.encodeAs('id'),
           'region': ?region,
           'target_id': targetId,
         },
       );

  static const String tfType =
      'aws_securityhub_configuration_policy_association';

  @override
  Set<String> get sensitiveFields =>
      _awsSecurityhubConfigurationPolicyAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsSecurityhubConfigurationPolicyAssociation>`.
  RefTo<AwsSecurityhubConfigurationPolicyAssociation> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `policy_id` attribute.
  TfRef<String> get policyId => TfRef.attribute<String>(this, 'policy_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `target_id` attribute.
  TfRef<String> get targetId => TfRef.attribute<String>(this, 'target_id');
}
