// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_security_group.dart' show AwsSecurityGroup;
import '../ec2/aws_subnet.dart' show AwsSubnet;
import '../elasticsearch/aws_elasticsearch_domain.dart'
    show AwsElasticsearchDomain;

/// Sensitive field paths for `aws_elasticsearch_vpc_endpoint`.
const Set<String> _awsElasticsearchVpcEndpointSensitive = <String>{};

/// Typed helper for the `vpc_options` block of
/// `aws_elasticsearch_vpc_endpoint` (derived from provider schema).
@immutable
final class ElasticsearchVpcEndpointVpcOptions {
  const ElasticsearchVpcEndpointVpcOptions({
    this.securityGroupIds,
    required this.subnetIds,
  });

  final TfArg<List<RefTo<AwsSecurityGroup>>>? securityGroupIds;

  final TfArg<List<RefTo<AwsSubnet>>> subnetIds;

  @internal
  Map<String, Object?> encode() => {
    'security_group_ids': ?securityGroupIds?.encodeAs('id').toTfJson(),
    'subnet_ids': subnetIds.encodeAs('id').toTfJson(),
  };
}

/// Factory wrapper for `aws_elasticsearch_vpc_endpoint`.
final class AwsElasticsearchVpcEndpoint extends Resource {
  AwsElasticsearchVpcEndpoint(
    super.localName, {
    required RefTo<AwsElasticsearchDomain> domainArn,
    TfArg<String>? region,
    required ElasticsearchVpcEndpointVpcOptions vpcOptions,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'domain_arn': domainArn.encodeAs('arn'),
           'region': ?region,
           'vpc_options': TfArg.literal(vpcOptions.encode()),
         },
       );

  static const String tfType = 'aws_elasticsearch_vpc_endpoint';

  @override
  Set<String> get sensitiveFields => _awsElasticsearchVpcEndpointSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsElasticsearchVpcEndpoint>`.
  RefTo<AwsElasticsearchVpcEndpoint> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `endpoint` attribute.
  TfRef<String> get endpoint => TfRef.attribute<String>(this, 'endpoint');

  /// Reference to `domain_arn` attribute.
  TfRef<String> get domainArn => TfRef.attribute<String>(this, 'domain_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
