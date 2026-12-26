// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../connect/aws_connect_instance.dart' show AwsConnectInstance;
import '../connect/aws_connect_user_hierarchy_group.dart';

/// Sensitive field paths for `aws_connect_user_hierarchy_group`.
const Set<String> _awsConnectUserHierarchyGroupSensitive = <String>{};

/// Exactly one of `hierarchy_group_id`, `name` on `data.aws_connect_user_hierarchy_group`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.hierarchyGroupId(...)`.
sealed class DataConnectUserHierarchyGroupLookup {
  const DataConnectUserHierarchyGroupLookup();

  /// Sets `hierarchy_group_id`.
  const factory DataConnectUserHierarchyGroupLookup.hierarchyGroupId(
    TfArg<String> hierarchyGroupId,
  ) = DataConnectUserHierarchyGroupLookupHierarchyGroupId;

  /// Sets `name`.
  const factory DataConnectUserHierarchyGroupLookup.name(TfArg<String> name) =
      DataConnectUserHierarchyGroupLookupName;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();

  /// The resource arguments behind [encode], as the caller's
  /// [TfArg]s.
  @internal
  Map<String, TfArg<Object?>> get argMap;
}

/// The [DataConnectUserHierarchyGroupLookup.hierarchyGroupId] choice: sets `hierarchy_group_id`.
final class DataConnectUserHierarchyGroupLookupHierarchyGroupId
    extends DataConnectUserHierarchyGroupLookup {
  const DataConnectUserHierarchyGroupLookupHierarchyGroupId(
    this.hierarchyGroupId,
  );

  final TfArg<String> hierarchyGroupId;

  @internal
  @override
  String get blockKey => 'hierarchy_group_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'hierarchy_group_id': hierarchyGroupId.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'hierarchy_group_id': hierarchyGroupId,
  };
}

/// The [DataConnectUserHierarchyGroupLookup.name] choice: sets `name`.
final class DataConnectUserHierarchyGroupLookupName
    extends DataConnectUserHierarchyGroupLookup {
  const DataConnectUserHierarchyGroupLookupName(this.name);

  final TfArg<String> name;

  @internal
  @override
  String get blockKey => 'name';

  @internal
  @override
  Map<String, Object?> encode() => {'name': name.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'name': name};
}

/// Factory wrapper for `aws_connect_user_hierarchy_group`.
final class DataAwsConnectUserHierarchyGroup extends Data {
  DataAwsConnectUserHierarchyGroup(
    super.localName, {
    required DataConnectUserHierarchyGroupLookup lookup,
    required RefTo<AwsConnectInstance> instanceId,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...lookup.argMap,
           'instance_id': instanceId.encodeAs('id'),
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
