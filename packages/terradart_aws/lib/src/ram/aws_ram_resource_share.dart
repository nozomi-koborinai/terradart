// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../ram/aws_ram_permission.dart' show AwsRamPermission;

/// Sensitive field paths for `aws_ram_resource_share`.
const Set<String> _awsRamResourceShareSensitive = <String>{};

/// Typed helper for the `resource_share_configuration` block of
/// `aws_ram_resource_share` (derived from provider schema).
@immutable
final class RamResourceShareConfiguration {
  const RamResourceShareConfiguration({
    this.retainSharingOnAccountLeaveOrganization,
  });

  final TfArg<bool>? retainSharingOnAccountLeaveOrganization;

  @internal
  Map<String, Object?> encode() => {
    'retain_sharing_on_account_leave_organization':
        ?retainSharingOnAccountLeaveOrganization?.toTfJson(),
  };
}

/// Factory wrapper for `aws_ram_resource_share`.
final class AwsRamResourceShare extends Resource {
  AwsRamResourceShare(
    super.localName, {
    TfArg<bool>? allowExternalPrincipals,
    required TfArg<String> name,
    TfArg<List<RefTo<AwsRamPermission>>>? permissionArns,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    RamResourceShareConfiguration? resourceShareConfiguration,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'allow_external_principals': ?allowExternalPrincipals,
           'name': name,
           'permission_arns': ?permissionArns?.encodeAs('arn'),
           'region': ?region,
           'tags': ?tags,
           if (resourceShareConfiguration != null)
             'resource_share_configuration': TfArg.literal(
               resourceShareConfiguration.encode(),
             ),
         },
       );

  static const String tfType = 'aws_ram_resource_share';

  @override
  Set<String> get sensitiveFields => _awsRamResourceShareSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsRamResourceShare>`.
  RefTo<AwsRamResourceShare> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `allow_external_principals` attribute.
  TfRef<bool> get allowExternalPrincipals =>
      TfRef.attribute<bool>(this, 'allow_external_principals');

  /// Reference to `permission_arns` attribute.
  TfRef<List<String>> get permissionArns =>
      TfRef.attribute<List<String>>(this, 'permission_arns');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
