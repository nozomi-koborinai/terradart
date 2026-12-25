// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_instance_template.dart'
    show GoogleComputeInstanceTemplate;
import '../compute/google_compute_instance_template_iam_policy.dart';

/// Sensitive field paths for `google_compute_instance_template_iam_policy`.
const Set<String> _googleComputeInstanceTemplateIamPolicySensitive = <String>{};

/// Factory wrapper for `google_compute_instance_template_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleComputeInstanceTemplateIamPolicy extends Data {
  DataGoogleComputeInstanceTemplateIamPolicy(
    super.localName, {
    required RefTo<GoogleComputeInstanceTemplate> name,
    TfArg<String>? project,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'name': name.encodeAs('name'), 'project': ?project},
       );

  static const String tfType = 'google_compute_instance_template_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleComputeInstanceTemplateIamPolicySensitive;

  /// A reference to the `google_compute_instance_template_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleComputeInstanceTemplateIamPolicy>`.
  RefTo<GoogleComputeInstanceTemplateIamPolicy> get ref =>
      refAs<GoogleComputeInstanceTemplateIamPolicy>();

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
}
