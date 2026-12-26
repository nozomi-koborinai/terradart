// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../apprunner/aws_apprunner_service.dart' show AwsApprunnerService;

/// Sensitive field paths for `aws_apprunner_custom_domain_association`.
const Set<String> _awsApprunnerCustomDomainAssociationSensitive = <String>{};

/// Factory wrapper for `aws_apprunner_custom_domain_association`.
final class AwsApprunnerCustomDomainAssociation extends Resource {
  AwsApprunnerCustomDomainAssociation(
    super.localName, {
    required TfArg<String> domainName,
    TfArg<bool>? enableWwwSubdomain,
    TfArg<String>? region,
    required RefTo<AwsApprunnerService> serviceArn,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'domain_name': domainName,
           'enable_www_subdomain': ?enableWwwSubdomain,
           'region': ?region,
           'service_arn': serviceArn.encodeAs('arn'),
         },
       );

  static const String tfType = 'aws_apprunner_custom_domain_association';

  @override
  Set<String> get sensitiveFields =>
      _awsApprunnerCustomDomainAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsApprunnerCustomDomainAssociation>`.
  RefTo<AwsApprunnerCustomDomainAssociation> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `certificate_validation_records` attribute.
  TfRef<List<Map<String, Object?>>> get certificateValidationRecords =>
      TfRef.attribute<List<Map<String, Object?>>>(
        this,
        'certificate_validation_records',
      );

  /// Reference to `dns_target` attribute.
  TfRef<String> get dnsTarget => TfRef.attribute<String>(this, 'dns_target');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `domain_name` attribute.
  TfRef<String> get domainName => TfRef.attribute<String>(this, 'domain_name');

  /// Reference to `enable_www_subdomain` attribute.
  TfRef<bool> get enableWwwSubdomain =>
      TfRef.attribute<bool>(this, 'enable_www_subdomain');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `service_arn` attribute.
  TfRef<String> get serviceArn => TfRef.attribute<String>(this, 'service_arn');
}
