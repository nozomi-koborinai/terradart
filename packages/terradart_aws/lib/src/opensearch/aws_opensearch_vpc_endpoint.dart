// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_security_group.dart' show AwsSecurityGroup;
import '../ec2/aws_subnet.dart' show AwsSubnet;
import '../opensearch/aws_opensearch_domain.dart' show AwsOpensearchDomain;

/// Sensitive field paths for `aws_opensearch_vpc_endpoint`.
const Set<String> _awsOpensearchVpcEndpointSensitive = <String>{};

/// Typed helper for the `vpc_options` block of
/// `aws_opensearch_vpc_endpoint` (derived from provider schema).
@immutable
final class OpensearchVpcEndpointVpcOptions {
  const OpensearchVpcEndpointVpcOptions({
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

/// Factory wrapper for `aws_opensearch_vpc_endpoint`.
final class AwsOpensearchVpcEndpoint extends Resource {
  AwsOpensearchVpcEndpoint(
    super.localName, {
    required RefTo<AwsOpensearchDomain> domainArn,
    TfArg<String>? region,
    required OpensearchVpcEndpointVpcOptions vpcOptions,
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

  static const String tfType = 'aws_opensearch_vpc_endpoint';

  @override
  Set<String> get sensitiveFields => _awsOpensearchVpcEndpointSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsOpensearchVpcEndpoint>`.
  RefTo<AwsOpensearchVpcEndpoint> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `endpoint` attribute.
  TfRef<String> get endpoint => TfRef.attribute<String>(this, 'endpoint');

  /// Reference to `domain_arn` attribute.
  TfRef<String> get domainArn => TfRef.attribute<String>(this, 'domain_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
