// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_lb_hosted_zone_id`.
const Set<String> _awsLbHostedZoneIdSensitive = <String>{};

/// Data Lb Hosted Zone Id Load Balancer enum for `load_balancer_type`.
extension type const DataLbHostedZoneIdLoadBalancerType._(TfArg<String> _)
    implements TfArg<String> {
  DataLbHostedZoneIdLoadBalancerType.variable(String name)
    : this._(TfArg.variable(name));
  DataLbHostedZoneIdLoadBalancerType.expression(String template)
    : this._(TfArg.expression(template));
  const DataLbHostedZoneIdLoadBalancerType.arg(TfArg<String> arg) : this._(arg);

  static const application = DataLbHostedZoneIdLoadBalancerType._(
    TfArgLiteral('application'),
  );
  static const network = DataLbHostedZoneIdLoadBalancerType._(
    TfArgLiteral('network'),
  );

  static const List<DataLbHostedZoneIdLoadBalancerType> values = [
    application,
    network,
  ];
}

/// Factory wrapper for `aws_lb_hosted_zone_id`.
final class DataAwsLbHostedZoneId extends Data {
  DataAwsLbHostedZoneId(
    super.localName, {
    DataLbHostedZoneIdLoadBalancerType? loadBalancerType,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'load_balancer_type': ?loadBalancerType, 'region': ?region},
       );

  static const String tfType = 'aws_lb_hosted_zone_id';

  @override
  Set<String> get sensitiveFields => _awsLbHostedZoneIdSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `load_balancer_type` attribute.
  TfRef<String> get loadBalancerType =>
      TfRef.attribute<String>(this, 'load_balancer_type');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
