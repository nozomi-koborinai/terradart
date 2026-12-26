// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../route53/aws_route53_health_check.dart' show AwsRoute53HealthCheck;

/// Sensitive field paths for `aws_route53_traffic_policy_document`.
const Set<String> _awsRoute53TrafficPolicyDocumentSensitive = <String>{};

/// Data Route53 Traffic Policy Document enum for `version`.
extension type const DataRoute53TrafficPolicyDocumentVersion._(TfArg<String> _)
    implements TfArg<String> {
  DataRoute53TrafficPolicyDocumentVersion.variable(String name)
    : this._(TfArg.variable(name));
  DataRoute53TrafficPolicyDocumentVersion.expression(String template)
    : this._(TfArg.expression(template));
  const DataRoute53TrafficPolicyDocumentVersion.arg(TfArg<String> arg)
    : this._(arg);

  static const v2015x10x01 = DataRoute53TrafficPolicyDocumentVersion._(
    TfArgLiteral('2015-10-01'),
  );

  static const List<DataRoute53TrafficPolicyDocumentVersion> values = [
    v2015x10x01,
  ];
}

/// Typed helper for the `endpoint` block of
/// `aws_route53_traffic_policy_document` (derived from provider schema).
@immutable
final class DataRoute53TrafficPolicyDocumentEndpoint {
  const DataRoute53TrafficPolicyDocumentEndpoint({
    required this.id,
    this.region,
    this.type,
    this.value,
  });

  final TfArg<String> id;

  final TfArg<String>? region;

  final DataRoute53TrafficPolicyDocumentType? type;

  final TfArg<String>? value;

  @internal
  Map<String, Object?> encode() => {
    'id': id.toTfJson(),
    'region': ?region?.toTfJson(),
    'type': ?type?.toTfJson(),
    'value': ?value?.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const DataRoute53TrafficPolicyDocumentType._(TfArg<String> _)
    implements TfArg<String> {
  DataRoute53TrafficPolicyDocumentType.variable(String name)
    : this._(TfArg.variable(name));
  DataRoute53TrafficPolicyDocumentType.expression(String template)
    : this._(TfArg.expression(template));
  const DataRoute53TrafficPolicyDocumentType.arg(TfArg<String> arg)
    : this._(arg);

  static const applicationLoadBalancer = DataRoute53TrafficPolicyDocumentType._(
    TfArgLiteral('application-load-balancer'),
  );
  static const cloudfront = DataRoute53TrafficPolicyDocumentType._(
    TfArgLiteral('cloudfront'),
  );
  static const elasticBeanstalk = DataRoute53TrafficPolicyDocumentType._(
    TfArgLiteral('elastic-beanstalk'),
  );
  static const elasticLoadBalancer = DataRoute53TrafficPolicyDocumentType._(
    TfArgLiteral('elastic-load-balancer'),
  );
  static const networkLoadBalancer = DataRoute53TrafficPolicyDocumentType._(
    TfArgLiteral('network-load-balancer'),
  );
  static const s3Website = DataRoute53TrafficPolicyDocumentType._(
    TfArgLiteral('s3-website'),
  );
  static const value = DataRoute53TrafficPolicyDocumentType._(
    TfArgLiteral('value'),
  );

  static const List<DataRoute53TrafficPolicyDocumentType> values = [
    applicationLoadBalancer,
    cloudfront,
    elasticBeanstalk,
    elasticLoadBalancer,
    networkLoadBalancer,
    s3Website,
    value,
  ];
}

/// Typed helper for the `rule` block of
/// `aws_route53_traffic_policy_document` (derived from provider schema).
@immutable
final class DataRoute53TrafficPolicyDocumentRule {
  const DataRoute53TrafficPolicyDocumentRule({
    required this.id,
    this.type,
    this.geoProximityLocation,
    this.items,
    this.location,
    this.primary,
    this.region,
    this.secondary,
  });

  final TfArg<String> id;

  final TfArg<String>? type;

  final List<DataRoute53TrafficPolicyDocumentGeoProximityLocation>?
  geoProximityLocation;

  final List<DataRoute53TrafficPolicyDocumentItems>? items;

  final List<DataRoute53TrafficPolicyDocumentLocation>? location;

  final DataRoute53TrafficPolicyDocumentPrimary? primary;

  final List<DataRoute53TrafficPolicyDocumentRegion>? region;

  final DataRoute53TrafficPolicyDocumentSecondary? secondary;

  @internal
  Map<String, Object?> encode() => {
    'id': id.toTfJson(),
    'type': ?type?.toTfJson(),
    if (geoProximityLocation != null)
      'geo_proximity_location': [
        for (final e in geoProximityLocation!) e.encode(),
      ],
    if (items != null) 'items': [for (final e in items!) e.encode()],
    if (location != null) 'location': [for (final e in location!) e.encode()],
    'primary': ?primary?.encode(),
    if (region != null) 'region': [for (final e in region!) e.encode()],
    'secondary': ?secondary?.encode(),
  };
}

/// Typed helper for the `rule.geo_proximity_location` block of
/// `aws_route53_traffic_policy_document` (derived from provider schema).
@immutable
final class DataRoute53TrafficPolicyDocumentGeoProximityLocation {
  const DataRoute53TrafficPolicyDocumentGeoProximityLocation({
    this.bias,
    this.endpointReference,
    this.evaluateTargetHealth,
    this.healthCheck,
    this.latitude,
    this.longitude,
    this.region,
    this.ruleReference,
  });

  final TfArg<String>? bias;

  final TfArg<String>? endpointReference;

  final TfArg<bool>? evaluateTargetHealth;

  final RefTo<AwsRoute53HealthCheck>? healthCheck;

  final TfArg<String>? latitude;

  final TfArg<String>? longitude;

  final TfArg<String>? region;

  final TfArg<String>? ruleReference;

  @internal
  Map<String, Object?> encode() => {
    'bias': ?bias?.toTfJson(),
    'endpoint_reference': ?endpointReference?.toTfJson(),
    'evaluate_target_health': ?evaluateTargetHealth?.toTfJson(),
    'health_check': ?healthCheck?.encodeAs('id').toTfJson(),
    'latitude': ?latitude?.toTfJson(),
    'longitude': ?longitude?.toTfJson(),
    'region': ?region?.toTfJson(),
    'rule_reference': ?ruleReference?.toTfJson(),
  };
}

/// Typed helper for the `rule.items` block of
/// `aws_route53_traffic_policy_document` (derived from provider schema).
@immutable
final class DataRoute53TrafficPolicyDocumentItems {
  const DataRoute53TrafficPolicyDocumentItems({
    this.endpointReference,
    this.healthCheck,
  });

  final TfArg<String>? endpointReference;

  final RefTo<AwsRoute53HealthCheck>? healthCheck;

  @internal
  Map<String, Object?> encode() => {
    'endpoint_reference': ?endpointReference?.toTfJson(),
    'health_check': ?healthCheck?.encodeAs('id').toTfJson(),
  };
}

/// Typed helper for the `rule.location` block of
/// `aws_route53_traffic_policy_document` (derived from provider schema).
@immutable
final class DataRoute53TrafficPolicyDocumentLocation {
  const DataRoute53TrafficPolicyDocumentLocation({
    this.continent,
    this.country,
    this.endpointReference,
    this.evaluateTargetHealth,
    this.healthCheck,
    this.isDefault,
    this.ruleReference,
    this.subdivision,
  });

  final TfArg<String>? continent;

  final TfArg<String>? country;

  final TfArg<String>? endpointReference;

  final TfArg<bool>? evaluateTargetHealth;

  final RefTo<AwsRoute53HealthCheck>? healthCheck;

  final TfArg<bool>? isDefault;

  final TfArg<String>? ruleReference;

  final TfArg<String>? subdivision;

  @internal
  Map<String, Object?> encode() => {
    'continent': ?continent?.toTfJson(),
    'country': ?country?.toTfJson(),
    'endpoint_reference': ?endpointReference?.toTfJson(),
    'evaluate_target_health': ?evaluateTargetHealth?.toTfJson(),
    'health_check': ?healthCheck?.encodeAs('id').toTfJson(),
    'is_default': ?isDefault?.toTfJson(),
    'rule_reference': ?ruleReference?.toTfJson(),
    'subdivision': ?subdivision?.toTfJson(),
  };
}

/// Typed helper for the `rule.primary` block of
/// `aws_route53_traffic_policy_document` (derived from provider schema).
@immutable
final class DataRoute53TrafficPolicyDocumentPrimary {
  const DataRoute53TrafficPolicyDocumentPrimary({
    this.endpointReference,
    this.evaluateTargetHealth,
    this.healthCheck,
    this.ruleReference,
  });

  final TfArg<String>? endpointReference;

  final TfArg<bool>? evaluateTargetHealth;

  final RefTo<AwsRoute53HealthCheck>? healthCheck;

  final TfArg<String>? ruleReference;

  @internal
  Map<String, Object?> encode() => {
    'endpoint_reference': ?endpointReference?.toTfJson(),
    'evaluate_target_health': ?evaluateTargetHealth?.toTfJson(),
    'health_check': ?healthCheck?.encodeAs('id').toTfJson(),
    'rule_reference': ?ruleReference?.toTfJson(),
  };
}

/// Typed helper for the `rule.region` block of
/// `aws_route53_traffic_policy_document` (derived from provider schema).
@immutable
final class DataRoute53TrafficPolicyDocumentRegion {
  const DataRoute53TrafficPolicyDocumentRegion({
    this.endpointReference,
    this.evaluateTargetHealth,
    this.healthCheck,
    this.region,
    this.ruleReference,
  });

  final TfArg<String>? endpointReference;

  final TfArg<bool>? evaluateTargetHealth;

  final RefTo<AwsRoute53HealthCheck>? healthCheck;

  final TfArg<String>? region;

  final TfArg<String>? ruleReference;

  @internal
  Map<String, Object?> encode() => {
    'endpoint_reference': ?endpointReference?.toTfJson(),
    'evaluate_target_health': ?evaluateTargetHealth?.toTfJson(),
    'health_check': ?healthCheck?.encodeAs('id').toTfJson(),
    'region': ?region?.toTfJson(),
    'rule_reference': ?ruleReference?.toTfJson(),
  };
}

/// Typed helper for the `rule.secondary` block of
/// `aws_route53_traffic_policy_document` (derived from provider schema).
@immutable
final class DataRoute53TrafficPolicyDocumentSecondary {
  const DataRoute53TrafficPolicyDocumentSecondary({
    this.endpointReference,
    this.evaluateTargetHealth,
    this.healthCheck,
    this.ruleReference,
  });

  final TfArg<String>? endpointReference;

  final TfArg<bool>? evaluateTargetHealth;

  final RefTo<AwsRoute53HealthCheck>? healthCheck;

  final TfArg<String>? ruleReference;

  @internal
  Map<String, Object?> encode() => {
    'endpoint_reference': ?endpointReference?.toTfJson(),
    'evaluate_target_health': ?evaluateTargetHealth?.toTfJson(),
    'health_check': ?healthCheck?.encodeAs('id').toTfJson(),
    'rule_reference': ?ruleReference?.toTfJson(),
  };
}

/// Factory wrapper for `aws_route53_traffic_policy_document`.
final class DataAwsRoute53TrafficPolicyDocument extends Data {
  DataAwsRoute53TrafficPolicyDocument(
    super.localName, {
    TfArg<String>? recordType,
    TfArg<String>? startEndpoint,
    TfArg<String>? startRule,
    DataRoute53TrafficPolicyDocumentVersion? version,
    List<DataRoute53TrafficPolicyDocumentEndpoint>? endpoint,
    List<DataRoute53TrafficPolicyDocumentRule>? rule,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'record_type': ?recordType,
           'start_endpoint': ?startEndpoint,
           'start_rule': ?startRule,
           'version': ?version,
           if (endpoint != null)
             'endpoint': TfArg.literal([for (final e in endpoint) e.encode()]),
           if (rule != null)
             'rule': TfArg.literal([for (final e in rule) e.encode()]),
         },
       );

  static const String tfType = 'aws_route53_traffic_policy_document';

  @override
  Set<String> get sensitiveFields => _awsRoute53TrafficPolicyDocumentSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `json` attribute.
  TfRef<String> get json => TfRef.attribute<String>(this, 'json');

  /// Reference to `record_type` attribute.
  TfRef<String> get recordType => TfRef.attribute<String>(this, 'record_type');

  /// Reference to `start_endpoint` attribute.
  TfRef<String> get startEndpoint =>
      TfRef.attribute<String>(this, 'start_endpoint');

  /// Reference to `start_rule` attribute.
  TfRef<String> get startRule => TfRef.attribute<String>(this, 'start_rule');

  /// Reference to `version` attribute.
  TfRef<String> get version => TfRef.attribute<String>(this, 'version');
}
