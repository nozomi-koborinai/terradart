// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_ec2_secondary_network.dart' show AwsEc2SecondaryNetwork;

/// Sensitive field paths for `aws_ec2_secondary_subnet`.
const Set<String> _awsEc2SecondarySubnetSensitive = <String>{};

/// At most one of `availability_zone`, `availability_zone_id` on `aws_ec2_secondary_subnet`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.availabilityZone(...)`.
sealed class Ec2SecondarySubnetAvailabilityZone {
  const Ec2SecondarySubnetAvailabilityZone();

  /// Sets `availability_zone`.
  const factory Ec2SecondarySubnetAvailabilityZone.availabilityZone(
    TfArg<String> availabilityZone,
  ) = Ec2SecondarySubnetAvailabilityZoneChoice;

  /// Sets `availability_zone_id`.
  const factory Ec2SecondarySubnetAvailabilityZone.availabilityZoneId(
    TfArg<String> availabilityZoneId,
  ) = Ec2SecondarySubnetAvailabilityZoneId;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();

  /// The resource arguments behind [encode], as the caller's
  /// [TfArg]s.
  @internal
  Map<String, TfArg<Object?>> get argMap;
}

/// The [Ec2SecondarySubnetAvailabilityZone.availabilityZone] choice: sets `availability_zone`.
final class Ec2SecondarySubnetAvailabilityZoneChoice
    extends Ec2SecondarySubnetAvailabilityZone {
  const Ec2SecondarySubnetAvailabilityZoneChoice(this.availabilityZone);

  final TfArg<String> availabilityZone;

  @internal
  @override
  String get blockKey => 'availability_zone';

  @internal
  @override
  Map<String, Object?> encode() => {
    'availability_zone': availabilityZone.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'availability_zone': availabilityZone,
  };
}

/// The [Ec2SecondarySubnetAvailabilityZone.availabilityZoneId] choice: sets `availability_zone_id`.
final class Ec2SecondarySubnetAvailabilityZoneId
    extends Ec2SecondarySubnetAvailabilityZone {
  const Ec2SecondarySubnetAvailabilityZoneId(this.availabilityZoneId);

  final TfArg<String> availabilityZoneId;

  @internal
  @override
  String get blockKey => 'availability_zone_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'availability_zone_id': availabilityZoneId.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'availability_zone_id': availabilityZoneId,
  };
}

/// Factory wrapper for `aws_ec2_secondary_subnet`.
final class AwsEc2SecondarySubnet extends Resource {
  AwsEc2SecondarySubnet(
    super.localName, {
    Ec2SecondarySubnetAvailabilityZone? availabilityZone,
    required TfArg<String> ipv4CidrBlock,
    TfArg<String>? region,
    required RefTo<AwsEc2SecondaryNetwork> secondaryNetworkId,
    TfArg<Map<String, String>>? tags,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...?availabilityZone?.argMap,
           'ipv4_cidr_block': ipv4CidrBlock,
           'region': ?region,
           'secondary_network_id': secondaryNetworkId.encodeAs('id'),
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_ec2_secondary_subnet';

  @override
  Set<String> get sensitiveFields => _awsEc2SecondarySubnetSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsEc2SecondarySubnet>`.
  RefTo<AwsEc2SecondarySubnet> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `ipv4_cidr_block_associations` attribute.
  TfRef<List<Map<String, Object?>>> get ipv4CidrBlockAssociations =>
      TfRef.attribute<List<Map<String, Object?>>>(
        this,
        'ipv4_cidr_block_associations',
      );

  /// Reference to `owner_id` attribute.
  TfRef<String> get ownerId => TfRef.attribute<String>(this, 'owner_id');

  /// Reference to `secondary_network_type` attribute.
  TfRef<String> get secondaryNetworkType =>
      TfRef.attribute<String>(this, 'secondary_network_type');

  /// Reference to `secondary_subnet_id` attribute.
  TfRef<String> get secondarySubnetId =>
      TfRef.attribute<String>(this, 'secondary_subnet_id');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `tags_all` attribute.
  TfRef<Map<String, String>> get tagsAll =>
      TfRef.attribute<Map<String, String>>(this, 'tags_all');

  /// Reference to `availability_zone` attribute.
  TfRef<String> get availabilityZone =>
      TfRef.attribute<String>(this, 'availability_zone');

  /// Reference to `availability_zone_id` attribute.
  TfRef<String> get availabilityZoneId =>
      TfRef.attribute<String>(this, 'availability_zone_id');

  /// Reference to `ipv4_cidr_block` attribute.
  TfRef<String> get ipv4CidrBlock =>
      TfRef.attribute<String>(this, 'ipv4_cidr_block');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `secondary_network_id` attribute.
  TfRef<String> get secondaryNetworkId =>
      TfRef.attribute<String>(this, 'secondary_network_id');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
