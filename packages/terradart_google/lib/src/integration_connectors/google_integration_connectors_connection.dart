// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_service_attachment.dart'
    show GoogleComputeServiceAttachment;
import '../iam/google_service_account.dart' show GoogleServiceAccount;
import '../kms/google_kms_crypto_key.dart' show GoogleKmsCryptoKey;
import '../pubsub/google_pubsub_topic.dart' show GooglePubsubTopic;
import '../secret_manager/google_secret_manager_secret_version.dart'
    show GoogleSecretManagerSecretVersion;

/// Sensitive field paths for `google_integration_connectors_connection`.
const Set<String> _googleIntegrationConnectorsConnectionSensitive = <String>{};

/// Integration Connectors Connection Eventing Enablement enum for `eventing_enablement_type`.
extension type const IntegrationConnectorsConnectionEventingEnablementType._(
  TfArg<String> _
)
    implements TfArg<String> {
  IntegrationConnectorsConnectionEventingEnablementType.variable(String name)
    : this._(TfArg.variable(name));
  IntegrationConnectorsConnectionEventingEnablementType.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const IntegrationConnectorsConnectionEventingEnablementType.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const eventingAndConnection =
      IntegrationConnectorsConnectionEventingEnablementType._(
        TfArgLiteral('EVENTING_AND_CONNECTION'),
      );
  static const onlyEventing =
      IntegrationConnectorsConnectionEventingEnablementType._(
        TfArgLiteral('ONLY_EVENTING'),
      );

  static const List<IntegrationConnectorsConnectionEventingEnablementType>
  values = [eventingAndConnection, onlyEventing];
}

/// Typed helper for the `auth_config` block of
/// `google_integration_connectors_connection` (derived from provider schema).
@immutable
final class IntegrationConnectorsConnectionAuthConfig {
  const IntegrationConnectorsConnectionAuthConfig({
    this.authKey,
    required this.authType,
    this.additionalVariable,
    this.oauth2AuthCodeFlow,
    this.oauth2ClientCredentials,
    this.oauth2JwtBearer,
    this.sshPublicKey,
    this.userPassword,
  });

  final TfArg<String>? authKey;

  final IntegrationConnectorsConnectionAuthType authType;

  final List<IntegrationConnectorsConnectionAuthConfigAdditionalVariable>?
  additionalVariable;

  final IntegrationConnectorsConnectionOauth2AuthCodeFlow? oauth2AuthCodeFlow;

  final IntegrationConnectorsConnectionOauth2ClientCredentials?
  oauth2ClientCredentials;

  final IntegrationConnectorsConnectionOauth2JwtBearer? oauth2JwtBearer;

  final IntegrationConnectorsConnectionSshPublicKey? sshPublicKey;

  final IntegrationConnectorsConnectionUserPassword? userPassword;

  @internal
  Map<String, Object?> encode() => {
    'auth_key': ?authKey?.toTfJson(),
    'auth_type': authType.toTfJson(),
    if (additionalVariable != null)
      'additional_variable': [for (final e in additionalVariable!) e.encode()],
    'oauth2_auth_code_flow': ?oauth2AuthCodeFlow?.encode(),
    'oauth2_client_credentials': ?oauth2ClientCredentials?.encode(),
    'oauth2_jwt_bearer': ?oauth2JwtBearer?.encode(),
    'ssh_public_key': ?sshPublicKey?.encode(),
    'user_password': ?userPassword?.encode(),
  };
}

/// `auth_type` — derived from the provider schema description.
extension type const IntegrationConnectorsConnectionAuthType._(TfArg<String> _)
    implements TfArg<String> {
  IntegrationConnectorsConnectionAuthType.variable(String name)
    : this._(TfArg.variable(name));
  IntegrationConnectorsConnectionAuthType.expression(String template)
    : this._(TfArg.expression(template));
  const IntegrationConnectorsConnectionAuthType.arg(TfArg<String> arg)
    : this._(arg);

  static const authTypeUnspecified = IntegrationConnectorsConnectionAuthType._(
    TfArgLiteral('AUTH_TYPE_UNSPECIFIED'),
  );
  static const userPassword = IntegrationConnectorsConnectionAuthType._(
    TfArgLiteral('USER_PASSWORD'),
  );
  static const oauth2JwtBearer = IntegrationConnectorsConnectionAuthType._(
    TfArgLiteral('OAUTH2_JWT_BEARER'),
  );
  static const oauth2ClientCredentials =
      IntegrationConnectorsConnectionAuthType._(
        TfArgLiteral('OAUTH2_CLIENT_CREDENTIALS'),
      );
  static const sshPublicKey = IntegrationConnectorsConnectionAuthType._(
    TfArgLiteral('SSH_PUBLIC_KEY'),
  );
  static const oauth2AuthCodeFlow = IntegrationConnectorsConnectionAuthType._(
    TfArgLiteral('OAUTH2_AUTH_CODE_FLOW'),
  );

  static const List<IntegrationConnectorsConnectionAuthType> values = [
    authTypeUnspecified,
    userPassword,
    oauth2JwtBearer,
    oauth2ClientCredentials,
    sshPublicKey,
    oauth2AuthCodeFlow,
  ];
}

/// Typed helper for the `auth_config.additional_variable` block of
/// `google_integration_connectors_connection` (derived from provider schema).
@immutable
final class IntegrationConnectorsConnectionAuthConfigAdditionalVariable {
  const IntegrationConnectorsConnectionAuthConfigAdditionalVariable({
    this.booleanValue,
    this.integerValue,
    required this.key,
    this.stringValue,
    this.encryptionKeyValue,
    this.secretValue,
  });

  final TfArg<bool>? booleanValue;

  final TfArg<num>? integerValue;

  final TfArg<String> key;

  final TfArg<String>? stringValue;

  final IntegrationConnectorsConnectionEncryptionKeyValue? encryptionKeyValue;

  final IntegrationConnectorsConnectionSecretValue? secretValue;

  @internal
  Map<String, Object?> encode() => {
    'boolean_value': ?booleanValue?.toTfJson(),
    'integer_value': ?integerValue?.toTfJson(),
    'key': key.toTfJson(),
    'string_value': ?stringValue?.toTfJson(),
    'encryption_key_value': ?encryptionKeyValue?.encode(),
    'secret_value': ?secretValue?.encode(),
  };
}

/// Typed helper for the `config_variable.encryption_key_value` block of
/// `google_integration_connectors_connection` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class IntegrationConnectorsConnectionEncryptionKeyValue {
  const IntegrationConnectorsConnectionEncryptionKeyValue({
    this.kmsKeyName,
    required this.type,
  });

  final RefTo<GoogleKmsCryptoKey>? kmsKeyName;

  final IntegrationConnectorsConnectionEncryptionKeyValueType type;

  @internal
  Map<String, Object?> encode() => {
    'kms_key_name': ?kmsKeyName?.encodeAs('id').toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const IntegrationConnectorsConnectionEncryptionKeyValueType._(
  TfArg<String> _
)
    implements TfArg<String> {
  IntegrationConnectorsConnectionEncryptionKeyValueType.variable(String name)
    : this._(TfArg.variable(name));
  IntegrationConnectorsConnectionEncryptionKeyValueType.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const IntegrationConnectorsConnectionEncryptionKeyValueType.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const googleManaged =
      IntegrationConnectorsConnectionEncryptionKeyValueType._(
        TfArgLiteral('GOOGLE_MANAGED'),
      );
  static const customerManaged =
      IntegrationConnectorsConnectionEncryptionKeyValueType._(
        TfArgLiteral('CUSTOMER_MANAGED'),
      );

  static const List<IntegrationConnectorsConnectionEncryptionKeyValueType>
  values = [googleManaged, customerManaged];
}

/// Typed helper for the `config_variable.secret_value` block of
/// `google_integration_connectors_connection` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class IntegrationConnectorsConnectionSecretValue {
  const IntegrationConnectorsConnectionSecretValue({
    required this.secretVersion,
  });

  final RefTo<GoogleSecretManagerSecretVersion> secretVersion;

  @internal
  Map<String, Object?> encode() => {
    'secret_version': secretVersion.encodeAs('name').toTfJson(),
  };
}

/// Typed helper for the `auth_config.oauth2_auth_code_flow` block of
/// `google_integration_connectors_connection` (derived from provider schema).
@immutable
final class IntegrationConnectorsConnectionOauth2AuthCodeFlow {
  const IntegrationConnectorsConnectionOauth2AuthCodeFlow({
    this.authUri,
    this.clientId,
    this.enablePkce,
    this.scopes,
    this.clientSecret,
  });

  final TfArg<String>? authUri;

  final TfArg<String>? clientId;

  final TfArg<bool>? enablePkce;

  final TfArg<List<String>>? scopes;

  final IntegrationConnectorsConnectionClientSecret? clientSecret;

  @internal
  Map<String, Object?> encode() => {
    'auth_uri': ?authUri?.toTfJson(),
    'client_id': ?clientId?.toTfJson(),
    'enable_pkce': ?enablePkce?.toTfJson(),
    'scopes': ?scopes?.toTfJson(),
    'client_secret': ?clientSecret?.encode(),
  };
}

/// Typed helper for the `auth_config.oauth2_auth_code_flow.client_secret` block of
/// `google_integration_connectors_connection` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class IntegrationConnectorsConnectionClientSecret {
  const IntegrationConnectorsConnectionClientSecret({
    required this.secretVersion,
  });

  final RefTo<GoogleSecretManagerSecretVersion> secretVersion;

  @internal
  Map<String, Object?> encode() => {
    'secret_version': secretVersion.encodeAs('name').toTfJson(),
  };
}

/// Typed helper for the `auth_config.oauth2_client_credentials` block of
/// `google_integration_connectors_connection` (derived from provider schema).
@immutable
final class IntegrationConnectorsConnectionOauth2ClientCredentials {
  const IntegrationConnectorsConnectionOauth2ClientCredentials({
    required this.clientId,
    this.clientSecret,
  });

  final TfArg<String> clientId;

  final IntegrationConnectorsConnectionClientSecret? clientSecret;

  @internal
  Map<String, Object?> encode() => {
    'client_id': clientId.toTfJson(),
    'client_secret': ?clientSecret?.encode(),
  };
}

/// Typed helper for the `auth_config.oauth2_jwt_bearer` block of
/// `google_integration_connectors_connection` (derived from provider schema).
@immutable
final class IntegrationConnectorsConnectionOauth2JwtBearer {
  const IntegrationConnectorsConnectionOauth2JwtBearer({
    this.clientKey,
    this.jwtClaims,
  });

  final IntegrationConnectorsConnectionClientKey? clientKey;

  final IntegrationConnectorsConnectionJwtClaims? jwtClaims;

  @internal
  Map<String, Object?> encode() => {
    'client_key': ?clientKey?.encode(),
    'jwt_claims': ?jwtClaims?.encode(),
  };
}

/// Typed helper for the `auth_config.oauth2_jwt_bearer.client_key` block of
/// `google_integration_connectors_connection` (derived from provider schema).
@immutable
final class IntegrationConnectorsConnectionClientKey {
  const IntegrationConnectorsConnectionClientKey({required this.secretVersion});

  final RefTo<GoogleSecretManagerSecretVersion> secretVersion;

  @internal
  Map<String, Object?> encode() => {
    'secret_version': secretVersion.encodeAs('name').toTfJson(),
  };
}

/// Typed helper for the `auth_config.oauth2_jwt_bearer.jwt_claims` block of
/// `google_integration_connectors_connection` (derived from provider schema).
@immutable
final class IntegrationConnectorsConnectionJwtClaims {
  const IntegrationConnectorsConnectionJwtClaims({
    this.audience,
    this.issuer,
    this.subject,
  });

  final TfArg<String>? audience;

  final TfArg<String>? issuer;

  final TfArg<String>? subject;

  @internal
  Map<String, Object?> encode() => {
    'audience': ?audience?.toTfJson(),
    'issuer': ?issuer?.toTfJson(),
    'subject': ?subject?.toTfJson(),
  };
}

/// Typed helper for the `auth_config.ssh_public_key` block of
/// `google_integration_connectors_connection` (derived from provider schema).
@immutable
final class IntegrationConnectorsConnectionSshPublicKey {
  const IntegrationConnectorsConnectionSshPublicKey({
    this.certType,
    required this.username,
    this.sshClientCert,
    this.sshClientCertPass,
  });

  final TfArg<String>? certType;

  final TfArg<String> username;

  final IntegrationConnectorsConnectionSshClientCert? sshClientCert;

  final IntegrationConnectorsConnectionSshClientCertPass? sshClientCertPass;

  @internal
  Map<String, Object?> encode() => {
    'cert_type': ?certType?.toTfJson(),
    'username': username.toTfJson(),
    'ssh_client_cert': ?sshClientCert?.encode(),
    'ssh_client_cert_pass': ?sshClientCertPass?.encode(),
  };
}

/// Typed helper for the `auth_config.ssh_public_key.ssh_client_cert` block of
/// `google_integration_connectors_connection` (derived from provider schema).
@immutable
final class IntegrationConnectorsConnectionSshClientCert {
  const IntegrationConnectorsConnectionSshClientCert({
    required this.secretVersion,
  });

  final RefTo<GoogleSecretManagerSecretVersion> secretVersion;

  @internal
  Map<String, Object?> encode() => {
    'secret_version': secretVersion.encodeAs('name').toTfJson(),
  };
}

/// Typed helper for the `auth_config.ssh_public_key.ssh_client_cert_pass` block of
/// `google_integration_connectors_connection` (derived from provider schema).
@immutable
final class IntegrationConnectorsConnectionSshClientCertPass {
  const IntegrationConnectorsConnectionSshClientCertPass({
    required this.secretVersion,
  });

  final RefTo<GoogleSecretManagerSecretVersion> secretVersion;

  @internal
  Map<String, Object?> encode() => {
    'secret_version': secretVersion.encodeAs('name').toTfJson(),
  };
}

/// Typed helper for the `auth_config.user_password` block of
/// `google_integration_connectors_connection` (derived from provider schema).
@immutable
final class IntegrationConnectorsConnectionUserPassword {
  const IntegrationConnectorsConnectionUserPassword({
    required this.username,
    this.password,
  });

  final TfArg<String> username;

  final IntegrationConnectorsConnectionPassword? password;

  @internal
  Map<String, Object?> encode() => {
    'username': username.toTfJson(),
    'password': ?password?.encode(),
  };
}

/// Typed helper for the `auth_config.user_password.password` block of
/// `google_integration_connectors_connection` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class IntegrationConnectorsConnectionPassword {
  const IntegrationConnectorsConnectionPassword({required this.secretVersion});

  final RefTo<GoogleSecretManagerSecretVersion> secretVersion;

  @internal
  Map<String, Object?> encode() => {
    'secret_version': secretVersion.encodeAs('name').toTfJson(),
  };
}

/// Typed helper for the `config_variable` block of
/// `google_integration_connectors_connection` (derived from provider schema).
@immutable
final class IntegrationConnectorsConnectionConfigVariable {
  const IntegrationConnectorsConnectionConfigVariable({
    this.booleanValue,
    this.integerValue,
    required this.key,
    this.stringValue,
    this.encryptionKeyValue,
    this.secretValue,
  });

  final TfArg<bool>? booleanValue;

  final TfArg<num>? integerValue;

  final TfArg<String> key;

  final TfArg<String>? stringValue;

  final IntegrationConnectorsConnectionEncryptionKeyValue? encryptionKeyValue;

  final IntegrationConnectorsConnectionSecretValue? secretValue;

  @internal
  Map<String, Object?> encode() => {
    'boolean_value': ?booleanValue?.toTfJson(),
    'integer_value': ?integerValue?.toTfJson(),
    'key': key.toTfJson(),
    'string_value': ?stringValue?.toTfJson(),
    'encryption_key_value': ?encryptionKeyValue?.encode(),
    'secret_value': ?secretValue?.encode(),
  };
}

/// Typed helper for the `destination_config` block of
/// `google_integration_connectors_connection` (derived from provider schema).
@immutable
final class IntegrationConnectorsConnectionDestinationConfig {
  const IntegrationConnectorsConnectionDestinationConfig({
    required this.key,
    this.destination,
  });

  final TfArg<String> key;

  final List<IntegrationConnectorsConnectionDestination>? destination;

  @internal
  Map<String, Object?> encode() => {
    'key': key.toTfJson(),
    if (destination != null)
      'destination': [for (final e in destination!) e.encode()],
  };
}

/// Typed helper for the `destination_config.destination` block of
/// `google_integration_connectors_connection` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class IntegrationConnectorsConnectionDestination {
  const IntegrationConnectorsConnectionDestination({
    this.host,
    this.port,
    this.serviceAttachment,
  });

  final TfArg<String>? host;

  final TfArg<num>? port;

  final RefTo<GoogleComputeServiceAttachment>? serviceAttachment;

  @internal
  Map<String, Object?> encode() => {
    'host': ?host?.toTfJson(),
    'port': ?port?.toTfJson(),
    'service_attachment': ?serviceAttachment?.encodeAs('id').toTfJson(),
  };
}

/// Typed helper for the `eventing_config` block of
/// `google_integration_connectors_connection` (derived from provider schema).
@immutable
final class IntegrationConnectorsConnectionEventingConfig {
  const IntegrationConnectorsConnectionEventingConfig({
    this.allowedEventTypes,
    this.enrichmentEnabled,
    this.globalEventFilter,
    this.additionalVariable,
    this.authConfig,
    this.deadLetterConfig,
    this.enrichmentConfig,
    required this.registrationDestinationConfig,
  });

  final TfArg<List<String>>? allowedEventTypes;

  final TfArg<bool>? enrichmentEnabled;

  final TfArg<String>? globalEventFilter;

  final List<IntegrationConnectorsConnectionEventingConfigAdditionalVariable>?
  additionalVariable;

  final IntegrationConnectorsConnectionEventingConfigAuthConfig? authConfig;

  final IntegrationConnectorsConnectionDeadLetterConfig? deadLetterConfig;

  final IntegrationConnectorsConnectionEnrichmentConfig? enrichmentConfig;

  final IntegrationConnectorsConnectionRegistrationDestinationConfig
  registrationDestinationConfig;

  @internal
  Map<String, Object?> encode() => {
    'allowed_event_types': ?allowedEventTypes?.toTfJson(),
    'enrichment_enabled': ?enrichmentEnabled?.toTfJson(),
    'global_event_filter': ?globalEventFilter?.toTfJson(),
    if (additionalVariable != null)
      'additional_variable': [for (final e in additionalVariable!) e.encode()],
    'auth_config': ?authConfig?.encode(),
    'dead_letter_config': ?deadLetterConfig?.encode(),
    'enrichment_config': ?enrichmentConfig?.encode(),
    'registration_destination_config': registrationDestinationConfig.encode(),
  };
}

/// Typed helper for the `eventing_config.additional_variable` block of
/// `google_integration_connectors_connection` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class IntegrationConnectorsConnectionEventingConfigAdditionalVariable {
  const IntegrationConnectorsConnectionEventingConfigAdditionalVariable({
    this.booleanValue,
    this.integerValue,
    required this.key,
    this.stringValue,
    this.encryptionKeyValue,
    this.secretValue,
  });

  final TfArg<bool>? booleanValue;

  final TfArg<num>? integerValue;

  final TfArg<String> key;

  final TfArg<String>? stringValue;

  final IntegrationConnectorsConnectionAdditionalVariableEncryptionKeyValue?
  encryptionKeyValue;

  final IntegrationConnectorsConnectionSecretValue? secretValue;

  @internal
  Map<String, Object?> encode() => {
    'boolean_value': ?booleanValue?.toTfJson(),
    'integer_value': ?integerValue?.toTfJson(),
    'key': key.toTfJson(),
    'string_value': ?stringValue?.toTfJson(),
    'encryption_key_value': ?encryptionKeyValue?.encode(),
    'secret_value': ?secretValue?.encode(),
  };
}

/// Typed helper for the `eventing_config.additional_variable.encryption_key_value` block of
/// `google_integration_connectors_connection` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class IntegrationConnectorsConnectionAdditionalVariableEncryptionKeyValue {
  const IntegrationConnectorsConnectionAdditionalVariableEncryptionKeyValue({
    this.kmsKeyName,
    this.type,
  });

  final RefTo<GoogleKmsCryptoKey>? kmsKeyName;

  final IntegrationConnectorsConnectionEncryptionKeyValueType? type;

  @internal
  Map<String, Object?> encode() => {
    'kms_key_name': ?kmsKeyName?.encodeAs('id').toTfJson(),
    'type': ?type?.toTfJson(),
  };
}

/// Typed helper for the `eventing_config.auth_config` block of
/// `google_integration_connectors_connection` (derived from provider schema).
@immutable
final class IntegrationConnectorsConnectionEventingConfigAuthConfig {
  const IntegrationConnectorsConnectionEventingConfigAuthConfig({
    this.authKey,
    required this.authType,
    this.additionalVariable,
    required this.userPassword,
  });

  final TfArg<String>? authKey;

  final IntegrationConnectorsConnectionAuthConfigAuthType authType;

  final List<IntegrationConnectorsConnectionEventingConfigAdditionalVariable>?
  additionalVariable;

  final IntegrationConnectorsConnectionAuthConfigUserPassword userPassword;

  @internal
  Map<String, Object?> encode() => {
    'auth_key': ?authKey?.toTfJson(),
    'auth_type': authType.toTfJson(),
    if (additionalVariable != null)
      'additional_variable': [for (final e in additionalVariable!) e.encode()],
    'user_password': userPassword.encode(),
  };
}

/// `auth_type` — derived from the provider schema description.
extension type const IntegrationConnectorsConnectionAuthConfigAuthType._(
  TfArg<String> _
)
    implements TfArg<String> {
  IntegrationConnectorsConnectionAuthConfigAuthType.variable(String name)
    : this._(TfArg.variable(name));
  IntegrationConnectorsConnectionAuthConfigAuthType.expression(String template)
    : this._(TfArg.expression(template));
  const IntegrationConnectorsConnectionAuthConfigAuthType.arg(TfArg<String> arg)
    : this._(arg);

  static const userPassword =
      IntegrationConnectorsConnectionAuthConfigAuthType._(
        TfArgLiteral('USER_PASSWORD'),
      );

  static const List<IntegrationConnectorsConnectionAuthConfigAuthType> values =
      [userPassword];
}

/// Typed helper for the `eventing_config.auth_config.user_password` block of
/// `google_integration_connectors_connection` (derived from provider schema).
@immutable
final class IntegrationConnectorsConnectionAuthConfigUserPassword {
  const IntegrationConnectorsConnectionAuthConfigUserPassword({
    this.username,
    this.password,
  });

  final TfArg<String>? username;

  final IntegrationConnectorsConnectionPassword? password;

  @internal
  Map<String, Object?> encode() => {
    'username': ?username?.toTfJson(),
    'password': ?password?.encode(),
  };
}

/// Typed helper for the `eventing_config.dead_letter_config` block of
/// `google_integration_connectors_connection` (derived from provider schema).
@immutable
final class IntegrationConnectorsConnectionDeadLetterConfig {
  const IntegrationConnectorsConnectionDeadLetterConfig({
    required this.projectId,
    required this.topic,
  });

  final TfArg<String> projectId;

  final RefTo<GooglePubsubTopic> topic;

  @internal
  Map<String, Object?> encode() => {
    'project_id': projectId.toTfJson(),
    'topic': topic.encodeAs('id').toTfJson(),
  };
}

/// Typed helper for the `eventing_config.enrichment_config` block of
/// `google_integration_connectors_connection` (derived from provider schema).
@immutable
final class IntegrationConnectorsConnectionEnrichmentConfig {
  const IntegrationConnectorsConnectionEnrichmentConfig({this.appendAcl});

  final TfArg<bool>? appendAcl;

  @internal
  Map<String, Object?> encode() => {'append_acl': ?appendAcl?.toTfJson()};
}

/// Typed helper for the `eventing_config.registration_destination_config` block of
/// `google_integration_connectors_connection` (derived from provider schema).
@immutable
final class IntegrationConnectorsConnectionRegistrationDestinationConfig {
  const IntegrationConnectorsConnectionRegistrationDestinationConfig({
    this.key,
    this.destination,
  });

  final TfArg<String>? key;

  final List<IntegrationConnectorsConnectionDestination>? destination;

  @internal
  Map<String, Object?> encode() => {
    'key': ?key?.toTfJson(),
    if (destination != null)
      'destination': [for (final e in destination!) e.encode()],
  };
}

/// Typed helper for the `lock_config` block of
/// `google_integration_connectors_connection` (derived from provider schema).
@immutable
final class IntegrationConnectorsConnectionLockConfig {
  const IntegrationConnectorsConnectionLockConfig({
    required this.locked,
    this.reason,
  });

  final TfArg<bool> locked;

  final TfArg<String>? reason;

  @internal
  Map<String, Object?> encode() => {
    'locked': locked.toTfJson(),
    'reason': ?reason?.toTfJson(),
  };
}

/// Typed helper for the `log_config` block of
/// `google_integration_connectors_connection` (derived from provider schema).
@immutable
final class IntegrationConnectorsConnectionLogConfig {
  const IntegrationConnectorsConnectionLogConfig({
    required this.enabled,
    this.level,
  });

  final TfArg<bool> enabled;

  final IntegrationConnectorsConnectionLevel? level;

  @internal
  Map<String, Object?> encode() => {
    'enabled': enabled.toTfJson(),
    'level': ?level?.toTfJson(),
  };
}

/// `level` — derived from the provider schema description.
extension type const IntegrationConnectorsConnectionLevel._(TfArg<String> _)
    implements TfArg<String> {
  IntegrationConnectorsConnectionLevel.variable(String name)
    : this._(TfArg.variable(name));
  IntegrationConnectorsConnectionLevel.expression(String template)
    : this._(TfArg.expression(template));
  const IntegrationConnectorsConnectionLevel.arg(TfArg<String> arg)
    : this._(arg);

  static const logLevelUnspecified = IntegrationConnectorsConnectionLevel._(
    TfArgLiteral('LOG_LEVEL_UNSPECIFIED'),
  );
  static const error = IntegrationConnectorsConnectionLevel._(
    TfArgLiteral('ERROR'),
  );
  static const info = IntegrationConnectorsConnectionLevel._(
    TfArgLiteral('INFO'),
  );
  static const debug = IntegrationConnectorsConnectionLevel._(
    TfArgLiteral('DEBUG'),
  );

  static const List<IntegrationConnectorsConnectionLevel> values = [
    logLevelUnspecified,
    error,
    info,
    debug,
  ];
}

/// Typed helper for the `node_config` block of
/// `google_integration_connectors_connection` (derived from provider schema).
@immutable
final class IntegrationConnectorsConnectionNodeConfig {
  const IntegrationConnectorsConnectionNodeConfig({
    this.maxNodeCount,
    this.minNodeCount,
  });

  final TfArg<num>? maxNodeCount;

  final TfArg<num>? minNodeCount;

  @internal
  Map<String, Object?> encode() => {
    'max_node_count': ?maxNodeCount?.toTfJson(),
    'min_node_count': ?minNodeCount?.toTfJson(),
  };
}

/// Typed helper for the `ssl_config` block of
/// `google_integration_connectors_connection` (derived from provider schema).
@immutable
final class IntegrationConnectorsConnectionSslConfig {
  const IntegrationConnectorsConnectionSslConfig({
    this.clientCertType,
    this.serverCertType,
    this.trustModel,
    required this.type,
    this.useSsl,
    this.additionalVariable,
    this.clientCertificate,
    this.clientPrivateKey,
    this.clientPrivateKeyPass,
    this.privateServerCertificate,
  });

  final IntegrationConnectorsConnectionClientCertType? clientCertType;

  final IntegrationConnectorsConnectionServerCertType? serverCertType;

  final IntegrationConnectorsConnectionTrustModel? trustModel;

  final IntegrationConnectorsConnectionType type;

  final TfArg<bool>? useSsl;

  final List<IntegrationConnectorsConnectionEventingConfigAdditionalVariable>?
  additionalVariable;

  final IntegrationConnectorsConnectionClientCertificate? clientCertificate;

  final IntegrationConnectorsConnectionClientPrivateKey? clientPrivateKey;

  final IntegrationConnectorsConnectionClientPrivateKeyPass?
  clientPrivateKeyPass;

  final IntegrationConnectorsConnectionPrivateServerCertificate?
  privateServerCertificate;

  @internal
  Map<String, Object?> encode() => {
    'client_cert_type': ?clientCertType?.toTfJson(),
    'server_cert_type': ?serverCertType?.toTfJson(),
    'trust_model': ?trustModel?.toTfJson(),
    'type': type.toTfJson(),
    'use_ssl': ?useSsl?.toTfJson(),
    if (additionalVariable != null)
      'additional_variable': [for (final e in additionalVariable!) e.encode()],
    'client_certificate': ?clientCertificate?.encode(),
    'client_private_key': ?clientPrivateKey?.encode(),
    'client_private_key_pass': ?clientPrivateKeyPass?.encode(),
    'private_server_certificate': ?privateServerCertificate?.encode(),
  };
}

/// `client_cert_type` — derived from the provider schema description.
extension type const IntegrationConnectorsConnectionClientCertType._(
  TfArg<String> _
)
    implements TfArg<String> {
  IntegrationConnectorsConnectionClientCertType.variable(String name)
    : this._(TfArg.variable(name));
  IntegrationConnectorsConnectionClientCertType.expression(String template)
    : this._(TfArg.expression(template));
  const IntegrationConnectorsConnectionClientCertType.arg(TfArg<String> arg)
    : this._(arg);

  static const pem = IntegrationConnectorsConnectionClientCertType._(
    TfArgLiteral('PEM'),
  );

  static const List<IntegrationConnectorsConnectionClientCertType> values = [
    pem,
  ];
}

/// `server_cert_type` — derived from the provider schema description.
extension type const IntegrationConnectorsConnectionServerCertType._(
  TfArg<String> _
)
    implements TfArg<String> {
  IntegrationConnectorsConnectionServerCertType.variable(String name)
    : this._(TfArg.variable(name));
  IntegrationConnectorsConnectionServerCertType.expression(String template)
    : this._(TfArg.expression(template));
  const IntegrationConnectorsConnectionServerCertType.arg(TfArg<String> arg)
    : this._(arg);

  static const pem = IntegrationConnectorsConnectionServerCertType._(
    TfArgLiteral('PEM'),
  );

  static const List<IntegrationConnectorsConnectionServerCertType> values = [
    pem,
  ];
}

/// `trust_model` — derived from the provider schema description.
extension type const IntegrationConnectorsConnectionTrustModel._(
  TfArg<String> _
)
    implements TfArg<String> {
  IntegrationConnectorsConnectionTrustModel.variable(String name)
    : this._(TfArg.variable(name));
  IntegrationConnectorsConnectionTrustModel.expression(String template)
    : this._(TfArg.expression(template));
  const IntegrationConnectorsConnectionTrustModel.arg(TfArg<String> arg)
    : this._(arg);

  static const public = IntegrationConnectorsConnectionTrustModel._(
    TfArgLiteral('PUBLIC'),
  );
  static const private = IntegrationConnectorsConnectionTrustModel._(
    TfArgLiteral('PRIVATE'),
  );
  static const insecure = IntegrationConnectorsConnectionTrustModel._(
    TfArgLiteral('INSECURE'),
  );

  static const List<IntegrationConnectorsConnectionTrustModel> values = [
    public,
    private,
    insecure,
  ];
}

/// `type` — derived from the provider schema description.
extension type const IntegrationConnectorsConnectionType._(TfArg<String> _)
    implements TfArg<String> {
  IntegrationConnectorsConnectionType.variable(String name)
    : this._(TfArg.variable(name));
  IntegrationConnectorsConnectionType.expression(String template)
    : this._(TfArg.expression(template));
  const IntegrationConnectorsConnectionType.arg(TfArg<String> arg)
    : this._(arg);

  static const tls = IntegrationConnectorsConnectionType._(TfArgLiteral('TLS'));
  static const mtls = IntegrationConnectorsConnectionType._(
    TfArgLiteral('MTLS'),
  );

  static const List<IntegrationConnectorsConnectionType> values = [tls, mtls];
}

/// Typed helper for the `ssl_config.client_certificate` block of
/// `google_integration_connectors_connection` (derived from provider schema).
@immutable
final class IntegrationConnectorsConnectionClientCertificate {
  const IntegrationConnectorsConnectionClientCertificate({
    required this.secretVersion,
  });

  final RefTo<GoogleSecretManagerSecretVersion> secretVersion;

  @internal
  Map<String, Object?> encode() => {
    'secret_version': secretVersion.encodeAs('name').toTfJson(),
  };
}

/// Typed helper for the `ssl_config.client_private_key` block of
/// `google_integration_connectors_connection` (derived from provider schema).
@immutable
final class IntegrationConnectorsConnectionClientPrivateKey {
  const IntegrationConnectorsConnectionClientPrivateKey({
    required this.secretVersion,
  });

  final RefTo<GoogleSecretManagerSecretVersion> secretVersion;

  @internal
  Map<String, Object?> encode() => {
    'secret_version': secretVersion.encodeAs('name').toTfJson(),
  };
}

/// Typed helper for the `ssl_config.client_private_key_pass` block of
/// `google_integration_connectors_connection` (derived from provider schema).
@immutable
final class IntegrationConnectorsConnectionClientPrivateKeyPass {
  const IntegrationConnectorsConnectionClientPrivateKeyPass({
    required this.secretVersion,
  });

  final RefTo<GoogleSecretManagerSecretVersion> secretVersion;

  @internal
  Map<String, Object?> encode() => {
    'secret_version': secretVersion.encodeAs('name').toTfJson(),
  };
}

/// Typed helper for the `ssl_config.private_server_certificate` block of
/// `google_integration_connectors_connection` (derived from provider schema).
@immutable
final class IntegrationConnectorsConnectionPrivateServerCertificate {
  const IntegrationConnectorsConnectionPrivateServerCertificate({
    required this.secretVersion,
  });

  final RefTo<GoogleSecretManagerSecretVersion> secretVersion;

  @internal
  Map<String, Object?> encode() => {
    'secret_version': secretVersion.encodeAs('name').toTfJson(),
  };
}

/// Typed helper for the `traffic_shaping_configs` block of
/// `google_integration_connectors_connection` (derived from provider schema).
@immutable
final class IntegrationConnectorsConnectionTrafficShapingConfigs {
  const IntegrationConnectorsConnectionTrafficShapingConfigs({
    required this.duration,
    required this.quotaLimit,
  });

  final TfArg<String> duration;

  final TfArg<String> quotaLimit;

  @internal
  Map<String, Object?> encode() => {
    'duration': duration.toTfJson(),
    'quota_limit': quotaLimit.toTfJson(),
  };
}

/// Factory wrapper for `google_integration_connectors_connection`.
///
/// An Integration connectors Connection.
///
/// Integration Connectors **connection** — managed connector nodes to a
/// SaaS or Google-managed application (`connector_version`).
///
/// **Cost / apply:** gcp-cost: Integration Connectors `6FFB-B71E-5A0F`
/// Connection nodes to Google managed applications SKU `4AB5-4E41-8DAB`
/// **$0.35/h** (business applications `4E3B-04D1-77FA` **$0.70/h**; data
/// processed `58DF-02CB-FB23` **$10/GiBy** after free tier).
/// billing-behavior: connection node hours bill while the connection
/// exists; destroy stops node charges. Too expensive for apply-smoke even
/// once — debt-only on `terradart-validate`. **Never** wire into
/// apply-smoke.
///
/// Enable `connectors.googleapis.com` before apply. [connectorVersion] is
/// a full resource name under
/// `projects/.../locations/global/providers/.../connectors/.../versions/...`.
final class GoogleIntegrationConnectorsConnection extends Resource {
  GoogleIntegrationConnectorsConnection(
    super.localName, {
    required TfArg<String> name,
    required TfArg<String> location,
    required TfArg<String> connectorVersion,
    TfArg<String>? description,
    RefTo<GoogleServiceAccount>? serviceAccount,
    IntegrationConnectorsConnectionEventingEnablementType?
    eventingEnablementType,
    TfArg<bool>? suspended,
    IntegrationConnectorsConnectionAuthConfig? authConfig,
    List<IntegrationConnectorsConnectionConfigVariable>? configVariable,
    List<IntegrationConnectorsConnectionDestinationConfig>? destinationConfig,
    IntegrationConnectorsConnectionEventingConfig? eventingConfig,
    IntegrationConnectorsConnectionLockConfig? lockConfig,
    IntegrationConnectorsConnectionLogConfig? logConfig,
    IntegrationConnectorsConnectionNodeConfig? nodeConfig,
    IntegrationConnectorsConnectionSslConfig? sslConfig,
    List<IntegrationConnectorsConnectionTrafficShapingConfigs>?
    trafficShapingConfigs,
    TfArg<Map<String, String>>? labels,
    TfArg<bool>? asyncOperationsEnabled,
    TfArg<bool>? authOverrideEnabled,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'location': location,
           'connector_version': connectorVersion,
           'description': ?description,
           'service_account': ?serviceAccount?.encodeAs('email'),
           'eventing_enablement_type': ?eventingEnablementType,
           'suspended': ?suspended,
           if (authConfig != null)
             'auth_config': TfArg.literal(authConfig.encode()),
           if (configVariable != null)
             'config_variable': TfArg.literal([
               for (final e in configVariable) e.encode(),
             ]),
           if (destinationConfig != null)
             'destination_config': TfArg.literal([
               for (final e in destinationConfig) e.encode(),
             ]),
           if (eventingConfig != null)
             'eventing_config': TfArg.literal(eventingConfig.encode()),
           if (lockConfig != null)
             'lock_config': TfArg.literal(lockConfig.encode()),
           if (logConfig != null)
             'log_config': TfArg.literal(logConfig.encode()),
           if (nodeConfig != null)
             'node_config': TfArg.literal(nodeConfig.encode()),
           if (sslConfig != null)
             'ssl_config': TfArg.literal(sslConfig.encode()),
           if (trafficShapingConfigs != null)
             'traffic_shaping_configs': TfArg.literal([
               for (final e in trafficShapingConfigs) e.encode(),
             ]),
           'labels': ?labels,
           'async_operations_enabled': ?asyncOperationsEnabled,
           'auth_override_enabled': ?authOverrideEnabled,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_integration_connectors_connection';

  @override
  Set<String> get sensitiveFields =>
      _googleIntegrationConnectorsConnectionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleIntegrationConnectorsConnection>`.
  RefTo<GoogleIntegrationConnectorsConnection> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `connection_revision` attribute.
  TfRef<String> get connectionRevision =>
      TfRef.attribute<String>(this, 'connection_revision');

  /// Reference to `connector_version_infra_config` attribute.
  TfRef<List<Map<String, Object?>>> get connectorVersionInfraConfig =>
      TfRef.attribute<List<Map<String, Object?>>>(
        this,
        'connector_version_infra_config',
      );

  /// Reference to `connector_version_launch_stage` attribute.
  TfRef<String> get connectorVersionLaunchStage =>
      TfRef.attribute<String>(this, 'connector_version_launch_stage');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `eventing_runtime_data` attribute.
  TfRef<List<Map<String, Object?>>> get eventingRuntimeData =>
      TfRef.attribute<List<Map<String, Object?>>>(
        this,
        'eventing_runtime_data',
      );

  /// Reference to `service_directory` attribute.
  TfRef<String> get serviceDirectory =>
      TfRef.attribute<String>(this, 'service_directory');

  /// Reference to `status` attribute.
  TfRef<List<Map<String, Object?>>> get status =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'status');

  /// Reference to `subscription_type` attribute.
  TfRef<String> get subscriptionType =>
      TfRef.attribute<String>(this, 'subscription_type');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `async_operations_enabled` attribute.
  TfRef<bool> get asyncOperationsEnabled =>
      TfRef.attribute<bool>(this, 'async_operations_enabled');

  /// Reference to `auth_override_enabled` attribute.
  TfRef<bool> get authOverrideEnabled =>
      TfRef.attribute<bool>(this, 'auth_override_enabled');

  /// Reference to `connector_version` attribute.
  TfRef<String> get connectorVersion =>
      TfRef.attribute<String>(this, 'connector_version');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `eventing_enablement_type` attribute.
  TfRef<String> get eventingEnablementType =>
      TfRef.attribute<String>(this, 'eventing_enablement_type');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `service_account` attribute.
  TfRef<String> get serviceAccount =>
      TfRef.attribute<String>(this, 'service_account');

  /// Reference to `suspended` attribute.
  TfRef<bool> get suspended => TfRef.attribute<bool>(this, 'suspended');
}
