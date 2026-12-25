// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../kms/google_kms_ekm_connection.dart' show GoogleKmsEkmConnection;
import '../kms/google_kms_ekm_connection_iam_policy.dart';

/// Sensitive field paths for `google_kms_ekm_connection_iam_policy`.
const Set<String> _googleKmsEkmConnectionIamPolicySensitive = <String>{};

/// Factory wrapper for `google_kms_ekm_connection_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleKmsEkmConnectionIamPolicy extends Data {
  DataGoogleKmsEkmConnectionIamPolicy(
    super.localName, {
    TfArg<String>? location,
    required RefTo<GoogleKmsEkmConnection> name,
    TfArg<String>? project,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'location': ?location,
           'name': name.encodeAs('name'),
           'project': ?project,
         },
       );

  static const String tfType = 'google_kms_ekm_connection_iam_policy';

  @override
  Set<String> get sensitiveFields => _googleKmsEkmConnectionIamPolicySensitive;

  /// A reference to the `google_kms_ekm_connection_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleKmsEkmConnectionIamPolicy>`.
  RefTo<GoogleKmsEkmConnectionIamPolicy> get ref =>
      refAs<GoogleKmsEkmConnectionIamPolicy>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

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
}
