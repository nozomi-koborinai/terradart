// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../kms/aws_kms_key.dart' show AwsKmsKey;
import '../s3/aws_s3_bucket.dart' show AwsS3Bucket;
import '../sns/aws_sns_topic.dart' show AwsSnsTopic;

/// Sensitive field paths for `aws_config_delivery_channel`.
const Set<String> _awsConfigDeliveryChannelSensitive = <String>{};

/// Typed helper for the `snapshot_delivery_properties` block of
/// `aws_config_delivery_channel` (derived from provider schema).
@immutable
final class ConfigDeliveryChannelSnapshotDeliveryProperties {
  const ConfigDeliveryChannelSnapshotDeliveryProperties({
    this.deliveryFrequency,
  });

  final ConfigDeliveryChannelDeliveryFrequency? deliveryFrequency;

  @internal
  Map<String, Object?> encode() => {
    'delivery_frequency': ?deliveryFrequency?.toTfJson(),
  };
}

/// `delivery_frequency` — derived from the provider schema description.
extension type const ConfigDeliveryChannelDeliveryFrequency._(TfArg<String> _)
    implements TfArg<String> {
  ConfigDeliveryChannelDeliveryFrequency.variable(String name)
    : this._(TfArg.variable(name));
  ConfigDeliveryChannelDeliveryFrequency.expression(String template)
    : this._(TfArg.expression(template));
  const ConfigDeliveryChannelDeliveryFrequency.arg(TfArg<String> arg)
    : this._(arg);

  static const oneHour = ConfigDeliveryChannelDeliveryFrequency._(
    TfArgLiteral('One_Hour'),
  );
  static const threeHours = ConfigDeliveryChannelDeliveryFrequency._(
    TfArgLiteral('Three_Hours'),
  );
  static const sixHours = ConfigDeliveryChannelDeliveryFrequency._(
    TfArgLiteral('Six_Hours'),
  );
  static const twelveHours = ConfigDeliveryChannelDeliveryFrequency._(
    TfArgLiteral('Twelve_Hours'),
  );
  static const twentyfourHours = ConfigDeliveryChannelDeliveryFrequency._(
    TfArgLiteral('TwentyFour_Hours'),
  );

  static const List<ConfigDeliveryChannelDeliveryFrequency> values = [
    oneHour,
    threeHours,
    sixHours,
    twelveHours,
    twentyfourHours,
  ];
}

/// Factory wrapper for `aws_config_delivery_channel`.
final class AwsConfigDeliveryChannel extends Resource {
  AwsConfigDeliveryChannel(
    super.localName, {
    TfArg<String>? name,
    TfArg<String>? region,
    required RefTo<AwsS3Bucket> s3BucketName,
    TfArg<String>? s3KeyPrefix,
    RefTo<AwsKmsKey>? s3KmsKeyArn,
    RefTo<AwsSnsTopic>? snsTopicArn,
    ConfigDeliveryChannelSnapshotDeliveryProperties? snapshotDeliveryProperties,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': ?name,
           'region': ?region,
           's3_bucket_name': s3BucketName.encodeAs('id'),
           's3_key_prefix': ?s3KeyPrefix,
           's3_kms_key_arn': ?s3KmsKeyArn?.encodeAs('arn'),
           'sns_topic_arn': ?snsTopicArn?.encodeAs('arn'),
           if (snapshotDeliveryProperties != null)
             'snapshot_delivery_properties': TfArg.literal(
               snapshotDeliveryProperties.encode(),
             ),
         },
       );

  static const String tfType = 'aws_config_delivery_channel';

  @override
  Set<String> get sensitiveFields => _awsConfigDeliveryChannelSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsConfigDeliveryChannel>`.
  RefTo<AwsConfigDeliveryChannel> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `s3_bucket_name` attribute.
  TfRef<String> get s3BucketName =>
      TfRef.attribute<String>(this, 's3_bucket_name');

  /// Reference to `s3_key_prefix` attribute.
  TfRef<String> get s3KeyPrefix =>
      TfRef.attribute<String>(this, 's3_key_prefix');

  /// Reference to `s3_kms_key_arn` attribute.
  TfRef<String> get s3KmsKeyArn =>
      TfRef.attribute<String>(this, 's3_kms_key_arn');

  /// Reference to `sns_topic_arn` attribute.
  TfRef<String> get snsTopicArn =>
      TfRef.attribute<String>(this, 'sns_topic_arn');
}
