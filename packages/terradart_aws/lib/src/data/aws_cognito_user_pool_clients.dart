// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../cognito/aws_cognito_user_pool.dart' show AwsCognitoUserPool;

/// Sensitive field paths for `aws_cognito_user_pool_clients`.
const Set<String> _awsCognitoUserPoolClientsSensitive = <String>{};

/// Factory wrapper for `aws_cognito_user_pool_clients`.
final class DataAwsCognitoUserPoolClients extends Data {
  DataAwsCognitoUserPoolClients(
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

  static const String tfType = 'aws_cognito_user_pool_clients';

  @override
  Set<String> get sensitiveFields => _awsCognitoUserPoolClientsSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `client_ids` attribute.
  TfRef<List<String>> get clientIds =>
      TfRef.attribute<List<String>>(this, 'client_ids');

  /// Reference to `client_names` attribute.
  TfRef<List<String>> get clientNames =>
      TfRef.attribute<List<String>>(this, 'client_names');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `user_pool_id` attribute.
  TfRef<String> get userPoolId => TfRef.attribute<String>(this, 'user_pool_id');
}
