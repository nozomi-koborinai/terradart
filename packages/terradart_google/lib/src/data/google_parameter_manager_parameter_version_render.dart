// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../parameter_manager/google_parameter_manager_parameter.dart'
    show GoogleParameterManagerParameter;
import '../parameter_manager/google_parameter_manager_parameter_version.dart'
    show GoogleParameterManagerParameterVersion;

/// Sensitive field paths for `google_parameter_manager_parameter_version_render`.
const Set<String> _googleParameterManagerParameterVersionRenderSensitive =
    <String>{'parameter_data', 'rendered_parameter_data'};

/// Factory wrapper for `google_parameter_manager_parameter_version_render`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleParameterManagerParameterVersionRender extends Data {
  DataGoogleParameterManagerParameterVersionRender(
    super.localName, {
    required RefTo<GoogleParameterManagerParameter> parameter,
    required RefTo<GoogleParameterManagerParameterVersion> parameterVersionId,
    TfArg<String>? project,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'parameter': parameter.encodeAs('parameter_id'),
           'parameter_version_id': parameterVersionId.encodeAs(
             'parameter_version_id',
           ),
           'project': ?project,
         },
       );

  static const String tfType =
      'google_parameter_manager_parameter_version_render';

  @override
  Set<String> get sensitiveFields =>
      _googleParameterManagerParameterVersionRenderSensitive;

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `disabled` attribute.
  TfRef<bool> get disabled => TfRef.attribute<bool>(this, 'disabled');

  /// Reference to `parameter_data` attribute.
  TfRef<String> get parameterData =>
      TfRef.attribute<String>(this, 'parameter_data');

  /// Reference to `rendered_parameter_data` attribute.
  TfRef<String> get renderedParameterData =>
      TfRef.attribute<String>(this, 'rendered_parameter_data');

  /// Reference to `parameter` attribute.
  TfRef<String> get parameter => TfRef.attribute<String>(this, 'parameter');

  /// Reference to `parameter_version_id` attribute.
  TfRef<String> get parameterVersionId =>
      TfRef.attribute<String>(this, 'parameter_version_id');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
