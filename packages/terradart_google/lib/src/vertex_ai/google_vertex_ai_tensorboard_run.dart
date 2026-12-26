// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../vertex_ai/google_vertex_ai_tensorboard_experiment.dart'
    show GoogleVertexAiTensorboardExperiment;

/// Sensitive field paths for `google_vertex_ai_tensorboard_run`.
const Set<String> _googleVertexAiTensorboardRunSensitive = <String>{};

/// Factory wrapper for `google_vertex_ai_tensorboard_run`.
///
/// A TensorboardRun is a single execution of a training job.
///
///
/// **Gotcha:** `tensorboard` is embedded as a single URL path segment
/// (`…/tensorboards/{tensorboard}/experiments`), so pass the Tensorboard's
/// **short numeric ID** — the trailing segment of its `name` — not the full
/// resource name (a full path doubles the URL and the API returns 404).
/// From a managed instance: `element(split("/", <tensorboard>.name), 5)`.
final class GoogleVertexAiTensorboardRun extends Resource {
  GoogleVertexAiTensorboardRun(
    super.localName, {
    required TfArg<String> tensorboardRunId,
    required RefTo<GoogleVertexAiTensorboardExperiment> experiment,
    required TfArg<String> tensorboard,
    required TfArg<String> location,
    required TfArg<String> displayName,
    TfArg<String>? description,
    TfArg<Map<String, String>>? labels,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'tensorboard_run_id': tensorboardRunId,
           'experiment': experiment.encodeAs('tensorboard_experiment_id'),
           'tensorboard': tensorboard,
           'location': location,
           'display_name': displayName,
           'description': ?description,
           'labels': ?labels,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_vertex_ai_tensorboard_run';

  @override
  Set<String> get sensitiveFields => _googleVertexAiTensorboardRunSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleVertexAiTensorboardRun>`.
  RefTo<GoogleVertexAiTensorboardRun> get ref => RefTo.of(this);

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

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `display_name` attribute.
  TfRef<String> get displayName =>
      TfRef.attribute<String>(this, 'display_name');

  /// Reference to `experiment` attribute.
  TfRef<String> get experiment => TfRef.attribute<String>(this, 'experiment');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `tensorboard` attribute.
  TfRef<String> get tensorboard => TfRef.attribute<String>(this, 'tensorboard');

  /// Reference to `tensorboard_run_id` attribute.
  TfRef<String> get tensorboardRunId =>
      TfRef.attribute<String>(this, 'tensorboard_run_id');
}
