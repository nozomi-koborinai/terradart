// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../acm/aws_acm_certificate.dart' show AwsAcmCertificate;

/// Sensitive field paths for `aws_appsync_domain_name`.
const Set<String> _awsAppsyncDomainNameSensitive = <String>{};

/// Factory wrapper for `aws_appsync_domain_name`.
final class AwsAppsyncDomainName extends Resource {
  AwsAppsyncDomainName(
    super.localName, {
    required RefTo<AwsAcmCertificate> certificateArn,
    TfArg<String>? description,
    required TfArg<String> domainName,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'certificate_arn': certificateArn.encodeAs('arn'),
           'description': ?description,
           'domain_name': domainName,
           'region': ?region,
         },
       );

  static const String tfType = 'aws_appsync_domain_name';

  @override
  Set<String> get sensitiveFields => _awsAppsyncDomainNameSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsAppsyncDomainName>`.
  RefTo<AwsAppsyncDomainName> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `appsync_domain_name` attribute.
  TfRef<String> get appsyncDomainName =>
      TfRef.attribute<String>(this, 'appsync_domain_name');

  /// Reference to `hosted_zone_id` attribute.
  TfRef<String> get hostedZoneId =>
      TfRef.attribute<String>(this, 'hosted_zone_id');

  /// Reference to `certificate_arn` attribute.
  TfRef<String> get certificateArn =>
      TfRef.attribute<String>(this, 'certificate_arn');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `domain_name` attribute.
  TfRef<String> get domainName => TfRef.attribute<String>(this, 'domain_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
