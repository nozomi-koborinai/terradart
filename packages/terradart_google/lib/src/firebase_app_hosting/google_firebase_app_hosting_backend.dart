// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../developer_connect/google_developer_connect_git_repository_link.dart'
    show GoogleDeveloperConnectGitRepositoryLink;
import '../iam/google_service_account.dart' show GoogleServiceAccount;

/// Sensitive field paths for `google_firebase_app_hosting_backend`.
const Set<String> _googleFirebaseAppHostingBackendSensitive = <String>{};

// ===========================================================================
// Enums
// ===========================================================================

/// `serving_locality` -- where App Hosting will serve content from. Set on
/// create; immutable thereafter (changing forces replacement).
/// `regionalStrict` pins serving to the backend's [location]; `globalAccess`
/// lets App Hosting replicate across its global edge fleet.
extension type const AppHostingServingLocality._(TfArg<String> _)
    implements TfArg<String> {
  AppHostingServingLocality.variable(String name)
    : this._(TfArg.variable(name));
  AppHostingServingLocality.expression(String template)
    : this._(TfArg.expression(template));
  const AppHostingServingLocality.arg(TfArg<String> arg) : this._(arg);

  static const regionalStrict = AppHostingServingLocality._(
    TfArgLiteral('REGIONAL_STRICT'),
  );
  static const globalAccess = AppHostingServingLocality._(
    TfArgLiteral('GLOBAL_ACCESS'),
  );

  static const List<AppHostingServingLocality> values = [
    regionalStrict,
    globalAccess,
  ];
}

// ===========================================================================
// codebase block (max_items=1)
// ===========================================================================

/// `codebase` block. Links the backend to a Developer Connect-managed git
/// repository, so commits flowing into the configured branch trigger
/// builds (see [FirebaseAppHostingTrafficRouting.rolloutPolicy]).
@immutable
class FirebaseAppHostingBackendCodebase {
  const FirebaseAppHostingBackendCodebase({
    required this.repository,
    this.rootDirectory,
  });

  /// Developer Connect `gitRepositoryLink` resource name, in the shape
  /// `projects/{project}/locations/{location}/connections/{connection}/gitRepositoryLinks/{repositoryLink}`.
  /// See
  /// https://cloud.google.com/developer-connect/docs/api/reference/rest/v1/projects.locations.connections.gitRepositoryLinks.
  final RefTo<GoogleDeveloperConnectGitRepositoryLink> repository;

  /// Sub-directory inside the repository to use as the deployed app root.
  /// Defaults to the repo root.
  final TfArg<String>? rootDirectory;

  Map<String, Object?> toArgMap() => {
    'repository': repository.encodeAs('name').toTfJson(),
    if (rootDirectory != null) 'root_directory': rootDirectory!.toTfJson(),
  };
}

/// Factory wrapper for `google_firebase_app_hosting_backend`.
///
/// A Backend is the primary resource of App Hosting.
///
/// Required identity:
/// - [localName]: Terraform local name (the address segment after
///   `google_firebase_app_hosting_backend.`).
/// - `backend_id`: Stable identifier of the backend. Used both as the
///   Cloud Run service ID and as a segment of the default `.hosted.app`
///   domain. Lower-case alphanumerics + hyphens.
/// - `location`: GCP region (e.g. `'us-central1'`).
/// - `app_id`: Firebase Web App ID this backend is bound to. See the
///   `app_id` field on
///   https://firebase.google.com/docs/reference/firebase-management/rest/v1beta1/projects.webApps.
/// - `service_account`: Service account email Cloud Build and Cloud Run
///   run as. Must have `roles/firebaseapphosting.computeRunner` or
///   equivalent.
/// - `serving_locality`: Either [AppHostingServingLocality.regionalStrict]
///   (single-region) or [AppHostingServingLocality.globalAccess] (global
///   App Hosting fleet). Immutable -- changing forces replacement.
///
/// Example (regional backend bound to a Developer Connect repo):
/// ```dart
/// final sa = add(GoogleServiceAccount('sa', accountId: .literal('sa')));
/// final backend = GoogleFirebaseAppHostingBackend(
///   'web',
///   backendId: TfArg.literal('web-backend'),
///   location: TfArg.literal('us-central1'),
///   appId: TfArg.literal('1:1234567890:web:abcdef'),
///   serviceAccount: sa.ref,
///   servingLocality: AppHostingServingLocality.regionalStrict,
///   codebase: FirebaseAppHostingBackendCodebase(
///     repository: .literal(
///       'projects/p/locations/us-central1/connections/c/gitRepositoryLinks/r',
///     ),
///     rootDirectory: TfArg.literal('/'),
///   ),
///   displayName: TfArg.literal('Production web backend'),
/// );
/// ```
///
/// Manages a Firebase App Hosting backend. App Hosting is Cloud Run-backed:
/// the backend orchestrates a Cloud Build step (per [GoogleFirebaseAppHostingBuild])
/// followed by a Cloud Run service deployment, with Firebase-side identity
/// integration via [appId]. The single `codebase` block links the backend to
/// a Developer Connect-managed git repository.
final class GoogleFirebaseAppHostingBackend extends Resource {
  GoogleFirebaseAppHostingBackend(
    super.localName, {
    required TfArg<String> backendId,
    required TfArg<String> location,
    required TfArg<String> appId,
    required RefTo<GoogleServiceAccount> serviceAccount,
    required AppHostingServingLocality servingLocality,
    FirebaseAppHostingBackendCodebase? codebase,
    TfArg<String>? environment,
    TfArg<String>? displayName,
    TfArg<Map<String, String>>? annotations,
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
           'backend_id': backendId,
           'location': location,
           'app_id': appId,
           'service_account': serviceAccount.encodeAs('email'),
           'serving_locality': servingLocality,
           if (codebase != null)
             'codebase': TfArg.literal([codebase.toArgMap()]),
           'environment': ?environment,
           'display_name': ?displayName,
           'annotations': ?annotations,
           'labels': ?labels,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_firebase_app_hosting_backend';

  @override
  Set<String> get sensitiveFields => _googleFirebaseAppHostingBackendSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleFirebaseAppHostingBackend>`.
  RefTo<GoogleFirebaseAppHostingBackend> get ref => RefTo.of(this);

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `delete_time` attribute.
  TfRef<String> get deleteTime => TfRef.attribute<String>(this, 'delete_time');

  /// Reference to `effective_annotations` attribute.
  TfRef<Map<String, String>> get effectiveAnnotations =>
      TfRef.attribute<Map<String, String>>(this, 'effective_annotations');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `managed_resources` attribute.
  TfRef<List<Map<String, Object?>>> get managedResources =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'managed_resources');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `annotations` attribute.
  TfRef<Map<String, String>> get annotations =>
      TfRef.attribute<Map<String, String>>(this, 'annotations');

  /// Reference to `app_id` attribute.
  TfRef<String> get appId => TfRef.attribute<String>(this, 'app_id');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `display_name` attribute.
  TfRef<String> get displayName =>
      TfRef.attribute<String>(this, 'display_name');

  /// Reference to `environment` attribute.
  TfRef<String> get environment => TfRef.attribute<String>(this, 'environment');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `service_account` attribute.
  TfRef<String> get serviceAccount =>
      TfRef.attribute<String>(this, 'service_account');

  /// Reference to `serving_locality` attribute.
  TfRef<String> get servingLocality =>
      TfRef.attribute<String>(this, 'serving_locality');

  /// Reference to `name` attribute (full resource path
  /// `projects/{project}/locations/{location}/backends/{backend_id}`).
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute. Same as `name` for this resource.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `backend_id` -- the segment downstream Traffic / Domain
  /// resources expect as their `backend` argument.
  TfRef<String> get backendId => TfRef.attribute<String>(this, 'backend_id');

  /// Reference to `uri` -- the primary HTTPS URL of the backend (resolves
  /// to the underlying Cloud Run service URL or to the active custom
  /// domain once one is attached).
  TfRef<String> get uri => TfRef.attribute<String>(this, 'uri');

  /// Reference to `uid` (server-assigned unique identifier).
  TfRef<String> get uid => TfRef.attribute<String>(this, 'uid');

  /// Reference to `etag` (used for optimistic concurrency).
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');
}
