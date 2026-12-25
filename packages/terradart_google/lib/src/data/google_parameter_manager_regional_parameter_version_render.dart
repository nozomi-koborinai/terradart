// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../parameter_manager/google_parameter_manager_regional_parameter.dart'
    show GoogleParameterManagerRegionalParameter;
import '../parameter_manager/google_parameter_manager_regional_parameter_version.dart'
    show GoogleParameterManagerRegionalParameterVersion;

/// Sensitive field paths for `google_parameter_manager_regional_parameter_version_render`.
const Set<String>
_googleParameterManagerRegionalParameterVersionRenderSensitive = <String>{
  'parameter_data',
  'rendered_parameter_data',
};

/// Factory wrapper for `google_parameter_manager_regional_parameter_version_render`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleParameterManagerRegionalParameterVersionRender
    extends Data {
  DataGoogleParameterManagerRegionalParameterVersionRender(
    super.localName, {
    TfArg<String>? location,
    required RefTo<GoogleParameterManagerRegionalParameter> parameter,
    required RefTo<GoogleParameterManagerRegionalParameterVersion>
    parameterVersionId,
    TfArg<String>? project,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'location': ?location,
           'parameter': parameter.encodeAs('parameter_id'),
           'parameter_version_id': parameterVersionId.encodeAs(
             'parameter_version_id',
           ),
           'project': ?project,
         },
       );

  static const String tfType =
      'google_parameter_manager_regional_parameter_version_render';

  @override
  Set<String> get sensitiveFields =>
      _googleParameterManagerRegionalParameterVersionRenderSensitive;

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

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `parameter` attribute.
  TfRef<String> get parameter => TfRef.attribute<String>(this, 'parameter');

  /// Reference to `parameter_version_id` attribute.
  TfRef<String> get parameterVersionId =>
      TfRef.attribute<String>(this, 'parameter_version_id');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
