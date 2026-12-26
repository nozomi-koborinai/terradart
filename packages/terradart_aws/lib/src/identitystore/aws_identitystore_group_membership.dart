// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../identitystore/aws_identitystore_group.dart'
    show AwsIdentitystoreGroup;

/// Sensitive field paths for `aws_identitystore_group_membership`.
const Set<String> _awsIdentitystoreGroupMembershipSensitive = <String>{};

/// Factory wrapper for `aws_identitystore_group_membership`.
final class AwsIdentitystoreGroupMembership extends Resource {
  AwsIdentitystoreGroupMembership(
    super.localName, {
    required RefTo<AwsIdentitystoreGroup> groupId,
    required TfArg<String> identityStoreId,
    required TfArg<String> memberId,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'group_id': groupId.encodeAs('group_id'),
           'identity_store_id': identityStoreId,
           'member_id': memberId,
           'region': ?region,
         },
       );

  static const String tfType = 'aws_identitystore_group_membership';

  @override
  Set<String> get sensitiveFields => _awsIdentitystoreGroupMembershipSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsIdentitystoreGroupMembership>`.
  RefTo<AwsIdentitystoreGroupMembership> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `membership_id` attribute.
  TfRef<String> get membershipId =>
      TfRef.attribute<String>(this, 'membership_id');

  /// Reference to `group_id` attribute.
  TfRef<String> get groupId => TfRef.attribute<String>(this, 'group_id');

  /// Reference to `identity_store_id` attribute.
  TfRef<String> get identityStoreId =>
      TfRef.attribute<String>(this, 'identity_store_id');

  /// Reference to `member_id` attribute.
  TfRef<String> get memberId => TfRef.attribute<String>(this, 'member_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
