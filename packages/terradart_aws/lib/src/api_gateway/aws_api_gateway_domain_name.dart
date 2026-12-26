// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../acm/aws_acm_certificate.dart' show AwsAcmCertificate;
import '../s3/aws_s3_object.dart' show AwsS3Object;

/// Sensitive field paths for `aws_api_gateway_domain_name`.
const Set<String> _awsApiGatewayDomainNameSensitive = <String>{
  'certificate_private_key',
};

/// Api Gateway Domain Name Endpoint Access enum for `endpoint_access_mode`.
extension type const ApiGatewayDomainNameEndpointAccessMode._(TfArg<String> _)
    implements TfArg<String> {
  ApiGatewayDomainNameEndpointAccessMode.variable(String name)
    : this._(TfArg.variable(name));
  ApiGatewayDomainNameEndpointAccessMode.expression(String template)
    : this._(TfArg.expression(template));
  const ApiGatewayDomainNameEndpointAccessMode.arg(TfArg<String> arg)
    : this._(arg);

  static const basic = ApiGatewayDomainNameEndpointAccessMode._(
    TfArgLiteral('BASIC'),
  );
  static const strict = ApiGatewayDomainNameEndpointAccessMode._(
    TfArgLiteral('STRICT'),
  );

  static const List<ApiGatewayDomainNameEndpointAccessMode> values = [
    basic,
    strict,
  ];
}

/// Api Gateway Domain Name Routing enum for `routing_mode`.
extension type const ApiGatewayDomainNameRoutingMode._(TfArg<String> _)
    implements TfArg<String> {
  ApiGatewayDomainNameRoutingMode.variable(String name)
    : this._(TfArg.variable(name));
  ApiGatewayDomainNameRoutingMode.expression(String template)
    : this._(TfArg.expression(template));
  const ApiGatewayDomainNameRoutingMode.arg(TfArg<String> arg) : this._(arg);

  static const basePathMappingOnly = ApiGatewayDomainNameRoutingMode._(
    TfArgLiteral('BASE_PATH_MAPPING_ONLY'),
  );
  static const routingRuleOnly = ApiGatewayDomainNameRoutingMode._(
    TfArgLiteral('ROUTING_RULE_ONLY'),
  );
  static const routingRuleThenBasePathMapping =
      ApiGatewayDomainNameRoutingMode._(
        TfArgLiteral('ROUTING_RULE_THEN_BASE_PATH_MAPPING'),
      );

  static const List<ApiGatewayDomainNameRoutingMode> values = [
    basePathMappingOnly,
    routingRuleOnly,
    routingRuleThenBasePathMapping,
  ];
}

/// Api Gateway Domain Name Security enum for `security_policy`.
extension type const ApiGatewayDomainNameSecurityPolicy._(TfArg<String> _)
    implements TfArg<String> {
  ApiGatewayDomainNameSecurityPolicy.variable(String name)
    : this._(TfArg.variable(name));
  ApiGatewayDomainNameSecurityPolicy.expression(String template)
    : this._(TfArg.expression(template));
  const ApiGatewayDomainNameSecurityPolicy.arg(TfArg<String> arg) : this._(arg);

  static const tls10 = ApiGatewayDomainNameSecurityPolicy._(
    TfArgLiteral('TLS_1_0'),
  );
  static const tls12 = ApiGatewayDomainNameSecurityPolicy._(
    TfArgLiteral('TLS_1_2'),
  );
  static const securityPolicyTls1313202509 =
      ApiGatewayDomainNameSecurityPolicy._(
        TfArgLiteral('SecurityPolicy_TLS13_1_3_2025_09'),
      );
  static const securityPolicyTls1313Fips202509 =
      ApiGatewayDomainNameSecurityPolicy._(
        TfArgLiteral('SecurityPolicy_TLS13_1_3_FIPS_2025_09'),
      );
  static const securityPolicyTls1312PfsPq202509 =
      ApiGatewayDomainNameSecurityPolicy._(
        TfArgLiteral('SecurityPolicy_TLS13_1_2_PFS_PQ_2025_09'),
      );
  static const securityPolicyTls1312FipsPq202509 =
      ApiGatewayDomainNameSecurityPolicy._(
        TfArgLiteral('SecurityPolicy_TLS13_1_2_FIPS_PQ_2025_09'),
      );
  static const securityPolicyTls1312FipsPfsPq202509 =
      ApiGatewayDomainNameSecurityPolicy._(
        TfArgLiteral('SecurityPolicy_TLS13_1_2_FIPS_PFS_PQ_2025_09'),
      );
  static const securityPolicyTls1312Ext2Pq202509 =
      ApiGatewayDomainNameSecurityPolicy._(
        TfArgLiteral('SecurityPolicy_TLS13_1_2_Ext2_PQ_2025_09'),
      );
  static const securityPolicyTls1312Ext2FipsPq202509 =
      ApiGatewayDomainNameSecurityPolicy._(
        TfArgLiteral('SecurityPolicy_TLS13_1_2_Ext2_FIPS_PQ_2025_09'),
      );
  static const securityPolicyTls1312Pq202509 =
      ApiGatewayDomainNameSecurityPolicy._(
        TfArgLiteral('SecurityPolicy_TLS13_1_2_PQ_2025_09'),
      );
  static const securityPolicyTls1312202106 =
      ApiGatewayDomainNameSecurityPolicy._(
        TfArgLiteral('SecurityPolicy_TLS13_1_2_2021_06'),
      );
  static const securityPolicyTls132025Edge =
      ApiGatewayDomainNameSecurityPolicy._(
        TfArgLiteral('SecurityPolicy_TLS13_2025_EDGE'),
      );
  static const securityPolicyTls12Pfs2025Edge =
      ApiGatewayDomainNameSecurityPolicy._(
        TfArgLiteral('SecurityPolicy_TLS12_PFS_2025_EDGE'),
      );
  static const securityPolicyTls122018Edge =
      ApiGatewayDomainNameSecurityPolicy._(
        TfArgLiteral('SecurityPolicy_TLS12_2018_EDGE'),
      );

  static const List<ApiGatewayDomainNameSecurityPolicy> values = [
    tls10,
    tls12,
    securityPolicyTls1313202509,
    securityPolicyTls1313Fips202509,
    securityPolicyTls1312PfsPq202509,
    securityPolicyTls1312FipsPq202509,
    securityPolicyTls1312FipsPfsPq202509,
    securityPolicyTls1312Ext2Pq202509,
    securityPolicyTls1312Ext2FipsPq202509,
    securityPolicyTls1312Pq202509,
    securityPolicyTls1312202106,
    securityPolicyTls132025Edge,
    securityPolicyTls12Pfs2025Edge,
    securityPolicyTls122018Edge,
  ];
}

/// Typed helper for the `endpoint_configuration` block of
/// `aws_api_gateway_domain_name` (derived from provider schema).
@immutable
final class ApiGatewayDomainNameEndpointConfiguration {
  const ApiGatewayDomainNameEndpointConfiguration({
    this.ipAddressType,
    required this.types,
  });

  final ApiGatewayDomainNameIpAddressType? ipAddressType;

  final List<ApiGatewayDomainNameTypes> types;

  @internal
  Map<String, Object?> encode() => {
    'ip_address_type': ?ipAddressType?.toTfJson(),
    'types': types.toTfJson(),
  };
}

/// `ip_address_type` — derived from the provider schema description.
extension type const ApiGatewayDomainNameIpAddressType._(TfArg<String> _)
    implements TfArg<String> {
  ApiGatewayDomainNameIpAddressType.variable(String name)
    : this._(TfArg.variable(name));
  ApiGatewayDomainNameIpAddressType.expression(String template)
    : this._(TfArg.expression(template));
  const ApiGatewayDomainNameIpAddressType.arg(TfArg<String> arg) : this._(arg);

  static const ipv4 = ApiGatewayDomainNameIpAddressType._(TfArgLiteral('ipv4'));
  static const dualstack = ApiGatewayDomainNameIpAddressType._(
    TfArgLiteral('dualstack'),
  );

  static const List<ApiGatewayDomainNameIpAddressType> values = [
    ipv4,
    dualstack,
  ];
}

/// `types` — derived from the provider schema description.
extension type const ApiGatewayDomainNameTypes._(TfArg<String> _)
    implements TfArg<String> {
  ApiGatewayDomainNameTypes.variable(String name)
    : this._(TfArg.variable(name));
  ApiGatewayDomainNameTypes.expression(String template)
    : this._(TfArg.expression(template));
  const ApiGatewayDomainNameTypes.arg(TfArg<String> arg) : this._(arg);
  ApiGatewayDomainNameTypes.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const regional = ApiGatewayDomainNameTypes._(TfArgLiteral('REGIONAL'));
  static const edge = ApiGatewayDomainNameTypes._(TfArgLiteral('EDGE'));
  static const private = ApiGatewayDomainNameTypes._(TfArgLiteral('PRIVATE'));

  static const List<ApiGatewayDomainNameTypes> values = [
    regional,
    edge,
    private,
  ];
}

/// Typed helper for the `mutual_tls_authentication` block of
/// `aws_api_gateway_domain_name` (derived from provider schema).
@immutable
final class ApiGatewayDomainNameMutualTlsAuthentication {
  const ApiGatewayDomainNameMutualTlsAuthentication({
    required this.truststoreUri,
    this.truststoreVersion,
  });

  final TfArg<String> truststoreUri;

  final RefTo<AwsS3Object>? truststoreVersion;

  @internal
  Map<String, Object?> encode() => {
    'truststore_uri': truststoreUri.toTfJson(),
    'truststore_version': ?truststoreVersion?.encodeAs('version_id').toTfJson(),
  };
}

/// Factory wrapper for `aws_api_gateway_domain_name`.
final class AwsApiGatewayDomainName extends Resource {
  AwsApiGatewayDomainName(
    super.localName, {
    RefTo<AwsAcmCertificate>? certificateArn,
    TfArg<String>? certificateBody,
    TfArg<String>? certificateChain,
    TfArg<String>? certificateName,
    Sensitive<String>? certificatePrivateKey,
    required TfArg<String> domainName,
    ApiGatewayDomainNameEndpointAccessMode? endpointAccessMode,
    RefTo<AwsAcmCertificate>? ownershipVerificationCertificateArn,
    TfArg<String>? policy,
    TfArg<String>? region,
    RefTo<AwsAcmCertificate>? regionalCertificateArn,
    TfArg<String>? regionalCertificateName,
    ApiGatewayDomainNameRoutingMode? routingMode,
    ApiGatewayDomainNameSecurityPolicy? securityPolicy,
    TfArg<Map<String, String>>? tags,
    ApiGatewayDomainNameEndpointConfiguration? endpointConfiguration,
    ApiGatewayDomainNameMutualTlsAuthentication? mutualTlsAuthentication,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'certificate_arn': ?certificateArn?.encodeAs('arn'),
           'certificate_body': ?certificateBody,
           'certificate_chain': ?certificateChain,
           'certificate_name': ?certificateName,
           'certificate_private_key': ?certificatePrivateKey,
           'domain_name': domainName,
           'endpoint_access_mode': ?endpointAccessMode,
           'ownership_verification_certificate_arn':
               ?ownershipVerificationCertificateArn?.encodeAs('arn'),
           'policy': ?policy,
           'region': ?region,
           'regional_certificate_arn': ?regionalCertificateArn?.encodeAs('arn'),
           'regional_certificate_name': ?regionalCertificateName,
           'routing_mode': ?routingMode,
           'security_policy': ?securityPolicy,
           'tags': ?tags,
           if (endpointConfiguration != null)
             'endpoint_configuration': TfArg.literal(
               endpointConfiguration.encode(),
             ),
           if (mutualTlsAuthentication != null)
             'mutual_tls_authentication': TfArg.literal(
               mutualTlsAuthentication.encode(),
             ),
         },
       );

  static const String tfType = 'aws_api_gateway_domain_name';

  @override
  Set<String> get sensitiveFields => _awsApiGatewayDomainNameSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsApiGatewayDomainName>`.
  RefTo<AwsApiGatewayDomainName> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `certificate_upload_date` attribute.
  TfRef<String> get certificateUploadDate =>
      TfRef.attribute<String>(this, 'certificate_upload_date');

  /// Reference to `cloudfront_domain_name` attribute.
  TfRef<String> get cloudfrontDomainName =>
      TfRef.attribute<String>(this, 'cloudfront_domain_name');

  /// Reference to `cloudfront_zone_id` attribute.
  TfRef<String> get cloudfrontZoneId =>
      TfRef.attribute<String>(this, 'cloudfront_zone_id');

  /// Reference to `domain_name_id` attribute.
  TfRef<String> get domainNameId =>
      TfRef.attribute<String>(this, 'domain_name_id');

  /// Reference to `regional_domain_name` attribute.
  TfRef<String> get regionalDomainName =>
      TfRef.attribute<String>(this, 'regional_domain_name');

  /// Reference to `regional_zone_id` attribute.
  TfRef<String> get regionalZoneId =>
      TfRef.attribute<String>(this, 'regional_zone_id');

  /// Reference to `certificate_arn` attribute.
  TfRef<String> get certificateArn =>
      TfRef.attribute<String>(this, 'certificate_arn');

  /// Reference to `certificate_body` attribute.
  TfRef<String> get certificateBody =>
      TfRef.attribute<String>(this, 'certificate_body');

  /// Reference to `certificate_chain` attribute.
  TfRef<String> get certificateChain =>
      TfRef.attribute<String>(this, 'certificate_chain');

  /// Reference to `certificate_name` attribute.
  TfRef<String> get certificateName =>
      TfRef.attribute<String>(this, 'certificate_name');

  /// Reference to `certificate_private_key` attribute.
  TfRef<String> get certificatePrivateKey =>
      TfRef.attribute<String>(this, 'certificate_private_key');

  /// Reference to `domain_name` attribute.
  TfRef<String> get domainName => TfRef.attribute<String>(this, 'domain_name');

  /// Reference to `endpoint_access_mode` attribute.
  TfRef<String> get endpointAccessMode =>
      TfRef.attribute<String>(this, 'endpoint_access_mode');

  /// Reference to `ownership_verification_certificate_arn` attribute.
  TfRef<String> get ownershipVerificationCertificateArn =>
      TfRef.attribute<String>(this, 'ownership_verification_certificate_arn');

  /// Reference to `policy` attribute.
  TfRef<String> get policy => TfRef.attribute<String>(this, 'policy');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `regional_certificate_arn` attribute.
  TfRef<String> get regionalCertificateArn =>
      TfRef.attribute<String>(this, 'regional_certificate_arn');

  /// Reference to `regional_certificate_name` attribute.
  TfRef<String> get regionalCertificateName =>
      TfRef.attribute<String>(this, 'regional_certificate_name');

  /// Reference to `routing_mode` attribute.
  TfRef<String> get routingMode =>
      TfRef.attribute<String>(this, 'routing_mode');

  /// Reference to `security_policy` attribute.
  TfRef<String> get securityPolicy =>
      TfRef.attribute<String>(this, 'security_policy');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
