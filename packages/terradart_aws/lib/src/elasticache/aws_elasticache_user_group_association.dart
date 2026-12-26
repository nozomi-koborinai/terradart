// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../elasticache/aws_elasticache_user.dart' show AwsElasticacheUser;
import '../elasticache/aws_elasticache_user_group.dart'
    show AwsElasticacheUserGroup;

/// Sensitive field paths for `aws_elasticache_user_group_association`.
const Set<String> _awsElasticacheUserGroupAssociationSensitive = <String>{};

/// Factory wrapper for `aws_elasticache_user_group_association`.
final class AwsElasticacheUserGroupAssociation extends Resource {
  AwsElasticacheUserGroupAssociation(
    super.localName, {
    TfArg<String>? region,
    required RefTo<AwsElasticacheUserGroup> userGroupId,
    required RefTo<AwsElasticacheUser> userId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'user_group_id': userGroupId.encodeAs('user_group_id'),
           'user_id': userId.encodeAs('user_id'),
         },
       );

  static const String tfType = 'aws_elasticache_user_group_association';

  @override
  Set<String> get sensitiveFields =>
      _awsElasticacheUserGroupAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsElasticacheUserGroupAssociation>`.
  RefTo<AwsElasticacheUserGroupAssociation> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `user_group_id` attribute.
  TfRef<String> get userGroupId =>
      TfRef.attribute<String>(this, 'user_group_id');

  /// Reference to `user_id` attribute.
  TfRef<String> get userId => TfRef.attribute<String>(this, 'user_id');
}
