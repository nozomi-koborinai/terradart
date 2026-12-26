// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_network_interface.dart' show AwsNetworkInterface;

/// Sensitive field paths for `aws_network_interface_permission`.
const Set<String> _awsNetworkInterfacePermissionSensitive = <String>{};

/// Network Interface enum for `permission`.
extension type const NetworkInterfacePermission._(TfArg<String> _)
    implements TfArg<String> {
  NetworkInterfacePermission.variable(String name)
    : this._(TfArg.variable(name));
  NetworkInterfacePermission.expression(String template)
    : this._(TfArg.expression(template));
  const NetworkInterfacePermission.arg(TfArg<String> arg) : this._(arg);

  static const instanceAttach = NetworkInterfacePermission._(
    TfArgLiteral('INSTANCE-ATTACH'),
  );
  static const eipAssociate = NetworkInterfacePermission._(
    TfArgLiteral('EIP-ASSOCIATE'),
  );

  static const List<NetworkInterfacePermission> values = [
    instanceAttach,
    eipAssociate,
  ];
}

/// Factory wrapper for `aws_network_interface_permission`.
final class AwsNetworkInterfacePermission extends Resource {
  AwsNetworkInterfacePermission(
    super.localName, {
    required TfArg<String> awsAccountId,
    required RefTo<AwsNetworkInterface> networkInterfaceId,
    required NetworkInterfacePermission permission,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'aws_account_id': awsAccountId,
           'network_interface_id': networkInterfaceId.encodeAs('id'),
           'permission': permission,
           'region': ?region,
         },
       );

  static const String tfType = 'aws_network_interface_permission';

  @override
  Set<String> get sensitiveFields => _awsNetworkInterfacePermissionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsNetworkInterfacePermission>`.
  RefTo<AwsNetworkInterfacePermission> get ref => RefTo.of(this);

  /// Reference to `network_interface_permission_id` attribute.
  TfRef<String> get networkInterfacePermissionId =>
      TfRef.attribute<String>(this, 'network_interface_permission_id');

  /// Reference to `aws_account_id` attribute.
  TfRef<String> get awsAccountId =>
      TfRef.attribute<String>(this, 'aws_account_id');

  /// Reference to `network_interface_id` attribute.
  TfRef<String> get networkInterfaceId =>
      TfRef.attribute<String>(this, 'network_interface_id');

  /// Reference to `permission` attribute.
  TfRef<String> get permission => TfRef.attribute<String>(this, 'permission');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
