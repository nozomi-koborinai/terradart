// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../acm/aws_acm_certificate.dart';

/// Sensitive field paths for `aws_acm_certificate`.
const Set<String> _awsAcmCertificateSensitive = <String>{};

/// Data Acm Certificate Key enum for `key_types`.
extension type const DataAcmCertificateKeyTypes._(TfArg<String> _)
    implements TfArg<String> {
  DataAcmCertificateKeyTypes.variable(String name)
    : this._(TfArg.variable(name));
  DataAcmCertificateKeyTypes.expression(String template)
    : this._(TfArg.expression(template));
  const DataAcmCertificateKeyTypes.arg(TfArg<String> arg) : this._(arg);
  DataAcmCertificateKeyTypes.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const rsa1024 = DataAcmCertificateKeyTypes._(TfArgLiteral('RSA_1024'));
  static const rsa2048 = DataAcmCertificateKeyTypes._(TfArgLiteral('RSA_2048'));
  static const rsa3072 = DataAcmCertificateKeyTypes._(TfArgLiteral('RSA_3072'));
  static const rsa4096 = DataAcmCertificateKeyTypes._(TfArgLiteral('RSA_4096'));
  static const ecPrime256v1 = DataAcmCertificateKeyTypes._(
    TfArgLiteral('EC_prime256v1'),
  );
  static const ecSecp384r1 = DataAcmCertificateKeyTypes._(
    TfArgLiteral('EC_secp384r1'),
  );
  static const ecSecp521r1 = DataAcmCertificateKeyTypes._(
    TfArgLiteral('EC_secp521r1'),
  );

  static const List<DataAcmCertificateKeyTypes> values = [
    rsa1024,
    rsa2048,
    rsa3072,
    rsa4096,
    ecPrime256v1,
    ecSecp384r1,
    ecSecp521r1,
  ];
}

/// Factory wrapper for `aws_acm_certificate`.
final class DataAwsAcmCertificate extends Data {
  DataAwsAcmCertificate(
    super.localName, {
    TfArg<String>? domain,
    List<DataAcmCertificateKeyTypes>? keyTypes,
    TfArg<bool>? mostRecent,
    TfArg<String>? region,
    TfArg<List<String>>? statuses,
    TfArg<Map<String, String>>? tags,
    TfArg<List<String>>? types,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'domain': ?domain,
           'key_types': ?keyTypes?.encode(),
           'most_recent': ?mostRecent,
           'region': ?region,
           'statuses': ?statuses,
           'tags': ?tags,
           'types': ?types,
         },
       );

  static const String tfType = 'aws_acm_certificate';

  @override
  Set<String> get sensitiveFields => _awsAcmCertificateSensitive;

  /// A reference to the `aws_acm_certificate` this data source reads, for
  /// arguments typed `RefTo<AwsAcmCertificate>`.
  RefTo<AwsAcmCertificate> get ref => refAs<AwsAcmCertificate>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `certificate` attribute.
  TfRef<String> get certificate => TfRef.attribute<String>(this, 'certificate');

  /// Reference to `certificate_chain` attribute.
  TfRef<String> get certificateChain =>
      TfRef.attribute<String>(this, 'certificate_chain');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `domain` attribute.
  TfRef<String> get domain => TfRef.attribute<String>(this, 'domain');

  /// Reference to `key_types` attribute.
  TfRef<List<String>> get keyTypes =>
      TfRef.attribute<List<String>>(this, 'key_types');

  /// Reference to `most_recent` attribute.
  TfRef<bool> get mostRecent => TfRef.attribute<bool>(this, 'most_recent');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `statuses` attribute.
  TfRef<List<String>> get statuses =>
      TfRef.attribute<List<String>>(this, 'statuses');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `types` attribute.
  TfRef<List<String>> get types => TfRef.attribute<List<String>>(this, 'types');
}
