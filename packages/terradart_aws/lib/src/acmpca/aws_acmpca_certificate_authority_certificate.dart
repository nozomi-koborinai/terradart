// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../acmpca/aws_acmpca_certificate_authority.dart'
    show AwsAcmpcaCertificateAuthority;

/// Sensitive field paths for `aws_acmpca_certificate_authority_certificate`.
const Set<String> _awsAcmpcaCertificateAuthorityCertificateSensitive =
    <String>{};

/// Factory wrapper for `aws_acmpca_certificate_authority_certificate`.
final class AwsAcmpcaCertificateAuthorityCertificate extends Resource {
  AwsAcmpcaCertificateAuthorityCertificate(
    super.localName, {
    required TfArg<String> certificate,
    required RefTo<AwsAcmpcaCertificateAuthority> certificateAuthorityArn,
    TfArg<String>? certificateChain,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'certificate': certificate,
           'certificate_authority_arn': certificateAuthorityArn.encodeAs('arn'),
           'certificate_chain': ?certificateChain,
           'region': ?region,
         },
       );

  static const String tfType = 'aws_acmpca_certificate_authority_certificate';

  @override
  Set<String> get sensitiveFields =>
      _awsAcmpcaCertificateAuthorityCertificateSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsAcmpcaCertificateAuthorityCertificate>`.
  RefTo<AwsAcmpcaCertificateAuthorityCertificate> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `certificate` attribute.
  TfRef<String> get certificate => TfRef.attribute<String>(this, 'certificate');

  /// Reference to `certificate_authority_arn` attribute.
  TfRef<String> get certificateAuthorityArn =>
      TfRef.attribute<String>(this, 'certificate_authority_arn');

  /// Reference to `certificate_chain` attribute.
  TfRef<String> get certificateChain =>
      TfRef.attribute<String>(this, 'certificate_chain');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
