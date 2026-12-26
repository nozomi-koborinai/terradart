// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../appstream/aws_appstream_fleet.dart' show AwsAppstreamFleet;
import '../appstream/aws_appstream_stack.dart' show AwsAppstreamStack;

/// Sensitive field paths for `aws_appstream_fleet_stack_association`.
const Set<String> _awsAppstreamFleetStackAssociationSensitive = <String>{};

/// Factory wrapper for `aws_appstream_fleet_stack_association`.
final class AwsAppstreamFleetStackAssociation extends Resource {
  AwsAppstreamFleetStackAssociation(
    super.localName, {
    required RefTo<AwsAppstreamFleet> fleetName,
    TfArg<String>? region,
    required RefTo<AwsAppstreamStack> stackName,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'fleet_name': fleetName.encodeAs('name'),
           'region': ?region,
           'stack_name': stackName.encodeAs('name'),
         },
       );

  static const String tfType = 'aws_appstream_fleet_stack_association';

  @override
  Set<String> get sensitiveFields =>
      _awsAppstreamFleetStackAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsAppstreamFleetStackAssociation>`.
  RefTo<AwsAppstreamFleetStackAssociation> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `fleet_name` attribute.
  TfRef<String> get fleetName => TfRef.attribute<String>(this, 'fleet_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `stack_name` attribute.
  TfRef<String> get stackName => TfRef.attribute<String>(this, 'stack_name');
}
