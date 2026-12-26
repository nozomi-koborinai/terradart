// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../quicksight/aws_quicksight_namespace.dart'
    show AwsQuicksightNamespace;
import '../quicksight/aws_quicksight_user.dart';

/// Sensitive field paths for `aws_quicksight_user`.
const Set<String> _awsQuicksightUserSensitive = <String>{};

/// Factory wrapper for `aws_quicksight_user`.
final class DataAwsQuicksightUser extends Data {
  DataAwsQuicksightUser(
    super.localName, {
    TfArg<String>? awsAccountId,
    RefTo<AwsQuicksightNamespace>? namespace,
    TfArg<String>? region,
    required TfArg<String> userName,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'aws_account_id': ?awsAccountId,
           'namespace': ?namespace?.encodeAs('namespace'),
           'region': ?region,
           'user_name': userName,
         },
       );

  static const String tfType = 'aws_quicksight_user';

  @override
  Set<String> get sensitiveFields => _awsQuicksightUserSensitive;

  /// A reference to the `aws_quicksight_user` this data source reads, for
  /// arguments typed `RefTo<AwsQuicksightUser>`.
  RefTo<AwsQuicksightUser> get ref => refAs<AwsQuicksightUser>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `active` attribute.
  TfRef<bool> get active => TfRef.attribute<bool>(this, 'active');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `custom_permissions_name` attribute.
  TfRef<String> get customPermissionsName =>
      TfRef.attribute<String>(this, 'custom_permissions_name');

  /// Reference to `email` attribute.
  TfRef<String> get email => TfRef.attribute<String>(this, 'email');

  /// Reference to `identity_type` attribute.
  TfRef<String> get identityType =>
      TfRef.attribute<String>(this, 'identity_type');

  /// Reference to `principal_id` attribute.
  TfRef<String> get principalId =>
      TfRef.attribute<String>(this, 'principal_id');

  /// Reference to `user_role` attribute.
  TfRef<String> get userRole => TfRef.attribute<String>(this, 'user_role');

  /// Reference to `aws_account_id` attribute.
  TfRef<String> get awsAccountId =>
      TfRef.attribute<String>(this, 'aws_account_id');

  /// Reference to `namespace` attribute.
  TfRef<String> get namespace => TfRef.attribute<String>(this, 'namespace');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `user_name` attribute.
  TfRef<String> get userName => TfRef.attribute<String>(this, 'user_name');
}
