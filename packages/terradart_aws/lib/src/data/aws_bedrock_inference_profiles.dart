// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_bedrock_inference_profiles`.
const Set<String> _awsBedrockInferenceProfilesSensitive = <String>{};

/// Data Bedrock Inference Profiles enum for `type`.
extension type const DataBedrockInferenceProfilesType._(TfArg<String> _)
    implements TfArg<String> {
  DataBedrockInferenceProfilesType.variable(String name)
    : this._(TfArg.variable(name));
  DataBedrockInferenceProfilesType.expression(String template)
    : this._(TfArg.expression(template));
  const DataBedrockInferenceProfilesType.arg(TfArg<String> arg) : this._(arg);

  static const systemDefined = DataBedrockInferenceProfilesType._(
    TfArgLiteral('SYSTEM_DEFINED'),
  );
  static const application = DataBedrockInferenceProfilesType._(
    TfArgLiteral('APPLICATION'),
  );

  static const List<DataBedrockInferenceProfilesType> values = [
    systemDefined,
    application,
  ];
}

/// Factory wrapper for `aws_bedrock_inference_profiles`.
final class DataAwsBedrockInferenceProfiles extends Data {
  DataAwsBedrockInferenceProfiles(
    super.localName, {
    TfArg<String>? region,
    DataBedrockInferenceProfilesType? type,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {'region': ?region, 'type': ?type});

  static const String tfType = 'aws_bedrock_inference_profiles';

  @override
  Set<String> get sensitiveFields => _awsBedrockInferenceProfilesSensitive;

  /// Reference to `inference_profile_summaries` attribute.
  TfRef<List<Map<String, Object?>>> get inferenceProfileSummaries =>
      TfRef.attribute<List<Map<String, Object?>>>(
        this,
        'inference_profile_summaries',
      );

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');
}
