// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../vertex_ai/google_vertex_ai_featurestore.dart'
    show GoogleVertexAiFeaturestore;

/// Sensitive field paths for `google_vertex_ai_featurestore_entitytype`.
const Set<String> _googleVertexAiFeaturestoreEntitytypeSensitive = <String>{};

/// Typed helper for the `monitoring_config` block of
/// `google_vertex_ai_featurestore_entitytype` (derived from provider schema).
@immutable
final class VertexAiFeaturestoreEntitytypeMonitoringConfig {
  const VertexAiFeaturestoreEntitytypeMonitoringConfig({
    this.categoricalThresholdConfig,
    this.importFeaturesAnalysis,
    this.numericalThresholdConfig,
    this.snapshotAnalysis,
  });

  final VertexAiFeaturestoreEntitytypeCategoricalThresholdConfig?
  categoricalThresholdConfig;

  final VertexAiFeaturestoreEntitytypeImportFeaturesAnalysis?
  importFeaturesAnalysis;

  final VertexAiFeaturestoreEntitytypeNumericalThresholdConfig?
  numericalThresholdConfig;

  final VertexAiFeaturestoreEntitytypeSnapshotAnalysis? snapshotAnalysis;

  @internal
  Map<String, Object?> encode() => {
    'categorical_threshold_config': ?categoricalThresholdConfig?.encode(),
    'import_features_analysis': ?importFeaturesAnalysis?.encode(),
    'numerical_threshold_config': ?numericalThresholdConfig?.encode(),
    'snapshot_analysis': ?snapshotAnalysis?.encode(),
  };
}

/// Typed helper for the `monitoring_config.categorical_threshold_config` block of
/// `google_vertex_ai_featurestore_entitytype` (derived from provider schema).
@immutable
final class VertexAiFeaturestoreEntitytypeCategoricalThresholdConfig {
  const VertexAiFeaturestoreEntitytypeCategoricalThresholdConfig({
    required this.value,
  });

  final TfArg<num> value;

  @internal
  Map<String, Object?> encode() => {'value': value.toTfJson()};
}

/// Typed helper for the `monitoring_config.import_features_analysis` block of
/// `google_vertex_ai_featurestore_entitytype` (derived from provider schema).
@immutable
final class VertexAiFeaturestoreEntitytypeImportFeaturesAnalysis {
  const VertexAiFeaturestoreEntitytypeImportFeaturesAnalysis({
    this.anomalyDetectionBaseline,
    this.state,
  });

  final VertexAiFeaturestoreEntitytypeAnomalyDetectionBaseline?
  anomalyDetectionBaseline;

  final VertexAiFeaturestoreEntitytypeState? state;

  @internal
  Map<String, Object?> encode() => {
    'anomaly_detection_baseline': ?anomalyDetectionBaseline?.toTfJson(),
    'state': ?state?.toTfJson(),
  };
}

/// `anomaly_detection_baseline` — derived from the provider schema description.
extension type const VertexAiFeaturestoreEntitytypeAnomalyDetectionBaseline._(
  TfArg<String> _
)
    implements TfArg<String> {
  VertexAiFeaturestoreEntitytypeAnomalyDetectionBaseline.variable(String name)
    : this._(TfArg.variable(name));
  VertexAiFeaturestoreEntitytypeAnomalyDetectionBaseline.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const VertexAiFeaturestoreEntitytypeAnomalyDetectionBaseline.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const latestStats =
      VertexAiFeaturestoreEntitytypeAnomalyDetectionBaseline._(
        TfArgLiteral('LATEST_STATS'),
      );
  static const mostRecentSnapshotStats =
      VertexAiFeaturestoreEntitytypeAnomalyDetectionBaseline._(
        TfArgLiteral('MOST_RECENT_SNAPSHOT_STATS'),
      );
  static const previousImportFeaturesStats =
      VertexAiFeaturestoreEntitytypeAnomalyDetectionBaseline._(
        TfArgLiteral('PREVIOUS_IMPORT_FEATURES_STATS'),
      );

  static const List<VertexAiFeaturestoreEntitytypeAnomalyDetectionBaseline>
  values = [latestStats, mostRecentSnapshotStats, previousImportFeaturesStats];
}

/// `state` — derived from the provider schema description.
extension type const VertexAiFeaturestoreEntitytypeState._(TfArg<String> _)
    implements TfArg<String> {
  VertexAiFeaturestoreEntitytypeState.variable(String name)
    : this._(TfArg.variable(name));
  VertexAiFeaturestoreEntitytypeState.expression(String template)
    : this._(TfArg.expression(template));
  const VertexAiFeaturestoreEntitytypeState.arg(TfArg<String> arg)
    : this._(arg);

  static const defaultCase = VertexAiFeaturestoreEntitytypeState._(
    TfArgLiteral('DEFAULT'),
  );
  static const enabled = VertexAiFeaturestoreEntitytypeState._(
    TfArgLiteral('ENABLED'),
  );
  static const disabled = VertexAiFeaturestoreEntitytypeState._(
    TfArgLiteral('DISABLED'),
  );

  static const List<VertexAiFeaturestoreEntitytypeState> values = [
    defaultCase,
    enabled,
    disabled,
  ];
}

/// Typed helper for the `monitoring_config.numerical_threshold_config` block of
/// `google_vertex_ai_featurestore_entitytype` (derived from provider schema).
@immutable
final class VertexAiFeaturestoreEntitytypeNumericalThresholdConfig {
  const VertexAiFeaturestoreEntitytypeNumericalThresholdConfig({
    required this.value,
  });

  final TfArg<num> value;

  @internal
  Map<String, Object?> encode() => {'value': value.toTfJson()};
}

/// Typed helper for the `monitoring_config.snapshot_analysis` block of
/// `google_vertex_ai_featurestore_entitytype` (derived from provider schema).
@immutable
final class VertexAiFeaturestoreEntitytypeSnapshotAnalysis {
  const VertexAiFeaturestoreEntitytypeSnapshotAnalysis({
    this.disabled,
    this.monitoringIntervalDays,
    this.stalenessDays,
  });

  final TfArg<bool>? disabled;

  final TfArg<num>? monitoringIntervalDays;

  final TfArg<num>? stalenessDays;

  @internal
  Map<String, Object?> encode() => {
    'disabled': ?disabled?.toTfJson(),
    'monitoring_interval_days': ?monitoringIntervalDays?.toTfJson(),
    'staleness_days': ?stalenessDays?.toTfJson(),
  };
}

/// Factory wrapper for `google_vertex_ai_featurestore_entitytype`.
///
/// An entity type is a type of object in a system that needs to be modeled and
/// have stored information about. For example, driver is an entity type, and
/// driver0 is an instance of an entity type driver.
///
/// Vertex AI Feature Store **entity type** — grouping of features under a
/// [GoogleVertexAiFeaturestore].
///
/// **Cost:** Cloud Billing Catalog service `C7E2-9256-1C43` has **no
/// entity-type SKU** after MCP `list_skus` (Feature Store SKUs are store
/// online/offline serving and storage). Billing stays on the parent
/// Featurestore's online serving / storage. Deferred with the never_apply
/// Featurestore Wave (no apply-smoke quickstart).
///
/// Requires [featurestore] (full resource name or id). Enable
/// `aiplatform.googleapis.com` via [GoogleProjectService] before apply.
///
/// Example:
/// ```dart
/// final store = add(GoogleVertexAiFeaturestore('store'));
/// GoogleVertexAiFeaturestoreEntitytype(
///   'user',
///   featurestore: store.ref,
///   name: TfArg.literal('user'),
/// );
/// ```
final class GoogleVertexAiFeaturestoreEntitytype extends Resource {
  GoogleVertexAiFeaturestoreEntitytype(
    super.localName, {
    required RefTo<GoogleVertexAiFeaturestore> featurestore,
    TfArg<String>? name,
    TfArg<String>? description,
    VertexAiFeaturestoreEntitytypeMonitoringConfig? monitoringConfig,
    TfArg<Map<String, String>>? labels,
    TfArg<String>? deletionPolicy,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'featurestore': featurestore.encodeAs('id'),
           'name': ?name,
           'description': ?description,
           if (monitoringConfig != null)
             'monitoring_config': TfArg.literal(monitoringConfig.encode()),
           'labels': ?labels,
           'deletion_policy': ?deletionPolicy,
         },
       );

  static const String tfType = 'google_vertex_ai_featurestore_entitytype';

  @override
  Set<String> get sensitiveFields =>
      _googleVertexAiFeaturestoreEntitytypeSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleVertexAiFeaturestoreEntitytype>`.
  RefTo<GoogleVertexAiFeaturestoreEntitytype> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `featurestore` attribute.
  TfRef<String> get featurestore =>
      TfRef.attribute<String>(this, 'featurestore');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');
}
