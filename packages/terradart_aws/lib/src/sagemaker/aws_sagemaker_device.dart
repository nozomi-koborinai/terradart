// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../iot/aws_iot_thing.dart' show AwsIotThing;
import '../sagemaker/aws_sagemaker_device_fleet.dart'
    show AwsSagemakerDeviceFleet;

/// Sensitive field paths for `aws_sagemaker_device`.
const Set<String> _awsSagemakerDeviceSensitive = <String>{};

/// Typed helper for the `device` block of
/// `aws_sagemaker_device` (derived from provider schema).
@immutable
final class SagemakerDevice {
  const SagemakerDevice({
    this.description,
    required this.deviceName,
    this.iotThingName,
  });

  final TfArg<String>? description;

  final TfArg<String> deviceName;

  final RefTo<AwsIotThing>? iotThingName;

  @internal
  Map<String, Object?> encode() => {
    'description': ?description?.toTfJson(),
    'device_name': deviceName.toTfJson(),
    'iot_thing_name': ?iotThingName?.encodeAs('name').toTfJson(),
  };
}

/// Factory wrapper for `aws_sagemaker_device`.
final class AwsSagemakerDevice extends Resource {
  AwsSagemakerDevice(
    super.localName, {
    required RefTo<AwsSagemakerDeviceFleet> deviceFleetName,
    TfArg<String>? region,
    required SagemakerDevice device,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'device_fleet_name': deviceFleetName.encodeAs('device_fleet_name'),
           'region': ?region,
           'device': TfArg.literal(device.encode()),
         },
       );

  static const String tfType = 'aws_sagemaker_device';

  @override
  Set<String> get sensitiveFields => _awsSagemakerDeviceSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsSagemakerDevice>`.
  RefTo<AwsSagemakerDevice> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `agent_version` attribute.
  TfRef<String> get agentVersion =>
      TfRef.attribute<String>(this, 'agent_version');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `device_fleet_name` attribute.
  TfRef<String> get deviceFleetName =>
      TfRef.attribute<String>(this, 'device_fleet_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
