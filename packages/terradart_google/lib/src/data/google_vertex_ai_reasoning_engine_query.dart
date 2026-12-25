// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../vertex_ai/google_vertex_ai_reasoning_engine.dart'
    show GoogleVertexAiReasoningEngine;

/// Sensitive field paths for `google_vertex_ai_reasoning_engine_query`.
const Set<String> _googleVertexAiReasoningEngineQuerySensitive = <String>{};

/// Factory wrapper for `google_vertex_ai_reasoning_engine_query`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleVertexAiReasoningEngineQuery extends Data {
  DataGoogleVertexAiReasoningEngineQuery(
    super.localName, {
    TfArg<String>? classMethod,
    TfArg<String>? input,
    TfArg<String>? project,
    required RefTo<GoogleVertexAiReasoningEngine> reasoningEngineId,
    required TfArg<String> region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'class_method': ?classMethod,
           'input': ?input,
           'project': ?project,
           'reasoning_engine_id': reasoningEngineId.encodeAs('name'),
           'region': region,
         },
       );

  static const String tfType = 'google_vertex_ai_reasoning_engine_query';

  @override
  Set<String> get sensitiveFields =>
      _googleVertexAiReasoningEngineQuerySensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `output` attribute.
  TfRef<String> get output => TfRef.attribute<String>(this, 'output');

  /// Reference to `class_method` attribute.
  TfRef<String> get classMethod =>
      TfRef.attribute<String>(this, 'class_method');

  /// Reference to `input` attribute.
  TfRef<String> get input => TfRef.attribute<String>(this, 'input');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `reasoning_engine_id` attribute.
  TfRef<String> get reasoningEngineId =>
      TfRef.attribute<String>(this, 'reasoning_engine_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
