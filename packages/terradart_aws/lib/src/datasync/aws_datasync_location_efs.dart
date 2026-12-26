// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_security_group.dart' show AwsSecurityGroup;
import '../ec2/aws_subnet.dart' show AwsSubnet;
import '../efs/aws_efs_access_point.dart' show AwsEfsAccessPoint;
import '../efs/aws_efs_mount_target.dart' show AwsEfsMountTarget;

/// Sensitive field paths for `aws_datasync_location_efs`.
const Set<String> _awsDatasyncLocationEfsSensitive = <String>{};

/// Datasync Location Efs In Transit enum for `in_transit_encryption`.
extension type const DatasyncLocationEfsInTransitEncryption._(TfArg<String> _)
    implements TfArg<String> {
  DatasyncLocationEfsInTransitEncryption.variable(String name)
    : this._(TfArg.variable(name));
  DatasyncLocationEfsInTransitEncryption.expression(String template)
    : this._(TfArg.expression(template));
  const DatasyncLocationEfsInTransitEncryption.arg(TfArg<String> arg)
    : this._(arg);

  static const none = DatasyncLocationEfsInTransitEncryption._(
    TfArgLiteral('NONE'),
  );
  static const tls12 = DatasyncLocationEfsInTransitEncryption._(
    TfArgLiteral('TLS1_2'),
  );

  static const List<DatasyncLocationEfsInTransitEncryption> values = [
    none,
    tls12,
  ];
}

/// Typed helper for the `ec2_config` block of
/// `aws_datasync_location_efs` (derived from provider schema).
@immutable
final class DatasyncLocationEfsEc2Config {
  const DatasyncLocationEfsEc2Config({
    required this.securityGroupArns,
    required this.subnetArn,
  });

  final TfArg<List<RefTo<AwsSecurityGroup>>> securityGroupArns;

  final RefTo<AwsSubnet> subnetArn;

  @internal
  Map<String, Object?> encode() => {
    'security_group_arns': securityGroupArns.encodeAs('arn').toTfJson(),
    'subnet_arn': subnetArn.encodeAs('arn').toTfJson(),
  };
}

/// Factory wrapper for `aws_datasync_location_efs`.
final class AwsDatasyncLocationEfs extends Resource {
  AwsDatasyncLocationEfs(
    super.localName, {
    RefTo<AwsEfsAccessPoint>? accessPointArn,
    required RefTo<AwsEfsMountTarget> efsFileSystemArn,
    TfArg<String>? fileSystemAccessRoleArn,
    DatasyncLocationEfsInTransitEncryption? inTransitEncryption,
    TfArg<String>? region,
    TfArg<String>? subdirectory,
    TfArg<Map<String, String>>? tags,
    required DatasyncLocationEfsEc2Config ec2Config,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'access_point_arn': ?accessPointArn?.encodeAs('arn'),
           'efs_file_system_arn': efsFileSystemArn.encodeAs('file_system_arn'),
           'file_system_access_role_arn': ?fileSystemAccessRoleArn,
           'in_transit_encryption': ?inTransitEncryption,
           'region': ?region,
           'subdirectory': ?subdirectory,
           'tags': ?tags,
           'ec2_config': TfArg.literal(ec2Config.encode()),
         },
       );

  static const String tfType = 'aws_datasync_location_efs';

  @override
  Set<String> get sensitiveFields => _awsDatasyncLocationEfsSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsDatasyncLocationEfs>`.
  RefTo<AwsDatasyncLocationEfs> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `uri` attribute.
  TfRef<String> get uri => TfRef.attribute<String>(this, 'uri');

  /// Reference to `access_point_arn` attribute.
  TfRef<String> get accessPointArn =>
      TfRef.attribute<String>(this, 'access_point_arn');

  /// Reference to `efs_file_system_arn` attribute.
  TfRef<String> get efsFileSystemArn =>
      TfRef.attribute<String>(this, 'efs_file_system_arn');

  /// Reference to `file_system_access_role_arn` attribute.
  TfRef<String> get fileSystemAccessRoleArn =>
      TfRef.attribute<String>(this, 'file_system_access_role_arn');

  /// Reference to `in_transit_encryption` attribute.
  TfRef<String> get inTransitEncryption =>
      TfRef.attribute<String>(this, 'in_transit_encryption');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `subdirectory` attribute.
  TfRef<String> get subdirectory =>
      TfRef.attribute<String>(this, 'subdirectory');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
