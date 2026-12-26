// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../apprunner/aws_apprunner_service.dart' show AwsApprunnerService;
import '../ec2/aws_vpc.dart' show AwsVpc;
import '../ec2/aws_vpc_endpoint.dart' show AwsVpcEndpoint;

/// Sensitive field paths for `aws_apprunner_vpc_ingress_connection`.
const Set<String> _awsApprunnerVpcIngressConnectionSensitive = <String>{};

/// Typed helper for the `ingress_vpc_configuration` block of
/// `aws_apprunner_vpc_ingress_connection` (derived from provider schema).
@immutable
final class ApprunnerVpcIngressConnectionIngressVpcConfiguration {
  const ApprunnerVpcIngressConnectionIngressVpcConfiguration({
    this.vpcEndpointId,
    this.vpcId,
  });

  final RefTo<AwsVpcEndpoint>? vpcEndpointId;

  final RefTo<AwsVpc>? vpcId;

  @internal
  Map<String, Object?> encode() => {
    'vpc_endpoint_id': ?vpcEndpointId?.encodeAs('id').toTfJson(),
    'vpc_id': ?vpcId?.encodeAs('id').toTfJson(),
  };
}

/// Factory wrapper for `aws_apprunner_vpc_ingress_connection`.
final class AwsApprunnerVpcIngressConnection extends Resource {
  AwsApprunnerVpcIngressConnection(
    super.localName, {
    required TfArg<String> name,
    TfArg<String>? region,
    required RefTo<AwsApprunnerService> serviceArn,
    TfArg<Map<String, String>>? tags,
    required ApprunnerVpcIngressConnectionIngressVpcConfiguration
    ingressVpcConfiguration,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'region': ?region,
           'service_arn': serviceArn.encodeAs('arn'),
           'tags': ?tags,
           'ingress_vpc_configuration': TfArg.literal(
             ingressVpcConfiguration.encode(),
           ),
         },
       );

  static const String tfType = 'aws_apprunner_vpc_ingress_connection';

  @override
  Set<String> get sensitiveFields => _awsApprunnerVpcIngressConnectionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsApprunnerVpcIngressConnection>`.
  RefTo<AwsApprunnerVpcIngressConnection> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `domain_name` attribute.
  TfRef<String> get domainName => TfRef.attribute<String>(this, 'domain_name');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `service_arn` attribute.
  TfRef<String> get serviceArn => TfRef.attribute<String>(this, 'service_arn');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
