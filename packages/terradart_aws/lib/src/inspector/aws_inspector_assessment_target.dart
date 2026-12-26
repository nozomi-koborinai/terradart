// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../inspector/aws_inspector_resource_group.dart'
    show AwsInspectorResourceGroup;

/// Sensitive field paths for `aws_inspector_assessment_target`.
const Set<String> _awsInspectorAssessmentTargetSensitive = <String>{};

/// Factory wrapper for `aws_inspector_assessment_target`.
final class AwsInspectorAssessmentTarget extends Resource {
  AwsInspectorAssessmentTarget(
    super.localName, {
    required TfArg<String> name,
    TfArg<String>? region,
    RefTo<AwsInspectorResourceGroup>? resourceGroupArn,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'region': ?region,
           'resource_group_arn': ?resourceGroupArn?.encodeAs('arn'),
         },
       );

  static const String tfType = 'aws_inspector_assessment_target';

  @override
  Set<String> get sensitiveFields => _awsInspectorAssessmentTargetSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsInspectorAssessmentTarget>`.
  RefTo<AwsInspectorAssessmentTarget> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `resource_group_arn` attribute.
  TfRef<String> get resourceGroupArn =>
      TfRef.attribute<String>(this, 'resource_group_arn');
}
