// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_vpc_endpoint_service.dart';

/// Sensitive field paths for `aws_vpc_endpoint_service`.
const Set<String> _awsVpcEndpointServiceSensitive = <String>{};

/// Data Vpc Endpoint Service enum for `service_type`.
extension type const DataVpcEndpointServiceType._(TfArg<String> _)
    implements TfArg<String> {
  DataVpcEndpointServiceType.variable(String name)
    : this._(TfArg.variable(name));
  DataVpcEndpointServiceType.expression(String template)
    : this._(TfArg.expression(template));
  const DataVpcEndpointServiceType.arg(TfArg<String> arg) : this._(arg);

  static const interface = DataVpcEndpointServiceType._(
    TfArgLiteral('Interface'),
  );
  static const gateway = DataVpcEndpointServiceType._(TfArgLiteral('Gateway'));
  static const gatewayLoadBalancer = DataVpcEndpointServiceType._(
    TfArgLiteral('GatewayLoadBalancer'),
  );

  static const List<DataVpcEndpointServiceType> values = [
    interface,
    gateway,
    gatewayLoadBalancer,
  ];
}

/// At most one of `service`, `service_name` on `data.aws_vpc_endpoint_service`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.service(...)`.
sealed class DataVpcEndpointServiceLookup {
  const DataVpcEndpointServiceLookup();

  /// Sets `service`.
  const factory DataVpcEndpointServiceLookup.service(TfArg<String> service) =
      DataVpcEndpointServiceLookupService;

  /// Sets `service_name`.
  const factory DataVpcEndpointServiceLookup.serviceName(
    TfArg<String> serviceName,
  ) = DataVpcEndpointServiceLookupServiceName;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();

  /// The resource arguments behind [encode], as the caller's
  /// [TfArg]s.
  @internal
  Map<String, TfArg<Object?>> get argMap;
}

/// The [DataVpcEndpointServiceLookup.service] choice: sets `service`.
final class DataVpcEndpointServiceLookupService
    extends DataVpcEndpointServiceLookup {
  const DataVpcEndpointServiceLookupService(this.service);

  final TfArg<String> service;

  @internal
  @override
  String get blockKey => 'service';

  @internal
  @override
  Map<String, Object?> encode() => {'service': service.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'service': service};
}

/// The [DataVpcEndpointServiceLookup.serviceName] choice: sets `service_name`.
final class DataVpcEndpointServiceLookupServiceName
    extends DataVpcEndpointServiceLookup {
  const DataVpcEndpointServiceLookupServiceName(this.serviceName);

  final TfArg<String> serviceName;

  @internal
  @override
  String get blockKey => 'service_name';

  @internal
  @override
  Map<String, Object?> encode() => {'service_name': serviceName.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'service_name': serviceName};
}

/// Typed helper for the `filter` block of
/// `aws_vpc_endpoint_service` (derived from provider schema).
@immutable
final class DataVpcEndpointServiceFilter {
  const DataVpcEndpointServiceFilter({
    required this.name,
    required this.values,
  });

  final TfArg<String> name;

  final TfArg<List<String>> values;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'values': values.toTfJson(),
  };
}

/// Factory wrapper for `aws_vpc_endpoint_service`.
final class DataAwsVpcEndpointService extends Data {
  DataAwsVpcEndpointService(
    super.localName, {
    DataVpcEndpointServiceLookup? lookup,
    TfArg<List<String>>? serviceRegions,
    DataVpcEndpointServiceType? serviceType,
    TfArg<Map<String, String>>? tags,
    List<DataVpcEndpointServiceFilter>? filter,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...?lookup?.argMap,
           'service_regions': ?serviceRegions,
           'service_type': ?serviceType,
           'tags': ?tags,
           if (filter != null)
             'filter': TfArg.literal([for (final e in filter) e.encode()]),
         },
       );

  static const String tfType = 'aws_vpc_endpoint_service';

  @override
  Set<String> get sensitiveFields => _awsVpcEndpointServiceSensitive;

  /// A reference to the `aws_vpc_endpoint_service` this data source reads, for
  /// arguments typed `RefTo<AwsVpcEndpointService>`.
  RefTo<AwsVpcEndpointService> get ref => refAs<AwsVpcEndpointService>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `acceptance_required` attribute.
  TfRef<bool> get acceptanceRequired =>
      TfRef.attribute<bool>(this, 'acceptance_required');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `availability_zones` attribute.
  TfRef<List<String>> get availabilityZones =>
      TfRef.attribute<List<String>>(this, 'availability_zones');

  /// Reference to `base_endpoint_dns_names` attribute.
  TfRef<List<String>> get baseEndpointDnsNames =>
      TfRef.attribute<List<String>>(this, 'base_endpoint_dns_names');

  /// Reference to `manages_vpc_endpoints` attribute.
  TfRef<bool> get managesVpcEndpoints =>
      TfRef.attribute<bool>(this, 'manages_vpc_endpoints');

  /// Reference to `owner` attribute.
  TfRef<String> get owner => TfRef.attribute<String>(this, 'owner');

  /// Reference to `private_dns_name` attribute.
  TfRef<String> get privateDnsName =>
      TfRef.attribute<String>(this, 'private_dns_name');

  /// Reference to `private_dns_names` attribute.
  TfRef<List<String>> get privateDnsNames =>
      TfRef.attribute<List<String>>(this, 'private_dns_names');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `service_id` attribute.
  TfRef<String> get serviceId => TfRef.attribute<String>(this, 'service_id');

  /// Reference to `service_region` attribute.
  TfRef<String> get serviceRegion =>
      TfRef.attribute<String>(this, 'service_region');

  /// Reference to `supported_ip_address_types` attribute.
  TfRef<List<String>> get supportedIpAddressTypes =>
      TfRef.attribute<List<String>>(this, 'supported_ip_address_types');

  /// Reference to `vpc_endpoint_policy_supported` attribute.
  TfRef<bool> get vpcEndpointPolicySupported =>
      TfRef.attribute<bool>(this, 'vpc_endpoint_policy_supported');

  /// Reference to `service` attribute.
  TfRef<String> get service => TfRef.attribute<String>(this, 'service');

  /// Reference to `service_name` attribute.
  TfRef<String> get serviceName =>
      TfRef.attribute<String>(this, 'service_name');

  /// Reference to `service_regions` attribute.
  TfRef<List<String>> get serviceRegions =>
      TfRef.attribute<List<String>>(this, 'service_regions');

  /// Reference to `service_type` attribute.
  TfRef<String> get serviceType =>
      TfRef.attribute<String>(this, 'service_type');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
