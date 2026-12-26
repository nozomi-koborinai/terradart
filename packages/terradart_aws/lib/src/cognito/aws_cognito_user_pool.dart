// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../iam/aws_iam_role.dart' show AwsIamRole;
import '../kms/aws_kms_key.dart' show AwsKmsKey;
import '../lambda/aws_lambda_function.dart' show AwsLambdaFunction;
import '../ses/aws_ses_configuration_set.dart' show AwsSesConfigurationSet;

/// Sensitive field paths for `aws_cognito_user_pool`.
const Set<String> _awsCognitoUserPoolSensitive = <String>{};

/// Cognito User Pool Alias enum for `alias_attributes`.
extension type const CognitoUserPoolAliasAttributes._(TfArg<String> _)
    implements TfArg<String> {
  CognitoUserPoolAliasAttributes.variable(String name)
    : this._(TfArg.variable(name));
  CognitoUserPoolAliasAttributes.expression(String template)
    : this._(TfArg.expression(template));
  const CognitoUserPoolAliasAttributes.arg(TfArg<String> arg) : this._(arg);
  CognitoUserPoolAliasAttributes.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const phoneNumber = CognitoUserPoolAliasAttributes._(
    TfArgLiteral('phone_number'),
  );
  static const email = CognitoUserPoolAliasAttributes._(TfArgLiteral('email'));
  static const preferredUsername = CognitoUserPoolAliasAttributes._(
    TfArgLiteral('preferred_username'),
  );

  static const List<CognitoUserPoolAliasAttributes> values = [
    phoneNumber,
    email,
    preferredUsername,
  ];
}

/// Cognito User Pool Auto Verified enum for `auto_verified_attributes`.
extension type const CognitoUserPoolAutoVerifiedAttributes._(TfArg<String> _)
    implements TfArg<String> {
  CognitoUserPoolAutoVerifiedAttributes.variable(String name)
    : this._(TfArg.variable(name));
  CognitoUserPoolAutoVerifiedAttributes.expression(String template)
    : this._(TfArg.expression(template));
  const CognitoUserPoolAutoVerifiedAttributes.arg(TfArg<String> arg)
    : this._(arg);
  CognitoUserPoolAutoVerifiedAttributes.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const phoneNumber = CognitoUserPoolAutoVerifiedAttributes._(
    TfArgLiteral('phone_number'),
  );
  static const email = CognitoUserPoolAutoVerifiedAttributes._(
    TfArgLiteral('email'),
  );

  static const List<CognitoUserPoolAutoVerifiedAttributes> values = [
    phoneNumber,
    email,
  ];
}

/// Cognito User Pool Deletion enum for `deletion_protection`.
extension type const CognitoUserPoolDeletionProtection._(TfArg<String> _)
    implements TfArg<String> {
  CognitoUserPoolDeletionProtection.variable(String name)
    : this._(TfArg.variable(name));
  CognitoUserPoolDeletionProtection.expression(String template)
    : this._(TfArg.expression(template));
  const CognitoUserPoolDeletionProtection.arg(TfArg<String> arg) : this._(arg);

  static const active = CognitoUserPoolDeletionProtection._(
    TfArgLiteral('ACTIVE'),
  );
  static const inactive = CognitoUserPoolDeletionProtection._(
    TfArgLiteral('INACTIVE'),
  );

  static const List<CognitoUserPoolDeletionProtection> values = [
    active,
    inactive,
  ];
}

/// Cognito User Pool Mfa enum for `mfa_configuration`.
extension type const CognitoUserPoolMfaConfiguration._(TfArg<String> _)
    implements TfArg<String> {
  CognitoUserPoolMfaConfiguration.variable(String name)
    : this._(TfArg.variable(name));
  CognitoUserPoolMfaConfiguration.expression(String template)
    : this._(TfArg.expression(template));
  const CognitoUserPoolMfaConfiguration.arg(TfArg<String> arg) : this._(arg);

  static const off = CognitoUserPoolMfaConfiguration._(TfArgLiteral('OFF'));
  static const on = CognitoUserPoolMfaConfiguration._(TfArgLiteral('ON'));
  static const optional = CognitoUserPoolMfaConfiguration._(
    TfArgLiteral('OPTIONAL'),
  );

  static const List<CognitoUserPoolMfaConfiguration> values = [
    off,
    on,
    optional,
  ];
}

/// Cognito User Pool enum for `user_pool_tier`.
extension type const CognitoUserPoolTier._(TfArg<String> _)
    implements TfArg<String> {
  CognitoUserPoolTier.variable(String name) : this._(TfArg.variable(name));
  CognitoUserPoolTier.expression(String template)
    : this._(TfArg.expression(template));
  const CognitoUserPoolTier.arg(TfArg<String> arg) : this._(arg);

  static const lite = CognitoUserPoolTier._(TfArgLiteral('LITE'));
  static const essentials = CognitoUserPoolTier._(TfArgLiteral('ESSENTIALS'));
  static const plus = CognitoUserPoolTier._(TfArgLiteral('PLUS'));

  static const List<CognitoUserPoolTier> values = [lite, essentials, plus];
}

/// Cognito User Pool Username enum for `username_attributes`.
extension type const CognitoUserPoolUsernameAttributes._(TfArg<String> _)
    implements TfArg<String> {
  CognitoUserPoolUsernameAttributes.variable(String name)
    : this._(TfArg.variable(name));
  CognitoUserPoolUsernameAttributes.expression(String template)
    : this._(TfArg.expression(template));
  const CognitoUserPoolUsernameAttributes.arg(TfArg<String> arg) : this._(arg);
  CognitoUserPoolUsernameAttributes.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const phoneNumber = CognitoUserPoolUsernameAttributes._(
    TfArgLiteral('phone_number'),
  );
  static const email = CognitoUserPoolUsernameAttributes._(
    TfArgLiteral('email'),
  );

  static const List<CognitoUserPoolUsernameAttributes> values = [
    phoneNumber,
    email,
  ];
}

/// At most one of `alias_attributes`, `username_attributes` on `aws_cognito_user_pool`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.aliasAttributes(...)`.
sealed class CognitoUserPoolSignInAttributes {
  const CognitoUserPoolSignInAttributes();

  /// Sets `alias_attributes`.
  const factory CognitoUserPoolSignInAttributes.aliasAttributes(
    List<CognitoUserPoolAliasAttributes> aliasAttributes,
  ) = CognitoUserPoolSignInAttributesAliasAttributes;

  /// Sets `username_attributes`.
  const factory CognitoUserPoolSignInAttributes.usernameAttributes(
    List<CognitoUserPoolUsernameAttributes> usernameAttributes,
  ) = CognitoUserPoolSignInAttributesUsernameAttributes;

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

/// The [CognitoUserPoolSignInAttributes.aliasAttributes] choice: sets `alias_attributes`.
final class CognitoUserPoolSignInAttributesAliasAttributes
    extends CognitoUserPoolSignInAttributes {
  const CognitoUserPoolSignInAttributesAliasAttributes(this.aliasAttributes);

  final List<CognitoUserPoolAliasAttributes> aliasAttributes;

  @internal
  @override
  String get blockKey => 'alias_attributes';

  @internal
  @override
  Map<String, Object?> encode() => {
    'alias_attributes': aliasAttributes.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'alias_attributes': aliasAttributes.encode(),
  };
}

/// The [CognitoUserPoolSignInAttributes.usernameAttributes] choice: sets `username_attributes`.
final class CognitoUserPoolSignInAttributesUsernameAttributes
    extends CognitoUserPoolSignInAttributes {
  const CognitoUserPoolSignInAttributesUsernameAttributes(
    this.usernameAttributes,
  );

  final List<CognitoUserPoolUsernameAttributes> usernameAttributes;

  @internal
  @override
  String get blockKey => 'username_attributes';

  @internal
  @override
  Map<String, Object?> encode() => {
    'username_attributes': usernameAttributes.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'username_attributes': usernameAttributes.encode(),
  };
}

/// Typed helper for the `account_recovery_setting` block of
/// `aws_cognito_user_pool` (derived from provider schema).
@immutable
final class CognitoUserPoolAccountRecoverySetting {
  const CognitoUserPoolAccountRecoverySetting({this.recoveryMechanism});

  final List<CognitoUserPoolRecoveryMechanism>? recoveryMechanism;

  @internal
  Map<String, Object?> encode() => {
    if (recoveryMechanism != null)
      'recovery_mechanism': [for (final e in recoveryMechanism!) e.encode()],
  };
}

/// Typed helper for the `account_recovery_setting.recovery_mechanism` block of
/// `aws_cognito_user_pool` (derived from provider schema).
@immutable
final class CognitoUserPoolRecoveryMechanism {
  const CognitoUserPoolRecoveryMechanism({
    required this.name,
    required this.priority,
  });

  final CognitoUserPoolRecoveryMechanismName name;

  final TfArg<num> priority;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'priority': priority.toTfJson(),
  };
}

/// `name` — derived from the provider schema description.
extension type const CognitoUserPoolRecoveryMechanismName._(TfArg<String> _)
    implements TfArg<String> {
  CognitoUserPoolRecoveryMechanismName.variable(String name)
    : this._(TfArg.variable(name));
  CognitoUserPoolRecoveryMechanismName.expression(String template)
    : this._(TfArg.expression(template));
  const CognitoUserPoolRecoveryMechanismName.arg(TfArg<String> arg)
    : this._(arg);

  static const verifiedEmail = CognitoUserPoolRecoveryMechanismName._(
    TfArgLiteral('verified_email'),
  );
  static const verifiedPhoneNumber = CognitoUserPoolRecoveryMechanismName._(
    TfArgLiteral('verified_phone_number'),
  );
  static const adminOnly = CognitoUserPoolRecoveryMechanismName._(
    TfArgLiteral('admin_only'),
  );

  static const List<CognitoUserPoolRecoveryMechanismName> values = [
    verifiedEmail,
    verifiedPhoneNumber,
    adminOnly,
  ];
}

/// Typed helper for the `admin_create_user_config` block of
/// `aws_cognito_user_pool` (derived from provider schema).
@immutable
final class CognitoUserPoolAdminCreateUserConfig {
  const CognitoUserPoolAdminCreateUserConfig({
    this.allowAdminCreateUserOnly,
    this.inviteMessageTemplate,
  });

  final TfArg<bool>? allowAdminCreateUserOnly;

  final CognitoUserPoolInviteMessageTemplate? inviteMessageTemplate;

  @internal
  Map<String, Object?> encode() => {
    'allow_admin_create_user_only': ?allowAdminCreateUserOnly?.toTfJson(),
    'invite_message_template': ?inviteMessageTemplate?.encode(),
  };
}

/// Typed helper for the `admin_create_user_config.invite_message_template` block of
/// `aws_cognito_user_pool` (derived from provider schema).
@immutable
final class CognitoUserPoolInviteMessageTemplate {
  const CognitoUserPoolInviteMessageTemplate({
    this.emailMessage,
    this.emailSubject,
    this.smsMessage,
  });

  final TfArg<String>? emailMessage;

  final TfArg<String>? emailSubject;

  final TfArg<String>? smsMessage;

  @internal
  Map<String, Object?> encode() => {
    'email_message': ?emailMessage?.toTfJson(),
    'email_subject': ?emailSubject?.toTfJson(),
    'sms_message': ?smsMessage?.toTfJson(),
  };
}

/// Typed helper for the `device_configuration` block of
/// `aws_cognito_user_pool` (derived from provider schema).
@immutable
final class CognitoUserPoolDeviceConfiguration {
  const CognitoUserPoolDeviceConfiguration({
    this.challengeRequiredOnNewDevice,
    this.deviceOnlyRememberedOnUserPrompt,
  });

  final TfArg<bool>? challengeRequiredOnNewDevice;

  final TfArg<bool>? deviceOnlyRememberedOnUserPrompt;

  @internal
  Map<String, Object?> encode() => {
    'challenge_required_on_new_device': ?challengeRequiredOnNewDevice
        ?.toTfJson(),
    'device_only_remembered_on_user_prompt': ?deviceOnlyRememberedOnUserPrompt
        ?.toTfJson(),
  };
}

/// Typed helper for the `email_configuration` block of
/// `aws_cognito_user_pool` (derived from provider schema).
@immutable
final class CognitoUserPoolEmailConfiguration {
  const CognitoUserPoolEmailConfiguration({
    this.configurationSet,
    this.emailSendingAccount,
    this.fromEmailAddress,
    this.replyToEmailAddress,
    this.sourceArn,
  });

  final RefTo<AwsSesConfigurationSet>? configurationSet;

  final CognitoUserPoolEmailSendingAccount? emailSendingAccount;

  final TfArg<String>? fromEmailAddress;

  final TfArg<String>? replyToEmailAddress;

  final TfArg<String>? sourceArn;

  @internal
  Map<String, Object?> encode() => {
    'configuration_set': ?configurationSet?.encodeAs('name').toTfJson(),
    'email_sending_account': ?emailSendingAccount?.toTfJson(),
    'from_email_address': ?fromEmailAddress?.toTfJson(),
    'reply_to_email_address': ?replyToEmailAddress?.toTfJson(),
    'source_arn': ?sourceArn?.toTfJson(),
  };
}

/// `email_sending_account` — derived from the provider schema description.
extension type const CognitoUserPoolEmailSendingAccount._(TfArg<String> _)
    implements TfArg<String> {
  CognitoUserPoolEmailSendingAccount.variable(String name)
    : this._(TfArg.variable(name));
  CognitoUserPoolEmailSendingAccount.expression(String template)
    : this._(TfArg.expression(template));
  const CognitoUserPoolEmailSendingAccount.arg(TfArg<String> arg) : this._(arg);

  static const cognitoDefault = CognitoUserPoolEmailSendingAccount._(
    TfArgLiteral('COGNITO_DEFAULT'),
  );
  static const developer = CognitoUserPoolEmailSendingAccount._(
    TfArgLiteral('DEVELOPER'),
  );

  static const List<CognitoUserPoolEmailSendingAccount> values = [
    cognitoDefault,
    developer,
  ];
}

/// Typed helper for the `email_mfa_configuration` block of
/// `aws_cognito_user_pool` (derived from provider schema).
@immutable
final class CognitoUserPoolEmailMfaConfiguration {
  const CognitoUserPoolEmailMfaConfiguration({this.message, this.subject});

  final TfArg<String>? message;

  final TfArg<String>? subject;

  @internal
  Map<String, Object?> encode() => {
    'message': ?message?.toTfJson(),
    'subject': ?subject?.toTfJson(),
  };
}

/// Typed helper for the `lambda_config` block of
/// `aws_cognito_user_pool` (derived from provider schema).
@immutable
final class CognitoUserPoolLambdaConfig {
  const CognitoUserPoolLambdaConfig({
    this.createAuthChallenge,
    this.customMessage,
    this.defineAuthChallenge,
    this.kmsKeyId,
    this.postAuthentication,
    this.postConfirmation,
    this.preAuthentication,
    this.preSignUp,
    this.preTokenGeneration,
    this.userMigration,
    this.verifyAuthChallengeResponse,
    this.customEmailSender,
    this.customSmsSender,
    this.preTokenGenerationConfig,
  });

  final RefTo<AwsLambdaFunction>? createAuthChallenge;

  final RefTo<AwsLambdaFunction>? customMessage;

  final RefTo<AwsLambdaFunction>? defineAuthChallenge;

  final RefTo<AwsKmsKey>? kmsKeyId;

  final RefTo<AwsLambdaFunction>? postAuthentication;

  final RefTo<AwsLambdaFunction>? postConfirmation;

  final RefTo<AwsLambdaFunction>? preAuthentication;

  final RefTo<AwsLambdaFunction>? preSignUp;

  final RefTo<AwsLambdaFunction>? preTokenGeneration;

  final RefTo<AwsLambdaFunction>? userMigration;

  final RefTo<AwsLambdaFunction>? verifyAuthChallengeResponse;

  final CognitoUserPoolCustomEmailSender? customEmailSender;

  final CognitoUserPoolCustomSmsSender? customSmsSender;

  final CognitoUserPoolPreTokenGenerationConfig? preTokenGenerationConfig;

  @internal
  Map<String, Object?> encode() => {
    'create_auth_challenge': ?createAuthChallenge?.encodeAs('arn').toTfJson(),
    'custom_message': ?customMessage?.encodeAs('arn').toTfJson(),
    'define_auth_challenge': ?defineAuthChallenge?.encodeAs('arn').toTfJson(),
    'kms_key_id': ?kmsKeyId?.encodeAs('arn').toTfJson(),
    'post_authentication': ?postAuthentication?.encodeAs('arn').toTfJson(),
    'post_confirmation': ?postConfirmation?.encodeAs('arn').toTfJson(),
    'pre_authentication': ?preAuthentication?.encodeAs('arn').toTfJson(),
    'pre_sign_up': ?preSignUp?.encodeAs('arn').toTfJson(),
    'pre_token_generation': ?preTokenGeneration?.encodeAs('arn').toTfJson(),
    'user_migration': ?userMigration?.encodeAs('arn').toTfJson(),
    'verify_auth_challenge_response': ?verifyAuthChallengeResponse
        ?.encodeAs('arn')
        .toTfJson(),
    'custom_email_sender': ?customEmailSender?.encode(),
    'custom_sms_sender': ?customSmsSender?.encode(),
    'pre_token_generation_config': ?preTokenGenerationConfig?.encode(),
  };
}

/// Typed helper for the `lambda_config.custom_email_sender` block of
/// `aws_cognito_user_pool` (derived from provider schema).
@immutable
final class CognitoUserPoolCustomEmailSender {
  const CognitoUserPoolCustomEmailSender({
    required this.lambdaArn,
    required this.lambdaVersion,
  });

  final RefTo<AwsLambdaFunction> lambdaArn;

  final CognitoUserPoolCustomEmailSenderLambdaVersion lambdaVersion;

  @internal
  Map<String, Object?> encode() => {
    'lambda_arn': lambdaArn.encodeAs('arn').toTfJson(),
    'lambda_version': lambdaVersion.toTfJson(),
  };
}

/// `lambda_version` — derived from the provider schema description.
extension type const CognitoUserPoolCustomEmailSenderLambdaVersion._(
  TfArg<String> _
)
    implements TfArg<String> {
  CognitoUserPoolCustomEmailSenderLambdaVersion.variable(String name)
    : this._(TfArg.variable(name));
  CognitoUserPoolCustomEmailSenderLambdaVersion.expression(String template)
    : this._(TfArg.expression(template));
  const CognitoUserPoolCustomEmailSenderLambdaVersion.arg(TfArg<String> arg)
    : this._(arg);

  static const v10 = CognitoUserPoolCustomEmailSenderLambdaVersion._(
    TfArgLiteral('V1_0'),
  );

  static const List<CognitoUserPoolCustomEmailSenderLambdaVersion> values = [
    v10,
  ];
}

/// Typed helper for the `lambda_config.custom_sms_sender` block of
/// `aws_cognito_user_pool` (derived from provider schema).
@immutable
final class CognitoUserPoolCustomSmsSender {
  const CognitoUserPoolCustomSmsSender({
    required this.lambdaArn,
    required this.lambdaVersion,
  });

  final RefTo<AwsLambdaFunction> lambdaArn;

  final CognitoUserPoolCustomEmailSenderLambdaVersion lambdaVersion;

  @internal
  Map<String, Object?> encode() => {
    'lambda_arn': lambdaArn.encodeAs('arn').toTfJson(),
    'lambda_version': lambdaVersion.toTfJson(),
  };
}

/// Typed helper for the `lambda_config.pre_token_generation_config` block of
/// `aws_cognito_user_pool` (derived from provider schema).
@immutable
final class CognitoUserPoolPreTokenGenerationConfig {
  const CognitoUserPoolPreTokenGenerationConfig({
    required this.lambdaArn,
    required this.lambdaVersion,
  });

  final RefTo<AwsLambdaFunction> lambdaArn;

  final CognitoUserPoolPreTokenGenerationConfigLambdaVersion lambdaVersion;

  @internal
  Map<String, Object?> encode() => {
    'lambda_arn': lambdaArn.encodeAs('arn').toTfJson(),
    'lambda_version': lambdaVersion.toTfJson(),
  };
}

/// `lambda_version` — derived from the provider schema description.
extension type const CognitoUserPoolPreTokenGenerationConfigLambdaVersion._(
  TfArg<String> _
)
    implements TfArg<String> {
  CognitoUserPoolPreTokenGenerationConfigLambdaVersion.variable(String name)
    : this._(TfArg.variable(name));
  CognitoUserPoolPreTokenGenerationConfigLambdaVersion.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const CognitoUserPoolPreTokenGenerationConfigLambdaVersion.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const v10 = CognitoUserPoolPreTokenGenerationConfigLambdaVersion._(
    TfArgLiteral('V1_0'),
  );
  static const v20 = CognitoUserPoolPreTokenGenerationConfigLambdaVersion._(
    TfArgLiteral('V2_0'),
  );
  static const v30 = CognitoUserPoolPreTokenGenerationConfigLambdaVersion._(
    TfArgLiteral('V3_0'),
  );

  static const List<CognitoUserPoolPreTokenGenerationConfigLambdaVersion>
  values = [v10, v20, v30];
}

/// Typed helper for the `password_policy` block of
/// `aws_cognito_user_pool` (derived from provider schema).
@immutable
final class CognitoUserPoolPasswordPolicy {
  const CognitoUserPoolPasswordPolicy({
    this.minimumLength,
    this.passwordHistorySize,
    this.requireLowercase,
    this.requireNumbers,
    this.requireSymbols,
    this.requireUppercase,
    this.temporaryPasswordValidityDays,
  });

  final TfArg<num>? minimumLength;

  final TfArg<num>? passwordHistorySize;

  final TfArg<bool>? requireLowercase;

  final TfArg<bool>? requireNumbers;

  final TfArg<bool>? requireSymbols;

  final TfArg<bool>? requireUppercase;

  final TfArg<num>? temporaryPasswordValidityDays;

  @internal
  Map<String, Object?> encode() => {
    'minimum_length': ?minimumLength?.toTfJson(),
    'password_history_size': ?passwordHistorySize?.toTfJson(),
    'require_lowercase': ?requireLowercase?.toTfJson(),
    'require_numbers': ?requireNumbers?.toTfJson(),
    'require_symbols': ?requireSymbols?.toTfJson(),
    'require_uppercase': ?requireUppercase?.toTfJson(),
    'temporary_password_validity_days': ?temporaryPasswordValidityDays
        ?.toTfJson(),
  };
}

/// Typed helper for the `schema` block of
/// `aws_cognito_user_pool` (derived from provider schema).
@immutable
final class CognitoUserPoolSchema {
  const CognitoUserPoolSchema({
    required this.attributeDataType,
    this.developerOnlyAttribute,
    this.mutable,
    required this.name,
    this.required,
    this.numberAttributeConstraints,
    this.stringAttributeConstraints,
  });

  final CognitoUserPoolAttributeDataType attributeDataType;

  final TfArg<bool>? developerOnlyAttribute;

  final TfArg<bool>? mutable;

  final TfArg<String> name;

  final TfArg<bool>? required;

  final CognitoUserPoolNumberAttributeConstraints? numberAttributeConstraints;

  final CognitoUserPoolStringAttributeConstraints? stringAttributeConstraints;

  @internal
  Map<String, Object?> encode() => {
    'attribute_data_type': attributeDataType.toTfJson(),
    'developer_only_attribute': ?developerOnlyAttribute?.toTfJson(),
    'mutable': ?mutable?.toTfJson(),
    'name': name.toTfJson(),
    'required': ?required?.toTfJson(),
    'number_attribute_constraints': ?numberAttributeConstraints?.encode(),
    'string_attribute_constraints': ?stringAttributeConstraints?.encode(),
  };
}

/// `attribute_data_type` — derived from the provider schema description.
extension type const CognitoUserPoolAttributeDataType._(TfArg<String> _)
    implements TfArg<String> {
  CognitoUserPoolAttributeDataType.variable(String name)
    : this._(TfArg.variable(name));
  CognitoUserPoolAttributeDataType.expression(String template)
    : this._(TfArg.expression(template));
  const CognitoUserPoolAttributeDataType.arg(TfArg<String> arg) : this._(arg);

  static const string = CognitoUserPoolAttributeDataType._(
    TfArgLiteral('String'),
  );
  static const number = CognitoUserPoolAttributeDataType._(
    TfArgLiteral('Number'),
  );
  static const dateTime = CognitoUserPoolAttributeDataType._(
    TfArgLiteral('DateTime'),
  );
  static const boolean = CognitoUserPoolAttributeDataType._(
    TfArgLiteral('Boolean'),
  );

  static const List<CognitoUserPoolAttributeDataType> values = [
    string,
    number,
    dateTime,
    boolean,
  ];
}

/// Typed helper for the `schema.number_attribute_constraints` block of
/// `aws_cognito_user_pool` (derived from provider schema).
@immutable
final class CognitoUserPoolNumberAttributeConstraints {
  const CognitoUserPoolNumberAttributeConstraints({
    this.maxValue,
    this.minValue,
  });

  final TfArg<String>? maxValue;

  final TfArg<String>? minValue;

  @internal
  Map<String, Object?> encode() => {
    'max_value': ?maxValue?.toTfJson(),
    'min_value': ?minValue?.toTfJson(),
  };
}

/// Typed helper for the `schema.string_attribute_constraints` block of
/// `aws_cognito_user_pool` (derived from provider schema).
@immutable
final class CognitoUserPoolStringAttributeConstraints {
  const CognitoUserPoolStringAttributeConstraints({
    this.maxLength,
    this.minLength,
  });

  final TfArg<String>? maxLength;

  final TfArg<String>? minLength;

  @internal
  Map<String, Object?> encode() => {
    'max_length': ?maxLength?.toTfJson(),
    'min_length': ?minLength?.toTfJson(),
  };
}

/// Typed helper for the `sign_in_policy` block of
/// `aws_cognito_user_pool` (derived from provider schema).
@immutable
final class CognitoUserPoolSignInPolicy {
  const CognitoUserPoolSignInPolicy({this.allowedFirstAuthFactors});

  final List<CognitoUserPoolAllowedFirstAuthFactors>? allowedFirstAuthFactors;

  @internal
  Map<String, Object?> encode() => {
    'allowed_first_auth_factors': ?allowedFirstAuthFactors?.toTfJson(),
  };
}

/// `allowed_first_auth_factors` — derived from the provider schema description.
extension type const CognitoUserPoolAllowedFirstAuthFactors._(TfArg<String> _)
    implements TfArg<String> {
  CognitoUserPoolAllowedFirstAuthFactors.variable(String name)
    : this._(TfArg.variable(name));
  CognitoUserPoolAllowedFirstAuthFactors.expression(String template)
    : this._(TfArg.expression(template));
  const CognitoUserPoolAllowedFirstAuthFactors.arg(TfArg<String> arg)
    : this._(arg);
  CognitoUserPoolAllowedFirstAuthFactors.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const password = CognitoUserPoolAllowedFirstAuthFactors._(
    TfArgLiteral('PASSWORD'),
  );
  static const emailOtp = CognitoUserPoolAllowedFirstAuthFactors._(
    TfArgLiteral('EMAIL_OTP'),
  );
  static const smsOtp = CognitoUserPoolAllowedFirstAuthFactors._(
    TfArgLiteral('SMS_OTP'),
  );
  static const webAuthn = CognitoUserPoolAllowedFirstAuthFactors._(
    TfArgLiteral('WEB_AUTHN'),
  );
  static const softwareToken = CognitoUserPoolAllowedFirstAuthFactors._(
    TfArgLiteral('SOFTWARE_TOKEN'),
  );

  static const List<CognitoUserPoolAllowedFirstAuthFactors> values = [
    password,
    emailOtp,
    smsOtp,
    webAuthn,
    softwareToken,
  ];
}

/// Typed helper for the `sms_configuration` block of
/// `aws_cognito_user_pool` (derived from provider schema).
@immutable
final class CognitoUserPoolSmsConfiguration {
  const CognitoUserPoolSmsConfiguration({
    required this.externalId,
    required this.snsCallerArn,
    this.snsRegion,
  });

  final TfArg<String> externalId;

  final RefTo<AwsIamRole> snsCallerArn;

  final TfArg<String>? snsRegion;

  @internal
  Map<String, Object?> encode() => {
    'external_id': externalId.toTfJson(),
    'sns_caller_arn': snsCallerArn.encodeAs('arn').toTfJson(),
    'sns_region': ?snsRegion?.toTfJson(),
  };
}

/// Typed helper for the `software_token_mfa_configuration` block of
/// `aws_cognito_user_pool` (derived from provider schema).
@immutable
final class CognitoUserPoolSoftwareTokenMfaConfiguration {
  const CognitoUserPoolSoftwareTokenMfaConfiguration({required this.enabled});

  final TfArg<bool> enabled;

  @internal
  Map<String, Object?> encode() => {'enabled': enabled.toTfJson()};
}

/// Typed helper for the `user_attribute_update_settings` block of
/// `aws_cognito_user_pool` (derived from provider schema).
@immutable
final class CognitoUserPoolUserAttributeUpdateSettings {
  const CognitoUserPoolUserAttributeUpdateSettings({
    required this.attributesRequireVerificationBeforeUpdate,
  });

  final List<CognitoUserPoolAttributesRequireVerificationBeforeUpdate>
  attributesRequireVerificationBeforeUpdate;

  @internal
  Map<String, Object?> encode() => {
    'attributes_require_verification_before_update':
        attributesRequireVerificationBeforeUpdate.toTfJson(),
  };
}

/// `attributes_require_verification_before_update` — derived from the provider schema description.
extension type const CognitoUserPoolAttributesRequireVerificationBeforeUpdate._(
  TfArg<String> _
)
    implements TfArg<String> {
  CognitoUserPoolAttributesRequireVerificationBeforeUpdate.variable(String name)
    : this._(TfArg.variable(name));
  CognitoUserPoolAttributesRequireVerificationBeforeUpdate.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const CognitoUserPoolAttributesRequireVerificationBeforeUpdate.arg(
    TfArg<String> arg,
  ) : this._(arg);
  CognitoUserPoolAttributesRequireVerificationBeforeUpdate.allOf(
    TfArg<List<String>> whole,
  ) : this._(TfArgAll(whole));

  static const phoneNumber =
      CognitoUserPoolAttributesRequireVerificationBeforeUpdate._(
        TfArgLiteral('phone_number'),
      );
  static const email =
      CognitoUserPoolAttributesRequireVerificationBeforeUpdate._(
        TfArgLiteral('email'),
      );

  static const List<CognitoUserPoolAttributesRequireVerificationBeforeUpdate>
  values = [phoneNumber, email];
}

/// Typed helper for the `user_pool_add_ons` block of
/// `aws_cognito_user_pool` (derived from provider schema).
@immutable
final class CognitoUserPoolAddOns {
  const CognitoUserPoolAddOns({
    required this.advancedSecurityMode,
    this.advancedSecurityAdditionalFlows,
  });

  final CognitoUserPoolAdvancedSecurityMode advancedSecurityMode;

  final CognitoUserPoolAdvancedSecurityAdditionalFlows?
  advancedSecurityAdditionalFlows;

  @internal
  Map<String, Object?> encode() => {
    'advanced_security_mode': advancedSecurityMode.toTfJson(),
    'advanced_security_additional_flows': ?advancedSecurityAdditionalFlows
        ?.encode(),
  };
}

/// `advanced_security_mode` — derived from the provider schema description.
extension type const CognitoUserPoolAdvancedSecurityMode._(TfArg<String> _)
    implements TfArg<String> {
  CognitoUserPoolAdvancedSecurityMode.variable(String name)
    : this._(TfArg.variable(name));
  CognitoUserPoolAdvancedSecurityMode.expression(String template)
    : this._(TfArg.expression(template));
  const CognitoUserPoolAdvancedSecurityMode.arg(TfArg<String> arg)
    : this._(arg);

  static const off = CognitoUserPoolAdvancedSecurityMode._(TfArgLiteral('OFF'));
  static const audit = CognitoUserPoolAdvancedSecurityMode._(
    TfArgLiteral('AUDIT'),
  );
  static const enforced = CognitoUserPoolAdvancedSecurityMode._(
    TfArgLiteral('ENFORCED'),
  );

  static const List<CognitoUserPoolAdvancedSecurityMode> values = [
    off,
    audit,
    enforced,
  ];
}

/// Typed helper for the `user_pool_add_ons.advanced_security_additional_flows` block of
/// `aws_cognito_user_pool` (derived from provider schema).
@immutable
final class CognitoUserPoolAdvancedSecurityAdditionalFlows {
  const CognitoUserPoolAdvancedSecurityAdditionalFlows({this.customAuthMode});

  final CognitoUserPoolCustomAuthMode? customAuthMode;

  @internal
  Map<String, Object?> encode() => {
    'custom_auth_mode': ?customAuthMode?.toTfJson(),
  };
}

/// `custom_auth_mode` — derived from the provider schema description.
extension type const CognitoUserPoolCustomAuthMode._(TfArg<String> _)
    implements TfArg<String> {
  CognitoUserPoolCustomAuthMode.variable(String name)
    : this._(TfArg.variable(name));
  CognitoUserPoolCustomAuthMode.expression(String template)
    : this._(TfArg.expression(template));
  const CognitoUserPoolCustomAuthMode.arg(TfArg<String> arg) : this._(arg);

  static const audit = CognitoUserPoolCustomAuthMode._(TfArgLiteral('AUDIT'));
  static const enforced = CognitoUserPoolCustomAuthMode._(
    TfArgLiteral('ENFORCED'),
  );

  static const List<CognitoUserPoolCustomAuthMode> values = [audit, enforced];
}

/// Typed helper for the `username_configuration` block of
/// `aws_cognito_user_pool` (derived from provider schema).
@immutable
final class CognitoUserPoolUsernameConfiguration {
  const CognitoUserPoolUsernameConfiguration({this.caseSensitive});

  final TfArg<bool>? caseSensitive;

  @internal
  Map<String, Object?> encode() => {
    'case_sensitive': ?caseSensitive?.toTfJson(),
  };
}

/// Typed helper for the `verification_message_template` block of
/// `aws_cognito_user_pool` (derived from provider schema).
@immutable
final class CognitoUserPoolVerificationMessageTemplate {
  const CognitoUserPoolVerificationMessageTemplate({
    this.defaultEmailOption,
    this.emailMessage,
    this.emailMessageByLink,
    this.emailSubject,
    this.emailSubjectByLink,
    this.smsMessage,
  });

  final CognitoUserPoolDefaultEmailOption? defaultEmailOption;

  final TfArg<String>? emailMessage;

  final TfArg<String>? emailMessageByLink;

  final TfArg<String>? emailSubject;

  final TfArg<String>? emailSubjectByLink;

  final TfArg<String>? smsMessage;

  @internal
  Map<String, Object?> encode() => {
    'default_email_option': ?defaultEmailOption?.toTfJson(),
    'email_message': ?emailMessage?.toTfJson(),
    'email_message_by_link': ?emailMessageByLink?.toTfJson(),
    'email_subject': ?emailSubject?.toTfJson(),
    'email_subject_by_link': ?emailSubjectByLink?.toTfJson(),
    'sms_message': ?smsMessage?.toTfJson(),
  };
}

/// `default_email_option` — derived from the provider schema description.
extension type const CognitoUserPoolDefaultEmailOption._(TfArg<String> _)
    implements TfArg<String> {
  CognitoUserPoolDefaultEmailOption.variable(String name)
    : this._(TfArg.variable(name));
  CognitoUserPoolDefaultEmailOption.expression(String template)
    : this._(TfArg.expression(template));
  const CognitoUserPoolDefaultEmailOption.arg(TfArg<String> arg) : this._(arg);

  static const confirmWithLink = CognitoUserPoolDefaultEmailOption._(
    TfArgLiteral('CONFIRM_WITH_LINK'),
  );
  static const confirmWithCode = CognitoUserPoolDefaultEmailOption._(
    TfArgLiteral('CONFIRM_WITH_CODE'),
  );

  static const List<CognitoUserPoolDefaultEmailOption> values = [
    confirmWithLink,
    confirmWithCode,
  ];
}

/// Typed helper for the `web_authn_configuration` block of
/// `aws_cognito_user_pool` (derived from provider schema).
@immutable
final class CognitoUserPoolWebAuthnConfiguration {
  const CognitoUserPoolWebAuthnConfiguration({
    this.relyingPartyId,
    this.userVerification,
  });

  final TfArg<String>? relyingPartyId;

  final CognitoUserPoolUserVerification? userVerification;

  @internal
  Map<String, Object?> encode() => {
    'relying_party_id': ?relyingPartyId?.toTfJson(),
    'user_verification': ?userVerification?.toTfJson(),
  };
}

/// `user_verification` — derived from the provider schema description.
extension type const CognitoUserPoolUserVerification._(TfArg<String> _)
    implements TfArg<String> {
  CognitoUserPoolUserVerification.variable(String name)
    : this._(TfArg.variable(name));
  CognitoUserPoolUserVerification.expression(String template)
    : this._(TfArg.expression(template));
  const CognitoUserPoolUserVerification.arg(TfArg<String> arg) : this._(arg);

  static const required = CognitoUserPoolUserVerification._(
    TfArgLiteral('required'),
  );
  static const preferred = CognitoUserPoolUserVerification._(
    TfArgLiteral('preferred'),
  );

  static const List<CognitoUserPoolUserVerification> values = [
    required,
    preferred,
  ];
}

/// Factory wrapper for `aws_cognito_user_pool`.
final class AwsCognitoUserPool extends Resource {
  AwsCognitoUserPool(
    super.localName, {
    CognitoUserPoolSignInAttributes? signInAttributes,
    List<CognitoUserPoolAutoVerifiedAttributes>? autoVerifiedAttributes,
    CognitoUserPoolDeletionProtection? deletionProtection,
    TfArg<String>? emailVerificationMessage,
    TfArg<String>? emailVerificationSubject,
    CognitoUserPoolMfaConfiguration? mfaConfiguration,
    required TfArg<String> name,
    TfArg<String>? region,
    TfArg<String>? smsAuthenticationMessage,
    TfArg<String>? smsVerificationMessage,
    TfArg<Map<String, String>>? tags,
    CognitoUserPoolTier? userPoolTier,
    CognitoUserPoolAccountRecoverySetting? accountRecoverySetting,
    CognitoUserPoolAdminCreateUserConfig? adminCreateUserConfig,
    CognitoUserPoolDeviceConfiguration? deviceConfiguration,
    CognitoUserPoolEmailConfiguration? emailConfiguration,
    CognitoUserPoolEmailMfaConfiguration? emailMfaConfiguration,
    CognitoUserPoolLambdaConfig? lambdaConfig,
    CognitoUserPoolPasswordPolicy? passwordPolicy,
    List<CognitoUserPoolSchema>? schema,
    CognitoUserPoolSignInPolicy? signInPolicy,
    CognitoUserPoolSmsConfiguration? smsConfiguration,
    CognitoUserPoolSoftwareTokenMfaConfiguration? softwareTokenMfaConfiguration,
    CognitoUserPoolUserAttributeUpdateSettings? userAttributeUpdateSettings,
    CognitoUserPoolAddOns? userPoolAddOns,
    CognitoUserPoolUsernameConfiguration? usernameConfiguration,
    CognitoUserPoolVerificationMessageTemplate? verificationMessageTemplate,
    CognitoUserPoolWebAuthnConfiguration? webAuthnConfiguration,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...?signInAttributes?.argMap,
           'auto_verified_attributes': ?autoVerifiedAttributes?.encode(),
           'deletion_protection': ?deletionProtection,
           'email_verification_message': ?emailVerificationMessage,
           'email_verification_subject': ?emailVerificationSubject,
           'mfa_configuration': ?mfaConfiguration,
           'name': name,
           'region': ?region,
           'sms_authentication_message': ?smsAuthenticationMessage,
           'sms_verification_message': ?smsVerificationMessage,
           'tags': ?tags,
           'user_pool_tier': ?userPoolTier,
           if (accountRecoverySetting != null)
             'account_recovery_setting': TfArg.literal(
               accountRecoverySetting.encode(),
             ),
           if (adminCreateUserConfig != null)
             'admin_create_user_config': TfArg.literal(
               adminCreateUserConfig.encode(),
             ),
           if (deviceConfiguration != null)
             'device_configuration': TfArg.literal(
               deviceConfiguration.encode(),
             ),
           if (emailConfiguration != null)
             'email_configuration': TfArg.literal(emailConfiguration.encode()),
           if (emailMfaConfiguration != null)
             'email_mfa_configuration': TfArg.literal(
               emailMfaConfiguration.encode(),
             ),
           if (lambdaConfig != null)
             'lambda_config': TfArg.literal(lambdaConfig.encode()),
           if (passwordPolicy != null)
             'password_policy': TfArg.literal(passwordPolicy.encode()),
           if (schema != null)
             'schema': TfArg.literal([for (final e in schema) e.encode()]),
           if (signInPolicy != null)
             'sign_in_policy': TfArg.literal(signInPolicy.encode()),
           if (smsConfiguration != null)
             'sms_configuration': TfArg.literal(smsConfiguration.encode()),
           if (softwareTokenMfaConfiguration != null)
             'software_token_mfa_configuration': TfArg.literal(
               softwareTokenMfaConfiguration.encode(),
             ),
           if (userAttributeUpdateSettings != null)
             'user_attribute_update_settings': TfArg.literal(
               userAttributeUpdateSettings.encode(),
             ),
           if (userPoolAddOns != null)
             'user_pool_add_ons': TfArg.literal(userPoolAddOns.encode()),
           if (usernameConfiguration != null)
             'username_configuration': TfArg.literal(
               usernameConfiguration.encode(),
             ),
           if (verificationMessageTemplate != null)
             'verification_message_template': TfArg.literal(
               verificationMessageTemplate.encode(),
             ),
           if (webAuthnConfiguration != null)
             'web_authn_configuration': TfArg.literal(
               webAuthnConfiguration.encode(),
             ),
         },
       );

  static const String tfType = 'aws_cognito_user_pool';

  @override
  Set<String> get sensitiveFields => _awsCognitoUserPoolSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsCognitoUserPool>`.
  RefTo<AwsCognitoUserPool> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `creation_date` attribute.
  TfRef<String> get creationDate =>
      TfRef.attribute<String>(this, 'creation_date');

  /// Reference to `custom_domain` attribute.
  TfRef<String> get customDomain =>
      TfRef.attribute<String>(this, 'custom_domain');

  /// Reference to `domain` attribute.
  TfRef<String> get domain => TfRef.attribute<String>(this, 'domain');

  /// Reference to `endpoint` attribute.
  TfRef<String> get endpoint => TfRef.attribute<String>(this, 'endpoint');

  /// Reference to `estimated_number_of_users` attribute.
  TfRef<num> get estimatedNumberOfUsers =>
      TfRef.attribute<num>(this, 'estimated_number_of_users');

  /// Reference to `last_modified_date` attribute.
  TfRef<String> get lastModifiedDate =>
      TfRef.attribute<String>(this, 'last_modified_date');

  /// Reference to `alias_attributes` attribute.
  TfRef<List<String>> get aliasAttributes =>
      TfRef.attribute<List<String>>(this, 'alias_attributes');

  /// Reference to `auto_verified_attributes` attribute.
  TfRef<List<String>> get autoVerifiedAttributes =>
      TfRef.attribute<List<String>>(this, 'auto_verified_attributes');

  /// Reference to `deletion_protection` attribute.
  TfRef<String> get deletionProtection =>
      TfRef.attribute<String>(this, 'deletion_protection');

  /// Reference to `email_verification_message` attribute.
  TfRef<String> get emailVerificationMessage =>
      TfRef.attribute<String>(this, 'email_verification_message');

  /// Reference to `email_verification_subject` attribute.
  TfRef<String> get emailVerificationSubject =>
      TfRef.attribute<String>(this, 'email_verification_subject');

  /// Reference to `mfa_configuration` attribute.
  TfRef<String> get mfaConfiguration =>
      TfRef.attribute<String>(this, 'mfa_configuration');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `sms_authentication_message` attribute.
  TfRef<String> get smsAuthenticationMessage =>
      TfRef.attribute<String>(this, 'sms_authentication_message');

  /// Reference to `sms_verification_message` attribute.
  TfRef<String> get smsVerificationMessage =>
      TfRef.attribute<String>(this, 'sms_verification_message');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `user_pool_tier` attribute.
  TfRef<String> get userPoolTier =>
      TfRef.attribute<String>(this, 'user_pool_tier');

  /// Reference to `username_attributes` attribute.
  TfRef<List<String>> get usernameAttributes =>
      TfRef.attribute<List<String>>(this, 'username_attributes');
}
