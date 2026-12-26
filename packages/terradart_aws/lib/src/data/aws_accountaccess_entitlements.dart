// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../accountaccess/aws_accountaccess_application.dart'
    show AwsAccountaccessApplication;
import '../iam/aws_iam_role.dart' show AwsIamRole;

/// Sensitive field paths for `aws_accountaccess_entitlements`.
const Set<String> _awsAccountaccessEntitlementsSensitive = <String>{};

/// Typed helper for the `filter` block of
/// `aws_accountaccess_entitlements` (derived from provider schema).
@immutable
final class DataAccountaccessEntitlementsFilter {
  const DataAccountaccessEntitlementsFilter({required this.principalRole});

  final DataAccountaccessEntitlementsPrincipalRole principalRole;

  @internal
  Map<String, Object?> encode() => {
    'principal_role': [principalRole.encode()],
  };
}

/// Typed helper for the `filter.principal_role` block of
/// `aws_accountaccess_entitlements` (derived from provider schema).
@immutable
final class DataAccountaccessEntitlementsPrincipalRole {
  const DataAccountaccessEntitlementsPrincipalRole({
    this.accountId,
    this.roleArn,
    this.principal,
  });

  final TfArg<String>? accountId;

  final RefTo<AwsIamRole>? roleArn;

  final DataAccountaccessEntitlementsPrincipal? principal;

  @internal
  Map<String, Object?> encode() => {
    'account_id': ?accountId?.toTfJson(),
    'role_arn': ?roleArn?.encodeAs('arn').toTfJson(),
    if (principal != null) 'principal': [principal!.encode()],
  };
}

/// Typed helper for the `filter.principal_role.principal` block of
/// `aws_accountaccess_entitlements` (derived from provider schema).
@immutable
final class DataAccountaccessEntitlementsPrincipal {
  const DataAccountaccessEntitlementsPrincipal({required this.identityCenter});

  final DataAccountaccessEntitlementsIdentityCenter identityCenter;

  @internal
  Map<String, Object?> encode() => {
    'identity_center': [identityCenter.encode()],
  };
}

/// Exactly one of `group_id`, `user_id` on the `filter.principal_role.principal.identity_center` block of `aws_accountaccess_entitlements`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.groupId(...)`.
sealed class DataAccountaccessEntitlementsIdentityCenter {
  const DataAccountaccessEntitlementsIdentityCenter();

  /// Sets `group_id`.
  const factory DataAccountaccessEntitlementsIdentityCenter.groupId(
    TfArg<String> groupId,
  ) = DataAccountaccessEntitlementsIdentityCenterGroupId;

  /// Sets `user_id`.
  const factory DataAccountaccessEntitlementsIdentityCenter.userId(
    TfArg<String> userId,
  ) = DataAccountaccessEntitlementsIdentityCenterUserId;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [DataAccountaccessEntitlementsIdentityCenter.groupId] choice: sets `group_id`.
final class DataAccountaccessEntitlementsIdentityCenterGroupId
    extends DataAccountaccessEntitlementsIdentityCenter {
  const DataAccountaccessEntitlementsIdentityCenterGroupId(this.groupId);

  final TfArg<String> groupId;

  @internal
  @override
  String get blockKey => 'group_id';

  @internal
  @override
  Map<String, Object?> encode() => {'group_id': groupId.toTfJson()};
}

/// The [DataAccountaccessEntitlementsIdentityCenter.userId] choice: sets `user_id`.
final class DataAccountaccessEntitlementsIdentityCenterUserId
    extends DataAccountaccessEntitlementsIdentityCenter {
  const DataAccountaccessEntitlementsIdentityCenterUserId(this.userId);

  final TfArg<String> userId;

  @internal
  @override
  String get blockKey => 'user_id';

  @internal
  @override
  Map<String, Object?> encode() => {'user_id': userId.toTfJson()};
}

/// Factory wrapper for `aws_accountaccess_entitlements`.
final class DataAwsAccountaccessEntitlements extends Data {
  DataAwsAccountaccessEntitlements(
    super.localName, {
    required RefTo<AwsAccountaccessApplication> applicationArn,
    TfArg<String>? region,
    required DataAccountaccessEntitlementsFilter filter,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'application_arn': applicationArn.encodeAs('arn'),
           'region': ?region,
           'filter': TfArg.literal([filter.encode()]),
         },
       );

  static const String tfType = 'aws_accountaccess_entitlements';

  @override
  Set<String> get sensitiveFields => _awsAccountaccessEntitlementsSensitive;

  /// Reference to `entitlements` attribute.
  TfRef<List<Map<String, Object?>>> get entitlements =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'entitlements');

  /// Reference to `application_arn` attribute.
  TfRef<String> get applicationArn =>
      TfRef.attribute<String>(this, 'application_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
