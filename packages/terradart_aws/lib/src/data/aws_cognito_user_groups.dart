// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../cognito/aws_cognito_user_pool.dart' show AwsCognitoUserPool;

/// Sensitive field paths for `aws_cognito_user_groups`.
const Set<String> _awsCognitoUserGroupsSensitive = <String>{};

/// Factory wrapper for `aws_cognito_user_groups`.
final class DataAwsCognitoUserGroups extends Data {
  DataAwsCognitoUserGroups(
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

  static const String tfType = 'aws_cognito_user_groups';

  @override
  Set<String> get sensitiveFields => _awsCognitoUserGroupsSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `groups` attribute.
  TfRef<List<Map<String, Object?>>> get groups =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'groups');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `user_pool_id` attribute.
  TfRef<String> get userPoolId => TfRef.attribute<String>(this, 'user_pool_id');
}
