// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_security_group.dart' show AwsSecurityGroup;
import '../ec2/aws_subnet.dart' show AwsSubnet;
import '../ec2/aws_vpc_endpoint.dart' show AwsVpcEndpoint;

/// Sensitive field paths for `aws_datasync_agent`.
const Set<String> _awsDatasyncAgentSensitive = <String>{};

/// Factory wrapper for `aws_datasync_agent`.
final class AwsDatasyncAgent extends Resource {
  AwsDatasyncAgent(
    super.localName, {
    TfArg<String>? activationKey,
    TfArg<String>? ipAddress,
    TfArg<String>? name,
    TfArg<String>? privateLinkEndpoint,
    TfArg<String>? region,
    TfArg<List<RefTo<AwsSecurityGroup>>>? securityGroupArns,
    TfArg<List<RefTo<AwsSubnet>>>? subnetArns,
    TfArg<Map<String, String>>? tags,
    RefTo<AwsVpcEndpoint>? vpcEndpointId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'activation_key': ?activationKey,
           'ip_address': ?ipAddress,
           'name': ?name,
           'private_link_endpoint': ?privateLinkEndpoint,
           'region': ?region,
           'security_group_arns': ?securityGroupArns?.encodeAs('arn'),
           'subnet_arns': ?subnetArns?.encodeAs('arn'),
           'tags': ?tags,
           'vpc_endpoint_id': ?vpcEndpointId?.encodeAs('id'),
         },
       );

  static const String tfType = 'aws_datasync_agent';

  @override
  Set<String> get sensitiveFields => _awsDatasyncAgentSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsDatasyncAgent>`.
  RefTo<AwsDatasyncAgent> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `activation_key` attribute.
  TfRef<String> get activationKey =>
      TfRef.attribute<String>(this, 'activation_key');

  /// Reference to `ip_address` attribute.
  TfRef<String> get ipAddress => TfRef.attribute<String>(this, 'ip_address');

  /// Reference to `private_link_endpoint` attribute.
  TfRef<String> get privateLinkEndpoint =>
      TfRef.attribute<String>(this, 'private_link_endpoint');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `security_group_arns` attribute.
  TfRef<List<String>> get securityGroupArns =>
      TfRef.attribute<List<String>>(this, 'security_group_arns');

  /// Reference to `subnet_arns` attribute.
  TfRef<List<String>> get subnetArns =>
      TfRef.attribute<List<String>>(this, 'subnet_arns');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `vpc_endpoint_id` attribute.
  TfRef<String> get vpcEndpointId =>
      TfRef.attribute<String>(this, 'vpc_endpoint_id');
}
