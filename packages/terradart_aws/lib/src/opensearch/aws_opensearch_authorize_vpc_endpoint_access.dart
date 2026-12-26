// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../opensearch/aws_opensearch_domain.dart' show AwsOpensearchDomain;

/// Sensitive field paths for `aws_opensearch_authorize_vpc_endpoint_access`.
const Set<String> _awsOpensearchAuthorizeVpcEndpointAccessSensitive =
    <String>{};

/// Factory wrapper for `aws_opensearch_authorize_vpc_endpoint_access`.
final class AwsOpensearchAuthorizeVpcEndpointAccess extends Resource {
  AwsOpensearchAuthorizeVpcEndpointAccess(
    super.localName, {
    required TfArg<String> account,
    required RefTo<AwsOpensearchDomain> domainName,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account': account,
           'domain_name': domainName.encodeAs('domain_name'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_opensearch_authorize_vpc_endpoint_access';

  @override
  Set<String> get sensitiveFields =>
      _awsOpensearchAuthorizeVpcEndpointAccessSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsOpensearchAuthorizeVpcEndpointAccess>`.
  RefTo<AwsOpensearchAuthorizeVpcEndpointAccess> get ref => RefTo.of(this);

  /// Reference to `authorized_principal` attribute.
  TfRef<List<Map<String, Object?>>> get authorizedPrincipal =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'authorized_principal');

  /// Reference to `account` attribute.
  TfRef<String> get account => TfRef.attribute<String>(this, 'account');

  /// Reference to `domain_name` attribute.
  TfRef<String> get domainName => TfRef.attribute<String>(this, 'domain_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
