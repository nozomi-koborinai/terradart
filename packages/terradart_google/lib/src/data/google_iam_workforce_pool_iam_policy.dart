// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../iam/google_iam_workforce_pool.dart' show GoogleIamWorkforcePool;
import '../iam/google_iam_workforce_pool_iam_policy.dart';

/// Sensitive field paths for `google_iam_workforce_pool_iam_policy`.
const Set<String> _googleIamWorkforcePoolIamPolicySensitive = <String>{};

/// Factory wrapper for `google_iam_workforce_pool_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleIamWorkforcePoolIamPolicy extends Data {
  DataGoogleIamWorkforcePoolIamPolicy(
    super.localName, {
    TfArg<String>? location,
    required RefTo<GoogleIamWorkforcePool> workforcePoolId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'location': ?location,
           'workforce_pool_id': workforcePoolId.encodeAs('workforce_pool_id'),
         },
       );

  static const String tfType = 'google_iam_workforce_pool_iam_policy';

  @override
  Set<String> get sensitiveFields => _googleIamWorkforcePoolIamPolicySensitive;

  /// A reference to the `google_iam_workforce_pool_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleIamWorkforcePoolIamPolicy>`.
  RefTo<GoogleIamWorkforcePoolIamPolicy> get ref =>
      refAs<GoogleIamWorkforcePoolIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `workforce_pool_id` attribute.
  TfRef<String> get workforcePoolId =>
      TfRef.attribute<String>(this, 'workforce_pool_id');
}
