// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../privateca/google_privateca_certificate_template.dart'
    show GooglePrivatecaCertificateTemplate;
import '../privateca/google_privateca_certificate_template_iam_policy.dart';

/// Sensitive field paths for `google_privateca_certificate_template_iam_policy`.
const Set<String> _googlePrivatecaCertificateTemplateIamPolicySensitive =
    <String>{};

/// Factory wrapper for `google_privateca_certificate_template_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGooglePrivatecaCertificateTemplateIamPolicy extends Data {
  DataGooglePrivatecaCertificateTemplateIamPolicy(
    super.localName, {
    required RefTo<GooglePrivatecaCertificateTemplate> certificateTemplate,
    TfArg<String>? location,
    TfArg<String>? project,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'certificate_template': certificateTemplate.encodeAs('id'),
           'location': ?location,
           'project': ?project,
         },
       );

  static const String tfType =
      'google_privateca_certificate_template_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googlePrivatecaCertificateTemplateIamPolicySensitive;

  /// A reference to the `google_privateca_certificate_template_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GooglePrivatecaCertificateTemplateIamPolicy>`.
  RefTo<GooglePrivatecaCertificateTemplateIamPolicy> get ref =>
      refAs<GooglePrivatecaCertificateTemplateIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `certificate_template` attribute.
  TfRef<String> get certificateTemplate =>
      TfRef.attribute<String>(this, 'certificate_template');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
