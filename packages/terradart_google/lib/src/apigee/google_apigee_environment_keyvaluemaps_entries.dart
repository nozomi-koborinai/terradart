// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../apigee/google_apigee_environment_keyvaluemaps.dart'
    show GoogleApigeeEnvironmentKeyvaluemaps;

/// Sensitive field paths for `google_apigee_environment_keyvaluemaps_entries`.
const Set<String> _googleApigeeEnvironmentKeyvaluemapsEntriesSensitive =
    <String>{};

/// Factory wrapper for `google_apigee_environment_keyvaluemaps_entries`.
///
/// Creates key value entries in a key value map scoped to an environment.
///
/// Apigee **environment KVM entry** — one key/value inside an environment
/// key-value map.
///
/// **Cost / apply:** gcp-cost: no KeyValue/KVM SKU under Apigee
/// `1C2D-8C78-EC58` (list_skus keyword KeyValue/KVM → 0). billing-behavior:
/// requires never_apply [GoogleApigeeEnvironment] /
/// [GoogleApigeeEnvironmentKeyvaluemaps]. Debt-only on
/// `terradart-validate`. **Never** wire into apply-smoke.
final class GoogleApigeeEnvironmentKeyvaluemapsEntries extends Resource {
  GoogleApigeeEnvironmentKeyvaluemapsEntries(
    super.localName, {
    required TfArg<String> name,
    required RefTo<GoogleApigeeEnvironmentKeyvaluemaps> envKeyvaluemapId,
    required TfArg<String> value,
    TfArg<String>? deletionPolicy,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'env_keyvaluemap_id': envKeyvaluemapId.encodeAs('id'),
           'value': value,
           'deletion_policy': ?deletionPolicy,
         },
       );

  static const String tfType = 'google_apigee_environment_keyvaluemaps_entries';

  @override
  Set<String> get sensitiveFields =>
      _googleApigeeEnvironmentKeyvaluemapsEntriesSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleApigeeEnvironmentKeyvaluemapsEntries>`.
  RefTo<GoogleApigeeEnvironmentKeyvaluemapsEntries> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `env_keyvaluemap_id` attribute.
  TfRef<String> get envKeyvaluemapId =>
      TfRef.attribute<String>(this, 'env_keyvaluemap_id');

  /// Reference to `value` attribute.
  TfRef<String> get value => TfRef.attribute<String>(this, 'value');
}
