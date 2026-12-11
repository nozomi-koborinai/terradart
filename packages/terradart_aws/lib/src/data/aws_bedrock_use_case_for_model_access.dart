// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../bedrock/aws_bedrock_use_case_for_model_access.dart';

/// Sensitive field paths for `aws_bedrock_use_case_for_model_access`.
const Set<String> _awsBedrockUseCaseForModelAccessSensitive = <String>{};

/// Factory wrapper for `aws_bedrock_use_case_for_model_access`.
final class DataAwsBedrockUseCaseForModelAccess extends Data {
  DataAwsBedrockUseCaseForModelAccess(
    super.localName, {
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {});

  static const String tfType = 'aws_bedrock_use_case_for_model_access';

  @override
  Set<String> get sensitiveFields => _awsBedrockUseCaseForModelAccessSensitive;

  /// A reference to the `aws_bedrock_use_case_for_model_access` this data source reads, for
  /// arguments typed `RefTo<AwsBedrockUseCaseForModelAccess>`.
  RefTo<AwsBedrockUseCaseForModelAccess> get ref =>
      refAs<AwsBedrockUseCaseForModelAccess>();

  /// Reference to `form_data` attribute.
  TfRef<String> get formData => TfRef.attribute<String>(this, 'form_data');
}
