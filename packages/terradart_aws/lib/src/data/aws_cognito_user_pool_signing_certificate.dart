// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../cognito/aws_cognito_user_pool.dart' show AwsCognitoUserPool;

/// Sensitive field paths for `aws_cognito_user_pool_signing_certificate`.
const Set<String> _awsCognitoUserPoolSigningCertificateSensitive = <String>{};

/// Factory wrapper for `aws_cognito_user_pool_signing_certificate`.
final class DataAwsCognitoUserPoolSigningCertificate extends Data {
  DataAwsCognitoUserPoolSigningCertificate(
    super.localName, {
    TfArg<String>? region,
    required RefTo<AwsCognitoUserPool> userPoolId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'region': ?region, 'user_pool_id': userPoolId.encodeAs('id')},
       );

  static const String tfType = 'aws_cognito_user_pool_signing_certificate';

  @override
  Set<String> get sensitiveFields =>
      _awsCognitoUserPoolSigningCertificateSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `certificate` attribute.
  TfRef<String> get certificate => TfRef.attribute<String>(this, 'certificate');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `user_pool_id` attribute.
  TfRef<String> get userPoolId => TfRef.attribute<String>(this, 'user_pool_id');
}
