// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../cloud_functions/google_cloudfunctions2_function.dart'
    show GoogleCloudfunctions2Function;
import '../cloud_functions/google_cloudfunctions2_function_iam_policy.dart';

/// Sensitive field paths for `google_cloudfunctions2_function_iam_policy`.
const Set<String> _googleCloudfunctions2FunctionIamPolicySensitive = <String>{};

/// Factory wrapper for `google_cloudfunctions2_function_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleCloudfunctions2FunctionIamPolicy extends Data {
  DataGoogleCloudfunctions2FunctionIamPolicy(
    super.localName, {
    required RefTo<GoogleCloudfunctions2Function> cloudFunction,
    TfArg<String>? location,
    TfArg<String>? project,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'cloud_function': cloudFunction.encodeAs('name'),
           'location': ?location,
           'project': ?project,
         },
       );

  static const String tfType = 'google_cloudfunctions2_function_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleCloudfunctions2FunctionIamPolicySensitive;

  /// A reference to the `google_cloudfunctions2_function_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleCloudfunctions2FunctionIamPolicy>`.
  RefTo<GoogleCloudfunctions2FunctionIamPolicy> get ref =>
      refAs<GoogleCloudfunctions2FunctionIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `cloud_function` attribute.
  TfRef<String> get cloudFunction =>
      TfRef.attribute<String>(this, 'cloud_function');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
