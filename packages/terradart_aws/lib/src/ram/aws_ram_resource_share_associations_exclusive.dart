// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../organizations/aws_organizations_organization.dart'
    show AwsOrganizationsOrganization;
import '../ram/aws_ram_resource_share.dart' show AwsRamResourceShare;

/// Sensitive field paths for `aws_ram_resource_share_associations_exclusive`.
const Set<String> _awsRamResourceShareAssociationsExclusiveSensitive =
    <String>{};

/// Factory wrapper for `aws_ram_resource_share_associations_exclusive`.
final class AwsRamResourceShareAssociationsExclusive extends Resource {
  AwsRamResourceShareAssociationsExclusive(
    super.localName, {
    TfArg<List<RefTo<AwsOrganizationsOrganization>>>? principals,
    TfArg<String>? region,
    TfArg<List<String>>? resourceArns,
    required RefTo<AwsRamResourceShare> resourceShareArn,
    TfArg<List<String>>? sources,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'principals': ?principals?.encodeAs('arn'),
           'region': ?region,
           'resource_arns': ?resourceArns,
           'resource_share_arn': resourceShareArn.encodeAs('arn'),
           'sources': ?sources,
         },
       );

  static const String tfType = 'aws_ram_resource_share_associations_exclusive';

  @override
  Set<String> get sensitiveFields =>
      _awsRamResourceShareAssociationsExclusiveSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsRamResourceShareAssociationsExclusive>`.
  RefTo<AwsRamResourceShareAssociationsExclusive> get ref => RefTo.of(this);

  /// Reference to `principals` attribute.
  TfRef<List<String>> get principals =>
      TfRef.attribute<List<String>>(this, 'principals');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `resource_arns` attribute.
  TfRef<List<String>> get resourceArns =>
      TfRef.attribute<List<String>>(this, 'resource_arns');

  /// Reference to `resource_share_arn` attribute.
  TfRef<String> get resourceShareArn =>
      TfRef.attribute<String>(this, 'resource_share_arn');

  /// Reference to `sources` attribute.
  TfRef<List<String>> get sources =>
      TfRef.attribute<List<String>>(this, 'sources');
}
