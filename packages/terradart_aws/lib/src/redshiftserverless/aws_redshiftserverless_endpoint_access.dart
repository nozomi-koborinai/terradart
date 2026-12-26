// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_security_group.dart' show AwsSecurityGroup;
import '../ec2/aws_subnet.dart' show AwsSubnet;
import '../redshiftserverless/aws_redshiftserverless_workgroup.dart'
    show AwsRedshiftserverlessWorkgroup;

/// Sensitive field paths for `aws_redshiftserverless_endpoint_access`.
const Set<String> _awsRedshiftserverlessEndpointAccessSensitive = <String>{};

/// Factory wrapper for `aws_redshiftserverless_endpoint_access`.
final class AwsRedshiftserverlessEndpointAccess extends Resource {
  AwsRedshiftserverlessEndpointAccess(
    super.localName, {
    required TfArg<String> endpointName,
    TfArg<String>? ownerAccount,
    TfArg<String>? region,
    required TfArg<List<RefTo<AwsSubnet>>> subnetIds,
    TfArg<List<RefTo<AwsSecurityGroup>>>? vpcSecurityGroupIds,
    required RefTo<AwsRedshiftserverlessWorkgroup> workgroupName,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'endpoint_name': endpointName,
           'owner_account': ?ownerAccount,
           'region': ?region,
           'subnet_ids': subnetIds.encodeAs('id'),
           'vpc_security_group_ids': ?vpcSecurityGroupIds?.encodeAs('id'),
           'workgroup_name': workgroupName.encodeAs('workgroup_name'),
         },
       );

  static const String tfType = 'aws_redshiftserverless_endpoint_access';

  @override
  Set<String> get sensitiveFields =>
      _awsRedshiftserverlessEndpointAccessSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsRedshiftserverlessEndpointAccess>`.
  RefTo<AwsRedshiftserverlessEndpointAccess> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `address` attribute.
  TfRef<String> get address => TfRef.attribute<String>(this, 'address');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `port` attribute.
  TfRef<num> get port => TfRef.attribute<num>(this, 'port');

  /// Reference to `vpc_endpoint` attribute.
  TfRef<List<Map<String, Object?>>> get vpcEndpoint =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'vpc_endpoint');

  /// Reference to `endpoint_name` attribute.
  TfRef<String> get endpointName =>
      TfRef.attribute<String>(this, 'endpoint_name');

  /// Reference to `owner_account` attribute.
  TfRef<String> get ownerAccount =>
      TfRef.attribute<String>(this, 'owner_account');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `subnet_ids` attribute.
  TfRef<List<String>> get subnetIds =>
      TfRef.attribute<List<String>>(this, 'subnet_ids');

  /// Reference to `vpc_security_group_ids` attribute.
  TfRef<List<String>> get vpcSecurityGroupIds =>
      TfRef.attribute<List<String>>(this, 'vpc_security_group_ids');

  /// Reference to `workgroup_name` attribute.
  TfRef<String> get workgroupName =>
      TfRef.attribute<String>(this, 'workgroup_name');
}
