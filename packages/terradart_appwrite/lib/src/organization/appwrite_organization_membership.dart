// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `appwrite_organization_membership`.
const Set<String> _appwriteOrganizationMembershipSensitive = <String>{};

/// Exactly one of `user_id`, `email` on `appwrite_organization_membership`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.userId(...)`.
sealed class OrganizationMembershipUserIdOrEmail {
  const OrganizationMembershipUserIdOrEmail();

  /// Sets `user_id`.
  const factory OrganizationMembershipUserIdOrEmail.userId(
    TfArg<String> userId,
  ) = OrganizationMembershipUserIdOrEmailUserId;

  /// Sets `email`.
  const factory OrganizationMembershipUserIdOrEmail.email(TfArg<String> email) =
      OrganizationMembershipUserIdOrEmailChoice;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();

  /// The resource arguments behind [encode], as the caller's
  /// [TfArg]s.
  @internal
  Map<String, TfArg<Object?>> get argMap;
}

/// The [OrganizationMembershipUserIdOrEmail.userId] choice: sets `user_id`.
final class OrganizationMembershipUserIdOrEmailUserId
    extends OrganizationMembershipUserIdOrEmail {
  const OrganizationMembershipUserIdOrEmailUserId(this.userId);

  final TfArg<String> userId;

  @internal
  @override
  String get blockKey => 'user_id';

  @internal
  @override
  Map<String, Object?> encode() => {'user_id': userId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'user_id': userId};
}

/// The [OrganizationMembershipUserIdOrEmail.email] choice: sets `email`.
final class OrganizationMembershipUserIdOrEmailChoice
    extends OrganizationMembershipUserIdOrEmail {
  const OrganizationMembershipUserIdOrEmailChoice(this.email);

  final TfArg<String> email;

  @internal
  @override
  String get blockKey => 'email';

  @internal
  @override
  Map<String, Object?> encode() => {'email': email.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'email': email};
}

/// Factory wrapper for `appwrite_organization_membership`.
///
/// Manages a member of an Appwrite Cloud organization. Because the provider
/// authenticates with an organization API key, Appwrite adds the member
/// straight away: the membership is confirmed and no invitation email is sent.
/// Identify the member by exactly one of user_id or email. Given an email
/// address that belongs to no Appwrite account, Appwrite creates one;
/// destroying the membership does not delete that account.
final class AppwriteOrganizationMembership extends Resource {
  static const String tfType = 'appwrite_organization_membership';

  AppwriteOrganizationMembership(
    super.localName, {
    required OrganizationMembershipUserIdOrEmail userIdOrEmail,
    TfArg<String>? name,
    TfArg<String>? organizationId,
    required TfArg<List<String>> roles,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...userIdOrEmail.argMap,
           'name': ?name,
           'organization_id': ?organizationId,
           'roles': roles,
         },
       );

  @override
  Set<String> get sensitiveFields => _appwriteOrganizationMembershipSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AppwriteOrganizationMembership>`.
  RefTo<AppwriteOrganizationMembership> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `confirm` attribute.
  TfRef<bool> get confirm => TfRef.attribute<bool>(this, 'confirm');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `joined_at` attribute.
  TfRef<String> get joinedAt => TfRef.attribute<String>(this, 'joined_at');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `user_email` attribute.
  TfRef<String> get userEmail => TfRef.attribute<String>(this, 'user_email');

  /// Reference to `user_name` attribute.
  TfRef<String> get userName => TfRef.attribute<String>(this, 'user_name');

  /// Reference to `email` attribute.
  TfRef<String> get email => TfRef.attribute<String>(this, 'email');

  /// Reference to `organization_id` attribute.
  TfRef<String> get organizationId =>
      TfRef.attribute<String>(this, 'organization_id');

  /// Reference to `roles` attribute.
  TfRef<List<String>> get roles => TfRef.attribute<List<String>>(this, 'roles');

  /// Reference to `user_id` attribute.
  TfRef<String> get userId => TfRef.attribute<String>(this, 'user_id');
}
