// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_ec2_managed_prefix_list.dart' show AwsEc2ManagedPrefixList;

/// Sensitive field paths for `aws_networkmanager_prefix_list_association`.
const Set<String> _awsNetworkmanagerPrefixListAssociationSensitive = <String>{};

/// Factory wrapper for `aws_networkmanager_prefix_list_association`.
final class AwsNetworkmanagerPrefixListAssociation extends Resource {
  AwsNetworkmanagerPrefixListAssociation(
    super.localName, {
    required TfArg<String> coreNetworkId,
    required TfArg<String> prefixListAlias,
    required RefTo<AwsEc2ManagedPrefixList> prefixListArn,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'core_network_id': coreNetworkId,
           'prefix_list_alias': prefixListAlias,
           'prefix_list_arn': prefixListArn.encodeAs('arn'),
         },
       );

  static const String tfType = 'aws_networkmanager_prefix_list_association';

  @override
  Set<String> get sensitiveFields =>
      _awsNetworkmanagerPrefixListAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsNetworkmanagerPrefixListAssociation>`.
  RefTo<AwsNetworkmanagerPrefixListAssociation> get ref => RefTo.of(this);

  /// Reference to `core_network_id` attribute.
  TfRef<String> get coreNetworkId =>
      TfRef.attribute<String>(this, 'core_network_id');

  /// Reference to `prefix_list_alias` attribute.
  TfRef<String> get prefixListAlias =>
      TfRef.attribute<String>(this, 'prefix_list_alias');

  /// Reference to `prefix_list_arn` attribute.
  TfRef<String> get prefixListArn =>
      TfRef.attribute<String>(this, 'prefix_list_arn');
}
