// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../acm/aws_acm_certificate.dart' show AwsAcmCertificate;
import '../cloudwatch/aws_cloudwatch_log_group.dart' show AwsCloudwatchLogGroup;
import '../cloudwatch/aws_cloudwatch_log_stream.dart'
    show AwsCloudwatchLogStream;
import '../directory_service/aws_directory_service_directory.dart'
    show AwsDirectoryServiceDirectory;
import '../ec2/aws_ec2_transit_gateway.dart' show AwsEc2TransitGateway;
import '../ec2/aws_security_group.dart' show AwsSecurityGroup;
import '../ec2/aws_vpc.dart' show AwsVpc;
import '../iam/aws_iam_saml_provider.dart' show AwsIamSamlProvider;
import '../lambda/aws_lambda_function.dart' show AwsLambdaFunction;

/// Sensitive field paths for `aws_ec2_client_vpn_endpoint`.
const Set<String> _awsEc2ClientVpnEndpointSensitive = <String>{};

/// Ec2 Client Vpn Endpoint Ip Address enum for `endpoint_ip_address_type`.
extension type const Ec2ClientVpnEndpointIpAddressType._(TfArg<String> _)
    implements TfArg<String> {
  Ec2ClientVpnEndpointIpAddressType.variable(String name)
    : this._(TfArg.variable(name));
  Ec2ClientVpnEndpointIpAddressType.expression(String template)
    : this._(TfArg.expression(template));
  const Ec2ClientVpnEndpointIpAddressType.arg(TfArg<String> arg) : this._(arg);

  static const ipv4 = Ec2ClientVpnEndpointIpAddressType._(TfArgLiteral('ipv4'));
  static const ipv6 = Ec2ClientVpnEndpointIpAddressType._(TfArgLiteral('ipv6'));
  static const dualStack = Ec2ClientVpnEndpointIpAddressType._(
    TfArgLiteral('dual-stack'),
  );

  static const List<Ec2ClientVpnEndpointIpAddressType> values = [
    ipv4,
    ipv6,
    dualStack,
  ];
}

/// Ec2 Client Vpn Endpoint Self Service enum for `self_service_portal`.
extension type const Ec2ClientVpnEndpointSelfServicePortal._(TfArg<String> _)
    implements TfArg<String> {
  Ec2ClientVpnEndpointSelfServicePortal.variable(String name)
    : this._(TfArg.variable(name));
  Ec2ClientVpnEndpointSelfServicePortal.expression(String template)
    : this._(TfArg.expression(template));
  const Ec2ClientVpnEndpointSelfServicePortal.arg(TfArg<String> arg)
    : this._(arg);

  static const enabled = Ec2ClientVpnEndpointSelfServicePortal._(
    TfArgLiteral('enabled'),
  );
  static const disabled = Ec2ClientVpnEndpointSelfServicePortal._(
    TfArgLiteral('disabled'),
  );

  static const List<Ec2ClientVpnEndpointSelfServicePortal> values = [
    enabled,
    disabled,
  ];
}

/// Ec2 Client Vpn Endpoint Traffic Ip Address enum for `traffic_ip_address_type`.
extension type const Ec2ClientVpnEndpointTrafficIpAddressType._(TfArg<String> _)
    implements TfArg<String> {
  Ec2ClientVpnEndpointTrafficIpAddressType.variable(String name)
    : this._(TfArg.variable(name));
  Ec2ClientVpnEndpointTrafficIpAddressType.expression(String template)
    : this._(TfArg.expression(template));
  const Ec2ClientVpnEndpointTrafficIpAddressType.arg(TfArg<String> arg)
    : this._(arg);

  static const ipv4 = Ec2ClientVpnEndpointTrafficIpAddressType._(
    TfArgLiteral('ipv4'),
  );
  static const ipv6 = Ec2ClientVpnEndpointTrafficIpAddressType._(
    TfArgLiteral('ipv6'),
  );
  static const dualStack = Ec2ClientVpnEndpointTrafficIpAddressType._(
    TfArgLiteral('dual-stack'),
  );

  static const List<Ec2ClientVpnEndpointTrafficIpAddressType> values = [
    ipv4,
    ipv6,
    dualStack,
  ];
}

/// Ec2 Client Vpn Endpoint Transport enum for `transport_protocol`.
extension type const Ec2ClientVpnEndpointTransportProtocol._(TfArg<String> _)
    implements TfArg<String> {
  Ec2ClientVpnEndpointTransportProtocol.variable(String name)
    : this._(TfArg.variable(name));
  Ec2ClientVpnEndpointTransportProtocol.expression(String template)
    : this._(TfArg.expression(template));
  const Ec2ClientVpnEndpointTransportProtocol.arg(TfArg<String> arg)
    : this._(arg);

  static const tcp = Ec2ClientVpnEndpointTransportProtocol._(
    TfArgLiteral('tcp'),
  );
  static const udp = Ec2ClientVpnEndpointTransportProtocol._(
    TfArgLiteral('udp'),
  );

  static const List<Ec2ClientVpnEndpointTransportProtocol> values = [tcp, udp];
}

/// Typed helper for the `authentication_options` block of
/// `aws_ec2_client_vpn_endpoint` (derived from provider schema).
@immutable
final class Ec2ClientVpnEndpointAuthenticationOptions {
  const Ec2ClientVpnEndpointAuthenticationOptions({
    this.activeDirectoryId,
    this.rootCertificateChainArn,
    this.samlProviderArn,
    this.selfServiceSamlProviderArn,
    required this.type,
  });

  final RefTo<AwsDirectoryServiceDirectory>? activeDirectoryId;

  final RefTo<AwsAcmCertificate>? rootCertificateChainArn;

  final RefTo<AwsIamSamlProvider>? samlProviderArn;

  final RefTo<AwsIamSamlProvider>? selfServiceSamlProviderArn;

  final Ec2ClientVpnEndpointType type;

  @internal
  Map<String, Object?> encode() => {
    'active_directory_id': ?activeDirectoryId?.encodeAs('id').toTfJson(),
    'root_certificate_chain_arn': ?rootCertificateChainArn
        ?.encodeAs('arn')
        .toTfJson(),
    'saml_provider_arn': ?samlProviderArn?.encodeAs('arn').toTfJson(),
    'self_service_saml_provider_arn': ?selfServiceSamlProviderArn
        ?.encodeAs('arn')
        .toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const Ec2ClientVpnEndpointType._(TfArg<String> _)
    implements TfArg<String> {
  Ec2ClientVpnEndpointType.variable(String name) : this._(TfArg.variable(name));
  Ec2ClientVpnEndpointType.expression(String template)
    : this._(TfArg.expression(template));
  const Ec2ClientVpnEndpointType.arg(TfArg<String> arg) : this._(arg);

  static const certificateAuthentication = Ec2ClientVpnEndpointType._(
    TfArgLiteral('certificate-authentication'),
  );
  static const directoryServiceAuthentication = Ec2ClientVpnEndpointType._(
    TfArgLiteral('directory-service-authentication'),
  );
  static const federatedAuthentication = Ec2ClientVpnEndpointType._(
    TfArgLiteral('federated-authentication'),
  );

  static const List<Ec2ClientVpnEndpointType> values = [
    certificateAuthentication,
    directoryServiceAuthentication,
    federatedAuthentication,
  ];
}

/// Typed helper for the `client_connect_options` block of
/// `aws_ec2_client_vpn_endpoint` (derived from provider schema).
@immutable
final class Ec2ClientVpnEndpointClientConnectOptions {
  const Ec2ClientVpnEndpointClientConnectOptions({
    this.enabled,
    this.lambdaFunctionArn,
  });

  final TfArg<bool>? enabled;

  final RefTo<AwsLambdaFunction>? lambdaFunctionArn;

  @internal
  Map<String, Object?> encode() => {
    'enabled': ?enabled?.toTfJson(),
    'lambda_function_arn': ?lambdaFunctionArn?.encodeAs('arn').toTfJson(),
  };
}

/// Typed helper for the `client_login_banner_options` block of
/// `aws_ec2_client_vpn_endpoint` (derived from provider schema).
@immutable
final class Ec2ClientVpnEndpointClientLoginBannerOptions {
  const Ec2ClientVpnEndpointClientLoginBannerOptions({
    this.bannerText,
    this.enabled,
  });

  final TfArg<String>? bannerText;

  final TfArg<bool>? enabled;

  @internal
  Map<String, Object?> encode() => {
    'banner_text': ?bannerText?.toTfJson(),
    'enabled': ?enabled?.toTfJson(),
  };
}

/// Typed helper for the `client_route_enforcement_options` block of
/// `aws_ec2_client_vpn_endpoint` (derived from provider schema).
@immutable
final class Ec2ClientVpnEndpointClientRouteEnforcementOptions {
  const Ec2ClientVpnEndpointClientRouteEnforcementOptions({this.enforced});

  final TfArg<bool>? enforced;

  @internal
  Map<String, Object?> encode() => {'enforced': ?enforced?.toTfJson()};
}

/// Typed helper for the `connection_log_options` block of
/// `aws_ec2_client_vpn_endpoint` (derived from provider schema).
@immutable
final class Ec2ClientVpnEndpointConnectionLogOptions {
  const Ec2ClientVpnEndpointConnectionLogOptions({
    this.cloudwatchLogGroup,
    this.cloudwatchLogStream,
    required this.enabled,
  });

  final RefTo<AwsCloudwatchLogGroup>? cloudwatchLogGroup;

  final RefTo<AwsCloudwatchLogStream>? cloudwatchLogStream;

  final TfArg<bool> enabled;

  @internal
  Map<String, Object?> encode() => {
    'cloudwatch_log_group': ?cloudwatchLogGroup?.encodeAs('name').toTfJson(),
    'cloudwatch_log_stream': ?cloudwatchLogStream?.encodeAs('name').toTfJson(),
    'enabled': enabled.toTfJson(),
  };
}

/// Typed helper for the `transit_gateway_configuration` block of
/// `aws_ec2_client_vpn_endpoint` (derived from provider schema).
@immutable
final class Ec2ClientVpnEndpointTransitGatewayConfiguration {
  const Ec2ClientVpnEndpointTransitGatewayConfiguration({
    this.availabilityZone,
    this.transitGatewayId,
  });

  final Ec2ClientVpnEndpointAvailabilityZone? availabilityZone;

  final RefTo<AwsEc2TransitGateway>? transitGatewayId;

  @internal
  Map<String, Object?> encode() => {
    ...?availabilityZone?.encode(),
    'transit_gateway_id': ?transitGatewayId?.encodeAs('id').toTfJson(),
  };
}

/// At most one of `availability_zone_ids`, `availability_zones` on the `transit_gateway_configuration` block of `aws_ec2_client_vpn_endpoint`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.availabilityZoneIds(...)`.
sealed class Ec2ClientVpnEndpointAvailabilityZone {
  const Ec2ClientVpnEndpointAvailabilityZone();

  /// Sets `availability_zone_ids`.
  const factory Ec2ClientVpnEndpointAvailabilityZone.availabilityZoneIds(
    TfArg<List<String>> availabilityZoneIds,
  ) = Ec2ClientVpnEndpointAvailabilityZoneIds;

  /// Sets `availability_zones`.
  const factory Ec2ClientVpnEndpointAvailabilityZone.availabilityZones(
    TfArg<List<String>> availabilityZones,
  ) = Ec2ClientVpnEndpointAvailabilityZoneAvailabilityZones;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [Ec2ClientVpnEndpointAvailabilityZone.availabilityZoneIds] choice: sets `availability_zone_ids`.
final class Ec2ClientVpnEndpointAvailabilityZoneIds
    extends Ec2ClientVpnEndpointAvailabilityZone {
  const Ec2ClientVpnEndpointAvailabilityZoneIds(this.availabilityZoneIds);

  final TfArg<List<String>> availabilityZoneIds;

  @internal
  @override
  String get blockKey => 'availability_zone_ids';

  @internal
  @override
  Map<String, Object?> encode() => {
    'availability_zone_ids': availabilityZoneIds.toTfJson(),
  };
}

/// The [Ec2ClientVpnEndpointAvailabilityZone.availabilityZones] choice: sets `availability_zones`.
final class Ec2ClientVpnEndpointAvailabilityZoneAvailabilityZones
    extends Ec2ClientVpnEndpointAvailabilityZone {
  const Ec2ClientVpnEndpointAvailabilityZoneAvailabilityZones(
    this.availabilityZones,
  );

  final TfArg<List<String>> availabilityZones;

  @internal
  @override
  String get blockKey => 'availability_zones';

  @internal
  @override
  Map<String, Object?> encode() => {
    'availability_zones': availabilityZones.toTfJson(),
  };
}

/// Factory wrapper for `aws_ec2_client_vpn_endpoint`.
final class AwsEc2ClientVpnEndpoint extends Resource {
  AwsEc2ClientVpnEndpoint(
    super.localName, {
    TfArg<String>? clientCidrBlock,
    TfArg<String>? description,
    TfArg<bool>? disconnectOnSessionTimeout,
    TfArg<List<String>>? dnsServers,
    Ec2ClientVpnEndpointIpAddressType? endpointIpAddressType,
    TfArg<String>? region,
    TfArg<List<RefTo<AwsSecurityGroup>>>? securityGroupIds,
    Ec2ClientVpnEndpointSelfServicePortal? selfServicePortal,
    required RefTo<AwsAcmCertificate> serverCertificateArn,
    TfArg<num>? sessionTimeoutHours,
    TfArg<bool>? splitTunnel,
    TfArg<Map<String, String>>? tags,
    Ec2ClientVpnEndpointTrafficIpAddressType? trafficIpAddressType,
    Ec2ClientVpnEndpointTransportProtocol? transportProtocol,
    RefTo<AwsVpc>? vpcId,
    TfArg<num>? vpnPort,
    required List<Ec2ClientVpnEndpointAuthenticationOptions>
    authenticationOptions,
    Ec2ClientVpnEndpointClientConnectOptions? clientConnectOptions,
    Ec2ClientVpnEndpointClientLoginBannerOptions? clientLoginBannerOptions,
    Ec2ClientVpnEndpointClientRouteEnforcementOptions?
    clientRouteEnforcementOptions,
    required Ec2ClientVpnEndpointConnectionLogOptions connectionLogOptions,
    Ec2ClientVpnEndpointTransitGatewayConfiguration?
    transitGatewayConfiguration,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'client_cidr_block': ?clientCidrBlock,
           'description': ?description,
           'disconnect_on_session_timeout': ?disconnectOnSessionTimeout,
           'dns_servers': ?dnsServers,
           'endpoint_ip_address_type': ?endpointIpAddressType,
           'region': ?region,
           'security_group_ids': ?securityGroupIds?.encodeAs('id'),
           'self_service_portal': ?selfServicePortal,
           'server_certificate_arn': serverCertificateArn.encodeAs('arn'),
           'session_timeout_hours': ?sessionTimeoutHours,
           'split_tunnel': ?splitTunnel,
           'tags': ?tags,
           'traffic_ip_address_type': ?trafficIpAddressType,
           'transport_protocol': ?transportProtocol,
           'vpc_id': ?vpcId?.encodeAs('id'),
           'vpn_port': ?vpnPort,
           'authentication_options': TfArg.literal([
             for (final e in authenticationOptions) e.encode(),
           ]),
           if (clientConnectOptions != null)
             'client_connect_options': TfArg.literal(
               clientConnectOptions.encode(),
             ),
           if (clientLoginBannerOptions != null)
             'client_login_banner_options': TfArg.literal(
               clientLoginBannerOptions.encode(),
             ),
           if (clientRouteEnforcementOptions != null)
             'client_route_enforcement_options': TfArg.literal(
               clientRouteEnforcementOptions.encode(),
             ),
           'connection_log_options': TfArg.literal(
             connectionLogOptions.encode(),
           ),
           if (transitGatewayConfiguration != null)
             'transit_gateway_configuration': TfArg.literal(
               transitGatewayConfiguration.encode(),
             ),
         },
       );

  static const String tfType = 'aws_ec2_client_vpn_endpoint';

  @override
  Set<String> get sensitiveFields => _awsEc2ClientVpnEndpointSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsEc2ClientVpnEndpoint>`.
  RefTo<AwsEc2ClientVpnEndpoint> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `dns_name` attribute.
  TfRef<String> get dnsName => TfRef.attribute<String>(this, 'dns_name');

  /// Reference to `self_service_portal_url` attribute.
  TfRef<String> get selfServicePortalUrl =>
      TfRef.attribute<String>(this, 'self_service_portal_url');

  /// Reference to `client_cidr_block` attribute.
  TfRef<String> get clientCidrBlock =>
      TfRef.attribute<String>(this, 'client_cidr_block');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `disconnect_on_session_timeout` attribute.
  TfRef<bool> get disconnectOnSessionTimeout =>
      TfRef.attribute<bool>(this, 'disconnect_on_session_timeout');

  /// Reference to `dns_servers` attribute.
  TfRef<List<String>> get dnsServers =>
      TfRef.attribute<List<String>>(this, 'dns_servers');

  /// Reference to `endpoint_ip_address_type` attribute.
  TfRef<String> get endpointIpAddressType =>
      TfRef.attribute<String>(this, 'endpoint_ip_address_type');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `security_group_ids` attribute.
  TfRef<List<String>> get securityGroupIds =>
      TfRef.attribute<List<String>>(this, 'security_group_ids');

  /// Reference to `self_service_portal` attribute.
  TfRef<String> get selfServicePortal =>
      TfRef.attribute<String>(this, 'self_service_portal');

  /// Reference to `server_certificate_arn` attribute.
  TfRef<String> get serverCertificateArn =>
      TfRef.attribute<String>(this, 'server_certificate_arn');

  /// Reference to `session_timeout_hours` attribute.
  TfRef<num> get sessionTimeoutHours =>
      TfRef.attribute<num>(this, 'session_timeout_hours');

  /// Reference to `split_tunnel` attribute.
  TfRef<bool> get splitTunnel => TfRef.attribute<bool>(this, 'split_tunnel');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `traffic_ip_address_type` attribute.
  TfRef<String> get trafficIpAddressType =>
      TfRef.attribute<String>(this, 'traffic_ip_address_type');

  /// Reference to `transport_protocol` attribute.
  TfRef<String> get transportProtocol =>
      TfRef.attribute<String>(this, 'transport_protocol');

  /// Reference to `vpc_id` attribute.
  TfRef<String> get vpcId => TfRef.attribute<String>(this, 'vpc_id');

  /// Reference to `vpn_port` attribute.
  TfRef<num> get vpnPort => TfRef.attribute<num>(this, 'vpn_port');
}
