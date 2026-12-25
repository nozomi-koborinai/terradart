// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../parameter_manager/google_parameter_manager_regional_parameter.dart'
    show GoogleParameterManagerRegionalParameter;
import '../parameter_manager/google_parameter_manager_regional_parameter_version.dart';

/// Sensitive field paths for `google_parameter_manager_regional_parameter_version`.
const Set<String> _googleParameterManagerRegionalParameterVersionSensitive =
    <String>{'parameter_data'};

/// Factory wrapper for `google_parameter_manager_regional_parameter_version`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleParameterManagerRegionalParameterVersion extends Data {
  DataGoogleParameterManagerRegionalParameterVersion(
    super.localName, {
    TfArg<String>? location,
    required RefTo<GoogleParameterManagerRegionalParameter> parameter,
    required TfArg<String> parameterVersionId,
    TfArg<String>? project,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'location': ?location,
           'parameter': parameter.encodeAs('parameter_id'),
           'parameter_version_id': parameterVersionId,
           'project': ?project,
         },
       );

  static const String tfType =
      'google_parameter_manager_regional_parameter_version';

  @override
  Set<String> get sensitiveFields =>
      _googleParameterManagerRegionalParameterVersionSensitive;

  /// A reference to the `google_parameter_manager_regional_parameter_version` this data source reads, for
  /// arguments typed `RefTo<GoogleParameterManagerRegionalParameterVersion>`.
  RefTo<GoogleParameterManagerRegionalParameterVersion> get ref =>
      refAs<GoogleParameterManagerRegionalParameterVersion>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `disabled` attribute.
  TfRef<bool> get disabled => TfRef.attribute<bool>(this, 'disabled');

  /// Reference to `kms_key_version` attribute.
  TfRef<String> get kmsKeyVersion =>
      TfRef.attribute<String>(this, 'kms_key_version');

  /// Reference to `parameter_data` attribute.
  TfRef<String> get parameterData =>
      TfRef.attribute<String>(this, 'parameter_data');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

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
