// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../guardduty/aws_guardduty_detector.dart' show AwsGuarddutyDetector;
import '../kms/aws_kms_key.dart' show AwsKmsKey;

/// Sensitive field paths for `aws_guardduty_publishing_destination`.
const Set<String> _awsGuarddutyPublishingDestinationSensitive = <String>{};

/// Guardduty Publishing Destination enum for `destination_type`.
extension type const GuarddutyPublishingDestinationType._(TfArg<String> _)
    implements TfArg<String> {
  GuarddutyPublishingDestinationType.variable(String name)
    : this._(TfArg.variable(name));
  GuarddutyPublishingDestinationType.expression(String template)
    : this._(TfArg.expression(template));
  const GuarddutyPublishingDestinationType.arg(TfArg<String> arg) : this._(arg);

  static const s3 = GuarddutyPublishingDestinationType._(TfArgLiteral('S3'));

  static const List<GuarddutyPublishingDestinationType> values = [s3];
}

/// Factory wrapper for `aws_guardduty_publishing_destination`.
final class AwsGuarddutyPublishingDestination extends Resource {
  AwsGuarddutyPublishingDestination(
    super.localName, {
    required TfArg<String> destinationArn,
    GuarddutyPublishingDestinationType? destinationType,
    required RefTo<AwsGuarddutyDetector> detectorId,
    required RefTo<AwsKmsKey> kmsKeyArn,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'destination_arn': destinationArn,
           'destination_type': ?destinationType,
           'detector_id': detectorId.encodeAs('id'),
           'kms_key_arn': kmsKeyArn.encodeAs('arn'),
           'region': ?region,
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_guardduty_publishing_destination';

  @override
  Set<String> get sensitiveFields =>
      _awsGuarddutyPublishingDestinationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsGuarddutyPublishingDestination>`.
  RefTo<AwsGuarddutyPublishingDestination> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `destination_id` attribute.
  TfRef<String> get destinationId =>
      TfRef.attribute<String>(this, 'destination_id');

  /// Reference to `destination_arn` attribute.
  TfRef<String> get destinationArn =>
      TfRef.attribute<String>(this, 'destination_arn');

  /// Reference to `destination_type` attribute.
  TfRef<String> get destinationType =>
      TfRef.attribute<String>(this, 'destination_type');

  /// Reference to `detector_id` attribute.
  TfRef<String> get detectorId => TfRef.attribute<String>(this, 'detector_id');

  /// Reference to `kms_key_arn` attribute.
  TfRef<String> get kmsKeyArn => TfRef.attribute<String>(this, 'kms_key_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
