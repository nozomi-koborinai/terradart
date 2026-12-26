// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../connect/aws_connect_instance.dart' show AwsConnectInstance;

/// Sensitive field paths for `aws_connect_prompt`.
const Set<String> _awsConnectPromptSensitive = <String>{};

/// Factory wrapper for `aws_connect_prompt`.
final class DataAwsConnectPrompt extends Data {
  DataAwsConnectPrompt(
    super.localName, {
    required RefTo<AwsConnectInstance> instanceId,
    required TfArg<String> name,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'instance_id': instanceId.encodeAs('id'),
           'name': name,
           'region': ?region,
         },
       );

  static const String tfType = 'aws_connect_prompt';

  @override
  Set<String> get sensitiveFields => _awsConnectPromptSensitive;

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `prompt_id` attribute.
  TfRef<String> get promptId => TfRef.attribute<String>(this, 'prompt_id');

  /// Reference to `instance_id` attribute.
  TfRef<String> get instanceId => TfRef.attribute<String>(this, 'instance_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
