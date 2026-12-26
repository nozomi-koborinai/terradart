// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../identitystore/aws_identitystore_group.dart'
    show AwsIdentitystoreGroup;

/// Sensitive field paths for `aws_identitystore_group_memberships`.
const Set<String> _awsIdentitystoreGroupMembershipsSensitive = <String>{};

/// Factory wrapper for `aws_identitystore_group_memberships`.
final class DataAwsIdentitystoreGroupMemberships extends Data {
  DataAwsIdentitystoreGroupMemberships(
    super.localName, {
    required RefTo<AwsIdentitystoreGroup> groupId,
    required TfArg<String> identityStoreId,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'group_id': groupId.encodeAs('group_id'),
           'identity_store_id': identityStoreId,
           'region': ?region,
         },
       );

  static const String tfType = 'aws_identitystore_group_memberships';

  @override
  Set<String> get sensitiveFields => _awsIdentitystoreGroupMembershipsSensitive;

  /// Reference to `group_memberships` attribute.
  TfRef<List<Map<String, Object?>>> get groupMemberships =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'group_memberships');

  /// Reference to `group_id` attribute.
  TfRef<String> get groupId => TfRef.attribute<String>(this, 'group_id');

  /// Reference to `identity_store_id` attribute.
  TfRef<String> get identityStoreId =>
      TfRef.attribute<String>(this, 'identity_store_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
