// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../acm/aws_acm_certificate.dart' show AwsAcmCertificate;
import '../redshiftserverless/aws_redshiftserverless_workgroup.dart'
    show AwsRedshiftserverlessWorkgroup;

/// Sensitive field paths for `aws_redshiftserverless_custom_domain_association`.
const Set<String> _awsRedshiftserverlessCustomDomainAssociationSensitive =
    <String>{};

/// Factory wrapper for `aws_redshiftserverless_custom_domain_association`.
final class AwsRedshiftserverlessCustomDomainAssociation extends Resource {
  AwsRedshiftserverlessCustomDomainAssociation(
    super.localName, {
    required RefTo<AwsAcmCertificate> customDomainCertificateArn,
    required TfArg<String> customDomainName,
    TfArg<String>? region,
    required RefTo<AwsRedshiftserverlessWorkgroup> workgroupName,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'custom_domain_certificate_arn': customDomainCertificateArn.encodeAs(
             'arn',
           ),
           'custom_domain_name': customDomainName,
           'region': ?region,
           'workgroup_name': workgroupName.encodeAs('workgroup_name'),
         },
       );

  static const String tfType =
      'aws_redshiftserverless_custom_domain_association';

  @override
  Set<String> get sensitiveFields =>
      _awsRedshiftserverlessCustomDomainAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsRedshiftserverlessCustomDomainAssociation>`.
  RefTo<AwsRedshiftserverlessCustomDomainAssociation> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `custom_domain_certificate_expiry_time` attribute.
  TfRef<String> get customDomainCertificateExpiryTime =>
      TfRef.attribute<String>(this, 'custom_domain_certificate_expiry_time');

  /// Reference to `custom_domain_certificate_arn` attribute.
  TfRef<String> get customDomainCertificateArn =>
      TfRef.attribute<String>(this, 'custom_domain_certificate_arn');

  /// Reference to `custom_domain_name` attribute.
  TfRef<String> get customDomainName =>
      TfRef.attribute<String>(this, 'custom_domain_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `workgroup_name` attribute.
  TfRef<String> get workgroupName =>
      TfRef.attribute<String>(this, 'workgroup_name');
}
