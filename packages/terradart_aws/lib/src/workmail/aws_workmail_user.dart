// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../workmail/aws_workmail_organization.dart'
    show AwsWorkmailOrganization;

/// Sensitive field paths for `aws_workmail_user`.
const Set<String> _awsWorkmailUserSensitive = <String>{'password'};

/// Workmail User enum for `user_role`.
extension type const WorkmailUserRole._(TfArg<String> _)
    implements TfArg<String> {
  WorkmailUserRole.variable(String name) : this._(TfArg.variable(name));
  WorkmailUserRole.expression(String template)
    : this._(TfArg.expression(template));
  const WorkmailUserRole.arg(TfArg<String> arg) : this._(arg);

  static const user = WorkmailUserRole._(TfArgLiteral('USER'));
  static const resource = WorkmailUserRole._(TfArgLiteral('RESOURCE'));
  static const systemUser = WorkmailUserRole._(TfArgLiteral('SYSTEM_USER'));
  static const remoteUser = WorkmailUserRole._(TfArgLiteral('REMOTE_USER'));

  static const List<WorkmailUserRole> values = [
    user,
    resource,
    systemUser,
    remoteUser,
  ];
}

/// Factory wrapper for `aws_workmail_user`.
final class AwsWorkmailUser extends Resource {
  AwsWorkmailUser(
    super.localName, {
    TfArg<String>? city,
    TfArg<String>? company,
    TfArg<String>? country,
    TfArg<String>? department,
    required TfArg<String> displayName,
    required TfArg<String> email,
    TfArg<String>? firstName,
    TfArg<bool>? hiddenFromGlobalAddressList,
    TfArg<String>? identityProviderUserId,
    TfArg<String>? initials,
    TfArg<String>? jobTitle,
    TfArg<String>? lastName,
    required TfArg<String> name,
    TfArg<String>? office,
    required RefTo<AwsWorkmailOrganization> organizationId,
    Sensitive<String>? password,
    TfArg<String>? region,
    TfArg<String>? street,
    TfArg<String>? telephone,
    WorkmailUserRole? userRole,
    TfArg<String>? zipCode,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'city': ?city,
           'company': ?company,
           'country': ?country,
           'department': ?department,
           'display_name': displayName,
           'email': email,
           'first_name': ?firstName,
           'hidden_from_global_address_list': ?hiddenFromGlobalAddressList,
           'identity_provider_user_id': ?identityProviderUserId,
           'initials': ?initials,
           'job_title': ?jobTitle,
           'last_name': ?lastName,
           'name': name,
           'office': ?office,
           'organization_id': organizationId.encodeAs('organization_id'),
           'password': ?password,
           'region': ?region,
           'street': ?street,
           'telephone': ?telephone,
           'user_role': ?userRole,
           'zip_code': ?zipCode,
         },
       );

  static const String tfType = 'aws_workmail_user';

  @override
  Set<String> get sensitiveFields => _awsWorkmailUserSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsWorkmailUser>`.
  RefTo<AwsWorkmailUser> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `disabled_date` attribute.
  TfRef<String> get disabledDate =>
      TfRef.attribute<String>(this, 'disabled_date');

  /// Reference to `enabled_date` attribute.
  TfRef<String> get enabledDate =>
      TfRef.attribute<String>(this, 'enabled_date');

  /// Reference to `identity_provider_identity_store_id` attribute.
  TfRef<String> get identityProviderIdentityStoreId =>
      TfRef.attribute<String>(this, 'identity_provider_identity_store_id');

  /// Reference to `mailbox_deprovisioned_date` attribute.
  TfRef<String> get mailboxDeprovisionedDate =>
      TfRef.attribute<String>(this, 'mailbox_deprovisioned_date');

  /// Reference to `mailbox_provisioned_date` attribute.
  TfRef<String> get mailboxProvisionedDate =>
      TfRef.attribute<String>(this, 'mailbox_provisioned_date');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `user_id` attribute.
  TfRef<String> get userId => TfRef.attribute<String>(this, 'user_id');

  /// Reference to `city` attribute.
  TfRef<String> get city => TfRef.attribute<String>(this, 'city');

  /// Reference to `company` attribute.
  TfRef<String> get company => TfRef.attribute<String>(this, 'company');

  /// Reference to `country` attribute.
  TfRef<String> get country => TfRef.attribute<String>(this, 'country');

  /// Reference to `department` attribute.
  TfRef<String> get department => TfRef.attribute<String>(this, 'department');

  /// Reference to `display_name` attribute.
  TfRef<String> get displayName =>
      TfRef.attribute<String>(this, 'display_name');

  /// Reference to `email` attribute.
  TfRef<String> get email => TfRef.attribute<String>(this, 'email');

  /// Reference to `first_name` attribute.
  TfRef<String> get firstName => TfRef.attribute<String>(this, 'first_name');

  /// Reference to `hidden_from_global_address_list` attribute.
  TfRef<bool> get hiddenFromGlobalAddressList =>
      TfRef.attribute<bool>(this, 'hidden_from_global_address_list');

  /// Reference to `identity_provider_user_id` attribute.
  TfRef<String> get identityProviderUserId =>
      TfRef.attribute<String>(this, 'identity_provider_user_id');

  /// Reference to `initials` attribute.
  TfRef<String> get initials => TfRef.attribute<String>(this, 'initials');

  /// Reference to `job_title` attribute.
  TfRef<String> get jobTitle => TfRef.attribute<String>(this, 'job_title');

  /// Reference to `last_name` attribute.
  TfRef<String> get lastName => TfRef.attribute<String>(this, 'last_name');

  /// Reference to `office` attribute.
  TfRef<String> get office => TfRef.attribute<String>(this, 'office');

  /// Reference to `organization_id` attribute.
  TfRef<String> get organizationId =>
      TfRef.attribute<String>(this, 'organization_id');

  /// Reference to `password` attribute.
  TfRef<String> get password => TfRef.attribute<String>(this, 'password');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `street` attribute.
  TfRef<String> get street => TfRef.attribute<String>(this, 'street');

  /// Reference to `telephone` attribute.
  TfRef<String> get telephone => TfRef.attribute<String>(this, 'telephone');

  /// Reference to `user_role` attribute.
  TfRef<String> get userRole => TfRef.attribute<String>(this, 'user_role');

  /// Reference to `zip_code` attribute.
  TfRef<String> get zipCode => TfRef.attribute<String>(this, 'zip_code');
}
