// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../api_gateway/aws_api_gateway_domain_name.dart'
    show AwsApiGatewayDomainName;
import '../ec2/aws_vpc_endpoint.dart' show AwsVpcEndpoint;

/// Sensitive field paths for `aws_api_gateway_domain_name_access_association`.
const Set<String> _awsApiGatewayDomainNameAccessAssociationSensitive =
    <String>{};

/// Api Gateway Domain Name Access Association Source enum for `access_association_source_type`.
extension type const ApiGatewayDomainNameAccessAssociationSourceType._(
  TfArg<String> _
)
    implements TfArg<String> {
  ApiGatewayDomainNameAccessAssociationSourceType.variable(String name)
    : this._(TfArg.variable(name));
  ApiGatewayDomainNameAccessAssociationSourceType.expression(String template)
    : this._(TfArg.expression(template));
  const ApiGatewayDomainNameAccessAssociationSourceType.arg(TfArg<String> arg)
    : this._(arg);

  static const vpce = ApiGatewayDomainNameAccessAssociationSourceType._(
    TfArgLiteral('VPCE'),
  );

  static const List<ApiGatewayDomainNameAccessAssociationSourceType> values = [
    vpce,
  ];
}

/// Factory wrapper for `aws_api_gateway_domain_name_access_association`.
final class AwsApiGatewayDomainNameAccessAssociation extends Resource {
  AwsApiGatewayDomainNameAccessAssociation(
    super.localName, {
    required RefTo<AwsVpcEndpoint> accessAssociationSource,
    required ApiGatewayDomainNameAccessAssociationSourceType
    accessAssociationSourceType,
    required RefTo<AwsApiGatewayDomainName> domainNameArn,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'access_association_source': accessAssociationSource.encodeAs('id'),
           'access_association_source_type': accessAssociationSourceType,
           'domain_name_arn': domainNameArn.encodeAs('arn'),
           'region': ?region,
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_api_gateway_domain_name_access_association';

  @override
  Set<String> get sensitiveFields =>
      _awsApiGatewayDomainNameAccessAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsApiGatewayDomainNameAccessAssociation>`.
  RefTo<AwsApiGatewayDomainNameAccessAssociation> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `tags_all` attribute.
  TfRef<Map<String, String>> get tagsAll =>
      TfRef.attribute<Map<String, String>>(this, 'tags_all');

  /// Reference to `access_association_source` attribute.
  TfRef<String> get accessAssociationSource =>
      TfRef.attribute<String>(this, 'access_association_source');

  /// Reference to `access_association_source_type` attribute.
  TfRef<String> get accessAssociationSourceType =>
      TfRef.attribute<String>(this, 'access_association_source_type');

  /// Reference to `domain_name_arn` attribute.
  TfRef<String> get domainNameArn =>
      TfRef.attribute<String>(this, 'domain_name_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
