// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../resourcegroups/aws_resourcegroups_group.dart'
    show AwsResourcegroupsGroup;

/// Sensitive field paths for `aws_resourcegroups_resource`.
const Set<String> _awsResourcegroupsResourceSensitive = <String>{};

/// Factory wrapper for `aws_resourcegroups_resource`.
final class AwsResourcegroupsResource extends Resource {
  AwsResourcegroupsResource(
    super.localName, {
    required RefTo<AwsResourcegroupsGroup> groupArn,
    TfArg<String>? region,
    required TfArg<String> resourceArn,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'group_arn': groupArn.encodeAs('arn'),
           'region': ?region,
           'resource_arn': resourceArn,
         },
       );

  static const String tfType = 'aws_resourcegroups_resource';

  @override
  Set<String> get sensitiveFields => _awsResourcegroupsResourceSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsResourcegroupsResource>`.
  RefTo<AwsResourcegroupsResource> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `resource_type` attribute.
  TfRef<String> get resourceType =>
      TfRef.attribute<String>(this, 'resource_type');

  /// Reference to `group_arn` attribute.
  TfRef<String> get groupArn => TfRef.attribute<String>(this, 'group_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `resource_arn` attribute.
  TfRef<String> get resourceArn =>
      TfRef.attribute<String>(this, 'resource_arn');
}
