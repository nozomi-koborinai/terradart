// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_security_group.dart' show AwsSecurityGroup;
import '../iam/aws_iam_instance_profile.dart' show AwsIamInstanceProfile;

/// Sensitive field paths for `aws_launch_configuration`.
const Set<String> _awsLaunchConfigurationSensitive = <String>{};

/// At most one of `name`, `name_prefix` on `aws_launch_configuration`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.name(...)`.
sealed class LaunchConfigurationName {
  const LaunchConfigurationName();

  /// Sets `name`.
  const factory LaunchConfigurationName.name(TfArg<String> name) =
      LaunchConfigurationNameChoice;

  /// Sets `name_prefix`.
  const factory LaunchConfigurationName.namePrefix(TfArg<String> namePrefix) =
      LaunchConfigurationNamePrefix;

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

/// The [LaunchConfigurationName.name] choice: sets `name`.
final class LaunchConfigurationNameChoice extends LaunchConfigurationName {
  const LaunchConfigurationNameChoice(this.name);

  final TfArg<String> name;

  @internal
  @override
  String get blockKey => 'name';

  @internal
  @override
  Map<String, Object?> encode() => {'name': name.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'name': name};
}

/// The [LaunchConfigurationName.namePrefix] choice: sets `name_prefix`.
final class LaunchConfigurationNamePrefix extends LaunchConfigurationName {
  const LaunchConfigurationNamePrefix(this.namePrefix);

  final TfArg<String> namePrefix;

  @internal
  @override
  String get blockKey => 'name_prefix';

  @internal
  @override
  Map<String, Object?> encode() => {'name_prefix': namePrefix.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'name_prefix': namePrefix};
}

/// At most one of `user_data`, `user_data_base64` on `aws_launch_configuration`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.userData(...)`.
sealed class LaunchConfigurationUserData {
  const LaunchConfigurationUserData();

  /// Sets `user_data`.
  const factory LaunchConfigurationUserData.userData(TfArg<String> userData) =
      LaunchConfigurationUserDataChoice;

  /// Sets `user_data_base64`.
  const factory LaunchConfigurationUserData.userDataBase64(
    TfArg<String> userDataBase64,
  ) = LaunchConfigurationUserDataBase64;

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

/// The [LaunchConfigurationUserData.userData] choice: sets `user_data`.
final class LaunchConfigurationUserDataChoice
    extends LaunchConfigurationUserData {
  const LaunchConfigurationUserDataChoice(this.userData);

  final TfArg<String> userData;

  @internal
  @override
  String get blockKey => 'user_data';

  @internal
  @override
  Map<String, Object?> encode() => {'user_data': userData.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'user_data': userData};
}

/// The [LaunchConfigurationUserData.userDataBase64] choice: sets `user_data_base64`.
final class LaunchConfigurationUserDataBase64
    extends LaunchConfigurationUserData {
  const LaunchConfigurationUserDataBase64(this.userDataBase64);

  final TfArg<String> userDataBase64;

  @internal
  @override
  String get blockKey => 'user_data_base64';

  @internal
  @override
  Map<String, Object?> encode() => {
    'user_data_base64': userDataBase64.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'user_data_base64': userDataBase64,
  };
}

/// Typed helper for the `ebs_block_device` block of
/// `aws_launch_configuration` (derived from provider schema).
@immutable
final class LaunchConfigurationEbsBlockDevice {
  const LaunchConfigurationEbsBlockDevice({
    this.deleteOnTermination,
    required this.deviceName,
    this.encrypted,
    this.iops,
    this.noDevice,
    this.snapshotId,
    this.throughput,
    this.volumeSize,
    this.volumeType,
  });

  final TfArg<bool>? deleteOnTermination;

  final TfArg<String> deviceName;

  final TfArg<bool>? encrypted;

  final TfArg<num>? iops;

  final TfArg<bool>? noDevice;

  final TfArg<String>? snapshotId;

  final TfArg<num>? throughput;

  final TfArg<num>? volumeSize;

  final TfArg<String>? volumeType;

  @internal
  Map<String, Object?> encode() => {
    'delete_on_termination': ?deleteOnTermination?.toTfJson(),
    'device_name': deviceName.toTfJson(),
    'encrypted': ?encrypted?.toTfJson(),
    'iops': ?iops?.toTfJson(),
    'no_device': ?noDevice?.toTfJson(),
    'snapshot_id': ?snapshotId?.toTfJson(),
    'throughput': ?throughput?.toTfJson(),
    'volume_size': ?volumeSize?.toTfJson(),
    'volume_type': ?volumeType?.toTfJson(),
  };
}

/// Typed helper for the `ephemeral_block_device` block of
/// `aws_launch_configuration` (derived from provider schema).
@immutable
final class LaunchConfigurationEphemeralBlockDevice {
  const LaunchConfigurationEphemeralBlockDevice({
    required this.deviceName,
    this.noDevice,
    this.virtualName,
  });

  final TfArg<String> deviceName;

  final TfArg<bool>? noDevice;

  final TfArg<String>? virtualName;

  @internal
  Map<String, Object?> encode() => {
    'device_name': deviceName.toTfJson(),
    'no_device': ?noDevice?.toTfJson(),
    'virtual_name': ?virtualName?.toTfJson(),
  };
}

/// Typed helper for the `metadata_options` block of
/// `aws_launch_configuration` (derived from provider schema).
@immutable
final class LaunchConfigurationMetadataOptions {
  const LaunchConfigurationMetadataOptions({
    this.httpEndpoint,
    this.httpPutResponseHopLimit,
    this.httpTokens,
  });

  final LaunchConfigurationHttpEndpoint? httpEndpoint;

  final TfArg<num>? httpPutResponseHopLimit;

  final LaunchConfigurationHttpTokens? httpTokens;

  @internal
  Map<String, Object?> encode() => {
    'http_endpoint': ?httpEndpoint?.toTfJson(),
    'http_put_response_hop_limit': ?httpPutResponseHopLimit?.toTfJson(),
    'http_tokens': ?httpTokens?.toTfJson(),
  };
}

/// `http_endpoint` — derived from the provider schema description.
extension type const LaunchConfigurationHttpEndpoint._(TfArg<String> _)
    implements TfArg<String> {
  LaunchConfigurationHttpEndpoint.variable(String name)
    : this._(TfArg.variable(name));
  LaunchConfigurationHttpEndpoint.expression(String template)
    : this._(TfArg.expression(template));
  const LaunchConfigurationHttpEndpoint.arg(TfArg<String> arg) : this._(arg);

  static const enabled = LaunchConfigurationHttpEndpoint._(
    TfArgLiteral('enabled'),
  );
  static const disabled = LaunchConfigurationHttpEndpoint._(
    TfArgLiteral('disabled'),
  );

  static const List<LaunchConfigurationHttpEndpoint> values = [
    enabled,
    disabled,
  ];
}

/// `http_tokens` — derived from the provider schema description.
extension type const LaunchConfigurationHttpTokens._(TfArg<String> _)
    implements TfArg<String> {
  LaunchConfigurationHttpTokens.variable(String name)
    : this._(TfArg.variable(name));
  LaunchConfigurationHttpTokens.expression(String template)
    : this._(TfArg.expression(template));
  const LaunchConfigurationHttpTokens.arg(TfArg<String> arg) : this._(arg);

  static const optional = LaunchConfigurationHttpTokens._(
    TfArgLiteral('optional'),
  );
  static const required = LaunchConfigurationHttpTokens._(
    TfArgLiteral('required'),
  );

  static const List<LaunchConfigurationHttpTokens> values = [
    optional,
    required,
  ];
}

/// Typed helper for the `root_block_device` block of
/// `aws_launch_configuration` (derived from provider schema).
@immutable
final class LaunchConfigurationRootBlockDevice {
  const LaunchConfigurationRootBlockDevice({
    this.deleteOnTermination,
    this.encrypted,
    this.iops,
    this.throughput,
    this.volumeSize,
    this.volumeType,
  });

  final TfArg<bool>? deleteOnTermination;

  final TfArg<bool>? encrypted;

  final TfArg<num>? iops;

  final TfArg<num>? throughput;

  final TfArg<num>? volumeSize;

  final TfArg<String>? volumeType;

  @internal
  Map<String, Object?> encode() => {
    'delete_on_termination': ?deleteOnTermination?.toTfJson(),
    'encrypted': ?encrypted?.toTfJson(),
    'iops': ?iops?.toTfJson(),
    'throughput': ?throughput?.toTfJson(),
    'volume_size': ?volumeSize?.toTfJson(),
    'volume_type': ?volumeType?.toTfJson(),
  };
}

/// Factory wrapper for `aws_launch_configuration`.
final class AwsLaunchConfiguration extends Resource {
  AwsLaunchConfiguration(
    super.localName, {
    TfArg<bool>? associatePublicIpAddress,
    TfArg<bool>? ebsOptimized,
    TfArg<bool>? enableMonitoring,
    RefTo<AwsIamInstanceProfile>? iamInstanceProfile,
    required TfArg<String> imageId,
    required TfArg<String> instanceType,
    TfArg<String>? keyName,
    LaunchConfigurationName? name,
    TfArg<String>? placementTenancy,
    TfArg<String>? region,
    TfArg<List<RefTo<AwsSecurityGroup>>>? securityGroups,
    TfArg<String>? spotPrice,
    LaunchConfigurationUserData? userData,
    List<LaunchConfigurationEbsBlockDevice>? ebsBlockDevice,
    List<LaunchConfigurationEphemeralBlockDevice>? ephemeralBlockDevice,
    LaunchConfigurationMetadataOptions? metadataOptions,
    LaunchConfigurationRootBlockDevice? rootBlockDevice,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'associate_public_ip_address': ?associatePublicIpAddress,
           'ebs_optimized': ?ebsOptimized,
           'enable_monitoring': ?enableMonitoring,
           'iam_instance_profile': ?iamInstanceProfile?.encodeAs('name'),
           'image_id': imageId,
           'instance_type': instanceType,
           'key_name': ?keyName,
           ...?name?.argMap,
           'placement_tenancy': ?placementTenancy,
           'region': ?region,
           'security_groups': ?securityGroups?.encodeAs('id'),
           'spot_price': ?spotPrice,
           ...?userData?.argMap,
           if (ebsBlockDevice != null)
             'ebs_block_device': TfArg.literal([
               for (final e in ebsBlockDevice) e.encode(),
             ]),
           if (ephemeralBlockDevice != null)
             'ephemeral_block_device': TfArg.literal([
               for (final e in ephemeralBlockDevice) e.encode(),
             ]),
           if (metadataOptions != null)
             'metadata_options': TfArg.literal(metadataOptions.encode()),
           if (rootBlockDevice != null)
             'root_block_device': TfArg.literal(rootBlockDevice.encode()),
         },
       );

  static const String tfType = 'aws_launch_configuration';

  @override
  Set<String> get sensitiveFields => _awsLaunchConfigurationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsLaunchConfiguration>`.
  RefTo<AwsLaunchConfiguration> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `associate_public_ip_address` attribute.
  TfRef<bool> get associatePublicIpAddress =>
      TfRef.attribute<bool>(this, 'associate_public_ip_address');

  /// Reference to `ebs_optimized` attribute.
  TfRef<bool> get ebsOptimized => TfRef.attribute<bool>(this, 'ebs_optimized');

  /// Reference to `enable_monitoring` attribute.
  TfRef<bool> get enableMonitoring =>
      TfRef.attribute<bool>(this, 'enable_monitoring');

  /// Reference to `iam_instance_profile` attribute.
  TfRef<String> get iamInstanceProfile =>
      TfRef.attribute<String>(this, 'iam_instance_profile');

  /// Reference to `image_id` attribute.
  TfRef<String> get imageId => TfRef.attribute<String>(this, 'image_id');

  /// Reference to `instance_type` attribute.
  TfRef<String> get instanceType =>
      TfRef.attribute<String>(this, 'instance_type');

  /// Reference to `key_name` attribute.
  TfRef<String> get keyName => TfRef.attribute<String>(this, 'key_name');

  /// Reference to `name_prefix` attribute.
  TfRef<String> get namePrefix => TfRef.attribute<String>(this, 'name_prefix');

  /// Reference to `placement_tenancy` attribute.
  TfRef<String> get placementTenancy =>
      TfRef.attribute<String>(this, 'placement_tenancy');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `security_groups` attribute.
  TfRef<List<String>> get securityGroups =>
      TfRef.attribute<List<String>>(this, 'security_groups');

  /// Reference to `spot_price` attribute.
  TfRef<String> get spotPrice => TfRef.attribute<String>(this, 'spot_price');

  /// Reference to `user_data` attribute.
  TfRef<String> get userData => TfRef.attribute<String>(this, 'user_data');

  /// Reference to `user_data_base64` attribute.
  TfRef<String> get userDataBase64 =>
      TfRef.attribute<String>(this, 'user_data_base64');
}
