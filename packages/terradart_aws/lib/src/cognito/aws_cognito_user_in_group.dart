// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../cognito/aws_cognito_user_group.dart' show AwsCognitoUserGroup;
import '../cognito/aws_cognito_user_pool.dart' show AwsCognitoUserPool;

/// Sensitive field paths for `aws_cognito_user_in_group`.
const Set<String> _awsCognitoUserInGroupSensitive = <String>{};

/// Factory wrapper for `aws_cognito_user_in_group`.
final class AwsCognitoUserInGroup extends Resource {
  AwsCognitoUserInGroup(
    super.localName, {
    required RefTo<AwsCognitoUserGroup> groupName,
    TfArg<String>? region,
    required RefTo<AwsCognitoUserPool> userPoolId,
    required TfArg<String> username,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'group_name': groupName.encodeAs('name'),
           'region': ?region,
           'user_pool_id': userPoolId.encodeAs('id'),
           'username': username,
         },
       );

  static const String tfType = 'aws_cognito_user_in_group';

  @override
  Set<String> get sensitiveFields => _awsCognitoUserInGroupSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsCognitoUserInGroup>`.
  RefTo<AwsCognitoUserInGroup> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `group_name` attribute.
  TfRef<String> get groupName => TfRef.attribute<String>(this, 'group_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `user_pool_id` attribute.
  TfRef<String> get userPoolId => TfRef.attribute<String>(this, 'user_pool_id');

  /// Reference to `username` attribute.
  TfRef<String> get username => TfRef.attribute<String>(this, 'username');
}
