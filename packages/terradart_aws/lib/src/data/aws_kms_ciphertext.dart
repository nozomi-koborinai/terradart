// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../kms/aws_kms_ciphertext.dart';
import '../kms/aws_kms_key.dart' show AwsKmsKey;

/// Sensitive field paths for `aws_kms_ciphertext`.
const Set<String> _awsKmsCiphertextSensitive = <String>{'plaintext'};

/// Factory wrapper for `aws_kms_ciphertext`.
final class DataAwsKmsCiphertext extends Data {
  DataAwsKmsCiphertext(
    super.localName, {
    TfArg<Map<String, String>>? context,
    required RefTo<AwsKmsKey> keyId,
    required Sensitive<String> plaintext,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'context': ?context,
           'key_id': keyId.encodeAs('key_id'),
           'plaintext': plaintext,
           'region': ?region,
         },
       );

  static const String tfType = 'aws_kms_ciphertext';

  @override
  Set<String> get sensitiveFields => _awsKmsCiphertextSensitive;

  /// A reference to the `aws_kms_ciphertext` this data source reads, for
  /// arguments typed `RefTo<AwsKmsCiphertext>`.
  RefTo<AwsKmsCiphertext> get ref => refAs<AwsKmsCiphertext>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `ciphertext_blob` attribute.
  TfRef<String> get ciphertextBlob =>
      TfRef.attribute<String>(this, 'ciphertext_blob');

  /// Reference to `context` attribute.
  TfRef<Map<String, String>> get context =>
      TfRef.attribute<Map<String, String>>(this, 'context');

  /// Reference to `key_id` attribute.
  TfRef<String> get keyId => TfRef.attribute<String>(this, 'key_id');

  /// Reference to `plaintext` attribute.
  TfRef<String> get plaintext => TfRef.attribute<String>(this, 'plaintext');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
