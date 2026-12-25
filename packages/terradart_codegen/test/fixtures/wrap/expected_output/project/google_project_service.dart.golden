// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import 'google_api.dart' show GoogleApi;

/// Sensitive field paths for `google_project_service`.
const Set<String> _googleProjectServiceSensitive = <String>{};

/// Factory wrapper for `google_project_service`.
///
/// Enables a single Google Cloud API on a project. Each GCP API (Pub/Sub,
/// Cloud Tasks, Secret Manager, Cloud Scheduler, …) requires its matching
/// `google_project_service` resource to be enabled before its resources
/// can be created — typically wired as an explicit `dependsOn` so Terraform
/// applies the API enablement first.
///
/// Required identity:
/// - [localName]: Terraform local name (the address segment after
///   `google_project_service.`).
/// - `service`: the API to enable, a [GoogleApi] constant such as
///   [GoogleApi.pubsub] for `pubsub.googleapis.com`. A Google API without
///   a constant goes through [GoogleApi.custom]; a variable, another
///   resource's attribute or a service outside `googleapis.com` (a Cloud
///   Endpoints service) goes through [GoogleApi.arg].
///
/// Optional knobs:
/// - `project`: explicit project ID; defaults to the provider's `project`
///   when omitted.
/// - `disableOnDestroy`: when `false`, leaves the API enabled if the
///   resource is destroyed. **Recommended `false` for personal/shared
///   projects** — disabling APIs that other resources outside Terraform's
///   knowledge depend on can break unrelated workloads.
/// - `disableDependentServices`: when `true`, also disables any APIs that
///   depend on this one. Default `false`.
///
/// Example pairing with [GooglePubsubTopic]:
/// ```dart
/// final pubsubApi = GoogleProjectService(
///   'pubsub',
///   service: .pubsub,
///   disableOnDestroy: .literal(false),
/// );
///
/// final orders = GooglePubsubTopic(
///   'orders',
///   name: .literal('orders-prod'),
///   dependsOn: [pubsubApi],
/// );
/// ```
final class GoogleProjectService extends Resource {
  GoogleProjectService(
    super.localName, {
    required GoogleApi service,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    TfArg<bool>? disableOnDestroy,
    TfArg<bool>? disableDependentServices,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'service': service,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
           'disable_on_destroy': ?disableOnDestroy,
           'disable_dependent_services': ?disableDependentServices,
         },
       );

  static const String tfType = 'google_project_service';

  @override
  Set<String> get sensitiveFields => _googleProjectServiceSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleProjectService>`.
  RefTo<GoogleProjectService> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `disable_dependent_services` attribute.
  TfRef<bool> get disableDependentServices =>
      TfRef.attribute<bool>(this, 'disable_dependent_services');

  /// Reference to `disable_on_destroy` attribute.
  TfRef<bool> get disableOnDestroy =>
      TfRef.attribute<bool>(this, 'disable_on_destroy');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `service` attribute.
  TfRef<String> get service => TfRef.attribute<String>(this, 'service');
}
