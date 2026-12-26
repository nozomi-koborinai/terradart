// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../opensearch/aws_opensearch_domain.dart' show AwsOpensearchDomain;

/// Sensitive field paths for `aws_opensearch_domain_policy`.
const Set<String> _awsOpensearchDomainPolicySensitive = <String>{};

/// Factory wrapper for `aws_opensearch_domain_policy`.
final class AwsOpensearchDomainPolicy extends Resource {
  AwsOpensearchDomainPolicy(
    super.localName, {
    required TfArg<String> accessPolicies,
    required RefTo<AwsOpensearchDomain> domainName,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'access_policies': accessPolicies,
           'domain_name': domainName.encodeAs('domain_name'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_opensearch_domain_policy';

  @override
  Set<String> get sensitiveFields => _awsOpensearchDomainPolicySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsOpensearchDomainPolicy>`.
  RefTo<AwsOpensearchDomainPolicy> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `access_policies` attribute.
  TfRef<String> get accessPolicies =>
      TfRef.attribute<String>(this, 'access_policies');

  /// Reference to `domain_name` attribute.
  TfRef<String> get domainName => TfRef.attribute<String>(this, 'domain_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
