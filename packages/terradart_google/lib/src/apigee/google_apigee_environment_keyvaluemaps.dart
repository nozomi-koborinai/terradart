// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../apigee/google_apigee_environment.dart' show GoogleApigeeEnvironment;

/// Sensitive field paths for `google_apigee_environment_keyvaluemaps`.
const Set<String> _googleApigeeEnvironmentKeyvaluemapsSensitive = <String>{};

/// Factory wrapper for `google_apigee_environment_keyvaluemaps`.
///
/// Collection of key/value string pairs.
///
/// Apigee **environment key-value map** — KVM container in an environment.
///
/// **Cost / apply:** gcp-cost: no KeyValue/KVM SKU under Apigee
/// `1C2D-8C78-EC58` (list_skus keyword KeyValue/KVM → 0). billing-behavior:
/// requires a never_apply [GoogleApigeeEnvironment]. Debt-only on
/// `terradart-validate`. **Never** wire into apply-smoke.
final class GoogleApigeeEnvironmentKeyvaluemaps extends Resource {
  GoogleApigeeEnvironmentKeyvaluemaps(
    super.localName, {
    required TfArg<String> name,
    required RefTo<GoogleApigeeEnvironment> envId,
    TfArg<String>? deletionPolicy,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'env_id': envId.encodeAs('id'),
           'deletion_policy': ?deletionPolicy,
         },
       );

  static const String tfType = 'google_apigee_environment_keyvaluemaps';

  @override
  Set<String> get sensitiveFields =>
      _googleApigeeEnvironmentKeyvaluemapsSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleApigeeEnvironmentKeyvaluemaps>`.
  RefTo<GoogleApigeeEnvironmentKeyvaluemaps> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `env_id` attribute.
  TfRef<String> get envId => TfRef.attribute<String>(this, 'env_id');
}
