// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../accountaccess/aws_accountaccess_application.dart'
    show AwsAccountaccessApplication;
import '../iam/aws_iam_role.dart' show AwsIamRole;

/// Sensitive field paths for `aws_accountaccess_entitlement`.
const Set<String> _awsAccountaccessEntitlementSensitive = <String>{};

/// Typed helper for the `entitlement` block of
/// `aws_accountaccess_entitlement` (derived from provider schema).
@immutable
final class AccountaccessEntitlement {
  const AccountaccessEntitlement({this.principalRole});

  final List<AccountaccessEntitlementPrincipalRole>? principalRole;

  @internal
  Map<String, Object?> encode() => {
    if (principalRole != null)
      'principal_role': [for (final e in principalRole!) e.encode()],
  };
}

/// Typed helper for the `entitlement.principal_role` block of
/// `aws_accountaccess_entitlement` (derived from provider schema).
@immutable
final class AccountaccessEntitlementPrincipalRole {
  const AccountaccessEntitlementPrincipalRole({
    required this.roleArn,
    this.principal,
  });

  final RefTo<AwsIamRole> roleArn;

  final List<AccountaccessEntitlementPrincipal>? principal;

  @internal
  Map<String, Object?> encode() => {
    'role_arn': roleArn.encodeAs('arn').toTfJson(),
    if (principal != null)
      'principal': [for (final e in principal!) e.encode()],
  };
}

/// Typed helper for the `entitlement.principal_role.principal` block of
/// `aws_accountaccess_entitlement` (derived from provider schema).
@immutable
final class AccountaccessEntitlementPrincipal {
  const AccountaccessEntitlementPrincipal({this.identityCenter});

  final List<AccountaccessEntitlementIdentityCenter>? identityCenter;

  @internal
  Map<String, Object?> encode() => {
    if (identityCenter != null)
      'identity_center': [for (final e in identityCenter!) e.encode()],
  };
}

/// Exactly one of `group_id`, `user_id` on the `entitlement.principal_role.principal.identity_center` block of `aws_accountaccess_entitlement`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.groupId(...)`.
sealed class AccountaccessEntitlementIdentityCenter {
  const AccountaccessEntitlementIdentityCenter();

  /// Sets `group_id`.
  const factory AccountaccessEntitlementIdentityCenter.groupId(
    TfArg<String> groupId,
  ) = AccountaccessEntitlementIdentityCenterGroupId;

  /// Sets `user_id`.
  const factory AccountaccessEntitlementIdentityCenter.userId(
    TfArg<String> userId,
  ) = AccountaccessEntitlementIdentityCenterUserId;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [AccountaccessEntitlementIdentityCenter.groupId] choice: sets `group_id`.
final class AccountaccessEntitlementIdentityCenterGroupId
    extends AccountaccessEntitlementIdentityCenter {
  const AccountaccessEntitlementIdentityCenterGroupId(this.groupId);

  final TfArg<String> groupId;

  @internal
  @override
  String get blockKey => 'group_id';

  @internal
  @override
  Map<String, Object?> encode() => {'group_id': groupId.toTfJson()};
}

/// The [AccountaccessEntitlementIdentityCenter.userId] choice: sets `user_id`.
final class AccountaccessEntitlementIdentityCenterUserId
    extends AccountaccessEntitlementIdentityCenter {
  const AccountaccessEntitlementIdentityCenterUserId(this.userId);

  final TfArg<String> userId;

  @internal
  @override
  String get blockKey => 'user_id';

  @internal
  @override
  Map<String, Object?> encode() => {'user_id': userId.toTfJson()};
}

/// Factory wrapper for `aws_accountaccess_entitlement`.
final class AwsAccountaccessEntitlement extends Resource {
  AwsAccountaccessEntitlement(
    super.localName, {
    required RefTo<AwsAccountaccessApplication> applicationArn,
    TfArg<String>? region,
    List<AccountaccessEntitlement>? entitlement,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'application_arn': applicationArn.encodeAs('arn'),
           'region': ?region,
           if (entitlement != null)
             'entitlement': TfArg.literal([
               for (final e in entitlement) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_accountaccess_entitlement';

  @override
  Set<String> get sensitiveFields => _awsAccountaccessEntitlementSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsAccountaccessEntitlement>`.
  RefTo<AwsAccountaccessEntitlement> get ref => RefTo.of(this);

  /// Reference to `entitlement_id` attribute.
  TfRef<String> get entitlementId =>
      TfRef.attribute<String>(this, 'entitlement_id');

  /// Reference to `application_arn` attribute.
  TfRef<String> get applicationArn =>
      TfRef.attribute<String>(this, 'application_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
