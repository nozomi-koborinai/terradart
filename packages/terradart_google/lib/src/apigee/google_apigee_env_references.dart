// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../apigee/google_apigee_environment.dart' show GoogleApigeeEnvironment;

/// Sensitive field paths for `google_apigee_env_references`.
const Set<String> _googleApigeeEnvReferencesSensitive = <String>{};

/// Apigee Env References Resource enum for `resource_type`.
extension type const ApigeeEnvReferencesResourceType._(TfArg<String> _)
    implements TfArg<String> {
  ApigeeEnvReferencesResourceType.variable(String name)
    : this._(TfArg.variable(name));
  ApigeeEnvReferencesResourceType.expression(String template)
    : this._(TfArg.expression(template));
  const ApigeeEnvReferencesResourceType.arg(TfArg<String> arg) : this._(arg);

  static const keystore = ApigeeEnvReferencesResourceType._(
    TfArgLiteral('KeyStore'),
  );
  static const truststore = ApigeeEnvReferencesResourceType._(
    TfArgLiteral('TrustStore'),
  );

  static const List<ApigeeEnvReferencesResourceType> values = [
    keystore,
    truststore,
  ];
}

/// Factory wrapper for `google_apigee_env_references`.
///
/// An `Environment Reference` in Apigee.
///
/// Apigee **environment reference** — named pointer to a keystore/truststore
/// (or other resource) inside an environment.
///
/// **Cost / apply:** gcp-cost: no Reference SKU under Apigee
/// `1C2D-8C78-EC58` (list_skus keyword Reference → 0). billing-behavior:
/// requires a never_apply [GoogleApigeeEnvironment]. Debt-only on
/// `terradart-validate`. **Never** wire into apply-smoke.
final class GoogleApigeeEnvReferences extends Resource {
  GoogleApigeeEnvReferences(
    super.localName, {
    required TfArg<String> name,
    required RefTo<GoogleApigeeEnvironment> envId,
    required TfArg<String> refers,
    required ApigeeEnvReferencesResourceType resourceType,
    TfArg<String>? description,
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
           'refers': refers,
           'resource_type': resourceType,
           'description': ?description,
           'deletion_policy': ?deletionPolicy,
         },
       );

  static const String tfType = 'google_apigee_env_references';

  @override
  Set<String> get sensitiveFields => _googleApigeeEnvReferencesSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleApigeeEnvReferences>`.
  RefTo<GoogleApigeeEnvReferences> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `env_id` attribute.
  TfRef<String> get envId => TfRef.attribute<String>(this, 'env_id');

  /// Reference to `refers` attribute.
  TfRef<String> get refers => TfRef.attribute<String>(this, 'refers');

  /// Reference to `resource_type` attribute.
  TfRef<String> get resourceType =>
      TfRef.attribute<String>(this, 'resource_type');
}
