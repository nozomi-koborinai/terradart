// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../opensearchserverless/aws_opensearchserverless_collection.dart';

/// Sensitive field paths for `aws_opensearchserverless_collection`.
const Set<String> _awsOpensearchserverlessCollectionSensitive = <String>{};

/// Exactly one of `id`, `name` on `data.aws_opensearchserverless_collection`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.id(...)`.
sealed class DataOpensearchserverlessCollectionLookup {
  const DataOpensearchserverlessCollectionLookup();

  /// Sets `id`.
  const factory DataOpensearchserverlessCollectionLookup.id(TfArg<String> id) =
      DataOpensearchserverlessCollectionLookupId;

  /// Sets `name`.
  const factory DataOpensearchserverlessCollectionLookup.name(
    TfArg<String> name,
  ) = DataOpensearchserverlessCollectionLookupName;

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

/// The [DataOpensearchserverlessCollectionLookup.id] choice: sets `id`.
final class DataOpensearchserverlessCollectionLookupId
    extends DataOpensearchserverlessCollectionLookup {
  const DataOpensearchserverlessCollectionLookupId(this.id);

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

/// The [DataOpensearchserverlessCollectionLookup.name] choice: sets `name`.
final class DataOpensearchserverlessCollectionLookupName
    extends DataOpensearchserverlessCollectionLookup {
  const DataOpensearchserverlessCollectionLookupName(this.name);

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

/// Factory wrapper for `aws_opensearchserverless_collection`.
final class DataAwsOpensearchserverlessCollection extends Data {
  DataAwsOpensearchserverlessCollection(
    super.localName, {
    required DataOpensearchserverlessCollectionLookup lookup,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...lookup.argMap, 'region': ?region},
       );

  static const String tfType = 'aws_opensearchserverless_collection';

  @override
  Set<String> get sensitiveFields =>
      _awsOpensearchserverlessCollectionSensitive;

  /// A reference to the `aws_opensearchserverless_collection` this data source reads, for
  /// arguments typed `RefTo<AwsOpensearchserverlessCollection>`.
  RefTo<AwsOpensearchserverlessCollection> get ref =>
      refAs<AwsOpensearchserverlessCollection>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `collection_endpoint` attribute.
  TfRef<String> get collectionEndpoint =>
      TfRef.attribute<String>(this, 'collection_endpoint');

  /// Reference to `created_date` attribute.
  TfRef<String> get createdDate =>
      TfRef.attribute<String>(this, 'created_date');

  /// Reference to `dashboard_endpoint` attribute.
  TfRef<String> get dashboardEndpoint =>
      TfRef.attribute<String>(this, 'dashboard_endpoint');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `failure_code` attribute.
  TfRef<String> get failureCode =>
      TfRef.attribute<String>(this, 'failure_code');

  /// Reference to `failure_message` attribute.
  TfRef<String> get failureMessage =>
      TfRef.attribute<String>(this, 'failure_message');

  /// Reference to `kms_key_arn` attribute.
  TfRef<String> get kmsKeyArn => TfRef.attribute<String>(this, 'kms_key_arn');

  /// Reference to `last_modified_date` attribute.
  TfRef<String> get lastModifiedDate =>
      TfRef.attribute<String>(this, 'last_modified_date');

  /// Reference to `standby_replicas` attribute.
  TfRef<String> get standbyReplicas =>
      TfRef.attribute<String>(this, 'standby_replicas');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
