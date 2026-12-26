// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../datapipeline/aws_datapipeline_pipeline.dart'
    show AwsDatapipelinePipeline;

/// Sensitive field paths for `aws_datapipeline_pipeline_definition`.
const Set<String> _awsDatapipelinePipelineDefinitionSensitive = <String>{};

/// Typed helper for the `parameter_object` block of
/// `aws_datapipeline_pipeline_definition` (derived from provider schema).
@immutable
final class DatapipelinePipelineDefinitionParameterObject {
  const DatapipelinePipelineDefinitionParameterObject({
    required this.id,
    this.attribute,
  });

  final TfArg<String> id;

  final List<DatapipelinePipelineDefinitionAttribute>? attribute;

  @internal
  Map<String, Object?> encode() => {
    'id': id.toTfJson(),
    if (attribute != null)
      'attribute': [for (final e in attribute!) e.encode()],
  };
}

/// Typed helper for the `parameter_object.attribute` block of
/// `aws_datapipeline_pipeline_definition` (derived from provider schema).
@immutable
final class DatapipelinePipelineDefinitionAttribute {
  const DatapipelinePipelineDefinitionAttribute({
    required this.key,
    required this.stringValue,
  });

  final TfArg<String> key;

  final TfArg<String> stringValue;

  @internal
  Map<String, Object?> encode() => {
    'key': key.toTfJson(),
    'string_value': stringValue.toTfJson(),
  };
}

/// Typed helper for the `parameter_value` block of
/// `aws_datapipeline_pipeline_definition` (derived from provider schema).
@immutable
final class DatapipelinePipelineDefinitionParameterValue {
  const DatapipelinePipelineDefinitionParameterValue({
    required this.id,
    required this.stringValue,
  });

  final TfArg<String> id;

  final TfArg<String> stringValue;

  @internal
  Map<String, Object?> encode() => {
    'id': id.toTfJson(),
    'string_value': stringValue.toTfJson(),
  };
}

/// Typed helper for the `pipeline_object` block of
/// `aws_datapipeline_pipeline_definition` (derived from provider schema).
@immutable
final class DatapipelinePipelineDefinitionPipelineObject {
  const DatapipelinePipelineDefinitionPipelineObject({
    required this.id,
    required this.name,
    this.field,
  });

  final TfArg<String> id;

  final TfArg<String> name;

  final List<DatapipelinePipelineDefinitionField>? field;

  @internal
  Map<String, Object?> encode() => {
    'id': id.toTfJson(),
    'name': name.toTfJson(),
    if (field != null) 'field': [for (final e in field!) e.encode()],
  };
}

/// Typed helper for the `pipeline_object.field` block of
/// `aws_datapipeline_pipeline_definition` (derived from provider schema).
@immutable
final class DatapipelinePipelineDefinitionField {
  const DatapipelinePipelineDefinitionField({
    required this.key,
    this.refValue,
    this.stringValue,
  });

  final TfArg<String> key;

  final TfArg<String>? refValue;

  final TfArg<String>? stringValue;

  @internal
  Map<String, Object?> encode() => {
    'key': key.toTfJson(),
    'ref_value': ?refValue?.toTfJson(),
    'string_value': ?stringValue?.toTfJson(),
  };
}

/// Factory wrapper for `aws_datapipeline_pipeline_definition`.
final class AwsDatapipelinePipelineDefinition extends Resource {
  AwsDatapipelinePipelineDefinition(
    super.localName, {
    required RefTo<AwsDatapipelinePipeline> pipelineId,
    TfArg<String>? region,
    List<DatapipelinePipelineDefinitionParameterObject>? parameterObject,
    List<DatapipelinePipelineDefinitionParameterValue>? parameterValue,
    required List<DatapipelinePipelineDefinitionPipelineObject> pipelineObject,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'pipeline_id': pipelineId.encodeAs('id'),
           'region': ?region,
           if (parameterObject != null)
             'parameter_object': TfArg.literal([
               for (final e in parameterObject) e.encode(),
             ]),
           if (parameterValue != null)
             'parameter_value': TfArg.literal([
               for (final e in parameterValue) e.encode(),
             ]),
           'pipeline_object': TfArg.literal([
             for (final e in pipelineObject) e.encode(),
           ]),
         },
       );

  static const String tfType = 'aws_datapipeline_pipeline_definition';

  @override
  Set<String> get sensitiveFields =>
      _awsDatapipelinePipelineDefinitionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsDatapipelinePipelineDefinition>`.
  RefTo<AwsDatapipelinePipelineDefinition> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `pipeline_id` attribute.
  TfRef<String> get pipelineId => TfRef.attribute<String>(this, 'pipeline_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
