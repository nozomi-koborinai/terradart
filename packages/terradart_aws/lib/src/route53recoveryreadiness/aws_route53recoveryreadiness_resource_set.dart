// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../elb/aws_lb.dart' show AwsLb;

/// Sensitive field paths for `aws_route53recoveryreadiness_resource_set`.
const Set<String> _awsRoute53recoveryreadinessResourceSetSensitive = <String>{};

/// Typed helper for the `resources` block of
/// `aws_route53recoveryreadiness_resource_set` (derived from provider schema).
@immutable
final class Route53recoveryreadinessResourceSetResources {
  const Route53recoveryreadinessResourceSetResources({
    this.readinessScopes,
    this.resourceArn,
    this.dnsTargetResource,
  });

  final TfArg<List<String>>? readinessScopes;

  final TfArg<String>? resourceArn;

  final Route53recoveryreadinessResourceSetDnsTargetResource? dnsTargetResource;

  @internal
  Map<String, Object?> encode() => {
    'readiness_scopes': ?readinessScopes?.toTfJson(),
    'resource_arn': ?resourceArn?.toTfJson(),
    'dns_target_resource': ?dnsTargetResource?.encode(),
  };
}

/// Typed helper for the `resources.dns_target_resource` block of
/// `aws_route53recoveryreadiness_resource_set` (derived from provider schema).
@immutable
final class Route53recoveryreadinessResourceSetDnsTargetResource {
  const Route53recoveryreadinessResourceSetDnsTargetResource({
    required this.domainName,
    this.hostedZoneArn,
    this.recordSetId,
    this.recordType,
    this.targetResource,
  });

  final TfArg<String> domainName;

  final TfArg<String>? hostedZoneArn;

  final TfArg<String>? recordSetId;

  final TfArg<String>? recordType;

  final Route53recoveryreadinessResourceSetTargetResource? targetResource;

  @internal
  Map<String, Object?> encode() => {
    'domain_name': domainName.toTfJson(),
    'hosted_zone_arn': ?hostedZoneArn?.toTfJson(),
    'record_set_id': ?recordSetId?.toTfJson(),
    'record_type': ?recordType?.toTfJson(),
    'target_resource': ?targetResource?.encode(),
  };
}

/// Typed helper for the `resources.dns_target_resource.target_resource` block of
/// `aws_route53recoveryreadiness_resource_set` (derived from provider schema).
@immutable
final class Route53recoveryreadinessResourceSetTargetResource {
  const Route53recoveryreadinessResourceSetTargetResource({
    this.nlbResource,
    this.r53Resource,
  });

  final Route53recoveryreadinessResourceSetNlbResource? nlbResource;

  final Route53recoveryreadinessResourceSetR53Resource? r53Resource;

  @internal
  Map<String, Object?> encode() => {
    'nlb_resource': ?nlbResource?.encode(),
    'r53_resource': ?r53Resource?.encode(),
  };
}

/// Typed helper for the `resources.dns_target_resource.target_resource.nlb_resource` block of
/// `aws_route53recoveryreadiness_resource_set` (derived from provider schema).
@immutable
final class Route53recoveryreadinessResourceSetNlbResource {
  const Route53recoveryreadinessResourceSetNlbResource({this.arn});

  final RefTo<AwsLb>? arn;

  @internal
  Map<String, Object?> encode() => {'arn': ?arn?.encodeAs('arn').toTfJson()};
}

/// Typed helper for the `resources.dns_target_resource.target_resource.r53_resource` block of
/// `aws_route53recoveryreadiness_resource_set` (derived from provider schema).
@immutable
final class Route53recoveryreadinessResourceSetR53Resource {
  const Route53recoveryreadinessResourceSetR53Resource({
    this.domainName,
    this.recordSetId,
  });

  final TfArg<String>? domainName;

  final TfArg<String>? recordSetId;

  @internal
  Map<String, Object?> encode() => {
    'domain_name': ?domainName?.toTfJson(),
    'record_set_id': ?recordSetId?.toTfJson(),
  };
}

/// Factory wrapper for `aws_route53recoveryreadiness_resource_set`.
final class AwsRoute53recoveryreadinessResourceSet extends Resource {
  AwsRoute53recoveryreadinessResourceSet(
    super.localName, {
    required TfArg<String> resourceSetName,
    required TfArg<String> resourceSetType,
    TfArg<Map<String, String>>? tags,
    required List<Route53recoveryreadinessResourceSetResources> resources,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'resource_set_name': resourceSetName,
           'resource_set_type': resourceSetType,
           'tags': ?tags,
           'resources': TfArg.literal([for (final e in resources) e.encode()]),
         },
       );

  static const String tfType = 'aws_route53recoveryreadiness_resource_set';

  @override
  Set<String> get sensitiveFields =>
      _awsRoute53recoveryreadinessResourceSetSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsRoute53recoveryreadinessResourceSet>`.
  RefTo<AwsRoute53recoveryreadinessResourceSet> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `resource_set_name` attribute.
  TfRef<String> get resourceSetName =>
      TfRef.attribute<String>(this, 'resource_set_name');

  /// Reference to `resource_set_type` attribute.
  TfRef<String> get resourceSetType =>
      TfRef.attribute<String>(this, 'resource_set_type');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
