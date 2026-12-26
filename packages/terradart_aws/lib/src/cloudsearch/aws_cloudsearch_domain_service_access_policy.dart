// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../cloudsearch/aws_cloudsearch_domain.dart' show AwsCloudsearchDomain;

/// Sensitive field paths for `aws_cloudsearch_domain_service_access_policy`.
const Set<String> _awsCloudsearchDomainServiceAccessPolicySensitive =
    <String>{};

/// Factory wrapper for `aws_cloudsearch_domain_service_access_policy`.
final class AwsCloudsearchDomainServiceAccessPolicy extends Resource {
  AwsCloudsearchDomainServiceAccessPolicy(
    super.localName, {
    required TfArg<String> accessPolicy,
    required RefTo<AwsCloudsearchDomain> domainName,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'access_policy': accessPolicy,
           'domain_name': domainName.encodeAs('id'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_cloudsearch_domain_service_access_policy';

  @override
  Set<String> get sensitiveFields =>
      _awsCloudsearchDomainServiceAccessPolicySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsCloudsearchDomainServiceAccessPolicy>`.
  RefTo<AwsCloudsearchDomainServiceAccessPolicy> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `access_policy` attribute.
  TfRef<String> get accessPolicy =>
      TfRef.attribute<String>(this, 'access_policy');

  /// Reference to `domain_name` attribute.
  TfRef<String> get domainName => TfRef.attribute<String>(this, 'domain_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
