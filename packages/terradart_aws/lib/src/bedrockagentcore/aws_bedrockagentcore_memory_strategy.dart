// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../bedrockagentcore/aws_bedrockagentcore_memory.dart'
    show AwsBedrockagentcoreMemory;
import '../iam/aws_iam_role.dart' show AwsIamRole;
import '../s3/aws_s3_bucket.dart' show AwsS3Bucket;
import '../sns/aws_sns_topic.dart' show AwsSnsTopic;

/// Sensitive field paths for `aws_bedrockagentcore_memory_strategy`.
const Set<String> _awsBedrockagentcoreMemoryStrategySensitive = <String>{};

/// Bedrockagentcore Memory Strategy enum for `type`.
extension type const BedrockagentcoreMemoryStrategyType._(TfArg<String> _)
    implements TfArg<String> {
  BedrockagentcoreMemoryStrategyType.variable(String name)
    : this._(TfArg.variable(name));
  BedrockagentcoreMemoryStrategyType.expression(String template)
    : this._(TfArg.expression(template));
  const BedrockagentcoreMemoryStrategyType.arg(TfArg<String> arg) : this._(arg);

  static const semantic = BedrockagentcoreMemoryStrategyType._(
    TfArgLiteral('SEMANTIC'),
  );
  static const summarization = BedrockagentcoreMemoryStrategyType._(
    TfArgLiteral('SUMMARIZATION'),
  );
  static const userPreference = BedrockagentcoreMemoryStrategyType._(
    TfArgLiteral('USER_PREFERENCE'),
  );
  static const custom = BedrockagentcoreMemoryStrategyType._(
    TfArgLiteral('CUSTOM'),
  );
  static const episodic = BedrockagentcoreMemoryStrategyType._(
    TfArgLiteral('EPISODIC'),
  );

  static const List<BedrockagentcoreMemoryStrategyType> values = [
    semantic,
    summarization,
    userPreference,
    custom,
    episodic,
  ];
}

/// Typed helper for the `configuration` block of
/// `aws_bedrockagentcore_memory_strategy` (derived from provider schema).
@immutable
final class BedrockagentcoreMemoryStrategyConfiguration {
  const BedrockagentcoreMemoryStrategyConfiguration({
    required this.type,
    this.consolidation,
    this.extraction,
    this.reflection,
    this.selfManagedConfiguration,
  });

  final BedrockagentcoreMemoryStrategyConfigurationType type;

  final List<BedrockagentcoreMemoryStrategyConsolidation>? consolidation;

  final List<BedrockagentcoreMemoryStrategyExtraction>? extraction;

  final List<BedrockagentcoreMemoryStrategyReflection>? reflection;

  final List<BedrockagentcoreMemoryStrategySelfManagedConfiguration>?
  selfManagedConfiguration;

  @internal
  Map<String, Object?> encode() => {
    'type': type.toTfJson(),
    if (consolidation != null)
      'consolidation': [for (final e in consolidation!) e.encode()],
    if (extraction != null)
      'extraction': [for (final e in extraction!) e.encode()],
    if (reflection != null)
      'reflection': [for (final e in reflection!) e.encode()],
    if (selfManagedConfiguration != null)
      'self_managed_configuration': [
        for (final e in selfManagedConfiguration!) e.encode(),
      ],
  };
}

/// `type` — derived from the provider schema description.
extension type const BedrockagentcoreMemoryStrategyConfigurationType._(
  TfArg<String> _
)
    implements TfArg<String> {
  BedrockagentcoreMemoryStrategyConfigurationType.variable(String name)
    : this._(TfArg.variable(name));
  BedrockagentcoreMemoryStrategyConfigurationType.expression(String template)
    : this._(TfArg.expression(template));
  const BedrockagentcoreMemoryStrategyConfigurationType.arg(TfArg<String> arg)
    : this._(arg);

  static const semanticOverride =
      BedrockagentcoreMemoryStrategyConfigurationType._(
        TfArgLiteral('SEMANTIC_OVERRIDE'),
      );
  static const summaryOverride =
      BedrockagentcoreMemoryStrategyConfigurationType._(
        TfArgLiteral('SUMMARY_OVERRIDE'),
      );
  static const userPreferenceOverride =
      BedrockagentcoreMemoryStrategyConfigurationType._(
        TfArgLiteral('USER_PREFERENCE_OVERRIDE'),
      );
  static const selfManaged = BedrockagentcoreMemoryStrategyConfigurationType._(
    TfArgLiteral('SELF_MANAGED'),
  );
  static const episodicOverride =
      BedrockagentcoreMemoryStrategyConfigurationType._(
        TfArgLiteral('EPISODIC_OVERRIDE'),
      );

  static const List<BedrockagentcoreMemoryStrategyConfigurationType> values = [
    semanticOverride,
    summaryOverride,
    userPreferenceOverride,
    selfManaged,
    episodicOverride,
  ];
}

/// Typed helper for the `configuration.consolidation` block of
/// `aws_bedrockagentcore_memory_strategy` (derived from provider schema).
@immutable
final class BedrockagentcoreMemoryStrategyConsolidation {
  const BedrockagentcoreMemoryStrategyConsolidation({
    required this.appendToPrompt,
    required this.modelId,
  });

  final TfArg<String> appendToPrompt;

  final TfArg<String> modelId;

  @internal
  Map<String, Object?> encode() => {
    'append_to_prompt': appendToPrompt.toTfJson(),
    'model_id': modelId.toTfJson(),
  };
}

/// Typed helper for the `configuration.extraction` block of
/// `aws_bedrockagentcore_memory_strategy` (derived from provider schema).
@immutable
final class BedrockagentcoreMemoryStrategyExtraction {
  const BedrockagentcoreMemoryStrategyExtraction({
    required this.appendToPrompt,
    required this.modelId,
  });

  final TfArg<String> appendToPrompt;

  final TfArg<String> modelId;

  @internal
  Map<String, Object?> encode() => {
    'append_to_prompt': appendToPrompt.toTfJson(),
    'model_id': modelId.toTfJson(),
  };
}

/// Typed helper for the `configuration.reflection` block of
/// `aws_bedrockagentcore_memory_strategy` (derived from provider schema).
@immutable
final class BedrockagentcoreMemoryStrategyReflection {
  const BedrockagentcoreMemoryStrategyReflection({
    required this.appendToPrompt,
    required this.modelId,
    required this.namespaceTemplates,
  });

  final TfArg<String> appendToPrompt;

  final TfArg<String> modelId;

  final TfArg<List<String>> namespaceTemplates;

  @internal
  Map<String, Object?> encode() => {
    'append_to_prompt': appendToPrompt.toTfJson(),
    'model_id': modelId.toTfJson(),
    'namespace_templates': namespaceTemplates.toTfJson(),
  };
}

/// Typed helper for the `configuration.self_managed_configuration` block of
/// `aws_bedrockagentcore_memory_strategy` (derived from provider schema).
@immutable
final class BedrockagentcoreMemoryStrategySelfManagedConfiguration {
  const BedrockagentcoreMemoryStrategySelfManagedConfiguration({
    this.historicalContextWindowSize,
    this.invocationConfiguration,
    this.triggerConditions,
  });

  final TfArg<num>? historicalContextWindowSize;

  final List<BedrockagentcoreMemoryStrategyInvocationConfiguration>?
  invocationConfiguration;

  final List<BedrockagentcoreMemoryStrategyTriggerConditions>?
  triggerConditions;

  @internal
  Map<String, Object?> encode() => {
    'historical_context_window_size': ?historicalContextWindowSize?.toTfJson(),
    if (invocationConfiguration != null)
      'invocation_configuration': [
        for (final e in invocationConfiguration!) e.encode(),
      ],
    if (triggerConditions != null)
      'trigger_conditions': [for (final e in triggerConditions!) e.encode()],
  };
}

/// Typed helper for the `configuration.self_managed_configuration.invocation_configuration` block of
/// `aws_bedrockagentcore_memory_strategy` (derived from provider schema).
@immutable
final class BedrockagentcoreMemoryStrategyInvocationConfiguration {
  const BedrockagentcoreMemoryStrategyInvocationConfiguration({
    required this.payloadDeliveryBucketName,
    required this.topicArn,
  });

  final RefTo<AwsS3Bucket> payloadDeliveryBucketName;

  final RefTo<AwsSnsTopic> topicArn;

  @internal
  Map<String, Object?> encode() => {
    'payload_delivery_bucket_name': payloadDeliveryBucketName
        .encodeAs('bucket')
        .toTfJson(),
    'topic_arn': topicArn.encodeAs('arn').toTfJson(),
  };
}

/// Typed helper for the `configuration.self_managed_configuration.trigger_conditions` block of
/// `aws_bedrockagentcore_memory_strategy` (derived from provider schema).
@immutable
final class BedrockagentcoreMemoryStrategyTriggerConditions {
  const BedrockagentcoreMemoryStrategyTriggerConditions({
    this.messageBasedTrigger,
    this.timeBasedTrigger,
    this.tokenBasedTrigger,
  });

  final List<BedrockagentcoreMemoryStrategyMessageBasedTrigger>?
  messageBasedTrigger;

  final List<BedrockagentcoreMemoryStrategyTimeBasedTrigger>? timeBasedTrigger;

  final List<BedrockagentcoreMemoryStrategyTokenBasedTrigger>?
  tokenBasedTrigger;

  @internal
  Map<String, Object?> encode() => {
    if (messageBasedTrigger != null)
      'message_based_trigger': [
        for (final e in messageBasedTrigger!) e.encode(),
      ],
    if (timeBasedTrigger != null)
      'time_based_trigger': [for (final e in timeBasedTrigger!) e.encode()],
    if (tokenBasedTrigger != null)
      'token_based_trigger': [for (final e in tokenBasedTrigger!) e.encode()],
  };
}

/// Typed helper for the `configuration.self_managed_configuration.trigger_conditions.message_based_trigger` block of
/// `aws_bedrockagentcore_memory_strategy` (derived from provider schema).
@immutable
final class BedrockagentcoreMemoryStrategyMessageBasedTrigger {
  const BedrockagentcoreMemoryStrategyMessageBasedTrigger({
    required this.messageCount,
  });

  final TfArg<num> messageCount;

  @internal
  Map<String, Object?> encode() => {'message_count': messageCount.toTfJson()};
}

/// Typed helper for the `configuration.self_managed_configuration.trigger_conditions.time_based_trigger` block of
/// `aws_bedrockagentcore_memory_strategy` (derived from provider schema).
@immutable
final class BedrockagentcoreMemoryStrategyTimeBasedTrigger {
  const BedrockagentcoreMemoryStrategyTimeBasedTrigger({
    required this.idleSessionTimeout,
  });

  final TfArg<num> idleSessionTimeout;

  @internal
  Map<String, Object?> encode() => {
    'idle_session_timeout': idleSessionTimeout.toTfJson(),
  };
}

/// Typed helper for the `configuration.self_managed_configuration.trigger_conditions.token_based_trigger` block of
/// `aws_bedrockagentcore_memory_strategy` (derived from provider schema).
@immutable
final class BedrockagentcoreMemoryStrategyTokenBasedTrigger {
  const BedrockagentcoreMemoryStrategyTokenBasedTrigger({
    required this.tokenCount,
  });

  final TfArg<num> tokenCount;

  @internal
  Map<String, Object?> encode() => {'token_count': tokenCount.toTfJson()};
}

/// Typed helper for the `memory_record_schema` block of
/// `aws_bedrockagentcore_memory_strategy` (derived from provider schema).
@immutable
final class BedrockagentcoreMemoryStrategyMemoryRecordSchema {
  const BedrockagentcoreMemoryStrategyMemoryRecordSchema({this.metadataSchema});

  final List<BedrockagentcoreMemoryStrategyMetadataSchema>? metadataSchema;

  @internal
  Map<String, Object?> encode() => {
    if (metadataSchema != null)
      'metadata_schema': [for (final e in metadataSchema!) e.encode()],
  };
}

/// Typed helper for the `memory_record_schema.metadata_schema` block of
/// `aws_bedrockagentcore_memory_strategy` (derived from provider schema).
@immutable
final class BedrockagentcoreMemoryStrategyMetadataSchema {
  const BedrockagentcoreMemoryStrategyMetadataSchema({
    this.extractionType,
    required this.key,
    this.type,
    this.extractionConfig,
  });

  final BedrockagentcoreMemoryStrategyExtractionType? extractionType;

  final TfArg<String> key;

  final BedrockagentcoreMemoryStrategyMetadataSchemaType? type;

  final List<BedrockagentcoreMemoryStrategyExtractionConfig>? extractionConfig;

  @internal
  Map<String, Object?> encode() => {
    'extraction_type': ?extractionType?.toTfJson(),
    'key': key.toTfJson(),
    'type': ?type?.toTfJson(),
    if (extractionConfig != null)
      'extraction_config': [for (final e in extractionConfig!) e.encode()],
  };
}

/// `extraction_type` — derived from the provider schema description.
extension type const BedrockagentcoreMemoryStrategyExtractionType._(
  TfArg<String> _
)
    implements TfArg<String> {
  BedrockagentcoreMemoryStrategyExtractionType.variable(String name)
    : this._(TfArg.variable(name));
  BedrockagentcoreMemoryStrategyExtractionType.expression(String template)
    : this._(TfArg.expression(template));
  const BedrockagentcoreMemoryStrategyExtractionType.arg(TfArg<String> arg)
    : this._(arg);

  static const llmInferred = BedrockagentcoreMemoryStrategyExtractionType._(
    TfArgLiteral('LLM_INFERRED'),
  );
  static const strictlyConsistent =
      BedrockagentcoreMemoryStrategyExtractionType._(
        TfArgLiteral('STRICTLY_CONSISTENT'),
      );

  static const List<BedrockagentcoreMemoryStrategyExtractionType> values = [
    llmInferred,
    strictlyConsistent,
  ];
}

/// `type` — derived from the provider schema description.
extension type const BedrockagentcoreMemoryStrategyMetadataSchemaType._(
  TfArg<String> _
)
    implements TfArg<String> {
  BedrockagentcoreMemoryStrategyMetadataSchemaType.variable(String name)
    : this._(TfArg.variable(name));
  BedrockagentcoreMemoryStrategyMetadataSchemaType.expression(String template)
    : this._(TfArg.expression(template));
  const BedrockagentcoreMemoryStrategyMetadataSchemaType.arg(TfArg<String> arg)
    : this._(arg);

  static const string = BedrockagentcoreMemoryStrategyMetadataSchemaType._(
    TfArgLiteral('STRING'),
  );
  static const stringlist = BedrockagentcoreMemoryStrategyMetadataSchemaType._(
    TfArgLiteral('STRINGLIST'),
  );
  static const number = BedrockagentcoreMemoryStrategyMetadataSchemaType._(
    TfArgLiteral('NUMBER'),
  );

  static const List<BedrockagentcoreMemoryStrategyMetadataSchemaType> values = [
    string,
    stringlist,
    number,
  ];
}

/// Typed helper for the `memory_record_schema.metadata_schema.extraction_config` block of
/// `aws_bedrockagentcore_memory_strategy` (derived from provider schema).
@immutable
final class BedrockagentcoreMemoryStrategyExtractionConfig {
  const BedrockagentcoreMemoryStrategyExtractionConfig({
    this.llmExtractionConfig,
  });

  final List<BedrockagentcoreMemoryStrategyLlmExtractionConfig>?
  llmExtractionConfig;

  @internal
  Map<String, Object?> encode() => {
    if (llmExtractionConfig != null)
      'llm_extraction_config': [
        for (final e in llmExtractionConfig!) e.encode(),
      ],
  };
}

/// Typed helper for the `memory_record_schema.metadata_schema.extraction_config.llm_extraction_config` block of
/// `aws_bedrockagentcore_memory_strategy` (derived from provider schema).
@immutable
final class BedrockagentcoreMemoryStrategyLlmExtractionConfig {
  const BedrockagentcoreMemoryStrategyLlmExtractionConfig({
    required this.definition,
    this.llmExtractionInstruction,
    this.validation,
  });

  final TfArg<String> definition;

  final TfArg<String>? llmExtractionInstruction;

  final List<BedrockagentcoreMemoryStrategyValidation>? validation;

  @internal
  Map<String, Object?> encode() => {
    'definition': definition.toTfJson(),
    'llm_extraction_instruction': ?llmExtractionInstruction?.toTfJson(),
    if (validation != null)
      'validation': [for (final e in validation!) e.encode()],
  };
}

/// Exactly one of `number_validation`, `string_list_validation`, `string_validation` on the `memory_record_schema.metadata_schema.extraction_config.llm_extraction_config.validation` block of `aws_bedrockagentcore_memory_strategy`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.numberValidation(...)`.
sealed class BedrockagentcoreMemoryStrategyValidation {
  const BedrockagentcoreMemoryStrategyValidation();

  /// Sets `number_validation`.
  const factory BedrockagentcoreMemoryStrategyValidation.numberValidation(
    List<BedrockagentcoreMemoryStrategyNumberValidation> numberValidation,
  ) = BedrockagentcoreMemoryStrategyNumberValidationChoice;

  /// Sets `string_list_validation`.
  const factory BedrockagentcoreMemoryStrategyValidation.stringListValidation(
    List<BedrockagentcoreMemoryStrategyStringListValidation>
    stringListValidation,
  ) = BedrockagentcoreMemoryStrategyStringListValidationChoice;

  /// Sets `string_validation`.
  const factory BedrockagentcoreMemoryStrategyValidation.stringValidation(
    List<BedrockagentcoreMemoryStrategyStringValidation> stringValidation,
  ) = BedrockagentcoreMemoryStrategyStringValidationChoice;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [BedrockagentcoreMemoryStrategyValidation.numberValidation] choice: sets `number_validation`.
final class BedrockagentcoreMemoryStrategyNumberValidationChoice
    extends BedrockagentcoreMemoryStrategyValidation {
  const BedrockagentcoreMemoryStrategyNumberValidationChoice(
    this.numberValidation,
  );

  final List<BedrockagentcoreMemoryStrategyNumberValidation> numberValidation;

  @internal
  @override
  String get blockKey => 'number_validation';

  @internal
  @override
  Map<String, Object?> encode() => {
    'number_validation': [for (final e in numberValidation) e.encode()],
  };
}

/// The [BedrockagentcoreMemoryStrategyValidation.stringListValidation] choice: sets `string_list_validation`.
final class BedrockagentcoreMemoryStrategyStringListValidationChoice
    extends BedrockagentcoreMemoryStrategyValidation {
  const BedrockagentcoreMemoryStrategyStringListValidationChoice(
    this.stringListValidation,
  );

  final List<BedrockagentcoreMemoryStrategyStringListValidation>
  stringListValidation;

  @internal
  @override
  String get blockKey => 'string_list_validation';

  @internal
  @override
  Map<String, Object?> encode() => {
    'string_list_validation': [
      for (final e in stringListValidation) e.encode(),
    ],
  };
}

/// The [BedrockagentcoreMemoryStrategyValidation.stringValidation] choice: sets `string_validation`.
final class BedrockagentcoreMemoryStrategyStringValidationChoice
    extends BedrockagentcoreMemoryStrategyValidation {
  const BedrockagentcoreMemoryStrategyStringValidationChoice(
    this.stringValidation,
  );

  final List<BedrockagentcoreMemoryStrategyStringValidation> stringValidation;

  @internal
  @override
  String get blockKey => 'string_validation';

  @internal
  @override
  Map<String, Object?> encode() => {
    'string_validation': [for (final e in stringValidation) e.encode()],
  };
}

/// Typed helper for the `memory_record_schema.metadata_schema.extraction_config.llm_extraction_config.validation.number_validation` block of
/// `aws_bedrockagentcore_memory_strategy` (derived from provider schema).
@immutable
final class BedrockagentcoreMemoryStrategyNumberValidation {
  const BedrockagentcoreMemoryStrategyNumberValidation({
    this.maxValue,
    this.minValue,
  });

  final TfArg<num>? maxValue;

  final TfArg<num>? minValue;

  @internal
  Map<String, Object?> encode() => {
    'max_value': ?maxValue?.toTfJson(),
    'min_value': ?minValue?.toTfJson(),
  };
}

/// Typed helper for the `memory_record_schema.metadata_schema.extraction_config.llm_extraction_config.validation.string_list_validation` block of
/// `aws_bedrockagentcore_memory_strategy` (derived from provider schema).
@immutable
final class BedrockagentcoreMemoryStrategyStringListValidation {
  const BedrockagentcoreMemoryStrategyStringListValidation({
    this.allowedValues,
    this.maxItems,
  });

  final TfArg<List<String>>? allowedValues;

  final TfArg<num>? maxItems;

  @internal
  Map<String, Object?> encode() => {
    'allowed_values': ?allowedValues?.toTfJson(),
    'max_items': ?maxItems?.toTfJson(),
  };
}

/// Typed helper for the `memory_record_schema.metadata_schema.extraction_config.llm_extraction_config.validation.string_validation` block of
/// `aws_bedrockagentcore_memory_strategy` (derived from provider schema).
@immutable
final class BedrockagentcoreMemoryStrategyStringValidation {
  const BedrockagentcoreMemoryStrategyStringValidation({
    required this.allowedValues,
  });

  final TfArg<List<String>> allowedValues;

  @internal
  Map<String, Object?> encode() => {'allowed_values': allowedValues.toTfJson()};
}

/// Typed helper for the `reflection_configuration` block of
/// `aws_bedrockagentcore_memory_strategy` (derived from provider schema).
@immutable
final class BedrockagentcoreMemoryStrategyReflectionConfiguration {
  const BedrockagentcoreMemoryStrategyReflectionConfiguration({
    required this.namespaceTemplates,
  });

  final TfArg<List<String>> namespaceTemplates;

  @internal
  Map<String, Object?> encode() => {
    'namespace_templates': namespaceTemplates.toTfJson(),
  };
}

/// Factory wrapper for `aws_bedrockagentcore_memory_strategy`.
final class AwsBedrockagentcoreMemoryStrategy extends Resource {
  AwsBedrockagentcoreMemoryStrategy(
    super.localName, {
    TfArg<String>? description,
    RefTo<AwsIamRole>? memoryExecutionRoleArn,
    required RefTo<AwsBedrockagentcoreMemory> memoryId,
    required TfArg<String> name,
    TfArg<List<String>>? namespaceTemplates,
    TfArg<List<String>>? namespaces,
    TfArg<String>? region,
    required BedrockagentcoreMemoryStrategyType type,
    List<BedrockagentcoreMemoryStrategyConfiguration>? configuration,
    List<BedrockagentcoreMemoryStrategyMemoryRecordSchema>? memoryRecordSchema,
    List<BedrockagentcoreMemoryStrategyReflectionConfiguration>?
    reflectionConfiguration,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'description': ?description,
           'memory_execution_role_arn': ?memoryExecutionRoleArn?.encodeAs(
             'arn',
           ),
           'memory_id': memoryId.encodeAs('id'),
           'name': name,
           'namespace_templates': ?namespaceTemplates,
           'namespaces': ?namespaces,
           'region': ?region,
           'type': type,
           if (configuration != null)
             'configuration': TfArg.literal([
               for (final e in configuration) e.encode(),
             ]),
           if (memoryRecordSchema != null)
             'memory_record_schema': TfArg.literal([
               for (final e in memoryRecordSchema) e.encode(),
             ]),
           if (reflectionConfiguration != null)
             'reflection_configuration': TfArg.literal([
               for (final e in reflectionConfiguration) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_bedrockagentcore_memory_strategy';

  @override
  Set<String> get sensitiveFields =>
      _awsBedrockagentcoreMemoryStrategySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsBedrockagentcoreMemoryStrategy>`.
  RefTo<AwsBedrockagentcoreMemoryStrategy> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `memory_strategy_id` attribute.
  TfRef<String> get memoryStrategyId =>
      TfRef.attribute<String>(this, 'memory_strategy_id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `memory_execution_role_arn` attribute.
  TfRef<String> get memoryExecutionRoleArn =>
      TfRef.attribute<String>(this, 'memory_execution_role_arn');

  /// Reference to `memory_id` attribute.
  TfRef<String> get memoryId => TfRef.attribute<String>(this, 'memory_id');

  /// Reference to `namespace_templates` attribute.
  TfRef<List<String>> get namespaceTemplates =>
      TfRef.attribute<List<String>>(this, 'namespace_templates');

  /// Reference to `namespaces` attribute.
  TfRef<List<String>> get namespaces =>
      TfRef.attribute<List<String>>(this, 'namespaces');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');
}
