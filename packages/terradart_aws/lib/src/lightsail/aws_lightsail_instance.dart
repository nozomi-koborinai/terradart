// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../lightsail/aws_lightsail_key_pair.dart' show AwsLightsailKeyPair;

/// Sensitive field paths for `aws_lightsail_instance`.
const Set<String> _awsLightsailInstanceSensitive = <String>{};

/// Typed helper for the `add_on` block of
/// `aws_lightsail_instance` (derived from provider schema).
@immutable
final class LightsailInstanceAddOn {
  const LightsailInstanceAddOn({
    required this.snapshotTime,
    required this.status,
    required this.type,
  });

  final TfArg<String> snapshotTime;

  final LightsailInstanceStatus status;

  final LightsailInstanceType type;

  @internal
  Map<String, Object?> encode() => {
    'snapshot_time': snapshotTime.toTfJson(),
    'status': status.toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `status` — derived from the provider schema description.
extension type const LightsailInstanceStatus._(TfArg<String> _)
    implements TfArg<String> {
  LightsailInstanceStatus.variable(String name) : this._(TfArg.variable(name));
  LightsailInstanceStatus.expression(String template)
    : this._(TfArg.expression(template));
  const LightsailInstanceStatus.arg(TfArg<String> arg) : this._(arg);

  static const enabled = LightsailInstanceStatus._(TfArgLiteral('Enabled'));
  static const disabled = LightsailInstanceStatus._(TfArgLiteral('Disabled'));

  static const List<LightsailInstanceStatus> values = [enabled, disabled];
}

/// `type` — derived from the provider schema description.
extension type const LightsailInstanceType._(TfArg<String> _)
    implements TfArg<String> {
  LightsailInstanceType.variable(String name) : this._(TfArg.variable(name));
  LightsailInstanceType.expression(String template)
    : this._(TfArg.expression(template));
  const LightsailInstanceType.arg(TfArg<String> arg) : this._(arg);

  static const autoSnapshot = LightsailInstanceType._(
    TfArgLiteral('AutoSnapshot'),
  );
  static const stopInstanceOnIdle = LightsailInstanceType._(
    TfArgLiteral('StopInstanceOnIdle'),
  );

  static const List<LightsailInstanceType> values = [
    autoSnapshot,
    stopInstanceOnIdle,
  ];
}

/// Factory wrapper for `aws_lightsail_instance`.
final class AwsLightsailInstance extends Resource {
  AwsLightsailInstance(
    super.localName, {
    required TfArg<String> availabilityZone,
    required TfArg<String> blueprintId,
    required TfArg<String> bundleId,
    TfArg<String>? ipAddressType,
    RefTo<AwsLightsailKeyPair>? keyPairName,
    required TfArg<String> name,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    TfArg<String>? userData,
    LightsailInstanceAddOn? addOn,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'availability_zone': availabilityZone,
           'blueprint_id': blueprintId,
           'bundle_id': bundleId,
           'ip_address_type': ?ipAddressType,
           'key_pair_name': ?keyPairName?.encodeAs('name'),
           'name': name,
           'region': ?region,
           'tags': ?tags,
           'user_data': ?userData,
           if (addOn != null) 'add_on': TfArg.literal(addOn.encode()),
         },
       );

  static const String tfType = 'aws_lightsail_instance';

  @override
  Set<String> get sensitiveFields => _awsLightsailInstanceSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsLightsailInstance>`.
  RefTo<AwsLightsailInstance> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `cpu_count` attribute.
  TfRef<num> get cpuCount => TfRef.attribute<num>(this, 'cpu_count');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `ipv6_addresses` attribute.
  TfRef<List<String>> get ipv6Addresses =>
      TfRef.attribute<List<String>>(this, 'ipv6_addresses');

  /// Reference to `is_static_ip` attribute.
  TfRef<bool> get isStaticIp => TfRef.attribute<bool>(this, 'is_static_ip');

  /// Reference to `private_ip_address` attribute.
  TfRef<String> get privateIpAddress =>
      TfRef.attribute<String>(this, 'private_ip_address');

  /// Reference to `public_ip_address` attribute.
  TfRef<String> get publicIpAddress =>
      TfRef.attribute<String>(this, 'public_ip_address');

  /// Reference to `ram_size` attribute.
  TfRef<num> get ramSize => TfRef.attribute<num>(this, 'ram_size');

  /// Reference to `username` attribute.
  TfRef<String> get username => TfRef.attribute<String>(this, 'username');

  /// Reference to `availability_zone` attribute.
  TfRef<String> get availabilityZone =>
      TfRef.attribute<String>(this, 'availability_zone');

  /// Reference to `blueprint_id` attribute.
  TfRef<String> get blueprintId =>
      TfRef.attribute<String>(this, 'blueprint_id');

  /// Reference to `bundle_id` attribute.
  TfRef<String> get bundleId => TfRef.attribute<String>(this, 'bundle_id');

  /// Reference to `ip_address_type` attribute.
  TfRef<String> get ipAddressType =>
      TfRef.attribute<String>(this, 'ip_address_type');

  /// Reference to `key_pair_name` attribute.
  TfRef<String> get keyPairName =>
      TfRef.attribute<String>(this, 'key_pair_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `user_data` attribute.
  TfRef<String> get userData => TfRef.attribute<String>(this, 'user_data');
}
