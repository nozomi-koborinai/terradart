// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../data_fusion/google_data_fusion_instance.dart'
    show GoogleDataFusionInstance;
import '../data_fusion/google_data_fusion_instance_iam_policy.dart';

/// Sensitive field paths for `google_data_fusion_instance_iam_policy`.
const Set<String> _googleDataFusionInstanceIamPolicySensitive = <String>{};

/// Factory wrapper for `google_data_fusion_instance_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleDataFusionInstanceIamPolicy extends Data {
  DataGoogleDataFusionInstanceIamPolicy(
    super.localName, {
    required RefTo<GoogleDataFusionInstance> name,
    TfArg<String>? project,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name.encodeAs('name'),
           'project': ?project,
           'region': ?region,
         },
       );

  static const String tfType = 'google_data_fusion_instance_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleDataFusionInstanceIamPolicySensitive;

  /// A reference to the `google_data_fusion_instance_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleDataFusionInstanceIamPolicy>`.
  RefTo<GoogleDataFusionInstanceIamPolicy> get ref =>
      refAs<GoogleDataFusionInstanceIamPolicy>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
