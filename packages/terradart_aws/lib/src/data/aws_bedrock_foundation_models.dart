// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_bedrock_foundation_models`.
const Set<String> _awsBedrockFoundationModelsSensitive = <String>{};

/// Data Bedrock Foundation Models By Customization enum for `by_customization_type`.
extension type const DataBedrockFoundationModelsByCustomizationType._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataBedrockFoundationModelsByCustomizationType.variable(String name)
    : this._(TfArg.variable(name));
  DataBedrockFoundationModelsByCustomizationType.expression(String template)
    : this._(TfArg.expression(template));
  const DataBedrockFoundationModelsByCustomizationType.arg(TfArg<String> arg)
    : this._(arg);

  static const fineTuning = DataBedrockFoundationModelsByCustomizationType._(
    TfArgLiteral('FINE_TUNING'),
  );
  static const continuedPreTraining =
      DataBedrockFoundationModelsByCustomizationType._(
        TfArgLiteral('CONTINUED_PRE_TRAINING'),
      );
  static const distillation = DataBedrockFoundationModelsByCustomizationType._(
    TfArgLiteral('DISTILLATION'),
  );

  static const List<DataBedrockFoundationModelsByCustomizationType> values = [
    fineTuning,
    continuedPreTraining,
    distillation,
  ];
}

/// Data Bedrock Foundation Models By Inference enum for `by_inference_type`.
extension type const DataBedrockFoundationModelsByInferenceType._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataBedrockFoundationModelsByInferenceType.variable(String name)
    : this._(TfArg.variable(name));
  DataBedrockFoundationModelsByInferenceType.expression(String template)
    : this._(TfArg.expression(template));
  const DataBedrockFoundationModelsByInferenceType.arg(TfArg<String> arg)
    : this._(arg);

  static const onDemand = DataBedrockFoundationModelsByInferenceType._(
    TfArgLiteral('ON_DEMAND'),
  );
  static const provisioned = DataBedrockFoundationModelsByInferenceType._(
    TfArgLiteral('PROVISIONED'),
  );

  static const List<DataBedrockFoundationModelsByInferenceType> values = [
    onDemand,
    provisioned,
  ];
}

/// Data Bedrock Foundation Models By Output enum for `by_output_modality`.
extension type const DataBedrockFoundationModelsByOutputModality._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataBedrockFoundationModelsByOutputModality.variable(String name)
    : this._(TfArg.variable(name));
  DataBedrockFoundationModelsByOutputModality.expression(String template)
    : this._(TfArg.expression(template));
  const DataBedrockFoundationModelsByOutputModality.arg(TfArg<String> arg)
    : this._(arg);

  static const text = DataBedrockFoundationModelsByOutputModality._(
    TfArgLiteral('TEXT'),
  );
  static const image = DataBedrockFoundationModelsByOutputModality._(
    TfArgLiteral('IMAGE'),
  );
  static const embedding = DataBedrockFoundationModelsByOutputModality._(
    TfArgLiteral('EMBEDDING'),
  );

  static const List<DataBedrockFoundationModelsByOutputModality> values = [
    text,
    image,
    embedding,
  ];
}

/// Factory wrapper for `aws_bedrock_foundation_models`.
final class DataAwsBedrockFoundationModels extends Data {
  DataAwsBedrockFoundationModels(
    super.localName, {
    DataBedrockFoundationModelsByCustomizationType? byCustomizationType,
    DataBedrockFoundationModelsByInferenceType? byInferenceType,
    DataBedrockFoundationModelsByOutputModality? byOutputModality,
    TfArg<String>? byProvider,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'by_customization_type': ?byCustomizationType,
           'by_inference_type': ?byInferenceType,
           'by_output_modality': ?byOutputModality,
           'by_provider': ?byProvider,
           'region': ?region,
         },
       );

  static const String tfType = 'aws_bedrock_foundation_models';

  @override
  Set<String> get sensitiveFields => _awsBedrockFoundationModelsSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `model_summaries` attribute.
  TfRef<List<Map<String, Object?>>> get modelSummaries =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'model_summaries');

  /// Reference to `by_customization_type` attribute.
  TfRef<String> get byCustomizationType =>
      TfRef.attribute<String>(this, 'by_customization_type');

  /// Reference to `by_inference_type` attribute.
  TfRef<String> get byInferenceType =>
      TfRef.attribute<String>(this, 'by_inference_type');

  /// Reference to `by_output_modality` attribute.
  TfRef<String> get byOutputModality =>
      TfRef.attribute<String>(this, 'by_output_modality');

  /// Reference to `by_provider` attribute.
  TfRef<String> get byProvider => TfRef.attribute<String>(this, 'by_provider');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
