// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ecr/aws_ecr_repository.dart' show AwsEcrRepository;

/// Sensitive field paths for `aws_ecr_authorization_token`.
const Set<String> _awsEcrAuthorizationTokenSensitive = <String>{
  'authorization_token',
  'password',
};

/// Factory wrapper for `aws_ecr_authorization_token`.
final class DataAwsEcrAuthorizationToken extends Data {
  DataAwsEcrAuthorizationToken(
    super.localName, {
    TfArg<String>? region,
    RefTo<AwsEcrRepository>? registryId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'registry_id': ?registryId?.encodeAs('registry_id'),
         },
       );

  static const String tfType = 'aws_ecr_authorization_token';

  @override
  Set<String> get sensitiveFields => _awsEcrAuthorizationTokenSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `authorization_token` attribute.
  TfRef<String> get authorizationToken =>
      TfRef.attribute<String>(this, 'authorization_token');

  /// Reference to `expires_at` attribute.
  TfRef<String> get expiresAt => TfRef.attribute<String>(this, 'expires_at');

  /// Reference to `password` attribute.
  TfRef<String> get password => TfRef.attribute<String>(this, 'password');

  /// Reference to `proxy_endpoint` attribute.
  TfRef<String> get proxyEndpoint =>
      TfRef.attribute<String>(this, 'proxy_endpoint');

  /// Reference to `user_name` attribute.
  TfRef<String> get userName => TfRef.attribute<String>(this, 'user_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `registry_id` attribute.
  TfRef<String> get registryId => TfRef.attribute<String>(this, 'registry_id');
}
