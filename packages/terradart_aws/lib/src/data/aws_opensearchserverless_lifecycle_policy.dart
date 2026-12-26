// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../opensearchserverless/aws_opensearchserverless_lifecycle_policy.dart';

/// Sensitive field paths for `aws_opensearchserverless_lifecycle_policy`.
const Set<String> _awsOpensearchserverlessLifecyclePolicySensitive = <String>{};

/// Data Opensearchserverless Lifecycle Policy enum for `type`.
extension type const DataOpensearchserverlessLifecyclePolicyType._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataOpensearchserverlessLifecyclePolicyType.variable(String name)
    : this._(TfArg.variable(name));
  DataOpensearchserverlessLifecyclePolicyType.expression(String template)
    : this._(TfArg.expression(template));
  const DataOpensearchserverlessLifecyclePolicyType.arg(TfArg<String> arg)
    : this._(arg);

  static const retention = DataOpensearchserverlessLifecyclePolicyType._(
    TfArgLiteral('retention'),
  );

  static const List<DataOpensearchserverlessLifecyclePolicyType> values = [
    retention,
  ];
}

/// Factory wrapper for `aws_opensearchserverless_lifecycle_policy`.
final class DataAwsOpensearchserverlessLifecyclePolicy extends Data {
  DataAwsOpensearchserverlessLifecyclePolicy(
    super.localName, {
    required TfArg<String> name,
    TfArg<String>? region,
    required DataOpensearchserverlessLifecyclePolicyType type,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'name': name, 'region': ?region, 'type': type},
       );

  static const String tfType = 'aws_opensearchserverless_lifecycle_policy';

  @override
  Set<String> get sensitiveFields =>
      _awsOpensearchserverlessLifecyclePolicySensitive;

  /// A reference to the `aws_opensearchserverless_lifecycle_policy` this data source reads, for
  /// arguments typed `RefTo<AwsOpensearchserverlessLifecyclePolicy>`.
  RefTo<AwsOpensearchserverlessLifecyclePolicy> get ref =>
      refAs<AwsOpensearchserverlessLifecyclePolicy>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_date` attribute.
  TfRef<String> get createdDate =>
      TfRef.attribute<String>(this, 'created_date');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `last_modified_date` attribute.
  TfRef<String> get lastModifiedDate =>
      TfRef.attribute<String>(this, 'last_modified_date');

  /// Reference to `policy` attribute.
  TfRef<String> get policy => TfRef.attribute<String>(this, 'policy');

  /// Reference to `policy_version` attribute.
  TfRef<String> get policyVersion =>
      TfRef.attribute<String>(this, 'policy_version');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');
}
