// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_subnet.dart' show AwsSubnet;
import '../networkmanager/aws_networkmanager_global_network.dart'
    show AwsNetworkmanagerGlobalNetwork;
import '../networkmanager/aws_networkmanager_site.dart'
    show AwsNetworkmanagerSite;

/// Sensitive field paths for `aws_networkmanager_device`.
const Set<String> _awsNetworkmanagerDeviceSensitive = <String>{};

/// At most one of `subnet_arn`, `zone` on the `aws_location` block of `aws_networkmanager_device`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.subnetArn(...)`.
sealed class NetworkmanagerDeviceAwsLocation {
  const NetworkmanagerDeviceAwsLocation();

  /// Sets `subnet_arn`.
  const factory NetworkmanagerDeviceAwsLocation.subnetArn(
    RefTo<AwsSubnet> subnetArn,
  ) = NetworkmanagerDeviceAwsLocationSubnetArn;

  /// Sets `zone`.
  const factory NetworkmanagerDeviceAwsLocation.zone(TfArg<String> zone) =
      NetworkmanagerDeviceAwsLocationZone;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [NetworkmanagerDeviceAwsLocation.subnetArn] choice: sets `subnet_arn`.
final class NetworkmanagerDeviceAwsLocationSubnetArn
    extends NetworkmanagerDeviceAwsLocation {
  const NetworkmanagerDeviceAwsLocationSubnetArn(this.subnetArn);

  final RefTo<AwsSubnet> subnetArn;

  @internal
  @override
  String get blockKey => 'subnet_arn';

  @internal
  @override
  Map<String, Object?> encode() => {
    'subnet_arn': subnetArn.encodeAs('arn').toTfJson(),
  };
}

/// The [NetworkmanagerDeviceAwsLocation.zone] choice: sets `zone`.
final class NetworkmanagerDeviceAwsLocationZone
    extends NetworkmanagerDeviceAwsLocation {
  const NetworkmanagerDeviceAwsLocationZone(this.zone);

  final TfArg<String> zone;

  @internal
  @override
  String get blockKey => 'zone';

  @internal
  @override
  Map<String, Object?> encode() => {'zone': zone.toTfJson()};
}

/// Typed helper for the `location` block of
/// `aws_networkmanager_device` (derived from provider schema).
@immutable
final class NetworkmanagerDeviceLocation {
  const NetworkmanagerDeviceLocation({
    this.address,
    this.latitude,
    this.longitude,
  });

  final TfArg<String>? address;

  final TfArg<String>? latitude;

  final TfArg<String>? longitude;

  @internal
  Map<String, Object?> encode() => {
    'address': ?address?.toTfJson(),
    'latitude': ?latitude?.toTfJson(),
    'longitude': ?longitude?.toTfJson(),
  };
}

/// Factory wrapper for `aws_networkmanager_device`.
final class AwsNetworkmanagerDevice extends Resource {
  AwsNetworkmanagerDevice(
    super.localName, {
    TfArg<String>? description,
    required RefTo<AwsNetworkmanagerGlobalNetwork> globalNetworkId,
    TfArg<String>? model,
    TfArg<String>? serialNumber,
    RefTo<AwsNetworkmanagerSite>? siteId,
    TfArg<Map<String, String>>? tags,
    TfArg<String>? type,
    TfArg<String>? vendor,
    NetworkmanagerDeviceAwsLocation? awsLocation,
    NetworkmanagerDeviceLocation? location,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'description': ?description,
           'global_network_id': globalNetworkId.encodeAs('id'),
           'model': ?model,
           'serial_number': ?serialNumber,
           'site_id': ?siteId?.encodeAs('id'),
           'tags': ?tags,
           'type': ?type,
           'vendor': ?vendor,
           if (awsLocation != null)
             'aws_location': TfArg.literal(awsLocation.encode()),
           if (location != null) 'location': TfArg.literal(location.encode()),
         },
       );

  static const String tfType = 'aws_networkmanager_device';

  @override
  Set<String> get sensitiveFields => _awsNetworkmanagerDeviceSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsNetworkmanagerDevice>`.
  RefTo<AwsNetworkmanagerDevice> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `global_network_id` attribute.
  TfRef<String> get globalNetworkId =>
      TfRef.attribute<String>(this, 'global_network_id');

  /// Reference to `model` attribute.
  TfRef<String> get model => TfRef.attribute<String>(this, 'model');

  /// Reference to `serial_number` attribute.
  TfRef<String> get serialNumber =>
      TfRef.attribute<String>(this, 'serial_number');

  /// Reference to `site_id` attribute.
  TfRef<String> get siteId => TfRef.attribute<String>(this, 'site_id');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');

  /// Reference to `vendor` attribute.
  TfRef<String> get vendor => TfRef.attribute<String>(this, 'vendor');
}
