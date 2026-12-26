// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../vertex_ai/google_vertex_ai_featurestore_entitytype.dart'
    show GoogleVertexAiFeaturestoreEntitytype;

/// Sensitive field paths for `google_vertex_ai_featurestore_entitytype_feature`.
const Set<String> _googleVertexAiFeaturestoreEntitytypeFeatureSensitive =
    <String>{};

/// Vertex Ai Featurestore Entitytype Feature Value enum for `value_type`.
extension type const VertexAiFeaturestoreEntitytypeFeatureValueType._(
  TfArg<String> _
)
    implements TfArg<String> {
  VertexAiFeaturestoreEntitytypeFeatureValueType.variable(String name)
    : this._(TfArg.variable(name));
  VertexAiFeaturestoreEntitytypeFeatureValueType.expression(String template)
    : this._(TfArg.expression(template));
  const VertexAiFeaturestoreEntitytypeFeatureValueType.arg(TfArg<String> arg)
    : this._(arg);

  static const bool = VertexAiFeaturestoreEntitytypeFeatureValueType._(
    TfArgLiteral('BOOL'),
  );
  static const boolArray = VertexAiFeaturestoreEntitytypeFeatureValueType._(
    TfArgLiteral('BOOL_ARRAY'),
  );
  static const double = VertexAiFeaturestoreEntitytypeFeatureValueType._(
    TfArgLiteral('DOUBLE'),
  );
  static const doubleArray = VertexAiFeaturestoreEntitytypeFeatureValueType._(
    TfArgLiteral('DOUBLE_ARRAY'),
  );
  static const int64 = VertexAiFeaturestoreEntitytypeFeatureValueType._(
    TfArgLiteral('INT64'),
  );
  static const int64Array = VertexAiFeaturestoreEntitytypeFeatureValueType._(
    TfArgLiteral('INT64_ARRAY'),
  );
  static const string = VertexAiFeaturestoreEntitytypeFeatureValueType._(
    TfArgLiteral('STRING'),
  );
  static const stringArray = VertexAiFeaturestoreEntitytypeFeatureValueType._(
    TfArgLiteral('STRING_ARRAY'),
  );
  static const bytes = VertexAiFeaturestoreEntitytypeFeatureValueType._(
    TfArgLiteral('BYTES'),
  );
  static const struct = VertexAiFeaturestoreEntitytypeFeatureValueType._(
    TfArgLiteral('STRUCT'),
  );

  static const List<VertexAiFeaturestoreEntitytypeFeatureValueType> values = [
    bool,
    boolArray,
    double,
    doubleArray,
    int64,
    int64Array,
    string,
    stringArray,
    bytes,
    struct,
  ];
}

/// Factory wrapper for `google_vertex_ai_featurestore_entitytype_feature`.
///
/// Feature Metadata information that describes an attribute of an entity type.
/// For example, apple is an entity type, and color is a feature that describes
/// apple.
///
/// Vertex AI Feature Store **feature** under an entity type — typed column
/// definition ([valueType] is immutable).
///
/// **Cost:** Cloud Billing Catalog service `C7E2-9256-1C43` has **no
/// feature SKU** after MCP `list_skus` (Feature Store SKUs are store
/// online/offline serving and storage). Billing stays on the parent
/// Featurestore. Deferred with the never_apply Featurestore Wave (no
/// apply-smoke quickstart).
///
/// Requires [entitytype] and [valueType] (e.g. `INT64`, `STRING`,
/// `DOUBLE`). Enable `aiplatform.googleapis.com` via
/// [GoogleProjectService] before apply.
///
/// Example:
/// ```dart
/// final entity = add(GoogleVertexAiFeaturestoreEntitytype(
///   'entity',
///   featurestore: .literal('projects/p/locations/us-central1/featurestores/fs'),
/// ));
/// GoogleVertexAiFeaturestoreEntitytypeFeature(
///   'age',
///   entitytype: entity.ref,
///   name: TfArg.literal('age'),
///   valueType: .int64,
/// );
/// ```
final class GoogleVertexAiFeaturestoreEntitytypeFeature extends Resource {
  GoogleVertexAiFeaturestoreEntitytypeFeature(
    super.localName, {
    required RefTo<GoogleVertexAiFeaturestoreEntitytype> entitytype,
    TfArg<String>? name,
    required VertexAiFeaturestoreEntitytypeFeatureValueType valueType,
    TfArg<String>? description,
    TfArg<Map<String, String>>? labels,
    TfArg<String>? deletionPolicy,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'entitytype': entitytype.encodeAs('id'),
           'name': ?name,
           'value_type': valueType,
           'description': ?description,
           'labels': ?labels,
           'deletion_policy': ?deletionPolicy,
         },
       );

  static const String tfType =
      'google_vertex_ai_featurestore_entitytype_feature';

  @override
  Set<String> get sensitiveFields =>
      _googleVertexAiFeaturestoreEntitytypeFeatureSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleVertexAiFeaturestoreEntitytypeFeature>`.
  RefTo<GoogleVertexAiFeaturestoreEntitytypeFeature> get ref => RefTo.of(this);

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

  /// Reference to `entitytype` attribute.
  TfRef<String> get entitytype => TfRef.attribute<String>(this, 'entitytype');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `value_type` attribute.
  TfRef<String> get valueType => TfRef.attribute<String>(this, 'value_type');
}
