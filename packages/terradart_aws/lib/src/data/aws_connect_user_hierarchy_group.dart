// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../connect/aws_connect_instance.dart' show AwsConnectInstance;
import '../connect/aws_connect_user_hierarchy_group.dart';

/// Sensitive field paths for `aws_connect_user_hierarchy_group`.
const Set<String> _awsConnectUserHierarchyGroupSensitive = <String>{};

/// Factory wrapper for `aws_connect_user_hierarchy_group`.
final class DataAwsConnectUserHierarchyGroup extends Data {
  DataAwsConnectUserHierarchyGroup(
    super.localName, {
    TfArg<String>? hierarchyGroupId,
    required RefTo<AwsConnectInstance> instanceId,
    TfArg<String>? name,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'hierarchy_group_id': ?hierarchyGroupId,
           'instance_id': instanceId.encodeAs('id'),
           'name': ?name,
           'region': ?region,
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_connect_user_hierarchy_group';

  @override
  Set<String> get sensitiveFields => _awsConnectUserHierarchyGroupSensitive;

  /// A reference to the `aws_connect_user_hierarchy_group` this data source reads, for
  /// arguments typed `RefTo<AwsConnectUserHierarchyGroup>`.
  RefTo<AwsConnectUserHierarchyGroup> get ref =>
      refAs<AwsConnectUserHierarchyGroup>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `hierarchy_path` attribute.
  TfRef<List<Map<String, Object?>>> get hierarchyPath =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'hierarchy_path');

  /// Reference to `level_id` attribute.
  TfRef<String> get levelId => TfRef.attribute<String>(this, 'level_id');

  /// Reference to `hierarchy_group_id` attribute.
  TfRef<String> get hierarchyGroupId =>
      TfRef.attribute<String>(this, 'hierarchy_group_id');

  /// Reference to `instance_id` attribute.
  TfRef<String> get instanceId => TfRef.attribute<String>(this, 'instance_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
