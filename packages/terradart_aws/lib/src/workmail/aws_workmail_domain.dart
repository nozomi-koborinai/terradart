// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../workmail/aws_workmail_organization.dart'
    show AwsWorkmailOrganization;

/// Sensitive field paths for `aws_workmail_domain`.
const Set<String> _awsWorkmailDomainSensitive = <String>{};

/// Factory wrapper for `aws_workmail_domain`.
final class AwsWorkmailDomain extends Resource {
  AwsWorkmailDomain(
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

  static const String tfType = 'aws_workmail_domain';

  @override
  Set<String> get sensitiveFields => _awsWorkmailDomainSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsWorkmailDomain>`.
  RefTo<AwsWorkmailDomain> get ref => RefTo.of(this);

  /// Reference to `dkim_verification_status` attribute.
  TfRef<String> get dkimVerificationStatus =>
      TfRef.attribute<String>(this, 'dkim_verification_status');

  /// Reference to `is_default` attribute.
  TfRef<bool> get isDefault => TfRef.attribute<bool>(this, 'is_default');

  /// Reference to `is_test_domain` attribute.
  TfRef<bool> get isTestDomain => TfRef.attribute<bool>(this, 'is_test_domain');

  /// Reference to `ownership_verification_status` attribute.
  TfRef<String> get ownershipVerificationStatus =>
      TfRef.attribute<String>(this, 'ownership_verification_status');

  /// Reference to `records` attribute.
  TfRef<List<Map<String, Object?>>> get records =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'records');

  /// Reference to `domain_name` attribute.
  TfRef<String> get domainName => TfRef.attribute<String>(this, 'domain_name');

  /// Reference to `organization_id` attribute.
  TfRef<String> get organizationId =>
      TfRef.attribute<String>(this, 'organization_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
