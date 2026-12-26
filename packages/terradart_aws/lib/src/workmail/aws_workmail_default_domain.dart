// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../workmail/aws_workmail_organization.dart'
    show AwsWorkmailOrganization;

/// Sensitive field paths for `aws_workmail_default_domain`.
const Set<String> _awsWorkmailDefaultDomainSensitive = <String>{};

/// Factory wrapper for `aws_workmail_default_domain`.
final class AwsWorkmailDefaultDomain extends Resource {
  AwsWorkmailDefaultDomain(
    super.localName, {
    required TfArg<String> domainName,
    required RefTo<AwsWorkmailOrganization> organizationId,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'domain_name': domainName,
           'organization_id': organizationId.encodeAs('organization_id'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_workmail_default_domain';

  @override
  Set<String> get sensitiveFields => _awsWorkmailDefaultDomainSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsWorkmailDefaultDomain>`.
  RefTo<AwsWorkmailDefaultDomain> get ref => RefTo.of(this);

  /// Reference to `domain_name` attribute.
  TfRef<String> get domainName => TfRef.attribute<String>(this, 'domain_name');

  /// Reference to `organization_id` attribute.
  TfRef<String> get organizationId =>
      TfRef.attribute<String>(this, 'organization_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
