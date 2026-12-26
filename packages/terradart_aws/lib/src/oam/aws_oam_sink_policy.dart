// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../oam/aws_oam_sink.dart' show AwsOamSink;

/// Sensitive field paths for `aws_oam_sink_policy`.
const Set<String> _awsOamSinkPolicySensitive = <String>{};

/// Factory wrapper for `aws_oam_sink_policy`.
final class AwsOamSinkPolicy extends Resource {
  AwsOamSinkPolicy(
    super.localName, {
    required TfArg<String> policy,
    TfArg<String>? region,
    required RefTo<AwsOamSink> sinkIdentifier,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'policy': policy,
           'region': ?region,
           'sink_identifier': sinkIdentifier.encodeAs('arn'),
         },
       );

  static const String tfType = 'aws_oam_sink_policy';

  @override
  Set<String> get sensitiveFields => _awsOamSinkPolicySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsOamSinkPolicy>`.
  RefTo<AwsOamSinkPolicy> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `sink_id` attribute.
  TfRef<String> get sinkId => TfRef.attribute<String>(this, 'sink_id');

  /// Reference to `policy` attribute.
  TfRef<String> get policy => TfRef.attribute<String>(this, 'policy');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `sink_identifier` attribute.
  TfRef<String> get sinkIdentifier =>
      TfRef.attribute<String>(this, 'sink_identifier');
}
