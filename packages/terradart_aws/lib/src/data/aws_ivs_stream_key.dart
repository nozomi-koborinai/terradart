// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ivs/aws_ivs_channel.dart' show AwsIvsChannel;

/// Sensitive field paths for `aws_ivs_stream_key`.
const Set<String> _awsIvsStreamKeySensitive = <String>{};

/// Factory wrapper for `aws_ivs_stream_key`.
final class DataAwsIvsStreamKey extends Data {
  DataAwsIvsStreamKey(
    super.localName, {
    required RefTo<AwsIvsChannel> channelArn,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'channel_arn': channelArn.encodeAs('arn'),
           'region': ?region,
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_ivs_stream_key';

  @override
  Set<String> get sensitiveFields => _awsIvsStreamKeySensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `value` attribute.
  TfRef<String> get value => TfRef.attribute<String>(this, 'value');

  /// Reference to `channel_arn` attribute.
  TfRef<String> get channelArn => TfRef.attribute<String>(this, 'channel_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
