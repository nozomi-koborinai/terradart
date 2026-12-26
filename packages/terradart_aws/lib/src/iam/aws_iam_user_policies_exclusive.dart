// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../iam/aws_iam_user_policy.dart' show AwsIamUserPolicy;

/// Sensitive field paths for `aws_iam_user_policies_exclusive`.
const Set<String> _awsIamUserPoliciesExclusiveSensitive = <String>{};

/// Factory wrapper for `aws_iam_user_policies_exclusive`.
final class AwsIamUserPoliciesExclusive extends Resource {
  AwsIamUserPoliciesExclusive(
    super.localName, {
    required TfArg<List<RefTo<AwsIamUserPolicy>>> policyNames,
    required TfArg<String> userName,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'policy_names': policyNames.encodeAs('name'),
           'user_name': userName,
         },
       );

  static const String tfType = 'aws_iam_user_policies_exclusive';

  @override
  Set<String> get sensitiveFields => _awsIamUserPoliciesExclusiveSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsIamUserPoliciesExclusive>`.
  RefTo<AwsIamUserPoliciesExclusive> get ref => RefTo.of(this);

  /// Reference to `policy_names` attribute.
  TfRef<List<String>> get policyNames =>
      TfRef.attribute<List<String>>(this, 'policy_names');

  /// Reference to `user_name` attribute.
  TfRef<String> get userName => TfRef.attribute<String>(this, 'user_name');
}
