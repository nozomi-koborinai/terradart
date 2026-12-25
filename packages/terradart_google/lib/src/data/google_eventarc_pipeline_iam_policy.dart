// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../eventarc/google_eventarc_pipeline.dart' show GoogleEventarcPipeline;
import '../eventarc/google_eventarc_pipeline_iam_policy.dart';

/// Sensitive field paths for `google_eventarc_pipeline_iam_policy`.
const Set<String> _googleEventarcPipelineIamPolicySensitive = <String>{};

/// Factory wrapper for `google_eventarc_pipeline_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleEventarcPipelineIamPolicy extends Data {
  DataGoogleEventarcPipelineIamPolicy(
    super.localName, {
    TfArg<String>? location,
    required RefTo<GoogleEventarcPipeline> pipelineId,
    TfArg<String>? project,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'location': ?location,
           'pipeline_id': pipelineId.encodeAs('pipeline_id'),
           'project': ?project,
         },
       );

  static const String tfType = 'google_eventarc_pipeline_iam_policy';

  @override
  Set<String> get sensitiveFields => _googleEventarcPipelineIamPolicySensitive;

  /// A reference to the `google_eventarc_pipeline_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleEventarcPipelineIamPolicy>`.
  RefTo<GoogleEventarcPipelineIamPolicy> get ref =>
      refAs<GoogleEventarcPipelineIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `pipeline_id` attribute.
  TfRef<String> get pipelineId => TfRef.attribute<String>(this, 'pipeline_id');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
