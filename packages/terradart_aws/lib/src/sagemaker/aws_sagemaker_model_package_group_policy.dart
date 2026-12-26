// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../sagemaker/aws_sagemaker_model_package_group.dart'
    show AwsSagemakerModelPackageGroup;

/// Sensitive field paths for `aws_sagemaker_model_package_group_policy`.
const Set<String> _awsSagemakerModelPackageGroupPolicySensitive = <String>{};

/// Factory wrapper for `aws_sagemaker_model_package_group_policy`.
final class AwsSagemakerModelPackageGroupPolicy extends Resource {
  AwsSagemakerModelPackageGroupPolicy(
    super.localName, {
    required RefTo<AwsSagemakerModelPackageGroup> modelPackageGroupName,
    TfArg<String>? region,
    required TfArg<String> resourcePolicy,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'model_package_group_name': modelPackageGroupName.encodeAs(
             'model_package_group_name',
           ),
           'region': ?region,
           'resource_policy': resourcePolicy,
         },
       );

  static const String tfType = 'aws_sagemaker_model_package_group_policy';

  @override
  Set<String> get sensitiveFields =>
      _awsSagemakerModelPackageGroupPolicySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsSagemakerModelPackageGroupPolicy>`.
  RefTo<AwsSagemakerModelPackageGroupPolicy> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `model_package_group_name` attribute.
  TfRef<String> get modelPackageGroupName =>
      TfRef.attribute<String>(this, 'model_package_group_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `resource_policy` attribute.
  TfRef<String> get resourcePolicy =>
      TfRef.attribute<String>(this, 'resource_policy');
}
