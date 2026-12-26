// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../datapipeline/aws_datapipeline_pipeline.dart'
    show AwsDatapipelinePipeline;
import '../datapipeline/aws_datapipeline_pipeline_definition.dart';

/// Sensitive field paths for `aws_datapipeline_pipeline_definition`.
const Set<String> _awsDatapipelinePipelineDefinitionSensitive = <String>{};

/// Typed helper for the `parameter_value` block of
/// `aws_datapipeline_pipeline_definition` (derived from provider schema).
@immutable
final class DataDatapipelinePipelineDefinitionParameterValue {
  const DataDatapipelinePipelineDefinitionParameterValue();

  @internal
  Map<String, Object?> encode() => {};
}

/// Factory wrapper for `aws_datapipeline_pipeline_definition`.
final class DataAwsDatapipelinePipelineDefinition extends Data {
  DataAwsDatapipelinePipelineDefinition(
    super.localName, {
    required RefTo<AwsDatapipelinePipeline> pipelineId,
    TfArg<String>? region,
    List<DataDatapipelinePipelineDefinitionParameterValue>? parameterValue,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'pipeline_id': pipelineId.encodeAs('id'),
           'region': ?region,
           if (parameterValue != null)
             'parameter_value': TfArg.literal([
               for (final e in parameterValue) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_datapipeline_pipeline_definition';

  @override
  Set<String> get sensitiveFields =>
      _awsDatapipelinePipelineDefinitionSensitive;

  /// A reference to the `aws_datapipeline_pipeline_definition` this data source reads, for
  /// arguments typed `RefTo<AwsDatapipelinePipelineDefinition>`.
  RefTo<AwsDatapipelinePipelineDefinition> get ref =>
      refAs<AwsDatapipelinePipelineDefinition>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `parameter_object` attribute.
  TfRef<List<Map<String, Object?>>> get parameterObject =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'parameter_object');

  /// Reference to `pipeline_object` attribute.
  TfRef<List<Map<String, Object?>>> get pipelineObject =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'pipeline_object');

  /// Reference to `pipeline_id` attribute.
  TfRef<String> get pipelineId => TfRef.attribute<String>(this, 'pipeline_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
