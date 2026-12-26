// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../bedrockagentcore/aws_bedrockagentcore_evaluator.dart'
    show AwsBedrockagentcoreEvaluator;
import '../cloudwatch/aws_cloudwatch_log_group.dart' show AwsCloudwatchLogGroup;
import '../iam/aws_iam_role.dart' show AwsIamRole;

/// Sensitive field paths for `aws_bedrockagentcore_online_evaluation_config`.
const Set<String> _awsBedrockagentcoreOnlineEvaluationConfigSensitive =
    <String>{};

/// Bedrockagentcore Online Evaluation Config Execution enum for `execution_status`.
extension type const BedrockagentcoreOnlineEvaluationConfigExecutionStatus._(
  TfArg<String> _
)
    implements TfArg<String> {
  BedrockagentcoreOnlineEvaluationConfigExecutionStatus.variable(String name)
    : this._(TfArg.variable(name));
  BedrockagentcoreOnlineEvaluationConfigExecutionStatus.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const BedrockagentcoreOnlineEvaluationConfigExecutionStatus.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const enabled =
      BedrockagentcoreOnlineEvaluationConfigExecutionStatus._(
        TfArgLiteral('ENABLED'),
      );
  static const disabled =
      BedrockagentcoreOnlineEvaluationConfigExecutionStatus._(
        TfArgLiteral('DISABLED'),
      );

  static const List<BedrockagentcoreOnlineEvaluationConfigExecutionStatus>
  values = [enabled, disabled];
}

/// Typed helper for the `data_source_config` block of
/// `aws_bedrockagentcore_online_evaluation_config` (derived from provider schema).
@immutable
final class BedrockagentcoreOnlineEvaluationConfigDataSourceConfig {
  const BedrockagentcoreOnlineEvaluationConfigDataSourceConfig({
    this.cloudwatchLogs,
  });

  final List<BedrockagentcoreOnlineEvaluationConfigCloudwatchLogs>?
  cloudwatchLogs;

  @internal
  Map<String, Object?> encode() => {
    if (cloudwatchLogs != null)
      'cloudwatch_logs': [for (final e in cloudwatchLogs!) e.encode()],
  };
}

/// Typed helper for the `data_source_config.cloudwatch_logs` block of
/// `aws_bedrockagentcore_online_evaluation_config` (derived from provider schema).
@immutable
final class BedrockagentcoreOnlineEvaluationConfigCloudwatchLogs {
  const BedrockagentcoreOnlineEvaluationConfigCloudwatchLogs({
    required this.logGroupNames,
    required this.serviceNames,
  });

  final TfArg<List<RefTo<AwsCloudwatchLogGroup>>> logGroupNames;

  final TfArg<List<String>> serviceNames;

  @internal
  Map<String, Object?> encode() => {
    'log_group_names': logGroupNames.encodeAs('name').toTfJson(),
    'service_names': serviceNames.toTfJson(),
  };
}

/// Typed helper for the `evaluator` block of
/// `aws_bedrockagentcore_online_evaluation_config` (derived from provider schema).
@immutable
final class BedrockagentcoreOnlineEvaluationConfigEvaluator {
  const BedrockagentcoreOnlineEvaluationConfigEvaluator({
    required this.evaluatorId,
  });

  final RefTo<AwsBedrockagentcoreEvaluator> evaluatorId;

  @internal
  Map<String, Object?> encode() => {
    'evaluator_id': evaluatorId.encodeAs('evaluator_id').toTfJson(),
  };
}

/// Typed helper for the `rule` block of
/// `aws_bedrockagentcore_online_evaluation_config` (derived from provider schema).
@immutable
final class BedrockagentcoreOnlineEvaluationConfigRule {
  const BedrockagentcoreOnlineEvaluationConfigRule({
    this.filter,
    this.samplingConfig,
    this.sessionConfig,
  });

  final List<BedrockagentcoreOnlineEvaluationConfigFilter>? filter;

  final List<BedrockagentcoreOnlineEvaluationConfigSamplingConfig>?
  samplingConfig;

  final List<BedrockagentcoreOnlineEvaluationConfigSessionConfig>?
  sessionConfig;

  @internal
  Map<String, Object?> encode() => {
    if (filter != null) 'filter': [for (final e in filter!) e.encode()],
    if (samplingConfig != null)
      'sampling_config': [for (final e in samplingConfig!) e.encode()],
    if (sessionConfig != null)
      'session_config': [for (final e in sessionConfig!) e.encode()],
  };
}

/// Typed helper for the `rule.filter` block of
/// `aws_bedrockagentcore_online_evaluation_config` (derived from provider schema).
@immutable
final class BedrockagentcoreOnlineEvaluationConfigFilter {
  const BedrockagentcoreOnlineEvaluationConfigFilter({
    required this.key,
    required this.operator,
    this.value,
  });

  final TfArg<String> key;

  final BedrockagentcoreOnlineEvaluationConfigOperator operator;

  final List<BedrockagentcoreOnlineEvaluationConfigValue>? value;

  @internal
  Map<String, Object?> encode() => {
    'key': key.toTfJson(),
    'operator': operator.toTfJson(),
    if (value != null) 'value': [for (final e in value!) e.encode()],
  };
}

/// `operator` — derived from the provider schema description.
extension type const BedrockagentcoreOnlineEvaluationConfigOperator._(
  TfArg<String> _
)
    implements TfArg<String> {
  BedrockagentcoreOnlineEvaluationConfigOperator.variable(String name)
    : this._(TfArg.variable(name));
  BedrockagentcoreOnlineEvaluationConfigOperator.expression(String template)
    : this._(TfArg.expression(template));
  const BedrockagentcoreOnlineEvaluationConfigOperator.arg(TfArg<String> arg)
    : this._(arg);

  static const equals = BedrockagentcoreOnlineEvaluationConfigOperator._(
    TfArgLiteral('Equals'),
  );
  static const notequals = BedrockagentcoreOnlineEvaluationConfigOperator._(
    TfArgLiteral('NotEquals'),
  );
  static const greaterthan = BedrockagentcoreOnlineEvaluationConfigOperator._(
    TfArgLiteral('GreaterThan'),
  );
  static const lessthan = BedrockagentcoreOnlineEvaluationConfigOperator._(
    TfArgLiteral('LessThan'),
  );
  static const greaterthanorequal =
      BedrockagentcoreOnlineEvaluationConfigOperator._(
        TfArgLiteral('GreaterThanOrEqual'),
      );
  static const lessthanorequal =
      BedrockagentcoreOnlineEvaluationConfigOperator._(
        TfArgLiteral('LessThanOrEqual'),
      );
  static const contains = BedrockagentcoreOnlineEvaluationConfigOperator._(
    TfArgLiteral('Contains'),
  );
  static const notcontains = BedrockagentcoreOnlineEvaluationConfigOperator._(
    TfArgLiteral('NotContains'),
  );

  static const List<BedrockagentcoreOnlineEvaluationConfigOperator> values = [
    equals,
    notequals,
    greaterthan,
    lessthan,
    greaterthanorequal,
    lessthanorequal,
    contains,
    notcontains,
  ];
}

/// Typed helper for the `rule.filter.value` block of
/// `aws_bedrockagentcore_online_evaluation_config` (derived from provider schema).
@immutable
final class BedrockagentcoreOnlineEvaluationConfigValue {
  const BedrockagentcoreOnlineEvaluationConfigValue({
    this.booleanValue,
    this.doubleValue,
    this.stringValue,
  });

  final TfArg<bool>? booleanValue;

  final TfArg<num>? doubleValue;

  final TfArg<String>? stringValue;

  @internal
  Map<String, Object?> encode() => {
    'boolean_value': ?booleanValue?.toTfJson(),
    'double_value': ?doubleValue?.toTfJson(),
    'string_value': ?stringValue?.toTfJson(),
  };
}

/// Typed helper for the `rule.sampling_config` block of
/// `aws_bedrockagentcore_online_evaluation_config` (derived from provider schema).
@immutable
final class BedrockagentcoreOnlineEvaluationConfigSamplingConfig {
  const BedrockagentcoreOnlineEvaluationConfigSamplingConfig({
    required this.samplingPercentage,
  });

  final TfArg<num> samplingPercentage;

  @internal
  Map<String, Object?> encode() => {
    'sampling_percentage': samplingPercentage.toTfJson(),
  };
}

/// Typed helper for the `rule.session_config` block of
/// `aws_bedrockagentcore_online_evaluation_config` (derived from provider schema).
@immutable
final class BedrockagentcoreOnlineEvaluationConfigSessionConfig {
  const BedrockagentcoreOnlineEvaluationConfigSessionConfig({
    required this.sessionTimeoutMinutes,
  });

  final TfArg<num> sessionTimeoutMinutes;

  @internal
  Map<String, Object?> encode() => {
    'session_timeout_minutes': sessionTimeoutMinutes.toTfJson(),
  };
}

/// Factory wrapper for `aws_bedrockagentcore_online_evaluation_config`.
final class AwsBedrockagentcoreOnlineEvaluationConfig extends Resource {
  AwsBedrockagentcoreOnlineEvaluationConfig(
    super.localName, {
    TfArg<String>? description,
    required TfArg<bool> enableOnCreate,
    required RefTo<AwsIamRole> evaluationExecutionRoleArn,
    BedrockagentcoreOnlineEvaluationConfigExecutionStatus? executionStatus,
    required TfArg<String> onlineEvaluationConfigName,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    List<BedrockagentcoreOnlineEvaluationConfigDataSourceConfig>?
    dataSourceConfig,
    List<BedrockagentcoreOnlineEvaluationConfigEvaluator>? evaluator,
    List<BedrockagentcoreOnlineEvaluationConfigRule>? rule,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'description': ?description,
           'enable_on_create': enableOnCreate,
           'evaluation_execution_role_arn': evaluationExecutionRoleArn.encodeAs(
             'arn',
           ),
           'execution_status': ?executionStatus,
           'online_evaluation_config_name': onlineEvaluationConfigName,
           'region': ?region,
           'tags': ?tags,
           if (dataSourceConfig != null)
             'data_source_config': TfArg.literal([
               for (final e in dataSourceConfig) e.encode(),
             ]),
           if (evaluator != null)
             'evaluator': TfArg.literal([
               for (final e in evaluator) e.encode(),
             ]),
           if (rule != null)
             'rule': TfArg.literal([for (final e in rule) e.encode()]),
         },
       );

  static const String tfType = 'aws_bedrockagentcore_online_evaluation_config';

  @override
  Set<String> get sensitiveFields =>
      _awsBedrockagentcoreOnlineEvaluationConfigSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsBedrockagentcoreOnlineEvaluationConfig>`.
  RefTo<AwsBedrockagentcoreOnlineEvaluationConfig> get ref => RefTo.of(this);

  /// Reference to `online_evaluation_config_arn` attribute.
  TfRef<String> get onlineEvaluationConfigArn =>
      TfRef.attribute<String>(this, 'online_evaluation_config_arn');

  /// Reference to `online_evaluation_config_id` attribute.
  TfRef<String> get onlineEvaluationConfigId =>
      TfRef.attribute<String>(this, 'online_evaluation_config_id');

  /// Reference to `output_config` attribute.
  TfRef<List<Map<String, Object?>>> get outputConfig =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'output_config');

  /// Reference to `tags_all` attribute.
  TfRef<Map<String, String>> get tagsAll =>
      TfRef.attribute<Map<String, String>>(this, 'tags_all');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `enable_on_create` attribute.
  TfRef<bool> get enableOnCreate =>
      TfRef.attribute<bool>(this, 'enable_on_create');

  /// Reference to `evaluation_execution_role_arn` attribute.
  TfRef<String> get evaluationExecutionRoleArn =>
      TfRef.attribute<String>(this, 'evaluation_execution_role_arn');

  /// Reference to `execution_status` attribute.
  TfRef<String> get executionStatus =>
      TfRef.attribute<String>(this, 'execution_status');

  /// Reference to `online_evaluation_config_name` attribute.
  TfRef<String> get onlineEvaluationConfigName =>
      TfRef.attribute<String>(this, 'online_evaluation_config_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
