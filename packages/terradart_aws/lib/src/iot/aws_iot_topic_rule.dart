// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../cloudwatch/aws_cloudwatch_log_group.dart' show AwsCloudwatchLogGroup;
import '../iam/aws_iam_role.dart' show AwsIamRole;
import '../lambda/aws_lambda_function.dart' show AwsLambdaFunction;
import '../s3/aws_s3_bucket.dart' show AwsS3Bucket;
import '../sns/aws_sns_topic.dart' show AwsSnsTopic;

/// Sensitive field paths for `aws_iot_topic_rule`.
const Set<String> _awsIotTopicRuleSensitive = <String>{};

/// Typed helper for the `cloudwatch_alarm` block of
/// `aws_iot_topic_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class IotTopicRuleCloudwatchAlarm {
  const IotTopicRuleCloudwatchAlarm({
    required this.alarmName,
    required this.roleArn,
    required this.stateReason,
    required this.stateValue,
  });

  final TfArg<String> alarmName;

  final RefTo<AwsIamRole> roleArn;

  final TfArg<String> stateReason;

  final TfArg<String> stateValue;

  @internal
  Map<String, Object?> encode() => {
    'alarm_name': alarmName.toTfJson(),
    'role_arn': roleArn.encodeAs('arn').toTfJson(),
    'state_reason': stateReason.toTfJson(),
    'state_value': stateValue.toTfJson(),
  };
}

/// Typed helper for the `cloudwatch_logs` block of
/// `aws_iot_topic_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class IotTopicRuleCloudwatchLogs {
  const IotTopicRuleCloudwatchLogs({
    this.batchMode,
    required this.logGroupName,
    required this.roleArn,
  });

  final TfArg<bool>? batchMode;

  final RefTo<AwsCloudwatchLogGroup> logGroupName;

  final RefTo<AwsIamRole> roleArn;

  @internal
  Map<String, Object?> encode() => {
    'batch_mode': ?batchMode?.toTfJson(),
    'log_group_name': logGroupName.encodeAs('name').toTfJson(),
    'role_arn': roleArn.encodeAs('arn').toTfJson(),
  };
}

/// Typed helper for the `cloudwatch_metric` block of
/// `aws_iot_topic_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class IotTopicRuleCloudwatchMetric {
  const IotTopicRuleCloudwatchMetric({
    required this.metricName,
    required this.metricNamespace,
    this.metricTimestamp,
    required this.metricUnit,
    required this.metricValue,
    required this.roleArn,
  });

  final TfArg<String> metricName;

  final TfArg<String> metricNamespace;

  final TfArg<String>? metricTimestamp;

  final TfArg<String> metricUnit;

  final TfArg<String> metricValue;

  final RefTo<AwsIamRole> roleArn;

  @internal
  Map<String, Object?> encode() => {
    'metric_name': metricName.toTfJson(),
    'metric_namespace': metricNamespace.toTfJson(),
    'metric_timestamp': ?metricTimestamp?.toTfJson(),
    'metric_unit': metricUnit.toTfJson(),
    'metric_value': metricValue.toTfJson(),
    'role_arn': roleArn.encodeAs('arn').toTfJson(),
  };
}

/// Typed helper for the `dynamodb` block of
/// `aws_iot_topic_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class IotTopicRuleDynamodb {
  const IotTopicRuleDynamodb({
    required this.hashKeyField,
    this.hashKeyType,
    required this.hashKeyValue,
    this.operation,
    this.payloadField,
    this.rangeKeyField,
    this.rangeKeyType,
    this.rangeKeyValue,
    required this.roleArn,
    required this.tableName,
  });

  final TfArg<String> hashKeyField;

  final TfArg<String>? hashKeyType;

  final TfArg<String> hashKeyValue;

  final IotTopicRuleOperation? operation;

  final TfArg<String>? payloadField;

  final TfArg<String>? rangeKeyField;

  final TfArg<String>? rangeKeyType;

  final TfArg<String>? rangeKeyValue;

  final RefTo<AwsIamRole> roleArn;

  final TfArg<String> tableName;

  @internal
  Map<String, Object?> encode() => {
    'hash_key_field': hashKeyField.toTfJson(),
    'hash_key_type': ?hashKeyType?.toTfJson(),
    'hash_key_value': hashKeyValue.toTfJson(),
    'operation': ?operation?.toTfJson(),
    'payload_field': ?payloadField?.toTfJson(),
    'range_key_field': ?rangeKeyField?.toTfJson(),
    'range_key_type': ?rangeKeyType?.toTfJson(),
    'range_key_value': ?rangeKeyValue?.toTfJson(),
    'role_arn': roleArn.encodeAs('arn').toTfJson(),
    'table_name': tableName.toTfJson(),
  };
}

/// `operation` — derived from the provider schema description.
extension type const IotTopicRuleOperation._(TfArg<String> _)
    implements TfArg<String> {
  IotTopicRuleOperation.variable(String name) : this._(TfArg.variable(name));
  IotTopicRuleOperation.expression(String template)
    : this._(TfArg.expression(template));
  const IotTopicRuleOperation.arg(TfArg<String> arg) : this._(arg);

  static const delete = IotTopicRuleOperation._(TfArgLiteral('DELETE'));
  static const insert = IotTopicRuleOperation._(TfArgLiteral('INSERT'));
  static const update = IotTopicRuleOperation._(TfArgLiteral('UPDATE'));

  static const List<IotTopicRuleOperation> values = [delete, insert, update];
}

/// Typed helper for the `dynamodbv2` block of
/// `aws_iot_topic_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class IotTopicRuleDynamodbv2 {
  const IotTopicRuleDynamodbv2({required this.roleArn, this.putItem});

  final RefTo<AwsIamRole> roleArn;

  final IotTopicRulePutItem? putItem;

  @internal
  Map<String, Object?> encode() => {
    'role_arn': roleArn.encodeAs('arn').toTfJson(),
    'put_item': ?putItem?.encode(),
  };
}

/// Typed helper for the `dynamodbv2.put_item` block of
/// `aws_iot_topic_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class IotTopicRulePutItem {
  const IotTopicRulePutItem({required this.tableName});

  final TfArg<String> tableName;

  @internal
  Map<String, Object?> encode() => {'table_name': tableName.toTfJson()};
}

/// Typed helper for the `elasticsearch` block of
/// `aws_iot_topic_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class IotTopicRuleElasticsearch {
  const IotTopicRuleElasticsearch({
    required this.endpoint,
    required this.id,
    required this.index,
    required this.roleArn,
    required this.type,
  });

  final TfArg<String> endpoint;

  final TfArg<String> id;

  final TfArg<String> index;

  final RefTo<AwsIamRole> roleArn;

  final TfArg<String> type;

  @internal
  Map<String, Object?> encode() => {
    'endpoint': endpoint.toTfJson(),
    'id': id.toTfJson(),
    'index': index.toTfJson(),
    'role_arn': roleArn.encodeAs('arn').toTfJson(),
    'type': type.toTfJson(),
  };
}

/// Typed helper for the `error_action` block of
/// `aws_iot_topic_rule` (derived from provider schema).
@immutable
final class IotTopicRuleErrorAction {
  const IotTopicRuleErrorAction({
    this.cloudwatchAlarm,
    this.cloudwatchLogs,
    this.cloudwatchMetric,
    this.dynamodb,
    this.dynamodbv2,
    this.elasticsearch,
    this.firehose,
    this.http,
    this.iotAnalytics,
    this.iotEvents,
    this.kafka,
    this.kinesis,
    this.lambda,
    this.republish,
    this.s3,
    this.sns,
    this.sqs,
    this.stepFunctions,
    this.timestream,
  });

  final IotTopicRuleCloudwatchAlarm? cloudwatchAlarm;

  final IotTopicRuleCloudwatchLogs? cloudwatchLogs;

  final IotTopicRuleCloudwatchMetric? cloudwatchMetric;

  final IotTopicRuleDynamodb? dynamodb;

  final IotTopicRuleDynamodbv2? dynamodbv2;

  final IotTopicRuleElasticsearch? elasticsearch;

  final IotTopicRuleFirehose? firehose;

  final IotTopicRuleHttp? http;

  final IotTopicRuleIotAnalytics? iotAnalytics;

  final IotTopicRuleIotEvents? iotEvents;

  final IotTopicRuleKafka? kafka;

  final IotTopicRuleKinesis? kinesis;

  final IotTopicRuleLambda? lambda;

  final IotTopicRuleRepublish? republish;

  final IotTopicRuleS3? s3;

  final IotTopicRuleSns? sns;

  final IotTopicRuleSqs? sqs;

  final IotTopicRuleStepFunctions? stepFunctions;

  final IotTopicRuleTimestream? timestream;

  @internal
  Map<String, Object?> encode() => {
    'cloudwatch_alarm': ?cloudwatchAlarm?.encode(),
    'cloudwatch_logs': ?cloudwatchLogs?.encode(),
    'cloudwatch_metric': ?cloudwatchMetric?.encode(),
    'dynamodb': ?dynamodb?.encode(),
    'dynamodbv2': ?dynamodbv2?.encode(),
    'elasticsearch': ?elasticsearch?.encode(),
    'firehose': ?firehose?.encode(),
    'http': ?http?.encode(),
    'iot_analytics': ?iotAnalytics?.encode(),
    'iot_events': ?iotEvents?.encode(),
    'kafka': ?kafka?.encode(),
    'kinesis': ?kinesis?.encode(),
    'lambda': ?lambda?.encode(),
    'republish': ?republish?.encode(),
    's3': ?s3?.encode(),
    'sns': ?sns?.encode(),
    'sqs': ?sqs?.encode(),
    'step_functions': ?stepFunctions?.encode(),
    'timestream': ?timestream?.encode(),
  };
}

/// Typed helper for the `firehose` block of
/// `aws_iot_topic_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class IotTopicRuleFirehose {
  const IotTopicRuleFirehose({
    this.batchMode,
    required this.deliveryStreamName,
    required this.roleArn,
    this.separator,
  });

  final TfArg<bool>? batchMode;

  final TfArg<String> deliveryStreamName;

  final RefTo<AwsIamRole> roleArn;

  final TfArg<String>? separator;

  @internal
  Map<String, Object?> encode() => {
    'batch_mode': ?batchMode?.toTfJson(),
    'delivery_stream_name': deliveryStreamName.toTfJson(),
    'role_arn': roleArn.encodeAs('arn').toTfJson(),
    'separator': ?separator?.toTfJson(),
  };
}

/// Typed helper for the `http` block of
/// `aws_iot_topic_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class IotTopicRuleHttp {
  const IotTopicRuleHttp({
    this.confirmationUrl,
    required this.url,
    this.httpHeader,
  });

  final TfArg<String>? confirmationUrl;

  final TfArg<String> url;

  final List<IotTopicRuleHttpHeader>? httpHeader;

  @internal
  Map<String, Object?> encode() => {
    'confirmation_url': ?confirmationUrl?.toTfJson(),
    'url': url.toTfJson(),
    if (httpHeader != null)
      'http_header': [for (final e in httpHeader!) e.encode()],
  };
}

/// Typed helper for the `http.http_header` block of
/// `aws_iot_topic_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class IotTopicRuleHttpHeader {
  const IotTopicRuleHttpHeader({required this.key, required this.value});

  final TfArg<String> key;

  final TfArg<String> value;

  @internal
  Map<String, Object?> encode() => {
    'key': key.toTfJson(),
    'value': value.toTfJson(),
  };
}

/// Typed helper for the `iot_analytics` block of
/// `aws_iot_topic_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class IotTopicRuleIotAnalytics {
  const IotTopicRuleIotAnalytics({
    this.batchMode,
    required this.channelName,
    required this.roleArn,
  });

  final TfArg<bool>? batchMode;

  final TfArg<String> channelName;

  final RefTo<AwsIamRole> roleArn;

  @internal
  Map<String, Object?> encode() => {
    'batch_mode': ?batchMode?.toTfJson(),
    'channel_name': channelName.toTfJson(),
    'role_arn': roleArn.encodeAs('arn').toTfJson(),
  };
}

/// Typed helper for the `iot_events` block of
/// `aws_iot_topic_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class IotTopicRuleIotEvents {
  const IotTopicRuleIotEvents({
    this.batchMode,
    required this.inputName,
    this.messageId,
    required this.roleArn,
  });

  final TfArg<bool>? batchMode;

  final TfArg<String> inputName;

  final TfArg<String>? messageId;

  final RefTo<AwsIamRole> roleArn;

  @internal
  Map<String, Object?> encode() => {
    'batch_mode': ?batchMode?.toTfJson(),
    'input_name': inputName.toTfJson(),
    'message_id': ?messageId?.toTfJson(),
    'role_arn': roleArn.encodeAs('arn').toTfJson(),
  };
}

/// Typed helper for the `kafka` block of
/// `aws_iot_topic_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class IotTopicRuleKafka {
  const IotTopicRuleKafka({
    required this.clientProperties,
    required this.destinationArn,
    this.key,
    this.partition,
    required this.topic,
    this.header,
  });

  final TfArg<Map<String, String>> clientProperties;

  final TfArg<String> destinationArn;

  final TfArg<String>? key;

  final TfArg<String>? partition;

  final TfArg<String> topic;

  final List<IotTopicRuleHeader>? header;

  @internal
  Map<String, Object?> encode() => {
    'client_properties': clientProperties.toTfJson(),
    'destination_arn': destinationArn.toTfJson(),
    'key': ?key?.toTfJson(),
    'partition': ?partition?.toTfJson(),
    'topic': topic.toTfJson(),
    if (header != null) 'header': [for (final e in header!) e.encode()],
  };
}

/// Typed helper for the `kafka.header` block of
/// `aws_iot_topic_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class IotTopicRuleHeader {
  const IotTopicRuleHeader({required this.key, required this.value});

  final TfArg<String> key;

  final TfArg<String> value;

  @internal
  Map<String, Object?> encode() => {
    'key': key.toTfJson(),
    'value': value.toTfJson(),
  };
}

/// Typed helper for the `kinesis` block of
/// `aws_iot_topic_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class IotTopicRuleKinesis {
  const IotTopicRuleKinesis({
    this.partitionKey,
    required this.roleArn,
    required this.streamName,
  });

  final TfArg<String>? partitionKey;

  final RefTo<AwsIamRole> roleArn;

  final TfArg<String> streamName;

  @internal
  Map<String, Object?> encode() => {
    'partition_key': ?partitionKey?.toTfJson(),
    'role_arn': roleArn.encodeAs('arn').toTfJson(),
    'stream_name': streamName.toTfJson(),
  };
}

/// Typed helper for the `lambda` block of
/// `aws_iot_topic_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class IotTopicRuleLambda {
  const IotTopicRuleLambda({required this.functionArn});

  final RefTo<AwsLambdaFunction> functionArn;

  @internal
  Map<String, Object?> encode() => {
    'function_arn': functionArn.encodeAs('arn').toTfJson(),
  };
}

/// Typed helper for the `republish` block of
/// `aws_iot_topic_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class IotTopicRuleRepublish {
  const IotTopicRuleRepublish({
    this.qos,
    required this.roleArn,
    required this.topic,
  });

  final TfArg<num>? qos;

  final RefTo<AwsIamRole> roleArn;

  final TfArg<String> topic;

  @internal
  Map<String, Object?> encode() => {
    'qos': ?qos?.toTfJson(),
    'role_arn': roleArn.encodeAs('arn').toTfJson(),
    'topic': topic.toTfJson(),
  };
}

/// Typed helper for the `s3` block of
/// `aws_iot_topic_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class IotTopicRuleS3 {
  const IotTopicRuleS3({
    required this.bucketName,
    this.cannedAcl,
    required this.key,
    required this.roleArn,
  });

  final RefTo<AwsS3Bucket> bucketName;

  final IotTopicRuleCannedAcl? cannedAcl;

  final TfArg<String> key;

  final RefTo<AwsIamRole> roleArn;

  @internal
  Map<String, Object?> encode() => {
    'bucket_name': bucketName.encodeAs('id').toTfJson(),
    'canned_acl': ?cannedAcl?.toTfJson(),
    'key': key.toTfJson(),
    'role_arn': roleArn.encodeAs('arn').toTfJson(),
  };
}

/// `canned_acl` — derived from the provider schema description.
extension type const IotTopicRuleCannedAcl._(TfArg<String> _)
    implements TfArg<String> {
  IotTopicRuleCannedAcl.variable(String name) : this._(TfArg.variable(name));
  IotTopicRuleCannedAcl.expression(String template)
    : this._(TfArg.expression(template));
  const IotTopicRuleCannedAcl.arg(TfArg<String> arg) : this._(arg);

  static const private = IotTopicRuleCannedAcl._(TfArgLiteral('private'));
  static const publicRead = IotTopicRuleCannedAcl._(
    TfArgLiteral('public-read'),
  );
  static const publicReadWrite = IotTopicRuleCannedAcl._(
    TfArgLiteral('public-read-write'),
  );
  static const awsExecRead = IotTopicRuleCannedAcl._(
    TfArgLiteral('aws-exec-read'),
  );
  static const authenticatedRead = IotTopicRuleCannedAcl._(
    TfArgLiteral('authenticated-read'),
  );
  static const bucketOwnerRead = IotTopicRuleCannedAcl._(
    TfArgLiteral('bucket-owner-read'),
  );
  static const bucketOwnerFullControl = IotTopicRuleCannedAcl._(
    TfArgLiteral('bucket-owner-full-control'),
  );
  static const logDeliveryWrite = IotTopicRuleCannedAcl._(
    TfArgLiteral('log-delivery-write'),
  );

  static const List<IotTopicRuleCannedAcl> values = [
    private,
    publicRead,
    publicReadWrite,
    awsExecRead,
    authenticatedRead,
    bucketOwnerRead,
    bucketOwnerFullControl,
    logDeliveryWrite,
  ];
}

/// Typed helper for the `sns` block of
/// `aws_iot_topic_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class IotTopicRuleSns {
  const IotTopicRuleSns({
    this.messageFormat,
    required this.roleArn,
    required this.targetArn,
  });

  final TfArg<String>? messageFormat;

  final RefTo<AwsIamRole> roleArn;

  final RefTo<AwsSnsTopic> targetArn;

  @internal
  Map<String, Object?> encode() => {
    'message_format': ?messageFormat?.toTfJson(),
    'role_arn': roleArn.encodeAs('arn').toTfJson(),
    'target_arn': targetArn.encodeAs('arn').toTfJson(),
  };
}

/// Typed helper for the `sqs` block of
/// `aws_iot_topic_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class IotTopicRuleSqs {
  const IotTopicRuleSqs({
    required this.queueUrl,
    required this.roleArn,
    required this.useBase64,
  });

  final TfArg<String> queueUrl;

  final RefTo<AwsIamRole> roleArn;

  final TfArg<bool> useBase64;

  @internal
  Map<String, Object?> encode() => {
    'queue_url': queueUrl.toTfJson(),
    'role_arn': roleArn.encodeAs('arn').toTfJson(),
    'use_base64': useBase64.toTfJson(),
  };
}

/// Typed helper for the `step_functions` block of
/// `aws_iot_topic_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class IotTopicRuleStepFunctions {
  const IotTopicRuleStepFunctions({
    this.executionNamePrefix,
    required this.roleArn,
    required this.stateMachineName,
  });

  final TfArg<String>? executionNamePrefix;

  final RefTo<AwsIamRole> roleArn;

  final TfArg<String> stateMachineName;

  @internal
  Map<String, Object?> encode() => {
    'execution_name_prefix': ?executionNamePrefix?.toTfJson(),
    'role_arn': roleArn.encodeAs('arn').toTfJson(),
    'state_machine_name': stateMachineName.toTfJson(),
  };
}

/// Typed helper for the `timestream` block of
/// `aws_iot_topic_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class IotTopicRuleTimestream {
  const IotTopicRuleTimestream({
    required this.databaseName,
    required this.roleArn,
    required this.tableName,
    required this.dimension,
    this.timestamp,
  });

  final TfArg<String> databaseName;

  final RefTo<AwsIamRole> roleArn;

  final TfArg<String> tableName;

  final List<IotTopicRuleDimension> dimension;

  final IotTopicRuleTimestamp? timestamp;

  @internal
  Map<String, Object?> encode() => {
    'database_name': databaseName.toTfJson(),
    'role_arn': roleArn.encodeAs('arn').toTfJson(),
    'table_name': tableName.toTfJson(),
    'dimension': [for (final e in dimension) e.encode()],
    'timestamp': ?timestamp?.encode(),
  };
}

/// Typed helper for the `timestream.dimension` block of
/// `aws_iot_topic_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class IotTopicRuleDimension {
  const IotTopicRuleDimension({required this.name, required this.value});

  final TfArg<String> name;

  final TfArg<String> value;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'value': value.toTfJson(),
  };
}

/// Typed helper for the `timestream.timestamp` block of
/// `aws_iot_topic_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class IotTopicRuleTimestamp {
  const IotTopicRuleTimestamp({required this.unit, required this.value});

  final IotTopicRuleUnit unit;

  final TfArg<String> value;

  @internal
  Map<String, Object?> encode() => {
    'unit': unit.toTfJson(),
    'value': value.toTfJson(),
  };
}

/// `unit` — derived from the provider schema description.
extension type const IotTopicRuleUnit._(TfArg<String> _)
    implements TfArg<String> {
  IotTopicRuleUnit.variable(String name) : this._(TfArg.variable(name));
  IotTopicRuleUnit.expression(String template)
    : this._(TfArg.expression(template));
  const IotTopicRuleUnit.arg(TfArg<String> arg) : this._(arg);

  static const seconds = IotTopicRuleUnit._(TfArgLiteral('SECONDS'));
  static const milliseconds = IotTopicRuleUnit._(TfArgLiteral('MILLISECONDS'));
  static const microseconds = IotTopicRuleUnit._(TfArgLiteral('MICROSECONDS'));
  static const nanoseconds = IotTopicRuleUnit._(TfArgLiteral('NANOSECONDS'));

  static const List<IotTopicRuleUnit> values = [
    seconds,
    milliseconds,
    microseconds,
    nanoseconds,
  ];
}

/// Factory wrapper for `aws_iot_topic_rule`.
final class AwsIotTopicRule extends Resource {
  AwsIotTopicRule(
    super.localName, {
    TfArg<String>? description,
    required TfArg<bool> enabled,
    required TfArg<String> name,
    TfArg<String>? region,
    required TfArg<String> sql,
    required TfArg<String> sqlVersion,
    TfArg<Map<String, String>>? tags,
    List<IotTopicRuleCloudwatchAlarm>? cloudwatchAlarm,
    List<IotTopicRuleCloudwatchLogs>? cloudwatchLogs,
    List<IotTopicRuleCloudwatchMetric>? cloudwatchMetric,
    List<IotTopicRuleDynamodb>? dynamodb,
    List<IotTopicRuleDynamodbv2>? dynamodbv2,
    List<IotTopicRuleElasticsearch>? elasticsearch,
    IotTopicRuleErrorAction? errorAction,
    List<IotTopicRuleFirehose>? firehose,
    List<IotTopicRuleHttp>? http,
    List<IotTopicRuleIotAnalytics>? iotAnalytics,
    List<IotTopicRuleIotEvents>? iotEvents,
    List<IotTopicRuleKafka>? kafka,
    List<IotTopicRuleKinesis>? kinesis,
    List<IotTopicRuleLambda>? lambda,
    List<IotTopicRuleRepublish>? republish,
    List<IotTopicRuleS3>? s3,
    List<IotTopicRuleSns>? sns,
    List<IotTopicRuleSqs>? sqs,
    List<IotTopicRuleStepFunctions>? stepFunctions,
    List<IotTopicRuleTimestream>? timestream,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'description': ?description,
           'enabled': enabled,
           'name': name,
           'region': ?region,
           'sql': sql,
           'sql_version': sqlVersion,
           'tags': ?tags,
           if (cloudwatchAlarm != null)
             'cloudwatch_alarm': TfArg.literal([
               for (final e in cloudwatchAlarm) e.encode(),
             ]),
           if (cloudwatchLogs != null)
             'cloudwatch_logs': TfArg.literal([
               for (final e in cloudwatchLogs) e.encode(),
             ]),
           if (cloudwatchMetric != null)
             'cloudwatch_metric': TfArg.literal([
               for (final e in cloudwatchMetric) e.encode(),
             ]),
           if (dynamodb != null)
             'dynamodb': TfArg.literal([for (final e in dynamodb) e.encode()]),
           if (dynamodbv2 != null)
             'dynamodbv2': TfArg.literal([
               for (final e in dynamodbv2) e.encode(),
             ]),
           if (elasticsearch != null)
             'elasticsearch': TfArg.literal([
               for (final e in elasticsearch) e.encode(),
             ]),
           if (errorAction != null)
             'error_action': TfArg.literal(errorAction.encode()),
           if (firehose != null)
             'firehose': TfArg.literal([for (final e in firehose) e.encode()]),
           if (http != null)
             'http': TfArg.literal([for (final e in http) e.encode()]),
           if (iotAnalytics != null)
             'iot_analytics': TfArg.literal([
               for (final e in iotAnalytics) e.encode(),
             ]),
           if (iotEvents != null)
             'iot_events': TfArg.literal([
               for (final e in iotEvents) e.encode(),
             ]),
           if (kafka != null)
             'kafka': TfArg.literal([for (final e in kafka) e.encode()]),
           if (kinesis != null)
             'kinesis': TfArg.literal([for (final e in kinesis) e.encode()]),
           if (lambda != null)
             'lambda': TfArg.literal([for (final e in lambda) e.encode()]),
           if (republish != null)
             'republish': TfArg.literal([
               for (final e in republish) e.encode(),
             ]),
           if (s3 != null)
             's3': TfArg.literal([for (final e in s3) e.encode()]),
           if (sns != null)
             'sns': TfArg.literal([for (final e in sns) e.encode()]),
           if (sqs != null)
             'sqs': TfArg.literal([for (final e in sqs) e.encode()]),
           if (stepFunctions != null)
             'step_functions': TfArg.literal([
               for (final e in stepFunctions) e.encode(),
             ]),
           if (timestream != null)
             'timestream': TfArg.literal([
               for (final e in timestream) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_iot_topic_rule';

  @override
  Set<String> get sensitiveFields => _awsIotTopicRuleSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsIotTopicRule>`.
  RefTo<AwsIotTopicRule> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `sql` attribute.
  TfRef<String> get sql => TfRef.attribute<String>(this, 'sql');

  /// Reference to `sql_version` attribute.
  TfRef<String> get sqlVersion => TfRef.attribute<String>(this, 'sql_version');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
