// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../iam/aws_iam_role.dart' show AwsIamRole;

/// Sensitive field paths for `aws_iam_role_policies`.
const Set<String> _awsIamRolePoliciesSensitive = <String>{};

/// Factory wrapper for `aws_iam_role_policies`.
final class DataAwsIamRolePolicies extends Data {
  DataAwsIamRolePolicies(
    super.localName, {
    required RefTo<AwsIamRole> roleName,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'role_name': roleName.encodeAs('name')},
       );

  static const String tfType = 'aws_iam_role_policies';

  @override
  Set<String> get sensitiveFields => _awsIamRolePoliciesSensitive;

  /// Reference to `policy_names` attribute.
  TfRef<List<String>> get policyNames =>
      TfRef.attribute<List<String>>(this, 'policy_names');

  /// Reference to `role_name` attribute.
  TfRef<String> get roleName => TfRef.attribute<String>(this, 'role_name');
}
