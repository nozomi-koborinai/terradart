// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../acmpca/aws_acmpca_certificate.dart';
import '../acmpca/aws_acmpca_certificate_authority.dart'
    show AwsAcmpcaCertificateAuthority;

/// Sensitive field paths for `aws_acmpca_certificate`.
const Set<String> _awsAcmpcaCertificateSensitive = <String>{};

/// Factory wrapper for `aws_acmpca_certificate`.
final class DataAwsAcmpcaCertificate extends Data {
  DataAwsAcmpcaCertificate(
    super.localName, {
    required TfArg<String> arn,
    required RefTo<AwsAcmpcaCertificateAuthority> certificateAuthorityArn,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'arn': arn,
           'certificate_authority_arn': certificateAuthorityArn.encodeAs('arn'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_acmpca_certificate';

  @override
  Set<String> get sensitiveFields => _awsAcmpcaCertificateSensitive;

  /// A reference to the `aws_acmpca_certificate` this data source reads, for
  /// arguments typed `RefTo<AwsAcmpcaCertificate>`.
  RefTo<AwsAcmpcaCertificate> get ref => refAs<AwsAcmpcaCertificate>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `certificate` attribute.
  TfRef<String> get certificate => TfRef.attribute<String>(this, 'certificate');

  /// Reference to `certificate_chain` attribute.
  TfRef<String> get certificateChain =>
      TfRef.attribute<String>(this, 'certificate_chain');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `certificate_authority_arn` attribute.
  TfRef<String> get certificateAuthorityArn =>
      TfRef.attribute<String>(this, 'certificate_authority_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
