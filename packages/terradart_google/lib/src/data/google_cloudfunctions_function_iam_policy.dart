// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../cloudfunctions/google_cloudfunctions_function.dart'
    show GoogleCloudfunctionsFunction;
import '../cloudfunctions/google_cloudfunctions_function_iam_policy.dart';

/// Sensitive field paths for `google_cloudfunctions_function_iam_policy`.
const Set<String> _googleCloudfunctionsFunctionIamPolicySensitive = <String>{};

/// Factory wrapper for `google_cloudfunctions_function_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleCloudfunctionsFunctionIamPolicy extends Data {
  DataGoogleCloudfunctionsFunctionIamPolicy(
    super.localName, {
    required RefTo<GoogleCloudfunctionsFunction> cloudFunction,
    TfArg<String>? project,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'cloud_function': cloudFunction.encodeAs('name'),
           'project': ?project,
           'region': ?region,
         },
       );

  static const String tfType = 'google_cloudfunctions_function_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleCloudfunctionsFunctionIamPolicySensitive;

  /// A reference to the `google_cloudfunctions_function_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleCloudfunctionsFunctionIamPolicy>`.
  RefTo<GoogleCloudfunctionsFunctionIamPolicy> get ref =>
      refAs<GoogleCloudfunctionsFunctionIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `cloud_function` attribute.
  TfRef<String> get cloudFunction =>
      TfRef.attribute<String>(this, 'cloud_function');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
