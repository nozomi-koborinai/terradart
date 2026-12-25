// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../beyondcorp/google_beyondcorp_security_gateway.dart'
    show GoogleBeyondcorpSecurityGateway;
import '../beyondcorp/google_beyondcorp_security_gateway_iam_policy.dart';

/// Sensitive field paths for `google_beyondcorp_security_gateway_iam_policy`.
const Set<String> _googleBeyondcorpSecurityGatewayIamPolicySensitive =
    <String>{};

/// Factory wrapper for `google_beyondcorp_security_gateway_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleBeyondcorpSecurityGatewayIamPolicy extends Data {
  DataGoogleBeyondcorpSecurityGatewayIamPolicy(
    super.localName, {
    TfArg<String>? location,
    TfArg<String>? project,
    required RefTo<GoogleBeyondcorpSecurityGateway> securityGatewayId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'location': ?location,
           'project': ?project,
           'security_gateway_id': securityGatewayId.encodeAs(
             'security_gateway_id',
           ),
         },
       );

  static const String tfType = 'google_beyondcorp_security_gateway_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleBeyondcorpSecurityGatewayIamPolicySensitive;

  /// A reference to the `google_beyondcorp_security_gateway_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleBeyondcorpSecurityGatewayIamPolicy>`.
  RefTo<GoogleBeyondcorpSecurityGatewayIamPolicy> get ref =>
      refAs<GoogleBeyondcorpSecurityGatewayIamPolicy>();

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

  /// Reference to `security_gateway_id` attribute.
  TfRef<String> get securityGatewayId =>
      TfRef.attribute<String>(this, 'security_gateway_id');
}
