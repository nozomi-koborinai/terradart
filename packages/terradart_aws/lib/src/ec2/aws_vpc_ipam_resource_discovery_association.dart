// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_vpc_ipam.dart' show AwsVpcIpam;
import '../ec2/aws_vpc_ipam_resource_discovery.dart'
    show AwsVpcIpamResourceDiscovery;

/// Sensitive field paths for `aws_vpc_ipam_resource_discovery_association`.
const Set<String> _awsVpcIpamResourceDiscoveryAssociationSensitive = <String>{};

/// Factory wrapper for `aws_vpc_ipam_resource_discovery_association`.
final class AwsVpcIpamResourceDiscoveryAssociation extends Resource {
  AwsVpcIpamResourceDiscoveryAssociation(
    super.localName, {
    required RefTo<AwsVpcIpam> ipamId,
    required RefTo<AwsVpcIpamResourceDiscovery> ipamResourceDiscoveryId,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'ipam_id': ipamId.encodeAs('id'),
           'ipam_resource_discovery_id': ipamResourceDiscoveryId.encodeAs('id'),
           'region': ?region,
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_vpc_ipam_resource_discovery_association';

  @override
  Set<String> get sensitiveFields =>
      _awsVpcIpamResourceDiscoveryAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsVpcIpamResourceDiscoveryAssociation>`.
  RefTo<AwsVpcIpamResourceDiscoveryAssociation> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `ipam_arn` attribute.
  TfRef<String> get ipamArn => TfRef.attribute<String>(this, 'ipam_arn');

  /// Reference to `ipam_region` attribute.
  TfRef<String> get ipamRegion => TfRef.attribute<String>(this, 'ipam_region');

  /// Reference to `is_default` attribute.
  TfRef<bool> get isDefault => TfRef.attribute<bool>(this, 'is_default');

  /// Reference to `owner_id` attribute.
  TfRef<String> get ownerId => TfRef.attribute<String>(this, 'owner_id');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `ipam_id` attribute.
  TfRef<String> get ipamId => TfRef.attribute<String>(this, 'ipam_id');

  /// Reference to `ipam_resource_discovery_id` attribute.
  TfRef<String> get ipamResourceDiscoveryId =>
      TfRef.attribute<String>(this, 'ipam_resource_discovery_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
