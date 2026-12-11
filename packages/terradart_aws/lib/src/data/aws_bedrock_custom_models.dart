// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_bedrock_custom_models`.
const Set<String> _awsBedrockCustomModelsSensitive = <String>{};

/// Factory wrapper for `aws_bedrock_custom_models`.
final class DataAwsBedrockCustomModels extends Data {
  DataAwsBedrockCustomModels(
    super.localName, {
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {'region': ?region});

  static const String tfType = 'aws_bedrock_custom_models';

  @override
  Set<String> get sensitiveFields => _awsBedrockCustomModelsSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `model_summaries` attribute.
  TfRef<List<Map<String, Object?>>> get modelSummaries =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'model_summaries');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
