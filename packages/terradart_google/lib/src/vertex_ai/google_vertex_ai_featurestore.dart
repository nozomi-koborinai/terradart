// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../kms/google_kms_crypto_key.dart' show GoogleKmsCryptoKey;

/// Sensitive field paths for `google_vertex_ai_featurestore`.
const Set<String> _googleVertexAiFeaturestoreSensitive = <String>{};

/// Typed helper for the `encryption_spec` block of
/// `google_vertex_ai_featurestore` (derived from provider schema).
@immutable
final class VertexAiFeaturestoreEncryptionSpec {
  const VertexAiFeaturestoreEncryptionSpec({required this.kmsKeyName});

  final RefTo<GoogleKmsCryptoKey> kmsKeyName;

  @internal
  Map<String, Object?> encode() => {
    'kms_key_name': kmsKeyName.encodeAs('id').toTfJson(),
  };
}

/// Exactly one of `fixed_node_count`, `scaling` on the `online_serving_config` block of `google_vertex_ai_featurestore`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.fixedNodeCount(...)`.
sealed class VertexAiFeaturestoreOnlineServingConfig {
  const VertexAiFeaturestoreOnlineServingConfig();

  /// Sets `fixed_node_count`.
  const factory VertexAiFeaturestoreOnlineServingConfig.fixedNodeCount(
    TfArg<num> fixedNodeCount,
  ) = VertexAiFeaturestoreOnlineServingConfigFixedNodeCount;

  /// Sets `scaling`.
  const factory VertexAiFeaturestoreOnlineServingConfig.scaling(
    VertexAiFeaturestoreScaling scaling,
  ) = VertexAiFeaturestoreOnlineServingConfigScaling;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [VertexAiFeaturestoreOnlineServingConfig.fixedNodeCount] choice: sets `fixed_node_count`.
final class VertexAiFeaturestoreOnlineServingConfigFixedNodeCount
    extends VertexAiFeaturestoreOnlineServingConfig {
  const VertexAiFeaturestoreOnlineServingConfigFixedNodeCount(
    this.fixedNodeCount,
  );

  final TfArg<num> fixedNodeCount;

  @internal
  @override
  String get blockKey => 'fixed_node_count';

  @internal
  @override
  Map<String, Object?> encode() => {
    'fixed_node_count': fixedNodeCount.toTfJson(),
  };
}

/// The [VertexAiFeaturestoreOnlineServingConfig.scaling] choice: sets `scaling`.
final class VertexAiFeaturestoreOnlineServingConfigScaling
    extends VertexAiFeaturestoreOnlineServingConfig {
  const VertexAiFeaturestoreOnlineServingConfigScaling(this.scaling);

  final VertexAiFeaturestoreScaling scaling;

  @internal
  @override
  String get blockKey => 'scaling';

  @internal
  @override
  Map<String, Object?> encode() => {'scaling': scaling.encode()};
}

/// Typed helper for the `online_serving_config.scaling` block of
/// `google_vertex_ai_featurestore` (derived from provider schema).
@immutable
final class VertexAiFeaturestoreScaling {
  const VertexAiFeaturestoreScaling({
    required this.maxNodeCount,
    required this.minNodeCount,
  });

  final TfArg<num> maxNodeCount;

  final TfArg<num> minNodeCount;

  @internal
  Map<String, Object?> encode() => {
    'max_node_count': maxNodeCount.toTfJson(),
    'min_node_count': minNodeCount.toTfJson(),
  };
}

/// Factory wrapper for `google_vertex_ai_featurestore`.
///
/// A collection of DataItems and Annotations on them.
///
/// Vertex AI **Feature Store** (legacy) — container for entity types and
/// features with optional online serving capacity.
///
/// **Cost:** Cloud Billing Catalog service `C7E2-9256-1C43` bills Feature
/// Store **online serving nodes** while configured (SKU `74D1-6081-582A`
/// **$0.94/h**; alternate online-node SKU `6875-441B-3793` **$1.11/h**;
/// us-central1 optimized online node `565E-845D-9FC2` **$0.3/h**) plus
/// online/offline storage (e.g. online storage `43C6-5652-01F4`
/// **$0.29/GiBy.mo**). Setting [onlineServingConfig] to
/// `.fixedNodeCount(...)` / `.scaling(...)` reserves node capacity until
/// destroy.
/// Too expensive for apply-smoke — factories ship without a quickstart.
///
/// Pair with [GoogleVertexAiFeaturestoreEntitytype] and
/// [GoogleVertexAiFeaturestoreEntitytypeFeature]. Enable
/// `aiplatform.googleapis.com` via [GoogleProjectService] before apply.
///
/// Example:
/// ```dart
/// GoogleVertexAiFeaturestore(
///   'fs',
///   name: TfArg.literal('terradart_fs'),
///   region: TfArg.literal('us-central1'),
///   onlineServingConfig: .fixedNodeCount(TfArg.literal(1)),
/// );
/// ```
final class GoogleVertexAiFeaturestore extends Resource {
  GoogleVertexAiFeaturestore(
    super.localName, {
    TfArg<String>? name,
    TfArg<String>? region,
    VertexAiFeaturestoreOnlineServingConfig? onlineServingConfig,
    VertexAiFeaturestoreEncryptionSpec? encryptionSpec,
    TfArg<Map<String, String>>? labels,
    TfArg<bool>? forceDestroy,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': ?name,
           'region': ?region,
           if (onlineServingConfig != null)
             'online_serving_config': TfArg.literal(
               onlineServingConfig.encode(),
             ),
           if (encryptionSpec != null)
             'encryption_spec': TfArg.literal(encryptionSpec.encode()),
           'labels': ?labels,
           'force_destroy': ?forceDestroy,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_vertex_ai_featurestore';

  @override
  Set<String> get sensitiveFields => _googleVertexAiFeaturestoreSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleVertexAiFeaturestore>`.
  RefTo<GoogleVertexAiFeaturestore> get ref => RefTo.of(this);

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

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `force_destroy` attribute.
  TfRef<bool> get forceDestroy => TfRef.attribute<bool>(this, 'force_destroy');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
