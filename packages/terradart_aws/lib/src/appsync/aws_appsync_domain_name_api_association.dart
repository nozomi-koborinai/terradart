// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../appsync/aws_appsync_domain_name.dart' show AwsAppsyncDomainName;
import '../appsync/aws_appsync_graphql_api.dart' show AwsAppsyncGraphqlApi;

/// Sensitive field paths for `aws_appsync_domain_name_api_association`.
const Set<String> _awsAppsyncDomainNameApiAssociationSensitive = <String>{};

/// Factory wrapper for `aws_appsync_domain_name_api_association`.
final class AwsAppsyncDomainNameApiAssociation extends Resource {
  AwsAppsyncDomainNameApiAssociation(
    super.localName, {
    required RefTo<AwsAppsyncGraphqlApi> apiId,
    required RefTo<AwsAppsyncDomainName> domainName,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'api_id': apiId.encodeAs('id'),
           'domain_name': domainName.encodeAs('domain_name'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_appsync_domain_name_api_association';

  @override
  Set<String> get sensitiveFields =>
      _awsAppsyncDomainNameApiAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsAppsyncDomainNameApiAssociation>`.
  RefTo<AwsAppsyncDomainNameApiAssociation> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `api_id` attribute.
  TfRef<String> get apiId => TfRef.attribute<String>(this, 'api_id');

  /// Reference to `domain_name` attribute.
  TfRef<String> get domainName => TfRef.attribute<String>(this, 'domain_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
