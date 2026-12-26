// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../bedrock/aws_bedrock_guardrail.dart' show AwsBedrockGuardrail;

/// Sensitive field paths for `aws_bedrock_guardrail_version`.
const Set<String> _awsBedrockGuardrailVersionSensitive = <String>{};

/// Factory wrapper for `aws_bedrock_guardrail_version`.
final class AwsBedrockGuardrailVersion extends Resource {
  AwsBedrockGuardrailVersion(
    super.localName, {
    TfArg<String>? description,
    required RefTo<AwsBedrockGuardrail> guardrailArn,
    TfArg<String>? region,
    TfArg<bool>? skipDestroy,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'description': ?description,
           'guardrail_arn': guardrailArn.encodeAs('guardrail_arn'),
           'region': ?region,
           'skip_destroy': ?skipDestroy,
         },
       );

  static const String tfType = 'aws_bedrock_guardrail_version';

  @override
  Set<String> get sensitiveFields => _awsBedrockGuardrailVersionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsBedrockGuardrailVersion>`.
  RefTo<AwsBedrockGuardrailVersion> get ref => RefTo.of(this);

  /// Reference to `version` attribute.
  TfRef<String> get version => TfRef.attribute<String>(this, 'version');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `guardrail_arn` attribute.
  TfRef<String> get guardrailArn =>
      TfRef.attribute<String>(this, 'guardrail_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `skip_destroy` attribute.
  TfRef<bool> get skipDestroy => TfRef.attribute<bool>(this, 'skip_destroy');
}
