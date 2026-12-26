// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../dynamodb/aws_dynamodb_table.dart' show AwsDynamodbTable;
import '../kinesis/aws_kinesis_stream.dart' show AwsKinesisStream;

/// Sensitive field paths for `aws_dynamodb_kinesis_streaming_destination`.
const Set<String> _awsDynamodbKinesisStreamingDestinationSensitive = <String>{};

/// Dynamodb Kinesis Streaming Destination Approximate Creation Date Time enum for `approximate_creation_date_time_precision`.
extension type const DynamodbKinesisStreamingDestinationApproximateCreationDateTimePrecision._(
  TfArg<String> _
)
    implements TfArg<String> {
  DynamodbKinesisStreamingDestinationApproximateCreationDateTimePrecision.variable(
    String name,
  ) : this._(TfArg.variable(name));
  DynamodbKinesisStreamingDestinationApproximateCreationDateTimePrecision.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const DynamodbKinesisStreamingDestinationApproximateCreationDateTimePrecision.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const millisecond =
      DynamodbKinesisStreamingDestinationApproximateCreationDateTimePrecision._(
        TfArgLiteral('MILLISECOND'),
      );
  static const microsecond =
      DynamodbKinesisStreamingDestinationApproximateCreationDateTimePrecision._(
        TfArgLiteral('MICROSECOND'),
      );

  static const List<
    DynamodbKinesisStreamingDestinationApproximateCreationDateTimePrecision
  >
  values = [millisecond, microsecond];
}

/// Factory wrapper for `aws_dynamodb_kinesis_streaming_destination`.
final class AwsDynamodbKinesisStreamingDestination extends Resource {
  AwsDynamodbKinesisStreamingDestination(
    super.localName, {
    DynamodbKinesisStreamingDestinationApproximateCreationDateTimePrecision?
    approximateCreationDateTimePrecision,
    TfArg<String>? region,
    required RefTo<AwsKinesisStream> streamArn,
    required RefTo<AwsDynamodbTable> tableName,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'approximate_creation_date_time_precision':
               ?approximateCreationDateTimePrecision,
           'region': ?region,
           'stream_arn': streamArn.encodeAs('arn'),
           'table_name': tableName.encodeAs('name'),
         },
       );

  static const String tfType = 'aws_dynamodb_kinesis_streaming_destination';

  @override
  Set<String> get sensitiveFields =>
      _awsDynamodbKinesisStreamingDestinationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsDynamodbKinesisStreamingDestination>`.
  RefTo<AwsDynamodbKinesisStreamingDestination> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `approximate_creation_date_time_precision` attribute.
  TfRef<String> get approximateCreationDateTimePrecision =>
      TfRef.attribute<String>(this, 'approximate_creation_date_time_precision');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `stream_arn` attribute.
  TfRef<String> get streamArn => TfRef.attribute<String>(this, 'stream_arn');

  /// Reference to `table_name` attribute.
  TfRef<String> get tableName => TfRef.attribute<String>(this, 'table_name');
}
