// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../dialogflow/google_dialogflow_cx_tool.dart'
    show GoogleDialogflowCxTool;
import '../discovery_engine/google_discovery_engine_data_store.dart'
    show GoogleDiscoveryEngineDataStore;

/// Sensitive field paths for `google_dialogflow_cx_tool_version`.
const Set<String> _googleDialogflowCxToolVersionSensitive = <String>{
  'tool.open_api_spec.authentication.api_key_config.api_key',
  'tool.open_api_spec.authentication.bearer_token_config.token',
  'tool.open_api_spec.authentication.oauth_config.client_secret',
};

/// Typed helper for the `tool` block of
/// `google_dialogflow_cx_tool_version` (derived from provider schema).
@immutable
final class DialogflowCxToolVersionTool {
  const DialogflowCxToolVersionTool({
    required this.description,
    required this.displayName,
    this.dataStoreSpec,
    this.functionSpec,
    this.openApiSpec,
  });

  final TfArg<String> description;

  final TfArg<String> displayName;

  final DialogflowCxToolVersionDataStoreSpec? dataStoreSpec;

  final DialogflowCxToolVersionFunctionSpec? functionSpec;

  final DialogflowCxToolVersionOpenApiSpec? openApiSpec;

  @internal
  Map<String, Object?> encode() => {
    'description': description.toTfJson(),
    'display_name': displayName.toTfJson(),
    'data_store_spec': ?dataStoreSpec?.encode(),
    'function_spec': ?functionSpec?.encode(),
    'open_api_spec': ?openApiSpec?.encode(),
  };
}

/// Typed helper for the `tool.data_store_spec` block of
/// `google_dialogflow_cx_tool_version` (derived from provider schema).
@immutable
final class DialogflowCxToolVersionDataStoreSpec {
  const DialogflowCxToolVersionDataStoreSpec({
    required this.dataStoreConnections,
    required this.fallbackPrompt,
  });

  final List<DialogflowCxToolVersionDataStoreConnections> dataStoreConnections;

  final DialogflowCxToolVersionFallbackPrompt fallbackPrompt;

  @internal
  Map<String, Object?> encode() => {
    'data_store_connections': [
      for (final e in dataStoreConnections) e.encode(),
    ],
    'fallback_prompt': fallbackPrompt.encode(),
  };
}

/// Typed helper for the `tool.data_store_spec.data_store_connections` block of
/// `google_dialogflow_cx_tool_version` (derived from provider schema).
@immutable
final class DialogflowCxToolVersionDataStoreConnections {
  const DialogflowCxToolVersionDataStoreConnections({
    this.dataStore,
    this.dataStoreType,
    this.documentProcessingMode,
  });

  final RefTo<GoogleDiscoveryEngineDataStore>? dataStore;

  final DialogflowCxToolVersionDataStoreType? dataStoreType;

  final DialogflowCxToolVersionDocumentProcessingMode? documentProcessingMode;

  @internal
  Map<String, Object?> encode() => {
    'data_store': ?dataStore?.encodeAs('id').toTfJson(),
    'data_store_type': ?dataStoreType?.toTfJson(),
    'document_processing_mode': ?documentProcessingMode?.toTfJson(),
  };
}

/// `data_store_type` — derived from the provider schema description.
extension type const DialogflowCxToolVersionDataStoreType._(TfArg<String> _)
    implements TfArg<String> {
  DialogflowCxToolVersionDataStoreType.variable(String name)
    : this._(TfArg.variable(name));
  DialogflowCxToolVersionDataStoreType.expression(String template)
    : this._(TfArg.expression(template));
  const DialogflowCxToolVersionDataStoreType.arg(TfArg<String> arg)
    : this._(arg);

  static const publicWeb = DialogflowCxToolVersionDataStoreType._(
    TfArgLiteral('PUBLIC_WEB'),
  );
  static const unstructured = DialogflowCxToolVersionDataStoreType._(
    TfArgLiteral('UNSTRUCTURED'),
  );
  static const structured = DialogflowCxToolVersionDataStoreType._(
    TfArgLiteral('STRUCTURED'),
  );

  static const List<DialogflowCxToolVersionDataStoreType> values = [
    publicWeb,
    unstructured,
    structured,
  ];
}

/// `document_processing_mode` — derived from the provider schema description.
extension type const DialogflowCxToolVersionDocumentProcessingMode._(
  TfArg<String> _
)
    implements TfArg<String> {
  DialogflowCxToolVersionDocumentProcessingMode.variable(String name)
    : this._(TfArg.variable(name));
  DialogflowCxToolVersionDocumentProcessingMode.expression(String template)
    : this._(TfArg.expression(template));
  const DialogflowCxToolVersionDocumentProcessingMode.arg(TfArg<String> arg)
    : this._(arg);

  static const documents = DialogflowCxToolVersionDocumentProcessingMode._(
    TfArgLiteral('DOCUMENTS'),
  );
  static const chunks = DialogflowCxToolVersionDocumentProcessingMode._(
    TfArgLiteral('CHUNKS'),
  );

  static const List<DialogflowCxToolVersionDocumentProcessingMode> values = [
    documents,
    chunks,
  ];
}

/// Typed helper for the `tool.data_store_spec.fallback_prompt` block of
/// `google_dialogflow_cx_tool_version` (derived from provider schema).
@immutable
final class DialogflowCxToolVersionFallbackPrompt {
  const DialogflowCxToolVersionFallbackPrompt();

  @internal
  Map<String, Object?> encode() => {};
}

/// Typed helper for the `tool.function_spec` block of
/// `google_dialogflow_cx_tool_version` (derived from provider schema).
@immutable
final class DialogflowCxToolVersionFunctionSpec {
  const DialogflowCxToolVersionFunctionSpec({
    this.inputSchema,
    this.outputSchema,
  });

  final TfArg<String>? inputSchema;

  final TfArg<String>? outputSchema;

  @internal
  Map<String, Object?> encode() => {
    'input_schema': ?inputSchema?.toTfJson(),
    'output_schema': ?outputSchema?.toTfJson(),
  };
}

/// Typed helper for the `tool.open_api_spec` block of
/// `google_dialogflow_cx_tool_version` (derived from provider schema).
@immutable
final class DialogflowCxToolVersionOpenApiSpec {
  const DialogflowCxToolVersionOpenApiSpec({
    required this.textSchema,
    this.authentication,
    this.serviceDirectoryConfig,
    this.tlsConfig,
  });

  final TfArg<String> textSchema;

  final DialogflowCxToolVersionAuthentication? authentication;

  final DialogflowCxToolVersionServiceDirectoryConfig? serviceDirectoryConfig;

  final DialogflowCxToolVersionTlsConfig? tlsConfig;

  @internal
  Map<String, Object?> encode() => {
    'text_schema': textSchema.toTfJson(),
    'authentication': ?authentication?.encode(),
    'service_directory_config': ?serviceDirectoryConfig?.encode(),
    'tls_config': ?tlsConfig?.encode(),
  };
}

/// Typed helper for the `tool.open_api_spec.authentication` block of
/// `google_dialogflow_cx_tool_version` (derived from provider schema).
@immutable
final class DialogflowCxToolVersionAuthentication {
  const DialogflowCxToolVersionAuthentication({
    this.apiKeyConfig,
    this.bearerTokenConfig,
    this.oauthConfig,
    this.serviceAgentAuthConfig,
  });

  final DialogflowCxToolVersionApiKeyConfig? apiKeyConfig;

  final DialogflowCxToolVersionBearerTokenConfig? bearerTokenConfig;

  final DialogflowCxToolVersionOauthConfig? oauthConfig;

  final DialogflowCxToolVersionServiceAgentAuthConfig? serviceAgentAuthConfig;

  @internal
  Map<String, Object?> encode() => {
    'api_key_config': ?apiKeyConfig?.encode(),
    'bearer_token_config': ?bearerTokenConfig?.encode(),
    'oauth_config': ?oauthConfig?.encode(),
    'service_agent_auth_config': ?serviceAgentAuthConfig?.encode(),
  };
}

/// Typed helper for the `tool.open_api_spec.authentication.api_key_config` block of
/// `google_dialogflow_cx_tool_version` (derived from provider schema).
@immutable
final class DialogflowCxToolVersionApiKeyConfig {
  const DialogflowCxToolVersionApiKeyConfig({
    this.apiKey,
    required this.keyName,
    required this.requestLocation,
    this.secretVersionForApiKey,
  });

  final Sensitive<String>? apiKey;

  final TfArg<String> keyName;

  final DialogflowCxToolVersionRequestLocation requestLocation;

  final TfArg<String>? secretVersionForApiKey;

  @internal
  Map<String, Object?> encode() => {
    'api_key': ?apiKey?.toTfJson(),
    'key_name': keyName.toTfJson(),
    'request_location': requestLocation.toTfJson(),
    'secret_version_for_api_key': ?secretVersionForApiKey?.toTfJson(),
  };
}

/// `request_location` — derived from the provider schema description.
extension type const DialogflowCxToolVersionRequestLocation._(TfArg<String> _)
    implements TfArg<String> {
  DialogflowCxToolVersionRequestLocation.variable(String name)
    : this._(TfArg.variable(name));
  DialogflowCxToolVersionRequestLocation.expression(String template)
    : this._(TfArg.expression(template));
  const DialogflowCxToolVersionRequestLocation.arg(TfArg<String> arg)
    : this._(arg);

  static const header = DialogflowCxToolVersionRequestLocation._(
    TfArgLiteral('HEADER'),
  );
  static const queryString = DialogflowCxToolVersionRequestLocation._(
    TfArgLiteral('QUERY_STRING'),
  );

  static const List<DialogflowCxToolVersionRequestLocation> values = [
    header,
    queryString,
  ];
}

/// Typed helper for the `tool.open_api_spec.authentication.bearer_token_config` block of
/// `google_dialogflow_cx_tool_version` (derived from provider schema).
@immutable
final class DialogflowCxToolVersionBearerTokenConfig {
  const DialogflowCxToolVersionBearerTokenConfig({
    this.secretVersionForToken,
    this.token,
  });

  final TfArg<String>? secretVersionForToken;

  final Sensitive<String>? token;

  @internal
  Map<String, Object?> encode() => {
    'secret_version_for_token': ?secretVersionForToken?.toTfJson(),
    'token': ?token?.toTfJson(),
  };
}

/// Typed helper for the `tool.open_api_spec.authentication.oauth_config` block of
/// `google_dialogflow_cx_tool_version` (derived from provider schema).
@immutable
final class DialogflowCxToolVersionOauthConfig {
  const DialogflowCxToolVersionOauthConfig({
    required this.clientId,
    this.clientSecret,
    required this.oauthGrantType,
    this.scopes,
    this.secretVersionForClientSecret,
    required this.tokenEndpoint,
  });

  final TfArg<String> clientId;

  final Sensitive<String>? clientSecret;

  final DialogflowCxToolVersionOauthGrantType oauthGrantType;

  final TfArg<List<String>>? scopes;

  final TfArg<String>? secretVersionForClientSecret;

  final TfArg<String> tokenEndpoint;

  @internal
  Map<String, Object?> encode() => {
    'client_id': clientId.toTfJson(),
    'client_secret': ?clientSecret?.toTfJson(),
    'oauth_grant_type': oauthGrantType.toTfJson(),
    'scopes': ?scopes?.toTfJson(),
    'secret_version_for_client_secret': ?secretVersionForClientSecret
        ?.toTfJson(),
    'token_endpoint': tokenEndpoint.toTfJson(),
  };
}

/// `oauth_grant_type` — derived from the provider schema description.
extension type const DialogflowCxToolVersionOauthGrantType._(TfArg<String> _)
    implements TfArg<String> {
  DialogflowCxToolVersionOauthGrantType.variable(String name)
    : this._(TfArg.variable(name));
  DialogflowCxToolVersionOauthGrantType.expression(String template)
    : this._(TfArg.expression(template));
  const DialogflowCxToolVersionOauthGrantType.arg(TfArg<String> arg)
    : this._(arg);

  static const clientCredential = DialogflowCxToolVersionOauthGrantType._(
    TfArgLiteral('CLIENT_CREDENTIAL'),
  );

  static const List<DialogflowCxToolVersionOauthGrantType> values = [
    clientCredential,
  ];
}

/// Typed helper for the `tool.open_api_spec.authentication.service_agent_auth_config` block of
/// `google_dialogflow_cx_tool_version` (derived from provider schema).
@immutable
final class DialogflowCxToolVersionServiceAgentAuthConfig {
  const DialogflowCxToolVersionServiceAgentAuthConfig({this.serviceAgentAuth});

  final DialogflowCxToolVersionServiceAgentAuth? serviceAgentAuth;

  @internal
  Map<String, Object?> encode() => {
    'service_agent_auth': ?serviceAgentAuth?.toTfJson(),
  };
}

/// `service_agent_auth` — derived from the provider schema description.
extension type const DialogflowCxToolVersionServiceAgentAuth._(TfArg<String> _)
    implements TfArg<String> {
  DialogflowCxToolVersionServiceAgentAuth.variable(String name)
    : this._(TfArg.variable(name));
  DialogflowCxToolVersionServiceAgentAuth.expression(String template)
    : this._(TfArg.expression(template));
  const DialogflowCxToolVersionServiceAgentAuth.arg(TfArg<String> arg)
    : this._(arg);

  static const idToken = DialogflowCxToolVersionServiceAgentAuth._(
    TfArgLiteral('ID_TOKEN'),
  );
  static const accessToken = DialogflowCxToolVersionServiceAgentAuth._(
    TfArgLiteral('ACCESS_TOKEN'),
  );

  static const List<DialogflowCxToolVersionServiceAgentAuth> values = [
    idToken,
    accessToken,
  ];
}

/// Typed helper for the `tool.open_api_spec.service_directory_config` block of
/// `google_dialogflow_cx_tool_version` (derived from provider schema).
@immutable
final class DialogflowCxToolVersionServiceDirectoryConfig {
  const DialogflowCxToolVersionServiceDirectoryConfig({required this.service});

  final TfArg<String> service;

  @internal
  Map<String, Object?> encode() => {'service': service.toTfJson()};
}

/// Typed helper for the `tool.open_api_spec.tls_config` block of
/// `google_dialogflow_cx_tool_version` (derived from provider schema).
@immutable
final class DialogflowCxToolVersionTlsConfig {
  const DialogflowCxToolVersionTlsConfig({required this.caCerts});

  final List<DialogflowCxToolVersionCaCerts> caCerts;

  @internal
  Map<String, Object?> encode() => {
    'ca_certs': [for (final e in caCerts) e.encode()],
  };
}

/// Typed helper for the `tool.open_api_spec.tls_config.ca_certs` block of
/// `google_dialogflow_cx_tool_version` (derived from provider schema).
@immutable
final class DialogflowCxToolVersionCaCerts {
  const DialogflowCxToolVersionCaCerts({
    required this.cert,
    required this.displayName,
  });

  final TfArg<String> cert;

  final TfArg<String> displayName;

  @internal
  Map<String, Object?> encode() => {
    'cert': cert.toTfJson(),
    'display_name': displayName.toTfJson(),
  };
}

/// Factory wrapper for `google_dialogflow_cx_tool_version`.
///
/// Tool version is a snapshot of the tool at certain timestamp.
///
/// Dialogflow CX **tool version** — versioned snapshot of a CX tool.
///
/// **Cost / apply:** gcp-cost: Cloud Dialogflow `FBC0-AA4A-C89A` Text
/// session SKU `A1CC-751A-CDCC` **$0.20**/session (Audio `9496-0679-69BE`
/// **$0.45**/session). billing-behavior: tool versions sit on the
/// never_apply [GoogleDialogflowCxAgent] / tool path. **Never** wire
/// into apply-smoke.
final class GoogleDialogflowCxToolVersion extends Resource {
  GoogleDialogflowCxToolVersion(
    super.localName, {
    required TfArg<String> displayName,
    required RefTo<GoogleDialogflowCxTool> parent,
    required DialogflowCxToolVersionTool tool,
    TfArg<String>? deletionPolicy,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'display_name': displayName,
           'parent': parent.encodeAs('id'),
           'tool': TfArg.literal(tool.encode()),
           'deletion_policy': ?deletionPolicy,
         },
       );

  static const String tfType = 'google_dialogflow_cx_tool_version';

  @override
  Set<String> get sensitiveFields => _googleDialogflowCxToolVersionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleDialogflowCxToolVersion>`.
  RefTo<GoogleDialogflowCxToolVersion> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `display_name` attribute.
  TfRef<String> get displayName =>
      TfRef.attribute<String>(this, 'display_name');

  /// Reference to `parent` attribute.
  TfRef<String> get parent => TfRef.attribute<String>(this, 'parent');
}
