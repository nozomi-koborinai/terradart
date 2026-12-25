// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../app/google_app_engine_application.dart'
    show GoogleAppEngineApplication;
import '../iap/google_iap_web_type_app_engine_iam_policy.dart';

/// Sensitive field paths for `google_iap_web_type_app_engine_iam_policy`.
const Set<String> _googleIapWebTypeAppEngineIamPolicySensitive = <String>{};

/// Factory wrapper for `google_iap_web_type_app_engine_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleIapWebTypeAppEngineIamPolicy extends Data {
  DataGoogleIapWebTypeAppEngineIamPolicy(
    super.localName, {
    required RefTo<GoogleAppEngineApplication> appId,
    TfArg<String>? project,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'app_id': appId.encodeAs('app_id'), 'project': ?project},
       );

  static const String tfType = 'google_iap_web_type_app_engine_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleIapWebTypeAppEngineIamPolicySensitive;

  /// A reference to the `google_iap_web_type_app_engine_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleIapWebTypeAppEngineIamPolicy>`.
  RefTo<GoogleIapWebTypeAppEngineIamPolicy> get ref =>
      refAs<GoogleIapWebTypeAppEngineIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `app_id` attribute.
  TfRef<String> get appId => TfRef.attribute<String>(this, 'app_id');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
