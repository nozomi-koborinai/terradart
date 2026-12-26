// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../iam/aws_iam_group_policy.dart' show AwsIamGroupPolicy;

/// Sensitive field paths for `aws_iam_group_policies_exclusive`.
const Set<String> _awsIamGroupPoliciesExclusiveSensitive = <String>{};

/// Factory wrapper for `aws_iam_group_policies_exclusive`.
final class AwsIamGroupPoliciesExclusive extends Resource {
  AwsIamGroupPoliciesExclusive(
    super.localName, {
    required TfArg<String> groupName,
    required TfArg<List<RefTo<AwsIamGroupPolicy>>> policyNames,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'group_name': groupName,
           'policy_names': policyNames.encodeAs('name'),
         },
       );

  static const String tfType = 'aws_iam_group_policies_exclusive';

  @override
  Set<String> get sensitiveFields => _awsIamGroupPoliciesExclusiveSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsIamGroupPoliciesExclusive>`.
  RefTo<AwsIamGroupPoliciesExclusive> get ref => RefTo.of(this);

  /// Reference to `group_name` attribute.
  TfRef<String> get groupName => TfRef.attribute<String>(this, 'group_name');

  /// Reference to `policy_names` attribute.
  TfRef<List<String>> get policyNames =>
      TfRef.attribute<List<String>>(this, 'policy_names');
}
