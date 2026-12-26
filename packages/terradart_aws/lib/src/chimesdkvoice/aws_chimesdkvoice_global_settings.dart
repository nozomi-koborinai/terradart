// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../s3/aws_s3_bucket.dart' show AwsS3Bucket;

/// Sensitive field paths for `aws_chimesdkvoice_global_settings`.
const Set<String> _awsChimesdkvoiceGlobalSettingsSensitive = <String>{};

/// Typed helper for the `voice_connector` block of
/// `aws_chimesdkvoice_global_settings` (derived from provider schema).
@immutable
final class ChimesdkvoiceGlobalSettingsVoiceConnector {
  const ChimesdkvoiceGlobalSettingsVoiceConnector({this.cdrBucket});

  final RefTo<AwsS3Bucket>? cdrBucket;

  @internal
  Map<String, Object?> encode() => {
    'cdr_bucket': ?cdrBucket?.encodeAs('id').toTfJson(),
  };
}

/// Factory wrapper for `aws_chimesdkvoice_global_settings`.
final class AwsChimesdkvoiceGlobalSettings extends Resource {
  AwsChimesdkvoiceGlobalSettings(
    super.localName, {
    required ChimesdkvoiceGlobalSettingsVoiceConnector voiceConnector,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'voice_connector': TfArg.literal(voiceConnector.encode())},
       );

  static const String tfType = 'aws_chimesdkvoice_global_settings';

  @override
  Set<String> get sensitiveFields => _awsChimesdkvoiceGlobalSettingsSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsChimesdkvoiceGlobalSettings>`.
  RefTo<AwsChimesdkvoiceGlobalSettings> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');
}
