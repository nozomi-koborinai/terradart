// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../iam/aws_iam_role.dart' show AwsIamRole;

/// Sensitive field paths for `aws_bedrock_evaluation_job`.
const Set<String> _awsBedrockEvaluationJobSensitive = <String>{};

/// Bedrock Evaluation Job Application enum for `application_type`.
extension type const BedrockEvaluationJobApplicationType._(TfArg<String> _)
    implements TfArg<String> {
  BedrockEvaluationJobApplicationType.variable(String name)
    : this._(TfArg.variable(name));
  BedrockEvaluationJobApplicationType.expression(String template)
    : this._(TfArg.expression(template));
  const BedrockEvaluationJobApplicationType.arg(TfArg<String> arg)
    : this._(arg);

  static const modelevaluation = BedrockEvaluationJobApplicationType._(
    TfArgLiteral('ModelEvaluation'),
  );
  static const ragevaluation = BedrockEvaluationJobApplicationType._(
    TfArgLiteral('RagEvaluation'),
  );

  static const List<BedrockEvaluationJobApplicationType> values = [
    modelevaluation,
    ragevaluation,
  ];
}

/// Exactly one of `automated`, `human` on the `evaluation_config` block of `aws_bedrock_evaluation_job`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.automated(...)`.
sealed class BedrockEvaluationJobEvaluationConfig {
  const BedrockEvaluationJobEvaluationConfig();

  /// Sets `automated`.
  const factory BedrockEvaluationJobEvaluationConfig.automated(
    BedrockEvaluationJobAutomated automated,
  ) = BedrockEvaluationJobEvaluationConfigAutomated;

  /// Sets `human`.
  const factory BedrockEvaluationJobEvaluationConfig.human(
    BedrockEvaluationJobHuman human,
  ) = BedrockEvaluationJobEvaluationConfigHuman;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [BedrockEvaluationJobEvaluationConfig.automated] choice: sets `automated`.
final class BedrockEvaluationJobEvaluationConfigAutomated
    extends BedrockEvaluationJobEvaluationConfig {
  const BedrockEvaluationJobEvaluationConfigAutomated(this.automated);

  final BedrockEvaluationJobAutomated automated;

  @internal
  @override
  String get blockKey => 'automated';

  @internal
  @override
  Map<String, Object?> encode() => {
    'automated': [automated.encode()],
  };
}

/// The [BedrockEvaluationJobEvaluationConfig.human] choice: sets `human`.
final class BedrockEvaluationJobEvaluationConfigHuman
    extends BedrockEvaluationJobEvaluationConfig {
  const BedrockEvaluationJobEvaluationConfigHuman(this.human);

  final BedrockEvaluationJobHuman human;

  @internal
  @override
  String get blockKey => 'human';

  @internal
  @override
  Map<String, Object?> encode() => {
    'human': [human.encode()],
  };
}

/// Typed helper for the `evaluation_config.automated` block of
/// `aws_bedrock_evaluation_job` (derived from provider schema).
@immutable
final class BedrockEvaluationJobAutomated {
  const BedrockEvaluationJobAutomated({
    this.customMetricConfig,
    required this.datasetMetricConfig,
    this.evaluatorModelConfig,
  });

  final BedrockEvaluationJobCustomMetricConfig? customMetricConfig;

  final List<BedrockEvaluationJobDatasetMetricConfig> datasetMetricConfig;

  final BedrockEvaluationJobEvaluatorModelConfig? evaluatorModelConfig;

  @internal
  Map<String, Object?> encode() => {
    if (customMetricConfig != null)
      'custom_metric_config': [customMetricConfig!.encode()],
    'dataset_metric_config': [for (final e in datasetMetricConfig) e.encode()],
    if (evaluatorModelConfig != null)
      'evaluator_model_config': [evaluatorModelConfig!.encode()],
  };
}

/// Typed helper for the `evaluation_config.automated.custom_metric_config` block of
/// `aws_bedrock_evaluation_job` (derived from provider schema).
@immutable
final class BedrockEvaluationJobCustomMetricConfig {
  const BedrockEvaluationJobCustomMetricConfig({
    required this.customMetric,
    required this.evaluatorModelConfig,
  });

  final List<BedrockEvaluationJobCustomMetricConfigCustomMetric> customMetric;

  final BedrockEvaluationJobEvaluatorModelConfig evaluatorModelConfig;

  @internal
  Map<String, Object?> encode() => {
    'custom_metric': [for (final e in customMetric) e.encode()],
    'evaluator_model_config': [evaluatorModelConfig.encode()],
  };
}

/// Typed helper for the `evaluation_config.automated.custom_metric_config.custom_metric` block of
/// `aws_bedrock_evaluation_job` (derived from provider schema).
@immutable
final class BedrockEvaluationJobCustomMetricConfigCustomMetric {
  const BedrockEvaluationJobCustomMetricConfigCustomMetric({
    required this.customMetricDefinition,
  });

  final BedrockEvaluationJobCustomMetricDefinition customMetricDefinition;

  @internal
  Map<String, Object?> encode() => {
    'custom_metric_definition': [customMetricDefinition.encode()],
  };
}

/// Typed helper for the `evaluation_config.automated.custom_metric_config.custom_metric.custom_metric_definition` block of
/// `aws_bedrock_evaluation_job` (derived from provider schema).
@immutable
final class BedrockEvaluationJobCustomMetricDefinition {
  const BedrockEvaluationJobCustomMetricDefinition({
    required this.instructions,
    required this.name,
    this.ratingScale,
  });

  final TfArg<String> instructions;

  final TfArg<String> name;

  final List<BedrockEvaluationJobRatingScale>? ratingScale;

  @internal
  Map<String, Object?> encode() => {
    'instructions': instructions.toTfJson(),
    'name': name.toTfJson(),
    if (ratingScale != null)
      'rating_scale': [for (final e in ratingScale!) e.encode()],
  };
}

/// Typed helper for the `evaluation_config.automated.custom_metric_config.custom_metric.custom_metric_definition.rating_scale` block of
/// `aws_bedrock_evaluation_job` (derived from provider schema).
@immutable
final class BedrockEvaluationJobRatingScale {
  const BedrockEvaluationJobRatingScale({
    required this.definition,
    required this.value,
  });

  final TfArg<String> definition;

  final BedrockEvaluationJobValue value;

  @internal
  Map<String, Object?> encode() => {
    'definition': definition.toTfJson(),
    'value': [value.encode()],
  };
}

/// Exactly one of `float_value`, `string_value` on the `evaluation_config.automated.custom_metric_config.custom_metric.custom_metric_definition.rating_scale.value` block of `aws_bedrock_evaluation_job`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.floatValue(...)`.
sealed class BedrockEvaluationJobValue {
  const BedrockEvaluationJobValue();

  /// Sets `float_value`.
  const factory BedrockEvaluationJobValue.floatValue(TfArg<num> floatValue) =
      BedrockEvaluationJobFloatValue;

  /// Sets `string_value`.
  const factory BedrockEvaluationJobValue.stringValue(
    TfArg<String> stringValue,
  ) = BedrockEvaluationJobStringValue;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [BedrockEvaluationJobValue.floatValue] choice: sets `float_value`.
final class BedrockEvaluationJobFloatValue extends BedrockEvaluationJobValue {
  const BedrockEvaluationJobFloatValue(this.floatValue);

  final TfArg<num> floatValue;

  @internal
  @override
  String get blockKey => 'float_value';

  @internal
  @override
  Map<String, Object?> encode() => {'float_value': floatValue.toTfJson()};
}

/// The [BedrockEvaluationJobValue.stringValue] choice: sets `string_value`.
final class BedrockEvaluationJobStringValue extends BedrockEvaluationJobValue {
  const BedrockEvaluationJobStringValue(this.stringValue);

  final TfArg<String> stringValue;

  @internal
  @override
  String get blockKey => 'string_value';

  @internal
  @override
  Map<String, Object?> encode() => {'string_value': stringValue.toTfJson()};
}

/// Typed helper for the `evaluation_config.automated.evaluator_model_config` block of
/// `aws_bedrock_evaluation_job` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class BedrockEvaluationJobEvaluatorModelConfig {
  const BedrockEvaluationJobEvaluatorModelConfig({
    required this.bedrockEvaluatorModel,
  });

  final BedrockEvaluationJobBedrockEvaluatorModel bedrockEvaluatorModel;

  @internal
  Map<String, Object?> encode() => {
    'bedrock_evaluator_model': [bedrockEvaluatorModel.encode()],
  };
}

/// Typed helper for the `evaluation_config.automated.evaluator_model_config.bedrock_evaluator_model` block of
/// `aws_bedrock_evaluation_job` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class BedrockEvaluationJobBedrockEvaluatorModel {
  const BedrockEvaluationJobBedrockEvaluatorModel({
    required this.modelIdentifier,
  });

  final TfArg<String> modelIdentifier;

  @internal
  Map<String, Object?> encode() => {
    'model_identifier': modelIdentifier.toTfJson(),
  };
}

/// Typed helper for the `evaluation_config.automated.dataset_metric_config` block of
/// `aws_bedrock_evaluation_job` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class BedrockEvaluationJobDatasetMetricConfig {
  const BedrockEvaluationJobDatasetMetricConfig({
    required this.metricNames,
    required this.taskType,
    required this.dataset,
  });

  final TfArg<List<String>> metricNames;

  final BedrockEvaluationJobTaskType taskType;

  final BedrockEvaluationJobDataset dataset;

  @internal
  Map<String, Object?> encode() => {
    'metric_names': metricNames.toTfJson(),
    'task_type': taskType.toTfJson(),
    'dataset': [dataset.encode()],
  };
}

/// `task_type` — derived from the provider schema description.
extension type const BedrockEvaluationJobTaskType._(TfArg<String> _)
    implements TfArg<String> {
  BedrockEvaluationJobTaskType.variable(String name)
    : this._(TfArg.variable(name));
  BedrockEvaluationJobTaskType.expression(String template)
    : this._(TfArg.expression(template));
  const BedrockEvaluationJobTaskType.arg(TfArg<String> arg) : this._(arg);

  static const summarization = BedrockEvaluationJobTaskType._(
    TfArgLiteral('Summarization'),
  );
  static const classification = BedrockEvaluationJobTaskType._(
    TfArgLiteral('Classification'),
  );
  static const questionandanswer = BedrockEvaluationJobTaskType._(
    TfArgLiteral('QuestionAndAnswer'),
  );
  static const generation = BedrockEvaluationJobTaskType._(
    TfArgLiteral('Generation'),
  );
  static const custom = BedrockEvaluationJobTaskType._(TfArgLiteral('Custom'));

  static const List<BedrockEvaluationJobTaskType> values = [
    summarization,
    classification,
    questionandanswer,
    generation,
    custom,
  ];
}

/// Typed helper for the `evaluation_config.automated.dataset_metric_config.dataset` block of
/// `aws_bedrock_evaluation_job` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class BedrockEvaluationJobDataset {
  const BedrockEvaluationJobDataset({required this.name, this.datasetLocation});

  final TfArg<String> name;

  final BedrockEvaluationJobDatasetLocation? datasetLocation;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    if (datasetLocation != null)
      'dataset_location': [datasetLocation!.encode()],
  };
}

/// Typed helper for the `evaluation_config.automated.dataset_metric_config.dataset.dataset_location` block of
/// `aws_bedrock_evaluation_job` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class BedrockEvaluationJobDatasetLocation {
  const BedrockEvaluationJobDatasetLocation({required this.s3Uri});

  final TfArg<String> s3Uri;

  @internal
  Map<String, Object?> encode() => {'s3_uri': s3Uri.toTfJson()};
}

/// Typed helper for the `evaluation_config.human` block of
/// `aws_bedrock_evaluation_job` (derived from provider schema).
@immutable
final class BedrockEvaluationJobHuman {
  const BedrockEvaluationJobHuman({
    this.customMetric,
    required this.datasetMetricConfig,
    this.humanWorkflowConfig,
  });

  final List<BedrockEvaluationJobCustomMetric>? customMetric;

  final List<BedrockEvaluationJobDatasetMetricConfig> datasetMetricConfig;

  final BedrockEvaluationJobHumanWorkflowConfig? humanWorkflowConfig;

  @internal
  Map<String, Object?> encode() => {
    if (customMetric != null)
      'custom_metric': [for (final e in customMetric!) e.encode()],
    'dataset_metric_config': [for (final e in datasetMetricConfig) e.encode()],
    if (humanWorkflowConfig != null)
      'human_workflow_config': [humanWorkflowConfig!.encode()],
  };
}

/// Typed helper for the `evaluation_config.human.custom_metric` block of
/// `aws_bedrock_evaluation_job` (derived from provider schema).
@immutable
final class BedrockEvaluationJobCustomMetric {
  const BedrockEvaluationJobCustomMetric({
    this.description,
    required this.name,
    required this.ratingMethod,
  });

  final TfArg<String>? description;

  final TfArg<String> name;

  final BedrockEvaluationJobRatingMethod ratingMethod;

  @internal
  Map<String, Object?> encode() => {
    'description': ?description?.toTfJson(),
    'name': name.toTfJson(),
    'rating_method': ratingMethod.toTfJson(),
  };
}

/// `rating_method` — derived from the provider schema description.
extension type const BedrockEvaluationJobRatingMethod._(TfArg<String> _)
    implements TfArg<String> {
  BedrockEvaluationJobRatingMethod.variable(String name)
    : this._(TfArg.variable(name));
  BedrockEvaluationJobRatingMethod.expression(String template)
    : this._(TfArg.expression(template));
  const BedrockEvaluationJobRatingMethod.arg(TfArg<String> arg) : this._(arg);

  static const thumbsupdown = BedrockEvaluationJobRatingMethod._(
    TfArgLiteral('ThumbsUpDown'),
  );
  static const individuallikertscale = BedrockEvaluationJobRatingMethod._(
    TfArgLiteral('IndividualLikertScale'),
  );
  static const comparisonlikertscale = BedrockEvaluationJobRatingMethod._(
    TfArgLiteral('ComparisonLikertScale'),
  );
  static const comparisonchoice = BedrockEvaluationJobRatingMethod._(
    TfArgLiteral('ComparisonChoice'),
  );
  static const comparisonrank = BedrockEvaluationJobRatingMethod._(
    TfArgLiteral('ComparisonRank'),
  );

  static const List<BedrockEvaluationJobRatingMethod> values = [
    thumbsupdown,
    individuallikertscale,
    comparisonlikertscale,
    comparisonchoice,
    comparisonrank,
  ];
}

/// Typed helper for the `evaluation_config.human.human_workflow_config` block of
/// `aws_bedrock_evaluation_job` (derived from provider schema).
@immutable
final class BedrockEvaluationJobHumanWorkflowConfig {
  const BedrockEvaluationJobHumanWorkflowConfig({
    required this.flowDefinitionArn,
    this.instructions,
  });

  final TfArg<String> flowDefinitionArn;

  final TfArg<String>? instructions;

  @internal
  Map<String, Object?> encode() => {
    'flow_definition_arn': flowDefinitionArn.toTfJson(),
    'instructions': ?instructions?.toTfJson(),
  };
}

/// Exactly one of `model`, `rag_config` on the `inference_config` block of `aws_bedrock_evaluation_job`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.model(...)`.
sealed class BedrockEvaluationJobInferenceConfig {
  const BedrockEvaluationJobInferenceConfig();

  /// Sets `model`.
  const factory BedrockEvaluationJobInferenceConfig.model(
    List<BedrockEvaluationJobModel> model,
  ) = BedrockEvaluationJobInferenceConfigModel;

  /// Sets `rag_config`.
  const factory BedrockEvaluationJobInferenceConfig.ragConfig(
    BedrockEvaluationJobRagConfig ragConfig,
  ) = BedrockEvaluationJobInferenceConfigRagConfig;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [BedrockEvaluationJobInferenceConfig.model] choice: sets `model`.
final class BedrockEvaluationJobInferenceConfigModel
    extends BedrockEvaluationJobInferenceConfig {
  const BedrockEvaluationJobInferenceConfigModel(this.model);

  final List<BedrockEvaluationJobModel> model;

  @internal
  @override
  String get blockKey => 'model';

  @internal
  @override
  Map<String, Object?> encode() => {
    'model': [for (final e in model) e.encode()],
  };
}

/// The [BedrockEvaluationJobInferenceConfig.ragConfig] choice: sets `rag_config`.
final class BedrockEvaluationJobInferenceConfigRagConfig
    extends BedrockEvaluationJobInferenceConfig {
  const BedrockEvaluationJobInferenceConfigRagConfig(this.ragConfig);

  final BedrockEvaluationJobRagConfig ragConfig;

  @internal
  @override
  String get blockKey => 'rag_config';

  @internal
  @override
  Map<String, Object?> encode() => {
    'rag_config': [ragConfig.encode()],
  };
}

/// Exactly one of `bedrock_model`, `precomputed_inference_source` on the `inference_config.model` block of `aws_bedrock_evaluation_job`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.bedrockModel(...)`.
sealed class BedrockEvaluationJobModel {
  const BedrockEvaluationJobModel();

  /// Sets `bedrock_model`.
  const factory BedrockEvaluationJobModel.bedrockModel(
    BedrockEvaluationJobBedrockModel bedrockModel,
  ) = BedrockEvaluationJobBedrockModelChoice;

  /// Sets `precomputed_inference_source`.
  const factory BedrockEvaluationJobModel.precomputedInferenceSource(
    BedrockEvaluationJobPrecomputedInferenceSource precomputedInferenceSource,
  ) = BedrockEvaluationJobModelPrecomputedInferenceSource;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [BedrockEvaluationJobModel.bedrockModel] choice: sets `bedrock_model`.
final class BedrockEvaluationJobBedrockModelChoice
    extends BedrockEvaluationJobModel {
  const BedrockEvaluationJobBedrockModelChoice(this.bedrockModel);

  final BedrockEvaluationJobBedrockModel bedrockModel;

  @internal
  @override
  String get blockKey => 'bedrock_model';

  @internal
  @override
  Map<String, Object?> encode() => {
    'bedrock_model': [bedrockModel.encode()],
  };
}

/// The [BedrockEvaluationJobModel.precomputedInferenceSource] choice: sets `precomputed_inference_source`.
final class BedrockEvaluationJobModelPrecomputedInferenceSource
    extends BedrockEvaluationJobModel {
  const BedrockEvaluationJobModelPrecomputedInferenceSource(
    this.precomputedInferenceSource,
  );

  final BedrockEvaluationJobPrecomputedInferenceSource
  precomputedInferenceSource;

  @internal
  @override
  String get blockKey => 'precomputed_inference_source';

  @internal
  @override
  Map<String, Object?> encode() => {
    'precomputed_inference_source': [precomputedInferenceSource.encode()],
  };
}

/// Typed helper for the `inference_config.model.bedrock_model` block of
/// `aws_bedrock_evaluation_job` (derived from provider schema).
@immutable
final class BedrockEvaluationJobBedrockModel {
  const BedrockEvaluationJobBedrockModel({
    this.inferenceParams,
    required this.modelIdentifier,
    this.performanceConfig,
  });

  final TfArg<String>? inferenceParams;

  final TfArg<String> modelIdentifier;

  final BedrockEvaluationJobPerformanceConfig? performanceConfig;

  @internal
  Map<String, Object?> encode() => {
    'inference_params': ?inferenceParams?.toTfJson(),
    'model_identifier': modelIdentifier.toTfJson(),
    if (performanceConfig != null)
      'performance_config': [performanceConfig!.encode()],
  };
}

/// Typed helper for the `inference_config.model.bedrock_model.performance_config` block of
/// `aws_bedrock_evaluation_job` (derived from provider schema).
@immutable
final class BedrockEvaluationJobPerformanceConfig {
  const BedrockEvaluationJobPerformanceConfig({this.latency});

  final BedrockEvaluationJobLatency? latency;

  @internal
  Map<String, Object?> encode() => {'latency': ?latency?.toTfJson()};
}

/// `latency` — derived from the provider schema description.
extension type const BedrockEvaluationJobLatency._(TfArg<String> _)
    implements TfArg<String> {
  BedrockEvaluationJobLatency.variable(String name)
    : this._(TfArg.variable(name));
  BedrockEvaluationJobLatency.expression(String template)
    : this._(TfArg.expression(template));
  const BedrockEvaluationJobLatency.arg(TfArg<String> arg) : this._(arg);

  static const standard = BedrockEvaluationJobLatency._(
    TfArgLiteral('standard'),
  );
  static const optimized = BedrockEvaluationJobLatency._(
    TfArgLiteral('optimized'),
  );

  static const List<BedrockEvaluationJobLatency> values = [standard, optimized];
}

/// Typed helper for the `inference_config.model.precomputed_inference_source` block of
/// `aws_bedrock_evaluation_job` (derived from provider schema).
@immutable
final class BedrockEvaluationJobPrecomputedInferenceSource {
  const BedrockEvaluationJobPrecomputedInferenceSource({
    required this.inferenceSourceIdentifier,
  });

  final TfArg<String> inferenceSourceIdentifier;

  @internal
  Map<String, Object?> encode() => {
    'inference_source_identifier': inferenceSourceIdentifier.toTfJson(),
  };
}

/// Exactly one of `knowledge_base_config`, `precomputed_rag_source_config` on the `inference_config.rag_config` block of `aws_bedrock_evaluation_job`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.knowledgeBaseConfig(...)`.
sealed class BedrockEvaluationJobRagConfig {
  const BedrockEvaluationJobRagConfig();

  /// Sets `knowledge_base_config`.
  const factory BedrockEvaluationJobRagConfig.knowledgeBaseConfig(
    BedrockEvaluationJobKnowledgeBaseConfig knowledgeBaseConfig,
  ) = BedrockEvaluationJobRagConfigKnowledgeBaseConfig;

  /// Sets `precomputed_rag_source_config`.
  const factory BedrockEvaluationJobRagConfig.precomputedRagSourceConfig(
    BedrockEvaluationJobPrecomputedRagSourceConfig precomputedRagSourceConfig,
  ) = BedrockEvaluationJobRagConfigPrecomputedRagSourceConfig;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [BedrockEvaluationJobRagConfig.knowledgeBaseConfig] choice: sets `knowledge_base_config`.
final class BedrockEvaluationJobRagConfigKnowledgeBaseConfig
    extends BedrockEvaluationJobRagConfig {
  const BedrockEvaluationJobRagConfigKnowledgeBaseConfig(
    this.knowledgeBaseConfig,
  );

  final BedrockEvaluationJobKnowledgeBaseConfig knowledgeBaseConfig;

  @internal
  @override
  String get blockKey => 'knowledge_base_config';

  @internal
  @override
  Map<String, Object?> encode() => {
    'knowledge_base_config': [knowledgeBaseConfig.encode()],
  };
}

/// The [BedrockEvaluationJobRagConfig.precomputedRagSourceConfig] choice: sets `precomputed_rag_source_config`.
final class BedrockEvaluationJobRagConfigPrecomputedRagSourceConfig
    extends BedrockEvaluationJobRagConfig {
  const BedrockEvaluationJobRagConfigPrecomputedRagSourceConfig(
    this.precomputedRagSourceConfig,
  );

  final BedrockEvaluationJobPrecomputedRagSourceConfig
  precomputedRagSourceConfig;

  @internal
  @override
  String get blockKey => 'precomputed_rag_source_config';

  @internal
  @override
  Map<String, Object?> encode() => {
    'precomputed_rag_source_config': [precomputedRagSourceConfig.encode()],
  };
}

/// Exactly one of `retrieve_and_generate_config`, `retrieve_config` on the `inference_config.rag_config.knowledge_base_config` block of `aws_bedrock_evaluation_job`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.retrieveAndGenerateConfig(...)`.
sealed class BedrockEvaluationJobKnowledgeBaseConfig {
  const BedrockEvaluationJobKnowledgeBaseConfig();

  /// Sets `retrieve_and_generate_config`.
  const factory BedrockEvaluationJobKnowledgeBaseConfig.retrieveAndGenerateConfig(
    BedrockEvaluationJobRetrieveAndGenerateConfig retrieveAndGenerateConfig,
  ) = BedrockEvaluationJobKnowledgeBaseConfigRetrieveAndGenerateConfig;

  /// Sets `retrieve_config`.
  const factory BedrockEvaluationJobKnowledgeBaseConfig.retrieveConfig(
    BedrockEvaluationJobRetrieveConfig retrieveConfig,
  ) = BedrockEvaluationJobKnowledgeBaseConfigRetrieveConfig;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [BedrockEvaluationJobKnowledgeBaseConfig.retrieveAndGenerateConfig] choice: sets `retrieve_and_generate_config`.
final class BedrockEvaluationJobKnowledgeBaseConfigRetrieveAndGenerateConfig
    extends BedrockEvaluationJobKnowledgeBaseConfig {
  const BedrockEvaluationJobKnowledgeBaseConfigRetrieveAndGenerateConfig(
    this.retrieveAndGenerateConfig,
  );

  final BedrockEvaluationJobRetrieveAndGenerateConfig retrieveAndGenerateConfig;

  @internal
  @override
  String get blockKey => 'retrieve_and_generate_config';

  @internal
  @override
  Map<String, Object?> encode() => {
    'retrieve_and_generate_config': [retrieveAndGenerateConfig.encode()],
  };
}

/// The [BedrockEvaluationJobKnowledgeBaseConfig.retrieveConfig] choice: sets `retrieve_config`.
final class BedrockEvaluationJobKnowledgeBaseConfigRetrieveConfig
    extends BedrockEvaluationJobKnowledgeBaseConfig {
  const BedrockEvaluationJobKnowledgeBaseConfigRetrieveConfig(
    this.retrieveConfig,
  );

  final BedrockEvaluationJobRetrieveConfig retrieveConfig;

  @internal
  @override
  String get blockKey => 'retrieve_config';

  @internal
  @override
  Map<String, Object?> encode() => {
    'retrieve_config': [retrieveConfig.encode()],
  };
}

/// Typed helper for the `inference_config.rag_config.knowledge_base_config.retrieve_and_generate_config` block of
/// `aws_bedrock_evaluation_job` (derived from provider schema).
@immutable
final class BedrockEvaluationJobRetrieveAndGenerateConfig {
  const BedrockEvaluationJobRetrieveAndGenerateConfig({
    required this.knowledgeBaseId,
    required this.modelArn,
    this.retrievalConfiguration,
  });

  final TfArg<String> knowledgeBaseId;

  final TfArg<String> modelArn;

  final BedrockEvaluationJobRetrievalConfiguration? retrievalConfiguration;

  @internal
  Map<String, Object?> encode() => {
    'knowledge_base_id': knowledgeBaseId.toTfJson(),
    'model_arn': modelArn.toTfJson(),
    if (retrievalConfiguration != null)
      'retrieval_configuration': [retrievalConfiguration!.encode()],
  };
}

/// Typed helper for the `inference_config.rag_config.knowledge_base_config.retrieve_and_generate_config.retrieval_configuration` block of
/// `aws_bedrock_evaluation_job` (derived from provider schema).
@immutable
final class BedrockEvaluationJobRetrievalConfiguration {
  const BedrockEvaluationJobRetrievalConfiguration({
    required this.vectorSearchConfiguration,
  });

  final BedrockEvaluationJobVectorSearchConfiguration vectorSearchConfiguration;

  @internal
  Map<String, Object?> encode() => {
    'vector_search_configuration': [vectorSearchConfiguration.encode()],
  };
}

/// Typed helper for the `inference_config.rag_config.knowledge_base_config.retrieve_and_generate_config.retrieval_configuration.vector_search_configuration` block of
/// `aws_bedrock_evaluation_job` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class BedrockEvaluationJobVectorSearchConfiguration {
  const BedrockEvaluationJobVectorSearchConfiguration({this.numberOfResults});

  final TfArg<num>? numberOfResults;

  @internal
  Map<String, Object?> encode() => {
    'number_of_results': ?numberOfResults?.toTfJson(),
  };
}

/// Typed helper for the `inference_config.rag_config.knowledge_base_config.retrieve_config` block of
/// `aws_bedrock_evaluation_job` (derived from provider schema).
@immutable
final class BedrockEvaluationJobRetrieveConfig {
  const BedrockEvaluationJobRetrieveConfig({
    required this.knowledgeBaseId,
    this.knowledgeBaseRetrievalConfiguration,
  });

  final TfArg<String> knowledgeBaseId;

  final BedrockEvaluationJobKnowledgeBaseRetrievalConfiguration?
  knowledgeBaseRetrievalConfiguration;

  @internal
  Map<String, Object?> encode() => {
    'knowledge_base_id': knowledgeBaseId.toTfJson(),
    if (knowledgeBaseRetrievalConfiguration != null)
      'knowledge_base_retrieval_configuration': [
        knowledgeBaseRetrievalConfiguration!.encode(),
      ],
  };
}

/// Typed helper for the `inference_config.rag_config.knowledge_base_config.retrieve_config.knowledge_base_retrieval_configuration` block of
/// `aws_bedrock_evaluation_job` (derived from provider schema).
@immutable
final class BedrockEvaluationJobKnowledgeBaseRetrievalConfiguration {
  const BedrockEvaluationJobKnowledgeBaseRetrievalConfiguration({
    required this.vectorSearchConfiguration,
  });

  final BedrockEvaluationJobVectorSearchConfiguration vectorSearchConfiguration;

  @internal
  Map<String, Object?> encode() => {
    'vector_search_configuration': [vectorSearchConfiguration.encode()],
  };
}

/// Exactly one of `retrieve_and_generate_source_config`, `retrieve_source_config` on the `inference_config.rag_config.precomputed_rag_source_config` block of `aws_bedrock_evaluation_job`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.retrieveAndGenerateSourceConfig(...)`.
sealed class BedrockEvaluationJobPrecomputedRagSourceConfig {
  const BedrockEvaluationJobPrecomputedRagSourceConfig();

  /// Sets `retrieve_and_generate_source_config`.
  const factory BedrockEvaluationJobPrecomputedRagSourceConfig.retrieveAndGenerateSourceConfig(
    BedrockEvaluationJobRetrieveAndGenerateSourceConfig
    retrieveAndGenerateSourceConfig,
  ) = BedrockEvaluationJobPrecomputedRagSourceConfigRetrieveAndGenerateSourceConfig;

  /// Sets `retrieve_source_config`.
  const factory BedrockEvaluationJobPrecomputedRagSourceConfig.retrieveSourceConfig(
    BedrockEvaluationJobRetrieveSourceConfig retrieveSourceConfig,
  ) = BedrockEvaluationJobPrecomputedRagSourceConfigRetrieveSourceConfig;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [BedrockEvaluationJobPrecomputedRagSourceConfig.retrieveAndGenerateSourceConfig] choice: sets `retrieve_and_generate_source_config`.
final class BedrockEvaluationJobPrecomputedRagSourceConfigRetrieveAndGenerateSourceConfig
    extends BedrockEvaluationJobPrecomputedRagSourceConfig {
  const BedrockEvaluationJobPrecomputedRagSourceConfigRetrieveAndGenerateSourceConfig(
    this.retrieveAndGenerateSourceConfig,
  );

  final BedrockEvaluationJobRetrieveAndGenerateSourceConfig
  retrieveAndGenerateSourceConfig;

  @internal
  @override
  String get blockKey => 'retrieve_and_generate_source_config';

  @internal
  @override
  Map<String, Object?> encode() => {
    'retrieve_and_generate_source_config': [
      retrieveAndGenerateSourceConfig.encode(),
    ],
  };
}

/// The [BedrockEvaluationJobPrecomputedRagSourceConfig.retrieveSourceConfig] choice: sets `retrieve_source_config`.
final class BedrockEvaluationJobPrecomputedRagSourceConfigRetrieveSourceConfig
    extends BedrockEvaluationJobPrecomputedRagSourceConfig {
  const BedrockEvaluationJobPrecomputedRagSourceConfigRetrieveSourceConfig(
    this.retrieveSourceConfig,
  );

  final BedrockEvaluationJobRetrieveSourceConfig retrieveSourceConfig;

  @internal
  @override
  String get blockKey => 'retrieve_source_config';

  @internal
  @override
  Map<String, Object?> encode() => {
    'retrieve_source_config': [retrieveSourceConfig.encode()],
  };
}

/// Typed helper for the `inference_config.rag_config.precomputed_rag_source_config.retrieve_and_generate_source_config` block of
/// `aws_bedrock_evaluation_job` (derived from provider schema).
@immutable
final class BedrockEvaluationJobRetrieveAndGenerateSourceConfig {
  const BedrockEvaluationJobRetrieveAndGenerateSourceConfig({
    required this.ragSourceIdentifier,
  });

  final TfArg<String> ragSourceIdentifier;

  @internal
  Map<String, Object?> encode() => {
    'rag_source_identifier': ragSourceIdentifier.toTfJson(),
  };
}

/// Typed helper for the `inference_config.rag_config.precomputed_rag_source_config.retrieve_source_config` block of
/// `aws_bedrock_evaluation_job` (derived from provider schema).
@immutable
final class BedrockEvaluationJobRetrieveSourceConfig {
  const BedrockEvaluationJobRetrieveSourceConfig({
    required this.ragSourceIdentifier,
  });

  final TfArg<String> ragSourceIdentifier;

  @internal
  Map<String, Object?> encode() => {
    'rag_source_identifier': ragSourceIdentifier.toTfJson(),
  };
}

/// Typed helper for the `output_data_config` block of
/// `aws_bedrock_evaluation_job` (derived from provider schema).
@immutable
final class BedrockEvaluationJobOutputDataConfig {
  const BedrockEvaluationJobOutputDataConfig({required this.s3Uri});

  final TfArg<String> s3Uri;

  @internal
  Map<String, Object?> encode() => {'s3_uri': s3Uri.toTfJson()};
}

/// Factory wrapper for `aws_bedrock_evaluation_job`.
final class AwsBedrockEvaluationJob extends Resource {
  AwsBedrockEvaluationJob(
    super.localName, {
    BedrockEvaluationJobApplicationType? applicationType,
    TfArg<String>? customerEncryptionKeyId,
    TfArg<String>? jobDescription,
    required TfArg<String> jobName,
    TfArg<String>? region,
    required RefTo<AwsIamRole> roleArn,
    TfArg<bool>? skipDestroy,
    TfArg<Map<String, String>>? tags,
    required BedrockEvaluationJobEvaluationConfig evaluationConfig,
    required BedrockEvaluationJobInferenceConfig inferenceConfig,
    required BedrockEvaluationJobOutputDataConfig outputDataConfig,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'application_type': ?applicationType,
           'customer_encryption_key_id': ?customerEncryptionKeyId,
           'job_description': ?jobDescription,
           'job_name': jobName,
           'region': ?region,
           'role_arn': roleArn.encodeAs('arn'),
           'skip_destroy': ?skipDestroy,
           'tags': ?tags,
           'evaluation_config': TfArg.literal([evaluationConfig.encode()]),
           'inference_config': TfArg.literal([inferenceConfig.encode()]),
           'output_data_config': TfArg.literal([outputDataConfig.encode()]),
         },
       );

  static const String tfType = 'aws_bedrock_evaluation_job';

  @override
  Set<String> get sensitiveFields => _awsBedrockEvaluationJobSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsBedrockEvaluationJob>`.
  RefTo<AwsBedrockEvaluationJob> get ref => RefTo.of(this);

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `failure_messages` attribute.
  TfRef<List<String>> get failureMessages =>
      TfRef.attribute<List<String>>(this, 'failure_messages');

  /// Reference to `job_arn` attribute.
  TfRef<String> get jobArn => TfRef.attribute<String>(this, 'job_arn');

  /// Reference to `job_type` attribute.
  TfRef<String> get jobType => TfRef.attribute<String>(this, 'job_type');

  /// Reference to `last_modified_time` attribute.
  TfRef<String> get lastModifiedTime =>
      TfRef.attribute<String>(this, 'last_modified_time');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `tags_all` attribute.
  TfRef<Map<String, String>> get tagsAll =>
      TfRef.attribute<Map<String, String>>(this, 'tags_all');

  /// Reference to `application_type` attribute.
  TfRef<String> get applicationType =>
      TfRef.attribute<String>(this, 'application_type');

  /// Reference to `customer_encryption_key_id` attribute.
  TfRef<String> get customerEncryptionKeyId =>
      TfRef.attribute<String>(this, 'customer_encryption_key_id');

  /// Reference to `job_description` attribute.
  TfRef<String> get jobDescription =>
      TfRef.attribute<String>(this, 'job_description');

  /// Reference to `job_name` attribute.
  TfRef<String> get jobName => TfRef.attribute<String>(this, 'job_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `role_arn` attribute.
  TfRef<String> get roleArn => TfRef.attribute<String>(this, 'role_arn');

  /// Reference to `skip_destroy` attribute.
  TfRef<bool> get skipDestroy => TfRef.attribute<bool>(this, 'skip_destroy');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
