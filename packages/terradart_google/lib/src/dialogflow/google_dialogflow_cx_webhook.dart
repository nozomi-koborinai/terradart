// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../dialogflow/google_dialogflow_cx_agent.dart'
    show GoogleDialogflowCxAgent;
import '../dialogflow/google_dialogflow_cx_security_settings.dart'
    show GoogleDialogflowCxSecuritySettings;
import '../iam/google_service_account.dart' show GoogleServiceAccount;

/// Sensitive field paths for `google_dialogflow_cx_webhook`.
const Set<String> _googleDialogflowCxWebhookSensitive = <String>{};

/// Typed helper for the `generic_web_service` block of
/// `google_dialogflow_cx_webhook` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class DialogflowCxWebhookGenericWebService {
  const DialogflowCxWebhookGenericWebService({
    this.allowedCaCerts,
    this.httpMethod,
    this.parameterMapping,
    this.requestBody,
    this.requestHeaders,
    this.secretVersionForUsernamePassword,
    this.serviceAgentAuth,
    required this.uri,
    this.webhookType,
    this.oauthConfig,
    this.secretVersionsForRequestHeaders,
    this.serviceAccountAuthConfig,
  });

  final TfArg<List<String>>? allowedCaCerts;

  final DialogflowCxWebhookHttpMethod? httpMethod;

  final TfArg<Map<String, String>>? parameterMapping;

  final TfArg<String>? requestBody;

  final TfArg<Map<String, String>>? requestHeaders;

  final TfArg<String>? secretVersionForUsernamePassword;

  final DialogflowCxWebhookServiceAgentAuth? serviceAgentAuth;

  final TfArg<String> uri;

  final DialogflowCxWebhookType? webhookType;

  final DialogflowCxWebhookOauthConfig? oauthConfig;

  final List<DialogflowCxWebhookSecretVersionsForRequestHeaders>?
  secretVersionsForRequestHeaders;

  final DialogflowCxWebhookServiceAccountAuthConfig? serviceAccountAuthConfig;

  @internal
  Map<String, Object?> encode() => {
    'allowed_ca_certs': ?allowedCaCerts?.toTfJson(),
    'http_method': ?httpMethod?.toTfJson(),
    'parameter_mapping': ?parameterMapping?.toTfJson(),
    'request_body': ?requestBody?.toTfJson(),
    'request_headers': ?requestHeaders?.toTfJson(),
    'secret_version_for_username_password': ?secretVersionForUsernamePassword
        ?.toTfJson(),
    'service_agent_auth': ?serviceAgentAuth?.toTfJson(),
    'uri': uri.toTfJson(),
    'webhook_type': ?webhookType?.toTfJson(),
    'oauth_config': ?oauthConfig?.encode(),
    if (secretVersionsForRequestHeaders != null)
      'secret_versions_for_request_headers': [
        for (final e in secretVersionsForRequestHeaders!) e.encode(),
      ],
    'service_account_auth_config': ?serviceAccountAuthConfig?.encode(),
  };
}

/// `http_method` — derived from the provider schema description.
extension type const DialogflowCxWebhookHttpMethod._(TfArg<String> _)
    implements TfArg<String> {
  DialogflowCxWebhookHttpMethod.variable(String name)
    : this._(TfArg.variable(name));
  DialogflowCxWebhookHttpMethod.expression(String template)
    : this._(TfArg.expression(template));
  const DialogflowCxWebhookHttpMethod.arg(TfArg<String> arg) : this._(arg);

  static const post = DialogflowCxWebhookHttpMethod._(TfArgLiteral('POST'));
  static const get = DialogflowCxWebhookHttpMethod._(TfArgLiteral('GET'));
  static const head = DialogflowCxWebhookHttpMethod._(TfArgLiteral('HEAD'));
  static const put = DialogflowCxWebhookHttpMethod._(TfArgLiteral('PUT'));
  static const delete = DialogflowCxWebhookHttpMethod._(TfArgLiteral('DELETE'));
  static const patch = DialogflowCxWebhookHttpMethod._(TfArgLiteral('PATCH'));
  static const options = DialogflowCxWebhookHttpMethod._(
    TfArgLiteral('OPTIONS'),
  );

  static const List<DialogflowCxWebhookHttpMethod> values = [
    post,
    get,
    head,
    put,
    delete,
    patch,
    options,
  ];
}

/// `service_agent_auth` — derived from the provider schema description.
extension type const DialogflowCxWebhookServiceAgentAuth._(TfArg<String> _)
    implements TfArg<String> {
  DialogflowCxWebhookServiceAgentAuth.variable(String name)
    : this._(TfArg.variable(name));
  DialogflowCxWebhookServiceAgentAuth.expression(String template)
    : this._(TfArg.expression(template));
  const DialogflowCxWebhookServiceAgentAuth.arg(TfArg<String> arg)
    : this._(arg);

  static const none = DialogflowCxWebhookServiceAgentAuth._(
    TfArgLiteral('NONE'),
  );
  static const idToken = DialogflowCxWebhookServiceAgentAuth._(
    TfArgLiteral('ID_TOKEN'),
  );
  static const accessToken = DialogflowCxWebhookServiceAgentAuth._(
    TfArgLiteral('ACCESS_TOKEN'),
  );

  static const List<DialogflowCxWebhookServiceAgentAuth> values = [
    none,
    idToken,
    accessToken,
  ];
}

/// `webhook_type` — derived from the provider schema description.
extension type const DialogflowCxWebhookType._(TfArg<String> _)
    implements TfArg<String> {
  DialogflowCxWebhookType.variable(String name) : this._(TfArg.variable(name));
  DialogflowCxWebhookType.expression(String template)
    : this._(TfArg.expression(template));
  const DialogflowCxWebhookType.arg(TfArg<String> arg) : this._(arg);

  static const standard = DialogflowCxWebhookType._(TfArgLiteral('STANDARD'));
  static const flexible = DialogflowCxWebhookType._(TfArgLiteral('FLEXIBLE'));

  static const List<DialogflowCxWebhookType> values = [standard, flexible];
}

/// Typed helper for the `generic_web_service.oauth_config` block of
/// `google_dialogflow_cx_webhook` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class DialogflowCxWebhookOauthConfig {
  const DialogflowCxWebhookOauthConfig({
    required this.clientId,
    this.clientSecret,
    this.scopes,
    this.secretVersionForClientSecret,
    required this.tokenEndpoint,
  });

  final TfArg<String> clientId;

  final TfArg<String>? clientSecret;

  final TfArg<List<String>>? scopes;

  final TfArg<String>? secretVersionForClientSecret;

  final TfArg<String> tokenEndpoint;

  @internal
  Map<String, Object?> encode() => {
    'client_id': clientId.toTfJson(),
    'client_secret': ?clientSecret?.toTfJson(),
    'scopes': ?scopes?.toTfJson(),
    'secret_version_for_client_secret': ?secretVersionForClientSecret
        ?.toTfJson(),
    'token_endpoint': tokenEndpoint.toTfJson(),
  };
}

/// Typed helper for the `generic_web_service.secret_versions_for_request_headers` block of
/// `google_dialogflow_cx_webhook` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class DialogflowCxWebhookSecretVersionsForRequestHeaders {
  const DialogflowCxWebhookSecretVersionsForRequestHeaders({
    required this.key,
    required this.secretVersion,
  });

  final TfArg<String> key;

  final TfArg<String> secretVersion;

  @internal
  Map<String, Object?> encode() => {
    'key': key.toTfJson(),
    'secret_version': secretVersion.toTfJson(),
  };
}

/// Typed helper for the `generic_web_service.service_account_auth_config` block of
/// `google_dialogflow_cx_webhook` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class DialogflowCxWebhookServiceAccountAuthConfig {
  const DialogflowCxWebhookServiceAccountAuthConfig({
    required this.serviceAccount,
  });

  final RefTo<GoogleServiceAccount> serviceAccount;

  @internal
  Map<String, Object?> encode() => {
    'service_account': serviceAccount.encodeAs('email').toTfJson(),
  };
}

/// Typed helper for the `service_directory` block of
/// `google_dialogflow_cx_webhook` (derived from provider schema).
@immutable
final class DialogflowCxWebhookServiceDirectory {
  const DialogflowCxWebhookServiceDirectory({
    required this.service,
    this.genericWebService,
  });

  final TfArg<String> service;

  final DialogflowCxWebhookGenericWebService? genericWebService;

  @internal
  Map<String, Object?> encode() => {
    'service': service.toTfJson(),
    'generic_web_service': ?genericWebService?.encode(),
  };
}

/// Factory wrapper for `google_dialogflow_cx_webhook`.
///
/// Webhooks host the developer's business logic. During a session, webhooks
/// allow the developer to use the data extracted by Dialogflow's natural
/// language processing to generate dynamic responses, validate collected data,
/// or trigger actions on the backend.
///
/// Dialogflow CX **webhook** — generic web service / Service Directory
/// webhook for a CX agent.
///
/// **Cost / apply:** gcp-cost: Cloud Dialogflow `FBC0-AA4A-C89A` Text
/// session SKU `A1CC-751A-CDCC` **$0.20**/session (Audio `9496-0679-69BE`
/// **$0.45**/session). billing-behavior: webhooks sit on the never_apply
/// [GoogleDialogflowCxAgent] session path. **Never** wire into
/// apply-smoke.
final class GoogleDialogflowCxWebhook extends Resource {
  GoogleDialogflowCxWebhook(
    super.localName, {
    required TfArg<String> displayName,
    RefTo<GoogleDialogflowCxAgent>? parent,
    TfArg<String>? timeout,
    TfArg<bool>? disabled,
    TfArg<bool>? enableStackdriverLogging,
    TfArg<bool>? enableSpellCorrection,
    RefTo<GoogleDialogflowCxSecuritySettings>? securitySettings,
    DialogflowCxWebhookGenericWebService? genericWebService,
    DialogflowCxWebhookServiceDirectory? serviceDirectory,
    TfArg<String>? deletionPolicy,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'display_name': displayName,
           'parent': ?parent?.encodeAs('id'),
           'timeout': ?timeout,
           'disabled': ?disabled,
           'enable_stackdriver_logging': ?enableStackdriverLogging,
           'enable_spell_correction': ?enableSpellCorrection,
           'security_settings': ?securitySettings?.encodeAs('id'),
           if (genericWebService != null)
             'generic_web_service': TfArg.literal(genericWebService.encode()),
           if (serviceDirectory != null)
             'service_directory': TfArg.literal(serviceDirectory.encode()),
           'deletion_policy': ?deletionPolicy,
         },
       );

  static const String tfType = 'google_dialogflow_cx_webhook';

  @override
  Set<String> get sensitiveFields => _googleDialogflowCxWebhookSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleDialogflowCxWebhook>`.
  RefTo<GoogleDialogflowCxWebhook> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `start_flow` attribute.
  TfRef<String> get startFlow => TfRef.attribute<String>(this, 'start_flow');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `disabled` attribute.
  TfRef<bool> get disabled => TfRef.attribute<bool>(this, 'disabled');

  /// Reference to `display_name` attribute.
  TfRef<String> get displayName =>
      TfRef.attribute<String>(this, 'display_name');

  /// Reference to `enable_spell_correction` attribute.
  TfRef<bool> get enableSpellCorrection =>
      TfRef.attribute<bool>(this, 'enable_spell_correction');

  /// Reference to `enable_stackdriver_logging` attribute.
  TfRef<bool> get enableStackdriverLogging =>
      TfRef.attribute<bool>(this, 'enable_stackdriver_logging');

  /// Reference to `parent` attribute.
  TfRef<String> get parent => TfRef.attribute<String>(this, 'parent');

  /// Reference to `security_settings` attribute.
  TfRef<String> get securitySettings =>
      TfRef.attribute<String>(this, 'security_settings');

  /// Reference to `timeout` attribute.
  TfRef<String> get timeout => TfRef.attribute<String>(this, 'timeout');
}
