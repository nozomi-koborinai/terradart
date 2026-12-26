// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../acm/aws_acm_certificate.dart' show AwsAcmCertificate;
import '../route53/aws_route53_record.dart' show AwsRoute53Record;

/// Sensitive field paths for `aws_acm_certificate_validation`.
const Set<String> _awsAcmCertificateValidationSensitive = <String>{};

/// Factory wrapper for `aws_acm_certificate_validation`.
final class AwsAcmCertificateValidation extends Resource {
  AwsAcmCertificateValidation(
    super.localName, {
    required RefTo<AwsAcmCertificate> certificateArn,
    TfArg<String>? region,
    TfArg<List<RefTo<AwsRoute53Record>>>? validationRecordFqdns,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'certificate_arn': certificateArn.encodeAs('arn'),
           'region': ?region,
           'validation_record_fqdns': ?validationRecordFqdns?.encodeAs('fqdn'),
         },
       );

  static const String tfType = 'aws_acm_certificate_validation';

  @override
  Set<String> get sensitiveFields => _awsAcmCertificateValidationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsAcmCertificateValidation>`.
  RefTo<AwsAcmCertificateValidation> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `certificate_arn` attribute.
  TfRef<String> get certificateArn =>
      TfRef.attribute<String>(this, 'certificate_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `validation_record_fqdns` attribute.
  TfRef<List<String>> get validationRecordFqdns =>
      TfRef.attribute<List<String>>(this, 'validation_record_fqdns');
}
