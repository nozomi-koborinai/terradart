// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../service_directory/google_service_directory_service.dart'
    show GoogleServiceDirectoryService;

/// Sensitive field paths for `google_network_services_service_binding`.
const Set<String> _googleNetworkServicesServiceBindingSensitive = <String>{};

/// Factory wrapper for `google_network_services_service_binding`.
///
/// ServiceBinding is the resource that defines a Service Directory Service to
/// be used in a BackendService resource.
///
/// Cloud Service Mesh **service binding** — registers a Service
/// Directory service (`projects/*/locations/*/namespaces/*/services/*`)
/// for use as a BackendService target.
///
/// Upstream is deprecated: creating new bindings is being disabled
/// (Service Directory integration sunset). Prefer BackendService
/// destinations on Http/Grpc/Tcp/Tls routes. Debt-only on
/// `terradart-validate`.
final class GoogleNetworkServicesServiceBinding extends Resource {
  GoogleNetworkServicesServiceBinding(
    super.localName, {
    required TfArg<String> name,
    required RefTo<GoogleServiceDirectoryService> service,
    TfArg<String>? description,
    TfArg<Map<String, String>>? labels,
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
           'service': service.encodeAs('id'),
           'description': ?description,
           'labels': ?labels,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_network_services_service_binding';

  @override
  Set<String> get sensitiveFields =>
      _googleNetworkServicesServiceBindingSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleNetworkServicesServiceBinding>`.
  RefTo<GoogleNetworkServicesServiceBinding> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `service` attribute.
  TfRef<String> get service => TfRef.attribute<String>(this, 'service');
}
