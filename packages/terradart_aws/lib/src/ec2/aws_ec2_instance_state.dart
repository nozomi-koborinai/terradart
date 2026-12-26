// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_instance.dart' show AwsInstance;

/// Sensitive field paths for `aws_ec2_instance_state`.
const Set<String> _awsEc2InstanceStateSensitive = <String>{};

/// Ec2 Instance enum for `state`.
extension type const Ec2InstanceState._(TfArg<String> _)
    implements TfArg<String> {
  Ec2InstanceState.variable(String name) : this._(TfArg.variable(name));
  Ec2InstanceState.expression(String template)
    : this._(TfArg.expression(template));
  const Ec2InstanceState.arg(TfArg<String> arg) : this._(arg);

  static const running = Ec2InstanceState._(TfArgLiteral('running'));
  static const stopped = Ec2InstanceState._(TfArgLiteral('stopped'));

  static const List<Ec2InstanceState> values = [running, stopped];
}

/// Factory wrapper for `aws_ec2_instance_state`.
final class AwsEc2InstanceState extends Resource {
  AwsEc2InstanceState(
    super.localName, {
    TfArg<bool>? force,
    required RefTo<AwsInstance> instanceId,
    TfArg<String>? region,
    required Ec2InstanceState state,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'force': ?force,
           'instance_id': instanceId.encodeAs('id'),
           'region': ?region,
           'state': state,
         },
       );

  static const String tfType = 'aws_ec2_instance_state';

  @override
  Set<String> get sensitiveFields => _awsEc2InstanceStateSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsEc2InstanceState>`.
  RefTo<AwsEc2InstanceState> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `force` attribute.
  TfRef<bool> get force => TfRef.attribute<bool>(this, 'force');

  /// Reference to `instance_id` attribute.
  TfRef<String> get instanceId => TfRef.attribute<String>(this, 'instance_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');
}
