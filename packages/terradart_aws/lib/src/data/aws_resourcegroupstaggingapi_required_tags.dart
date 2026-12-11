// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_resourcegroupstaggingapi_required_tags`.
const Set<String> _awsResourcegroupstaggingapiRequiredTagsSensitive =
    <String>{};

/// Factory wrapper for `aws_resourcegroupstaggingapi_required_tags`.
final class DataAwsResourcegroupstaggingapiRequiredTags extends Data {
  DataAwsResourcegroupstaggingapiRequiredTags(
    super.localName, {
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {'region': ?region});

  static const String tfType = 'aws_resourcegroupstaggingapi_required_tags';

  @override
  Set<String> get sensitiveFields =>
      _awsResourcegroupstaggingapiRequiredTagsSensitive;

  /// Reference to `required_tags` attribute.
  TfRef<List<Map<String, Object?>>> get requiredTags =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'required_tags');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
