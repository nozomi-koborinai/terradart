// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../composer/google_composer_environment.dart'
    show GoogleComposerEnvironment;
import '../composer/google_composer_user_workloads_config_map.dart';

/// Sensitive field paths for `google_composer_user_workloads_config_map`.
const Set<String> _googleComposerUserWorkloadsConfigMapSensitive = <String>{};

/// Factory wrapper for `google_composer_user_workloads_config_map`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleComposerUserWorkloadsConfigMap extends Data {
  DataGoogleComposerUserWorkloadsConfigMap(
    super.localName, {
    required RefTo<GoogleComposerEnvironment> environment,
    required TfArg<String> name,
    TfArg<String>? project,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'environment': environment.encodeAs('name'),
           'name': name,
           'project': ?project,
           'region': ?region,
         },
       );

  static const String tfType = 'google_composer_user_workloads_config_map';

  @override
  Set<String> get sensitiveFields =>
      _googleComposerUserWorkloadsConfigMapSensitive;

  /// A reference to the `google_composer_user_workloads_config_map` this data source reads, for
  /// arguments typed `RefTo<GoogleComposerUserWorkloadsConfigMap>`.
  RefTo<GoogleComposerUserWorkloadsConfigMap> get ref =>
      refAs<GoogleComposerUserWorkloadsConfigMap>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `data` attribute.
  TfRef<Map<String, String>> get data =>
      TfRef.attribute<Map<String, String>>(this, 'data');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `environment` attribute.
  TfRef<String> get environment => TfRef.attribute<String>(this, 'environment');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
