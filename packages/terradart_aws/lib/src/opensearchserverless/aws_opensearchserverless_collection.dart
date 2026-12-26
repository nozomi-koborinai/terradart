// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../opensearchserverless/aws_opensearchserverless_collection_group.dart'
    show AwsOpensearchserverlessCollectionGroup;

/// Sensitive field paths for `aws_opensearchserverless_collection`.
const Set<String> _awsOpensearchserverlessCollectionSensitive = <String>{};

/// Opensearchserverless Collection Standby enum for `standby_replicas`.
extension type const OpensearchserverlessCollectionStandbyReplicas._(
  TfArg<String> _
)
    implements TfArg<String> {
  OpensearchserverlessCollectionStandbyReplicas.variable(String name)
    : this._(TfArg.variable(name));
  OpensearchserverlessCollectionStandbyReplicas.expression(String template)
    : this._(TfArg.expression(template));
  const OpensearchserverlessCollectionStandbyReplicas.arg(TfArg<String> arg)
    : this._(arg);

  static const enabled = OpensearchserverlessCollectionStandbyReplicas._(
    TfArgLiteral('ENABLED'),
  );
  static const disabled = OpensearchserverlessCollectionStandbyReplicas._(
    TfArgLiteral('DISABLED'),
  );

  static const List<OpensearchserverlessCollectionStandbyReplicas> values = [
    enabled,
    disabled,
  ];
}

/// Opensearchserverless Collection enum for `type`.
extension type const OpensearchserverlessCollectionType._(TfArg<String> _)
    implements TfArg<String> {
  OpensearchserverlessCollectionType.variable(String name)
    : this._(TfArg.variable(name));
  OpensearchserverlessCollectionType.expression(String template)
    : this._(TfArg.expression(template));
  const OpensearchserverlessCollectionType.arg(TfArg<String> arg) : this._(arg);

  static const search = OpensearchserverlessCollectionType._(
    TfArgLiteral('SEARCH'),
  );
  static const timeseries = OpensearchserverlessCollectionType._(
    TfArgLiteral('TIMESERIES'),
  );
  static const vectorsearch = OpensearchserverlessCollectionType._(
    TfArgLiteral('VECTORSEARCH'),
  );

  static const List<OpensearchserverlessCollectionType> values = [
    search,
    timeseries,
    vectorsearch,
  ];
}

/// Factory wrapper for `aws_opensearchserverless_collection`.
final class AwsOpensearchserverlessCollection extends Resource {
  AwsOpensearchserverlessCollection(
    super.localName, {
    RefTo<AwsOpensearchserverlessCollectionGroup>? collectionGroupName,
    TfArg<String>? description,
    TfArg<List<Map<String, Object?>>>? encryptionConfig,
    required TfArg<String> name,
    TfArg<String>? region,
    OpensearchserverlessCollectionStandbyReplicas? standbyReplicas,
    TfArg<Map<String, String>>? tags,
    OpensearchserverlessCollectionType? type,
    TfArg<List<Map<String, Object?>>>? vectorOptions,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'collection_group_name': ?collectionGroupName?.encodeAs('name'),
           'description': ?description,
           'encryption_config': ?encryptionConfig,
           'name': name,
           'region': ?region,
           'standby_replicas': ?standbyReplicas,
           'tags': ?tags,
           'type': ?type,
           'vector_options': ?vectorOptions,
         },
       );

  static const String tfType = 'aws_opensearchserverless_collection';

  @override
  Set<String> get sensitiveFields =>
      _awsOpensearchserverlessCollectionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsOpensearchserverlessCollection>`.
  RefTo<AwsOpensearchserverlessCollection> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `collection_endpoint` attribute.
  TfRef<String> get collectionEndpoint =>
      TfRef.attribute<String>(this, 'collection_endpoint');

  /// Reference to `dashboard_endpoint` attribute.
  TfRef<String> get dashboardEndpoint =>
      TfRef.attribute<String>(this, 'dashboard_endpoint');

  /// Reference to `kms_key_arn` attribute.
  TfRef<String> get kmsKeyArn => TfRef.attribute<String>(this, 'kms_key_arn');

  /// Reference to `tags_all` attribute.
  TfRef<Map<String, String>> get tagsAll =>
      TfRef.attribute<Map<String, String>>(this, 'tags_all');

  /// Reference to `collection_group_name` attribute.
  TfRef<String> get collectionGroupName =>
      TfRef.attribute<String>(this, 'collection_group_name');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `encryption_config` attribute.
  TfRef<List<Map<String, Object?>>> get encryptionConfig =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'encryption_config');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `standby_replicas` attribute.
  TfRef<String> get standbyReplicas =>
      TfRef.attribute<String>(this, 'standby_replicas');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');

  /// Reference to `vector_options` attribute.
  TfRef<List<Map<String, Object?>>> get vectorOptions =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'vector_options');
}
