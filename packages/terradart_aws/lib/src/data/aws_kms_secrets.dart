// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../kms/aws_kms_key.dart' show AwsKmsKey;

/// Sensitive field paths for `aws_kms_secrets`.
const Set<String> _awsKmsSecretsSensitive = <String>{'plaintext'};

/// Typed helper for the `secret` block of
/// `aws_kms_secrets` (derived from provider schema).
@immutable
final class DataKmsSecretsSecret {
  const DataKmsSecretsSecret({
    this.context,
    this.encryptionAlgorithm,
    this.grantTokens,
    this.keyId,
    required this.name,
    required this.payload,
  });

  final TfArg<Map<String, String>>? context;

  final DataKmsSecretsEncryptionAlgorithm? encryptionAlgorithm;

  final TfArg<List<String>>? grantTokens;

  final RefTo<AwsKmsKey>? keyId;

  final TfArg<String> name;

  final TfArg<String> payload;

  @internal
  Map<String, Object?> encode() => {
    'context': ?context?.toTfJson(),
    'encryption_algorithm': ?encryptionAlgorithm?.toTfJson(),
    'grant_tokens': ?grantTokens?.toTfJson(),
    'key_id': ?keyId?.encodeAs('arn').toTfJson(),
    'name': name.toTfJson(),
    'payload': payload.toTfJson(),
  };
}

/// `encryption_algorithm` — derived from the provider schema description.
extension type const DataKmsSecretsEncryptionAlgorithm._(TfArg<String> _)
    implements TfArg<String> {
  DataKmsSecretsEncryptionAlgorithm.variable(String name)
    : this._(TfArg.variable(name));
  DataKmsSecretsEncryptionAlgorithm.expression(String template)
    : this._(TfArg.expression(template));
  const DataKmsSecretsEncryptionAlgorithm.arg(TfArg<String> arg) : this._(arg);

  static const symmetricDefault = DataKmsSecretsEncryptionAlgorithm._(
    TfArgLiteral('SYMMETRIC_DEFAULT'),
  );
  static const rsaesOaepSha1 = DataKmsSecretsEncryptionAlgorithm._(
    TfArgLiteral('RSAES_OAEP_SHA_1'),
  );
  static const rsaesOaepSha256 = DataKmsSecretsEncryptionAlgorithm._(
    TfArgLiteral('RSAES_OAEP_SHA_256'),
  );
  static const sm2pke = DataKmsSecretsEncryptionAlgorithm._(
    TfArgLiteral('SM2PKE'),
  );

  static const List<DataKmsSecretsEncryptionAlgorithm> values = [
    symmetricDefault,
    rsaesOaepSha1,
    rsaesOaepSha256,
    sm2pke,
  ];
}

/// Factory wrapper for `aws_kms_secrets`.
final class DataAwsKmsSecrets extends Data {
  DataAwsKmsSecrets(
    super.localName, {
    TfArg<String>? region,
    required List<DataKmsSecretsSecret> secret,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'secret': TfArg.literal([for (final e in secret) e.encode()]),
         },
       );

  static const String tfType = 'aws_kms_secrets';

  @override
  Set<String> get sensitiveFields => _awsKmsSecretsSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `plaintext` attribute.
  TfRef<Map<String, String>> get plaintext =>
      TfRef.attribute<Map<String, String>>(this, 'plaintext');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
