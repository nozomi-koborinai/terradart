// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../colab/google_colab_runtime_template.dart'
    show GoogleColabRuntimeTemplate;
import '../colab/google_colab_runtime_template_iam_policy.dart';

/// Sensitive field paths for `google_colab_runtime_template_iam_policy`.
const Set<String> _googleColabRuntimeTemplateIamPolicySensitive = <String>{};

/// Factory wrapper for `google_colab_runtime_template_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleColabRuntimeTemplateIamPolicy extends Data {
  DataGoogleColabRuntimeTemplateIamPolicy(
    super.localName, {
    TfArg<String>? location,
    TfArg<String>? project,
    required RefTo<GoogleColabRuntimeTemplate> runtimeTemplate,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'location': ?location,
           'project': ?project,
           'runtime_template': runtimeTemplate.encodeAs('name'),
         },
       );

  static const String tfType = 'google_colab_runtime_template_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleColabRuntimeTemplateIamPolicySensitive;

  /// A reference to the `google_colab_runtime_template_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleColabRuntimeTemplateIamPolicy>`.
  RefTo<GoogleColabRuntimeTemplateIamPolicy> get ref =>
      refAs<GoogleColabRuntimeTemplateIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `runtime_template` attribute.
  TfRef<String> get runtimeTemplate =>
      TfRef.attribute<String>(this, 'runtime_template');
}
