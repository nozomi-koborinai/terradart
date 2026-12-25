// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../vector/google_vector_search_collection.dart'
    show GoogleVectorSearchCollection;

/// Sensitive field paths for `google_vector_search_index`.
const Set<String> _googleVectorSearchIndexSensitive = <String>{};

/// Vector Search Index Distance enum for `distance_metric`.
extension type const VectorSearchIndexDistanceMetric._(TfArg<String> _)
    implements TfArg<String> {
  VectorSearchIndexDistanceMetric.variable(String name)
    : this._(TfArg.variable(name));
  VectorSearchIndexDistanceMetric.expression(String template)
    : this._(TfArg.expression(template));
  const VectorSearchIndexDistanceMetric.arg(TfArg<String> arg) : this._(arg);

  static const dotProduct = VectorSearchIndexDistanceMetric._(
    TfArgLiteral('DOT_PRODUCT'),
  );
  static const cosineDistance = VectorSearchIndexDistanceMetric._(
    TfArgLiteral('COSINE_DISTANCE'),
  );

  static const List<VectorSearchIndexDistanceMetric> values = [
    dotProduct,
    cosineDistance,
  ];
}

/// Typed helper for the `dedicated_infrastructure` block of
/// `google_vector_search_index` (derived from provider schema).
@immutable
final class VectorSearchIndexDedicatedInfrastructure {
  const VectorSearchIndexDedicatedInfrastructure({
    this.mode,
    this.autoscalingSpec,
  });

  final VectorSearchIndexMode? mode;

  final VectorSearchIndexAutoscalingSpec? autoscalingSpec;

  @internal
  Map<String, Object?> encode() => {
    'mode': ?mode?.toTfJson(),
    'autoscaling_spec': ?autoscalingSpec?.encode(),
  };
}

/// `mode` — derived from the provider schema description.
extension type const VectorSearchIndexMode._(TfArg<String> _)
    implements TfArg<String> {
  VectorSearchIndexMode.variable(String name) : this._(TfArg.variable(name));
  VectorSearchIndexMode.expression(String template)
    : this._(TfArg.expression(template));
  const VectorSearchIndexMode.arg(TfArg<String> arg) : this._(arg);

  static const modeUnspecified = VectorSearchIndexMode._(
    TfArgLiteral('MODE_UNSPECIFIED'),
  );
  static const storageOptimized = VectorSearchIndexMode._(
    TfArgLiteral('STORAGE_OPTIMIZED'),
  );
  static const performanceOptimized = VectorSearchIndexMode._(
    TfArgLiteral('PERFORMANCE_OPTIMIZED'),
  );

  static const List<VectorSearchIndexMode> values = [
    modeUnspecified,
    storageOptimized,
    performanceOptimized,
  ];
}

/// Typed helper for the `dedicated_infrastructure.autoscaling_spec` block of
/// `google_vector_search_index` (derived from provider schema).
@immutable
final class VectorSearchIndexAutoscalingSpec {
  const VectorSearchIndexAutoscalingSpec({
    this.maxReplicaCount,
    this.minReplicaCount,
  });

  final TfArg<num>? maxReplicaCount;

  final TfArg<num>? minReplicaCount;

  @internal
  Map<String, Object?> encode() => {
    'max_replica_count': ?maxReplicaCount?.toTfJson(),
    'min_replica_count': ?minReplicaCount?.toTfJson(),
  };
}

/// Typed helper for the `dense_scann` block of
/// `google_vector_search_index` (derived from provider schema).
@immutable
final class VectorSearchIndexDenseScann {
  const VectorSearchIndexDenseScann({this.featureNormType});

  final VectorSearchIndexFeatureNormType? featureNormType;

  @internal
  Map<String, Object?> encode() => {
    'feature_norm_type': ?featureNormType?.toTfJson(),
  };
}

/// `feature_norm_type` — derived from the provider schema description.
extension type const VectorSearchIndexFeatureNormType._(TfArg<String> _)
    implements TfArg<String> {
  VectorSearchIndexFeatureNormType.variable(String name)
    : this._(TfArg.variable(name));
  VectorSearchIndexFeatureNormType.expression(String template)
    : this._(TfArg.expression(template));
  const VectorSearchIndexFeatureNormType.arg(TfArg<String> arg) : this._(arg);

  static const featureNormTypeUnspecified = VectorSearchIndexFeatureNormType._(
    TfArgLiteral('FEATURE_NORM_TYPE_UNSPECIFIED'),
  );
  static const none = VectorSearchIndexFeatureNormType._(TfArgLiteral('NONE'));
  static const unitL2Norm = VectorSearchIndexFeatureNormType._(
    TfArgLiteral('UNIT_L2_NORM'),
  );

  static const List<VectorSearchIndexFeatureNormType> values = [
    featureNormTypeUnspecified,
    none,
    unitL2Norm,
  ];
}

/// Factory wrapper for `google_vector_search_index`.
///
/// An Index defines an approximate nearest-neighbor search structure over a
/// field of a Vector Search Collection.
///

/// Vector Search 2.0 **index** — approximate nearest-neighbor structure over
/// one [GoogleVectorSearchCollection] vector field.
///
/// When [dedicatedInfrastructure] is omitted, the API defaults to
/// `PERFORMANCE_OPTIMIZED` with `min_replica_count=2` /
/// `max_replica_count=2`, which bills Vector Search V2 capacity units by
/// the hour. Prefer creating the collection first (and ingesting data)
/// before attaching an index in production workflows.
///
/// Enable `vectorsearch.googleapis.com` via [GoogleProjectService] before
/// apply.
final class GoogleVectorSearchIndex extends Resource {
  GoogleVectorSearchIndex(
    super.localName, {
    required TfArg<String> location,
    required RefTo<GoogleVectorSearchCollection> collectionId,
    required TfArg<String> indexId,
    required TfArg<String> indexField,
    TfArg<String>? displayName,
    TfArg<String>? description,
    VectorSearchIndexDistanceMetric? distanceMetric,
    TfArg<List<String>>? filterFields,
    TfArg<List<String>>? storeFields,
    VectorSearchIndexDenseScann? denseScann,
    VectorSearchIndexDedicatedInfrastructure? dedicatedInfrastructure,
    TfArg<Map<String, String>>? labels,
    TfArg<bool>? skipWait,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'location': location,
           'collection_id': collectionId.encodeAs('collection_id'),
           'index_id': indexId,
           'index_field': indexField,
           'display_name': ?displayName,
           'description': ?description,
           'distance_metric': ?distanceMetric,
           'filter_fields': ?filterFields,
           'store_fields': ?storeFields,
           if (denseScann != null)
             'dense_scann': TfArg.literal(denseScann.encode()),
           if (dedicatedInfrastructure != null)
             'dedicated_infrastructure': TfArg.literal(
               dedicatedInfrastructure.encode(),
             ),
           'labels': ?labels,
           'skip_wait': ?skipWait,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_vector_search_index';

  @override
  Set<String> get sensitiveFields => _googleVectorSearchIndexSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleVectorSearchIndex>`.
  RefTo<GoogleVectorSearchIndex> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `collection_id` attribute.
  TfRef<String> get collectionId =>
      TfRef.attribute<String>(this, 'collection_id');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `display_name` attribute.
  TfRef<String> get displayName =>
      TfRef.attribute<String>(this, 'display_name');

  /// Reference to `distance_metric` attribute.
  TfRef<String> get distanceMetric =>
      TfRef.attribute<String>(this, 'distance_metric');

  /// Reference to `filter_fields` attribute.
  TfRef<List<String>> get filterFields =>
      TfRef.attribute<List<String>>(this, 'filter_fields');

  /// Reference to `index_field` attribute.
  TfRef<String> get indexField => TfRef.attribute<String>(this, 'index_field');

  /// Reference to `index_id` attribute.
  TfRef<String> get indexId => TfRef.attribute<String>(this, 'index_id');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `skip_wait` attribute.
  TfRef<bool> get skipWait => TfRef.attribute<bool>(this, 'skip_wait');

  /// Reference to `store_fields` attribute.
  TfRef<List<String>> get storeFields =>
      TfRef.attribute<List<String>>(this, 'store_fields');
}
