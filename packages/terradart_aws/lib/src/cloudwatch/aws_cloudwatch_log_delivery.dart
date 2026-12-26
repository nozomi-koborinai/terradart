// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../cloudwatch/aws_cloudwatch_log_delivery_destination.dart'
    show AwsCloudwatchLogDeliveryDestination;
import '../cloudwatch/aws_cloudwatch_log_delivery_source.dart'
    show AwsCloudwatchLogDeliverySource;

/// Sensitive field paths for `aws_cloudwatch_log_delivery`.
const Set<String> _awsCloudwatchLogDeliverySensitive = <String>{};

/// Factory wrapper for `aws_cloudwatch_log_delivery`.
final class AwsCloudwatchLogDelivery extends Resource {
  AwsCloudwatchLogDelivery(
    super.localName, {
    required RefTo<AwsCloudwatchLogDeliveryDestination> deliveryDestinationArn,
    required RefTo<AwsCloudwatchLogDeliverySource> deliverySourceName,
    TfArg<String>? fieldDelimiter,
    TfArg<List<String>>? recordFields,
    TfArg<String>? region,
    TfArg<List<Map<String, Object?>>>? s3DeliveryConfiguration,
    TfArg<Map<String, String>>? tags,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'delivery_destination_arn': deliveryDestinationArn.encodeAs('arn'),
           'delivery_source_name': deliverySourceName.encodeAs('name'),
           'field_delimiter': ?fieldDelimiter,
           'record_fields': ?recordFields,
           'region': ?region,
           's3_delivery_configuration': ?s3DeliveryConfiguration,
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_cloudwatch_log_delivery';

  @override
  Set<String> get sensitiveFields => _awsCloudwatchLogDeliverySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsCloudwatchLogDelivery>`.
  RefTo<AwsCloudwatchLogDelivery> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `tags_all` attribute.
  TfRef<Map<String, String>> get tagsAll =>
      TfRef.attribute<Map<String, String>>(this, 'tags_all');

  /// Reference to `delivery_destination_arn` attribute.
  TfRef<String> get deliveryDestinationArn =>
      TfRef.attribute<String>(this, 'delivery_destination_arn');

  /// Reference to `delivery_source_name` attribute.
  TfRef<String> get deliverySourceName =>
      TfRef.attribute<String>(this, 'delivery_source_name');

  /// Reference to `field_delimiter` attribute.
  TfRef<String> get fieldDelimiter =>
      TfRef.attribute<String>(this, 'field_delimiter');

  /// Reference to `record_fields` attribute.
  TfRef<List<String>> get recordFields =>
      TfRef.attribute<List<String>>(this, 'record_fields');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `s3_delivery_configuration` attribute.
  TfRef<List<Map<String, Object?>>> get s3DeliveryConfiguration =>
      TfRef.attribute<List<Map<String, Object?>>>(
        this,
        's3_delivery_configuration',
      );

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
