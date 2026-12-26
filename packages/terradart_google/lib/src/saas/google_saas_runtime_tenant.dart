// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../saas/google_saas_runtime_saas.dart' show GoogleSaasRuntimeSaas;

/// Sensitive field paths for `google_saas_runtime_tenant`.
const Set<String> _googleSaasRuntimeTenantSensitive = <String>{};

/// Factory wrapper for `google_saas_runtime_tenant`.
///
/// The Tenant resource represents the service producer's view of a service
/// instance created for a consumer. It enables the association between the
/// service producer's managed resources and the end consumer.
final class GoogleSaasRuntimeTenant extends Resource {
  GoogleSaasRuntimeTenant(
    super.localName, {
    required TfArg<String> tenantId,
    required TfArg<String> location,
    required RefTo<GoogleSaasRuntimeSaas> saas,
    TfArg<String>? consumerResource,
    TfArg<Map<String, String>>? labels,
    TfArg<Map<String, String>>? annotations,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'tenant_id': tenantId,
           'location': location,
           'saas': saas.encodeAs('id'),
           'consumer_resource': ?consumerResource,
           'labels': ?labels,
           'annotations': ?annotations,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_saas_runtime_tenant';

  @override
  Set<String> get sensitiveFields => _googleSaasRuntimeTenantSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleSaasRuntimeTenant>`.
  RefTo<GoogleSaasRuntimeTenant> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `effective_annotations` attribute.
  TfRef<Map<String, String>> get effectiveAnnotations =>
      TfRef.attribute<Map<String, String>>(this, 'effective_annotations');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `uid` attribute.
  TfRef<String> get uid => TfRef.attribute<String>(this, 'uid');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `annotations` attribute.
  TfRef<Map<String, String>> get annotations =>
      TfRef.attribute<Map<String, String>>(this, 'annotations');

  /// Reference to `consumer_resource` attribute.
  TfRef<String> get consumerResource =>
      TfRef.attribute<String>(this, 'consumer_resource');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `saas` attribute.
  TfRef<String> get saas => TfRef.attribute<String>(this, 'saas');

  /// Reference to `tenant_id` attribute.
  TfRef<String> get tenantId => TfRef.attribute<String>(this, 'tenant_id');
}
