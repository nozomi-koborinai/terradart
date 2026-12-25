// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../apigee/google_apigee_environment.dart' show GoogleApigeeEnvironment;

/// Sensitive field paths for `google_apigee_environment_addons_config`.
const Set<String> _googleApigeeEnvironmentAddonsConfigSensitive = <String>{};

/// Factory wrapper for `google_apigee_environment_addons_config`.
///
/// Enable/Disable add-ons for an Apigee environment.
///
/// Apigee **environment add-ons config** (e.g. analytics) on an environment.
///
/// **Cost:** gcp-cost: no environment-addons SKU under Apigee
/// `1C2D-8C78-EC58` beyond parent environment usage hours.
/// billing-behavior: add-on toggles on a never_apply
/// [GoogleApigeeEnvironment]. Deferred with the org Wave.
final class GoogleApigeeEnvironmentAddonsConfig extends Resource {
  GoogleApigeeEnvironmentAddonsConfig(
    super.localName, {
    required RefTo<GoogleApigeeEnvironment> envId,
    TfArg<bool>? analyticsEnabled,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'env_id': envId.encodeAs('id'),
           'analytics_enabled': ?analyticsEnabled,
         },
       );

  static const String tfType = 'google_apigee_environment_addons_config';

  @override
  Set<String> get sensitiveFields =>
      _googleApigeeEnvironmentAddonsConfigSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleApigeeEnvironmentAddonsConfig>`.
  RefTo<GoogleApigeeEnvironmentAddonsConfig> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `analytics_enabled` attribute.
  TfRef<bool> get analyticsEnabled =>
      TfRef.attribute<bool>(this, 'analytics_enabled');

  /// Reference to `env_id` attribute.
  TfRef<String> get envId => TfRef.attribute<String>(this, 'env_id');
}
