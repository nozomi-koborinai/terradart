// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_ec2_network_insights_path.dart'
    show AwsEc2NetworkInsightsPath;

/// Sensitive field paths for `aws_ec2_network_insights_analysis`.
const Set<String> _awsEc2NetworkInsightsAnalysisSensitive = <String>{};

/// Factory wrapper for `aws_ec2_network_insights_analysis`.
final class AwsEc2NetworkInsightsAnalysis extends Resource {
  AwsEc2NetworkInsightsAnalysis(
    super.localName, {
    TfArg<List<String>>? filterInArns,
    required RefTo<AwsEc2NetworkInsightsPath> networkInsightsPathId,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    TfArg<bool>? waitForCompletion,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'filter_in_arns': ?filterInArns,
           'network_insights_path_id': networkInsightsPathId.encodeAs('id'),
           'region': ?region,
           'tags': ?tags,
           'wait_for_completion': ?waitForCompletion,
         },
       );

  static const String tfType = 'aws_ec2_network_insights_analysis';

  @override
  Set<String> get sensitiveFields => _awsEc2NetworkInsightsAnalysisSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsEc2NetworkInsightsAnalysis>`.
  RefTo<AwsEc2NetworkInsightsAnalysis> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `alternate_path_hints` attribute.
  TfRef<List<Map<String, Object?>>> get alternatePathHints =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'alternate_path_hints');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `explanations` attribute.
  TfRef<List<Map<String, Object?>>> get explanations =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'explanations');

  /// Reference to `forward_path_components` attribute.
  TfRef<List<Map<String, Object?>>> get forwardPathComponents =>
      TfRef.attribute<List<Map<String, Object?>>>(
        this,
        'forward_path_components',
      );

  /// Reference to `path_found` attribute.
  TfRef<bool> get pathFound => TfRef.attribute<bool>(this, 'path_found');

  /// Reference to `return_path_components` attribute.
  TfRef<List<Map<String, Object?>>> get returnPathComponents =>
      TfRef.attribute<List<Map<String, Object?>>>(
        this,
        'return_path_components',
      );

  /// Reference to `start_date` attribute.
  TfRef<String> get startDate => TfRef.attribute<String>(this, 'start_date');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `status_message` attribute.
  TfRef<String> get statusMessage =>
      TfRef.attribute<String>(this, 'status_message');

  /// Reference to `warning_message` attribute.
  TfRef<String> get warningMessage =>
      TfRef.attribute<String>(this, 'warning_message');

  /// Reference to `filter_in_arns` attribute.
  TfRef<List<String>> get filterInArns =>
      TfRef.attribute<List<String>>(this, 'filter_in_arns');

  /// Reference to `network_insights_path_id` attribute.
  TfRef<String> get networkInsightsPathId =>
      TfRef.attribute<String>(this, 'network_insights_path_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `wait_for_completion` attribute.
  TfRef<bool> get waitForCompletion =>
      TfRef.attribute<bool>(this, 'wait_for_completion');
}
