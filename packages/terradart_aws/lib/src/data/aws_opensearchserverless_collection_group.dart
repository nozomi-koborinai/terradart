// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../opensearchserverless/aws_opensearchserverless_collection_group.dart';

/// Sensitive field paths for `aws_opensearchserverless_collection_group`.
const Set<String> _awsOpensearchserverlessCollectionGroupSensitive = <String>{};

/// At most one of `id`, `name` on `data.aws_opensearchserverless_collection_group`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.id(...)`.
sealed class DataOpensearchserverlessCollectionGroupLookup {
  const DataOpensearchserverlessCollectionGroupLookup();

  /// Sets `id`.
  const factory DataOpensearchserverlessCollectionGroupLookup.id(
    TfArg<String> id,
  ) = DataOpensearchserverlessCollectionGroupLookupId;

  /// Sets `name`.
  const factory DataOpensearchserverlessCollectionGroupLookup.name(
    TfArg<String> name,
  ) = DataOpensearchserverlessCollectionGroupLookupName;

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

/// The [DataOpensearchserverlessCollectionGroupLookup.id] choice: sets `id`.
final class DataOpensearchserverlessCollectionGroupLookupId
    extends DataOpensearchserverlessCollectionGroupLookup {
  const DataOpensearchserverlessCollectionGroupLookupId(this.id);

  final TfArg<String> id;

  @internal
  @override
  String get blockKey => 'id';

  @internal
  @override
  Map<String, Object?> encode() => {'id': id.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'id': id};
}

/// The [DataOpensearchserverlessCollectionGroupLookup.name] choice: sets `name`.
final class DataOpensearchserverlessCollectionGroupLookupName
    extends DataOpensearchserverlessCollectionGroupLookup {
  const DataOpensearchserverlessCollectionGroupLookupName(this.name);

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

/// Factory wrapper for `aws_opensearchserverless_collection_group`.
final class DataAwsOpensearchserverlessCollectionGroup extends Data {
  DataAwsOpensearchserverlessCollectionGroup(
    super.localName, {
    DataOpensearchserverlessCollectionGroupLookup? lookup,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...?lookup?.argMap, 'region': ?region},
       );

  static const String tfType = 'aws_opensearchserverless_collection_group';

  @override
  Set<String> get sensitiveFields =>
      _awsOpensearchserverlessCollectionGroupSensitive;

  /// A reference to the `aws_opensearchserverless_collection_group` this data source reads, for
  /// arguments typed `RefTo<AwsOpensearchserverlessCollectionGroup>`.
  RefTo<AwsOpensearchserverlessCollectionGroup> get ref =>
      refAs<AwsOpensearchserverlessCollectionGroup>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `capacity_limits` attribute.
  TfRef<List<Map<String, Object?>>> get capacityLimits =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'capacity_limits');

  /// Reference to `created_date` attribute.
  TfRef<String> get createdDate =>
      TfRef.attribute<String>(this, 'created_date');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `generation` attribute.
  TfRef<String> get generation => TfRef.attribute<String>(this, 'generation');

  /// Reference to `standby_replicas` attribute.
  TfRef<String> get standbyReplicas =>
      TfRef.attribute<String>(this, 'standby_replicas');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
