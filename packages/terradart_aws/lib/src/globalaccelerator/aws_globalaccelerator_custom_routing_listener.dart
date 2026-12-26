// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../globalaccelerator/aws_globalaccelerator_custom_routing_accelerator.dart'
    show AwsGlobalacceleratorCustomRoutingAccelerator;

/// Sensitive field paths for `aws_globalaccelerator_custom_routing_listener`.
const Set<String> _awsGlobalacceleratorCustomRoutingListenerSensitive =
    <String>{};

/// Typed helper for the `port_range` block of
/// `aws_globalaccelerator_custom_routing_listener` (derived from provider schema).
@immutable
final class GlobalacceleratorCustomRoutingListenerPortRange {
  const GlobalacceleratorCustomRoutingListenerPortRange({
    this.fromPort,
    this.toPort,
  });

  final TfArg<num>? fromPort;

  final TfArg<num>? toPort;

  @internal
  Map<String, Object?> encode() => {
    'from_port': ?fromPort?.toTfJson(),
    'to_port': ?toPort?.toTfJson(),
  };
}

/// Factory wrapper for `aws_globalaccelerator_custom_routing_listener`.
final class AwsGlobalacceleratorCustomRoutingListener extends Resource {
  AwsGlobalacceleratorCustomRoutingListener(
    super.localName, {
    required RefTo<AwsGlobalacceleratorCustomRoutingAccelerator> acceleratorArn,
    required List<GlobalacceleratorCustomRoutingListenerPortRange> portRange,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'accelerator_arn': acceleratorArn.encodeAs('arn'),
           'port_range': TfArg.literal([for (final e in portRange) e.encode()]),
         },
       );

  static const String tfType = 'aws_globalaccelerator_custom_routing_listener';

  @override
  Set<String> get sensitiveFields =>
      _awsGlobalacceleratorCustomRoutingListenerSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsGlobalacceleratorCustomRoutingListener>`.
  RefTo<AwsGlobalacceleratorCustomRoutingListener> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `accelerator_arn` attribute.
  TfRef<String> get acceleratorArn =>
      TfRef.attribute<String>(this, 'accelerator_arn');
}
