// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../secretsmanager/aws_secretsmanager_secret.dart'
    show AwsSecretsmanagerSecret;

/// Sensitive field paths for `aws_bedrockagentcore_api_key_credential_provider`.
const Set<String> _awsBedrockagentcoreApiKeyCredentialProviderSensitive =
    <String>{'api_key', 'api_key_wo'};

/// Bedrockagentcore Api Key Credential Provider Api Key Secret enum for `api_key_secret_source`.
extension type const BedrockagentcoreApiKeyCredentialProviderApiKeySecretSource._(
  TfArg<String> _
)
    implements TfArg<String> {
  BedrockagentcoreApiKeyCredentialProviderApiKeySecretSource.variable(
    String name,
  ) : this._(TfArg.variable(name));
  BedrockagentcoreApiKeyCredentialProviderApiKeySecretSource.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const BedrockagentcoreApiKeyCredentialProviderApiKeySecretSource.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const managed =
      BedrockagentcoreApiKeyCredentialProviderApiKeySecretSource._(
        TfArgLiteral('MANAGED'),
      );
  static const external =
      BedrockagentcoreApiKeyCredentialProviderApiKeySecretSource._(
        TfArgLiteral('EXTERNAL'),
      );

  static const List<BedrockagentcoreApiKeyCredentialProviderApiKeySecretSource>
  values = [managed, external];
}

/// Exactly one of `api_key`, `api_key_secret_config`, `api_key_wo` on `aws_bedrockagentcore_api_key_credential_provider`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.apiKey(...)`.
sealed class BedrockagentcoreApiKeyCredentialProviderApiKey {
  const BedrockagentcoreApiKeyCredentialProviderApiKey();

  /// Sets `api_key`.
  const factory BedrockagentcoreApiKeyCredentialProviderApiKey.apiKey(
    Sensitive<String> apiKey,
  ) = BedrockagentcoreApiKeyCredentialProviderApiKeyChoice;

  /// Sets `api_key_secret_config`.
  const factory BedrockagentcoreApiKeyCredentialProviderApiKey.apiKeySecretConfig(
    List<BedrockagentcoreApiKeyCredentialProviderApiKeySecretConfig>
    apiKeySecretConfig,
  ) = BedrockagentcoreApiKeyCredentialProviderApiKeySecretConfigChoice;

  /// Sets `api_key_wo`.
  const factory BedrockagentcoreApiKeyCredentialProviderApiKey.apiKeyWo(
    Sensitive<String> apiKeyWo,
  ) = BedrockagentcoreApiKeyCredentialProviderApiKeyWo;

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

/// The [BedrockagentcoreApiKeyCredentialProviderApiKey.apiKey] choice: sets `api_key`.
final class BedrockagentcoreApiKeyCredentialProviderApiKeyChoice
    extends BedrockagentcoreApiKeyCredentialProviderApiKey {
  const BedrockagentcoreApiKeyCredentialProviderApiKeyChoice(this.apiKey);

  final Sensitive<String> apiKey;

  @internal
  @override
  String get blockKey => 'api_key';

  @internal
  @override
  Map<String, Object?> encode() => {'api_key': apiKey.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'api_key': apiKey};
}

/// The [BedrockagentcoreApiKeyCredentialProviderApiKey.apiKeySecretConfig] choice: sets `api_key_secret_config`.
final class BedrockagentcoreApiKeyCredentialProviderApiKeySecretConfigChoice
    extends BedrockagentcoreApiKeyCredentialProviderApiKey {
  const BedrockagentcoreApiKeyCredentialProviderApiKeySecretConfigChoice(
    this.apiKeySecretConfig,
  );

  final List<BedrockagentcoreApiKeyCredentialProviderApiKeySecretConfig>
  apiKeySecretConfig;

  @internal
  @override
  String get blockKey => 'api_key_secret_config';

  @internal
  @override
  Map<String, Object?> encode() => {
    'api_key_secret_config': [for (final e in apiKeySecretConfig) e.encode()],
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'api_key_secret_config': TfArg.literal([
      for (final e in apiKeySecretConfig) e.encode(),
    ]),
  };
}

/// The [BedrockagentcoreApiKeyCredentialProviderApiKey.apiKeyWo] choice: sets `api_key_wo`.
final class BedrockagentcoreApiKeyCredentialProviderApiKeyWo
    extends BedrockagentcoreApiKeyCredentialProviderApiKey {
  const BedrockagentcoreApiKeyCredentialProviderApiKeyWo(this.apiKeyWo);

  final Sensitive<String> apiKeyWo;

  @internal
  @override
  String get blockKey => 'api_key_wo';

  @internal
  @override
  Map<String, Object?> encode() => {'api_key_wo': apiKeyWo.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'api_key_wo': apiKeyWo};
}

/// Typed helper for the `api_key_secret_config` block of
/// `aws_bedrockagentcore_api_key_credential_provider` (derived from provider schema).
@immutable
final class BedrockagentcoreApiKeyCredentialProviderApiKeySecretConfig {
  const BedrockagentcoreApiKeyCredentialProviderApiKeySecretConfig({
    required this.jsonKey,
    required this.secretId,
  });

  final TfArg<String> jsonKey;

  final RefTo<AwsSecretsmanagerSecret> secretId;

  @internal
  Map<String, Object?> encode() => {
    'json_key': jsonKey.toTfJson(),
    'secret_id': secretId.encodeAs('id').toTfJson(),
  };
}

/// Factory wrapper for `aws_bedrockagentcore_api_key_credential_provider`.
final class AwsBedrockagentcoreApiKeyCredentialProvider extends Resource {
  AwsBedrockagentcoreApiKeyCredentialProvider(
    super.localName, {
    required BedrockagentcoreApiKeyCredentialProviderApiKey apiKey,
    BedrockagentcoreApiKeyCredentialProviderApiKeySecretSource?
    apiKeySecretSource,
    TfArg<num>? apiKeyWoVersion,
    required TfArg<String> name,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...apiKey.argMap,
           'api_key_secret_source': ?apiKeySecretSource,
           'api_key_wo_version': ?apiKeyWoVersion,
           'name': name,
           'region': ?region,
           'tags': ?tags,
         },
       );

  static const String tfType =
      'aws_bedrockagentcore_api_key_credential_provider';

  @override
  Set<String> get sensitiveFields =>
      _awsBedrockagentcoreApiKeyCredentialProviderSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsBedrockagentcoreApiKeyCredentialProvider>`.
  RefTo<AwsBedrockagentcoreApiKeyCredentialProvider> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `api_key_secret_arn` attribute.
  TfRef<List<Map<String, Object?>>> get apiKeySecretArn =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'api_key_secret_arn');

  /// Reference to `credential_provider_arn` attribute.
  TfRef<String> get credentialProviderArn =>
      TfRef.attribute<String>(this, 'credential_provider_arn');

  /// Reference to `tags_all` attribute.
  TfRef<Map<String, String>> get tagsAll =>
      TfRef.attribute<Map<String, String>>(this, 'tags_all');

  /// Reference to `api_key` attribute.
  TfRef<String> get apiKey => TfRef.attribute<String>(this, 'api_key');

  /// Reference to `api_key_secret_source` attribute.
  TfRef<String> get apiKeySecretSource =>
      TfRef.attribute<String>(this, 'api_key_secret_source');

  /// Reference to `api_key_wo_version` attribute.
  TfRef<num> get apiKeyWoVersion =>
      TfRef.attribute<num>(this, 'api_key_wo_version');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
