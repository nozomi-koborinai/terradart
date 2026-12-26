// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../secret_manager/google_secret_manager_secret.dart'
    show GoogleSecretManagerSecret;

/// Sensitive field paths for `google_secret_manager_secret_version`.
const Set<String> _googleSecretManagerSecretVersionSensitive = <String>{
  'secret_data',
  'secret_data_wo',
};

/// Secret data of `google_secret_manager_secret_version`. Sealed so the
/// provider's `secret_data` / `secret_data_wo` ExactlyOneOf, and the
/// `secret_data_wo_version` that `secret_data_wo` requires, hold at
/// compile time.
sealed class SecretManagerSecretVersionPayload {
  const SecretManagerSecretVersionPayload();

  /// Write-only secret data (Terraform 1.11+): the provider sends [secretDataWo] to Secret Manager but never stores it in state.
  const factory SecretManagerSecretVersionPayload.writeOnly({
    required Sensitive<String> secretDataWo,
    required TfArg<String> secretDataWoVersion,
  }) = SecretManagerSecretVersionWriteOnlyPayload;

  const factory SecretManagerSecretVersionPayload.plaintext(
    Sensitive<String> secretData,
  ) = SecretManagerSecretVersionPlaintextPayload;

  /// The key that tells the variants apart (`'secret_data_wo'` or
  /// `'secret_data'`).
  @internal
  String get blockKey;

  /// Wire-format arguments this payload writes on the resource.
  @internal
  Map<String, Object?> encode();

  /// The resource arguments behind [encode], kept as the caller's [TfArg]s
  /// so synth still checks sensitive literals and variable references.
  @internal
  Map<String, TfArg<Object?>> get argMap;
}

/// Write-only secret data (Terraform 1.11+): the provider sends
/// [secretDataWo] to Secret Manager but never stores it in state.
/// Changing [secretDataWoVersion] (`'1'` → `'2'`) makes Terraform write
/// the current [secretDataWo]; changing the data alone does nothing.
final class SecretManagerSecretVersionWriteOnlyPayload
    extends SecretManagerSecretVersionPayload {
  const SecretManagerSecretVersionWriteOnlyPayload({
    required this.secretDataWo,
    required this.secretDataWoVersion,
  });

  final Sensitive<String> secretDataWo;

  /// Non-empty version tag of [secretDataWo]; `'0'` counts as unset.
  final TfArg<String> secretDataWoVersion;

  @override
  @internal
  String get blockKey => 'secret_data_wo';

  @override
  @internal
  Map<String, Object?> encode() => {
    'secret_data_wo': secretDataWo.toTfJson(),
    'secret_data_wo_version': secretDataWoVersion.toTfJson(),
  };

  @override
  @internal
  Map<String, TfArg<Object?>> get argMap => {
    'secret_data_wo': secretDataWo,
    'secret_data_wo_version': secretDataWoVersion,
  };
}

/// Plaintext secret data. The provider marks it sensitive, so plans
/// redact it, but it is stored in Terraform state — prefer
/// [SecretManagerSecretVersionWriteOnlyPayload]. Changing it replaces the
/// version.
@Deprecated(
  'Use SecretManagerSecretVersionWriteOnlyPayload for state safety (§10.4)',
)
final class SecretManagerSecretVersionPlaintextPayload
    extends SecretManagerSecretVersionPayload {
  const SecretManagerSecretVersionPlaintextPayload(this.secretData);

  final Sensitive<String> secretData;

  @override
  @internal
  String get blockKey => 'secret_data';

  @override
  @internal
  Map<String, Object?> encode() => {'secret_data': secretData.toTfJson()};

  @override
  @internal
  Map<String, TfArg<Object?>> get argMap => {'secret_data': secretData};
}

/// Destroy behaviour for `google_secret_manager_secret_version`.
extension type const SecretManagerSecretVersionDeletionPolicy._(TfArg<String> _)
    implements TfArg<String> {
  SecretManagerSecretVersionDeletionPolicy.variable(String name)
    : this._(TfArg.variable(name));
  SecretManagerSecretVersionDeletionPolicy.expression(String template)
    : this._(TfArg.expression(template));
  const SecretManagerSecretVersionDeletionPolicy.arg(TfArg<String> arg)
    : this._(arg);

  static const delete = SecretManagerSecretVersionDeletionPolicy._(
    TfArgLiteral('DELETE'),
  );
  static const disable = SecretManagerSecretVersionDeletionPolicy._(
    TfArgLiteral('DISABLE'),
  );
  static const abandon = SecretManagerSecretVersionDeletionPolicy._(
    TfArgLiteral('ABANDON'),
  );

  static const List<SecretManagerSecretVersionDeletionPolicy> values = [
    delete,
    disable,
    abandon,
  ];
}

/// Factory wrapper for `google_secret_manager_secret_version`.
///
/// A secret version resource.
///
/// `payload`: the secret data — choose exactly one of:
/// - [SecretManagerSecretVersionWriteOnlyPayload] — `secret_data_wo` with
///   its required `secret_data_wo_version` (Terraform 1.11+); the data
///   never lands in Terraform state. Bump the version (`'1'` → `'2'`) to
///   write new data.
/// - [SecretManagerSecretVersionPlaintextPayload] — `secret_data`, stored
///   in Terraform state (deprecated by Terradart policy).
///
/// ```dart
/// final apiKeyValue = variable<String>('api_key', sensitive: true);
/// final apiKey = add(GoogleSecretManagerSecret(
///   'api_key',
///   secretId: .literal('api-key'),
///   replication: .auto(.new()),
/// ));
/// GoogleSecretManagerSecretVersion(
///   'api_key_v1',
///   secret: apiKey.ref,
///   payload: SecretManagerSecretVersionWriteOnlyPayload(
///     secretDataWo: apiKeyValue,
///     secretDataWoVersion: TfArg.literal('1'),
///   ),
/// );
/// ```
final class GoogleSecretManagerSecretVersion extends Resource {
  GoogleSecretManagerSecretVersion(
    super.localName, {
    required RefTo<GoogleSecretManagerSecret> secret,
    required SecretManagerSecretVersionPayload payload,
    TfArg<bool>? enabled,
    TfArg<bool>? isSecretDataBase64,
    SecretManagerSecretVersionDeletionPolicy? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'secret': secret.encodeAs('id'),
           ...payload.argMap,
           'enabled': ?enabled,
           'is_secret_data_base64': ?isSecretDataBase64,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_secret_manager_secret_version';

  @override
  Set<String> get sensitiveFields => _googleSecretManagerSecretVersionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleSecretManagerSecretVersion>`.
  RefTo<GoogleSecretManagerSecretVersion> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `destroy_time` attribute.
  TfRef<String> get destroyTime =>
      TfRef.attribute<String>(this, 'destroy_time');

  /// Reference to `version` attribute.
  TfRef<String> get version => TfRef.attribute<String>(this, 'version');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `is_secret_data_base64` attribute.
  TfRef<bool> get isSecretDataBase64 =>
      TfRef.attribute<bool>(this, 'is_secret_data_base64');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `secret` attribute.
  TfRef<String> get secret => TfRef.attribute<String>(this, 'secret');

  /// Reference to `secret_data` attribute.
  TfRef<String> get secretData => TfRef.attribute<String>(this, 'secret_data');

  /// Reference to `secret_data_wo_version` attribute.
  TfRef<String> get secretDataWoVersion =>
      TfRef.attribute<String>(this, 'secret_data_wo_version');
}
