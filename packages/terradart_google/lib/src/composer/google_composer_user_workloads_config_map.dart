// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../composer/google_composer_environment.dart'
    show GoogleComposerEnvironment;

/// Sensitive field paths for `google_composer_user_workloads_config_map`.
const Set<String> _googleComposerUserWorkloadsConfigMapSensitive = <String>{};

/// Factory wrapper for `google_composer_user_workloads_config_map`.
///
/// User workloads ConfigMap used by Airflow tasks that run with Kubernetes
/// Executor or KubernetesPodOperator. Intended for Composer 3 Environments.
///
/// Composer **user workloads ConfigMap** on a [GoogleComposerEnvironment].
///
/// **Cost:** no separate Cloud Billing Catalog SKU under Composer
/// `1992-3666-B975` — ConfigMap metadata on the parent environment.
/// Deferred with the environment (no apply-smoke quickstart).
///
/// Example:
/// ```dart
/// final env = add(GoogleComposerEnvironment('env', name: .literal('env')));
/// GoogleComposerUserWorkloadsConfigMap(
///   'cfg',
///   name: TfArg.literal('app-config'),
///   environment: env.ref,
///   region: TfArg.literal('us-central1'),
///   data: TfArg.literal({
///     'KEY': 'value',
///   }),
/// );
/// ```
final class GoogleComposerUserWorkloadsConfigMap extends Resource {
  GoogleComposerUserWorkloadsConfigMap(
    super.localName, {
    required TfArg<String> name,
    required RefTo<GoogleComposerEnvironment> environment,
    TfArg<String>? region,
    TfArg<Map<String, String>>? data,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'environment': environment.encodeAs('name'),
           'region': ?region,
           'data': ?data,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_composer_user_workloads_config_map';

  @override
  Set<String> get sensitiveFields =>
      _googleComposerUserWorkloadsConfigMapSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleComposerUserWorkloadsConfigMap>`.
  RefTo<GoogleComposerUserWorkloadsConfigMap> get ref => RefTo.of(this);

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
