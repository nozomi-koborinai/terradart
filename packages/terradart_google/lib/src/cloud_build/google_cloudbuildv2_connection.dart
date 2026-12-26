// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../secret_manager/google_secret_manager_secret_version.dart'
    show GoogleSecretManagerSecretVersion;

/// Sensitive field paths for `google_cloudbuildv2_connection`.
const Set<String> _googleCloudbuildv2ConnectionSensitive = <String>{};

// ===========================================================================
// SCM configuration nested blocks (max_items=1 each). The Cloud Build v2
// connection schema treats the five SCM variants as a mutually-exclusive
// one-of; supplying more than one errors at apply time. All `*_secret_version`
// fields take the self-link of a `google_secret_manager_secret_version` —
// the payload itself stays inside Secret Manager. Schema does NOT mark
// these self-link strings `sensitive` (only the secret's value is); they
// round-trip through state as plain resource paths.
// ===========================================================================

/// `github_config.authorizer_credential` block. OAuth credential of the
/// account that authorized the Cloud Build GitHub App.
@immutable
class Cloudbuildv2ConnectionGithubAuthorizerCredential {
  const Cloudbuildv2ConnectionGithubAuthorizerCredential({
    this.oauthTokenSecretVersion,
  });

  /// Self-link of the [GoogleSecretManagerSecretVersion] holding the
  /// OAuth token (format `projects/*/secrets/*/versions/*`). Optional —
  /// the GitHub App installation can be configured without it during a
  /// staged rollout, but production connections almost always set it.
  final RefTo<GoogleSecretManagerSecretVersion>? oauthTokenSecretVersion;

  Map<String, Object?> toArgMap() => {
    if (oauthTokenSecretVersion != null)
      'oauth_token_secret_version': oauthTokenSecretVersion!
          .encodeAs('id')
          .toTfJson(),
  };
}

/// `github_config` block. Use for connections to github.com (the public
/// GitHub host). For GitHub Enterprise Server pick
/// [Cloudbuildv2ConnectionGithubEnterpriseConfig] instead.
@immutable
class Cloudbuildv2ConnectionGithubConfig {
  const Cloudbuildv2ConnectionGithubConfig({
    this.appInstallationId,
    this.authorizerCredential,
  });

  /// GitHub App installation id (the numeric id GitHub assigns when the
  /// Cloud Build GitHub App is installed on a user / organization).
  final TfArg<int>? appInstallationId;

  /// Nested OAuth authorizer credential.
  final Cloudbuildv2ConnectionGithubAuthorizerCredential? authorizerCredential;

  Map<String, Object?> toArgMap() => {
    if (appInstallationId != null)
      'app_installation_id': appInstallationId!.toTfJson(),
    if (authorizerCredential != null)
      'authorizer_credential': [authorizerCredential!.toArgMap()],
  };
}

/// `service_directory_config` block — shared shape across GitHub
/// Enterprise, GitLab, and Bitbucket Data Center configs. Use when the
/// on-premises SCM host sits behind Service Directory rather than on
/// the public internet.
@immutable
class Cloudbuildv2ConnectionServiceDirectoryConfig {
  const Cloudbuildv2ConnectionServiceDirectoryConfig({required this.service});

  /// Service Directory service name. Format:
  /// `projects/{project}/locations/{location}/namespaces/{namespace}/services/{service}`.
  final TfArg<String> service;

  Map<String, Object?> toArgMap() => {'service': service.toTfJson()};
}

/// `github_enterprise_config` block. Use for GitHub Enterprise Server
/// (self-hosted). Distinct from public-github [Cloudbuildv2ConnectionGithubConfig]
/// — Enterprise uses an App-id + private-key authentication model
/// rather than the public-GitHub OAuth flow.
@immutable
class Cloudbuildv2ConnectionGithubEnterpriseConfig {
  const Cloudbuildv2ConnectionGithubEnterpriseConfig({
    required this.hostUri,
    this.appId,
    this.appInstallationId,
    this.appSlug,
    this.privateKeySecretVersion,
    this.webhookSecretSecretVersion,
    this.serviceDirectoryConfig,
    this.sslCa,
  });

  /// Required. URI of the GitHub Enterprise host (e.g.
  /// `'https://ghe.example.com'`).
  final TfArg<String> hostUri;

  /// Id of the GitHub App created from the manifest.
  final TfArg<int>? appId;

  /// Installation id of the GitHub App on the Enterprise host.
  final TfArg<int>? appInstallationId;

  /// URL-friendly name of the GitHub App.
  final TfArg<String>? appSlug;

  /// Self-link of the [GoogleSecretManagerSecretVersion] holding the
  /// GitHub App private key (format `projects/*/secrets/*/versions/*`).
  final RefTo<GoogleSecretManagerSecretVersion>? privateKeySecretVersion;

  /// Self-link of the [GoogleSecretManagerSecretVersion] holding the
  /// webhook secret used to verify GitHub webhook events.
  final RefTo<GoogleSecretManagerSecretVersion>? webhookSecretSecretVersion;

  /// Optional Service Directory wiring for on-premises GHE servers not
  /// reachable from the public internet.
  final Cloudbuildv2ConnectionServiceDirectoryConfig? serviceDirectoryConfig;

  /// PEM-encoded SSL CA certificate to trust when calling the GHE host
  /// (e.g. for self-signed certificates).
  final TfArg<String>? sslCa;

  Map<String, Object?> toArgMap() => {
    'host_uri': hostUri.toTfJson(),
    if (appId != null) 'app_id': appId!.toTfJson(),
    if (appInstallationId != null)
      'app_installation_id': appInstallationId!.toTfJson(),
    if (appSlug != null) 'app_slug': appSlug!.toTfJson(),
    if (privateKeySecretVersion != null)
      'private_key_secret_version': privateKeySecretVersion!
          .encodeAs('id')
          .toTfJson(),
    if (webhookSecretSecretVersion != null)
      'webhook_secret_secret_version': webhookSecretSecretVersion!
          .encodeAs('id')
          .toTfJson(),
    if (serviceDirectoryConfig != null)
      'service_directory_config': [serviceDirectoryConfig!.toArgMap()],
    if (sslCa != null) 'ssl_ca': sslCa!.toTfJson(),
  };
}

/// Shared shape for `authorizer_credential` / `read_authorizer_credential`
/// blocks on the GitLab, Bitbucket Data Center, and Bitbucket Cloud
/// configs. All three SCMs use a user access token whose value lives in
/// Secret Manager.
@immutable
class Cloudbuildv2ConnectionUserCredential {
  const Cloudbuildv2ConnectionUserCredential({
    required this.userTokenSecretVersion,
  });

  /// Required. Self-link of the [GoogleSecretManagerSecretVersion]
  /// holding the user access token (format
  /// `projects/*/secrets/*/versions/*`).
  final RefTo<GoogleSecretManagerSecretVersion> userTokenSecretVersion;

  Map<String, Object?> toArgMap() => {
    'user_token_secret_version': userTokenSecretVersion
        .encodeAs('id')
        .toTfJson(),
  };
}

/// `gitlab_config` block. Use for gitlab.com or self-hosted GitLab
/// Enterprise.
@immutable
class Cloudbuildv2ConnectionGitlabConfig {
  const Cloudbuildv2ConnectionGitlabConfig({
    required this.webhookSecretSecretVersion,
    required this.readAuthorizerCredential,
    required this.authorizerCredential,
    this.hostUri,
    this.serviceDirectoryConfig,
    this.sslCa,
  });

  /// Required. Self-link of the [GoogleSecretManagerSecretVersion]
  /// holding the webhook secret used to verify GitLab webhook events.
  /// Immutable after creation per schema.
  final RefTo<GoogleSecretManagerSecretVersion> webhookSecretSecretVersion;

  /// Required. GitLab personal access token with the minimum `read_api`
  /// scope. Used by Cloud Build to enumerate repositories.
  final Cloudbuildv2ConnectionUserCredential readAuthorizerCredential;

  /// Required. GitLab personal access token with the `api` scope. Used
  /// by Cloud Build for mutating operations (webhook management, etc.).
  final Cloudbuildv2ConnectionUserCredential authorizerCredential;

  /// URI of the GitLab Enterprise host. Defaults to `https://gitlab.com`
  /// when omitted (set this for self-hosted GitLab Enterprise).
  final TfArg<String>? hostUri;

  /// Optional Service Directory wiring for on-premises GitLab Enterprise
  /// servers.
  final Cloudbuildv2ConnectionServiceDirectoryConfig? serviceDirectoryConfig;

  /// PEM-encoded SSL CA certificate to trust when calling the GitLab host.
  final TfArg<String>? sslCa;

  Map<String, Object?> toArgMap() => {
    'webhook_secret_secret_version': webhookSecretSecretVersion
        .encodeAs('id')
        .toTfJson(),
    'read_authorizer_credential': [readAuthorizerCredential.toArgMap()],
    'authorizer_credential': [authorizerCredential.toArgMap()],
    if (hostUri != null) 'host_uri': hostUri!.toTfJson(),
    if (serviceDirectoryConfig != null)
      'service_directory_config': [serviceDirectoryConfig!.toArgMap()],
    if (sslCa != null) 'ssl_ca': sslCa!.toTfJson(),
  };
}

/// `bitbucket_data_center_config` block. Use for self-hosted Bitbucket
/// Data Center (formerly Bitbucket Server). For cloud-hosted Bitbucket
/// pick [Cloudbuildv2ConnectionBitbucketCloudConfig] instead.
@immutable
class Cloudbuildv2ConnectionBitbucketDataCenterConfig {
  const Cloudbuildv2ConnectionBitbucketDataCenterConfig({
    required this.hostUri,
    required this.webhookSecretSecretVersion,
    required this.readAuthorizerCredential,
    required this.authorizerCredential,
    this.serviceDirectoryConfig,
    this.sslCa,
  });

  /// Required. URI of the Bitbucket Data Center host.
  final TfArg<String> hostUri;

  /// Required. Self-link of the [GoogleSecretManagerSecretVersion]
  /// holding the webhook secret. Immutable after creation per schema.
  final RefTo<GoogleSecretManagerSecretVersion> webhookSecretSecretVersion;

  /// Required. HTTP access token with `REPO_READ` access.
  final Cloudbuildv2ConnectionUserCredential readAuthorizerCredential;

  /// Required. HTTP access token with `REPO_ADMIN` scope access.
  final Cloudbuildv2ConnectionUserCredential authorizerCredential;

  /// Optional Service Directory wiring for on-premises Bitbucket Data
  /// Center hosts.
  final Cloudbuildv2ConnectionServiceDirectoryConfig? serviceDirectoryConfig;

  /// PEM-encoded SSL CA certificate to trust when calling the Bitbucket
  /// Data Center host.
  final TfArg<String>? sslCa;

  Map<String, Object?> toArgMap() => {
    'host_uri': hostUri.toTfJson(),
    'webhook_secret_secret_version': webhookSecretSecretVersion
        .encodeAs('id')
        .toTfJson(),
    'read_authorizer_credential': [readAuthorizerCredential.toArgMap()],
    'authorizer_credential': [authorizerCredential.toArgMap()],
    if (serviceDirectoryConfig != null)
      'service_directory_config': [serviceDirectoryConfig!.toArgMap()],
    if (sslCa != null) 'ssl_ca': sslCa!.toTfJson(),
  };
}

/// `bitbucket_cloud_config` block. Use for cloud-hosted Bitbucket
/// (bitbucket.org).
@immutable
class Cloudbuildv2ConnectionBitbucketCloudConfig {
  const Cloudbuildv2ConnectionBitbucketCloudConfig({
    required this.workspace,
    required this.webhookSecretSecretVersion,
    required this.readAuthorizerCredential,
    required this.authorizerCredential,
  });

  /// Required. Bitbucket Cloud Workspace ID being connected to GCP.
  final TfArg<String> workspace;

  /// Required. Self-link of the [GoogleSecretManagerSecretVersion]
  /// holding the webhook secret. Immutable after creation per schema.
  final RefTo<GoogleSecretManagerSecretVersion> webhookSecretSecretVersion;

  /// Required. Access token with `repository` access. Workspace,
  /// project, or repository access tokens are all accepted — using a
  /// system account is recommended.
  final Cloudbuildv2ConnectionUserCredential readAuthorizerCredential;

  /// Required. Access token with `webhook`, `repository`,
  /// `repository:admin`, and `pullrequest` scope access. Same scope of
  /// supported token types as [readAuthorizerCredential].
  final Cloudbuildv2ConnectionUserCredential authorizerCredential;

  Map<String, Object?> toArgMap() => {
    'workspace': workspace.toTfJson(),
    'webhook_secret_secret_version': webhookSecretSecretVersion
        .encodeAs('id')
        .toTfJson(),
    'read_authorizer_credential': [readAuthorizerCredential.toArgMap()],
    'authorizer_credential': [authorizerCredential.toArgMap()],
  };
}

/// At most one of `github_config`, `github_enterprise_config`, `gitlab_config`, `bitbucket_cloud_config`, `bitbucket_data_center_config` on `google_cloudbuildv2_connection`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.githubConfig(...)`.
sealed class Cloudbuildv2ConnectionHost {
  const Cloudbuildv2ConnectionHost();

  /// Sets `github_config`.
  const factory Cloudbuildv2ConnectionHost.githubConfig(
    Cloudbuildv2ConnectionGithubConfig githubConfig,
  ) = Cloudbuildv2ConnectionHostGithubConfig;

  /// Sets `github_enterprise_config`.
  const factory Cloudbuildv2ConnectionHost.githubEnterpriseConfig(
    Cloudbuildv2ConnectionGithubEnterpriseConfig githubEnterpriseConfig,
  ) = Cloudbuildv2ConnectionHostGithubEnterpriseConfig;

  /// Sets `gitlab_config`.
  const factory Cloudbuildv2ConnectionHost.gitlabConfig(
    Cloudbuildv2ConnectionGitlabConfig gitlabConfig,
  ) = Cloudbuildv2ConnectionHostGitlabConfig;

  /// Sets `bitbucket_cloud_config`.
  const factory Cloudbuildv2ConnectionHost.bitbucketCloudConfig(
    Cloudbuildv2ConnectionBitbucketCloudConfig bitbucketCloudConfig,
  ) = Cloudbuildv2ConnectionHostBitbucketCloudConfig;

  /// Sets `bitbucket_data_center_config`.
  const factory Cloudbuildv2ConnectionHost.bitbucketDataCenterConfig(
    Cloudbuildv2ConnectionBitbucketDataCenterConfig bitbucketDataCenterConfig,
  ) = Cloudbuildv2ConnectionHostBitbucketDataCenterConfig;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();

  /// The resource arguments behind [encode], as the caller's
  /// [TfArg]s.
  @internal
  Map<String, TfArg<Object?>> get argMap;
}

/// The [Cloudbuildv2ConnectionHost.githubConfig] choice: sets `github_config`.
final class Cloudbuildv2ConnectionHostGithubConfig
    extends Cloudbuildv2ConnectionHost {
  const Cloudbuildv2ConnectionHostGithubConfig(this.githubConfig);

  final Cloudbuildv2ConnectionGithubConfig githubConfig;

  @internal
  @override
  String get blockKey => 'github_config';

  @internal
  @override
  Map<String, Object?> encode() => {
    'github_config': [githubConfig.toArgMap()],
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'github_config': TfArg.literal([githubConfig.toArgMap()]),
  };
}

/// The [Cloudbuildv2ConnectionHost.githubEnterpriseConfig] choice: sets `github_enterprise_config`.
final class Cloudbuildv2ConnectionHostGithubEnterpriseConfig
    extends Cloudbuildv2ConnectionHost {
  const Cloudbuildv2ConnectionHostGithubEnterpriseConfig(
    this.githubEnterpriseConfig,
  );

  final Cloudbuildv2ConnectionGithubEnterpriseConfig githubEnterpriseConfig;

  @internal
  @override
  String get blockKey => 'github_enterprise_config';

  @internal
  @override
  Map<String, Object?> encode() => {
    'github_enterprise_config': [githubEnterpriseConfig.toArgMap()],
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'github_enterprise_config': TfArg.literal([
      githubEnterpriseConfig.toArgMap(),
    ]),
  };
}

/// The [Cloudbuildv2ConnectionHost.gitlabConfig] choice: sets `gitlab_config`.
final class Cloudbuildv2ConnectionHostGitlabConfig
    extends Cloudbuildv2ConnectionHost {
  const Cloudbuildv2ConnectionHostGitlabConfig(this.gitlabConfig);

  final Cloudbuildv2ConnectionGitlabConfig gitlabConfig;

  @internal
  @override
  String get blockKey => 'gitlab_config';

  @internal
  @override
  Map<String, Object?> encode() => {
    'gitlab_config': [gitlabConfig.toArgMap()],
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'gitlab_config': TfArg.literal([gitlabConfig.toArgMap()]),
  };
}

/// The [Cloudbuildv2ConnectionHost.bitbucketCloudConfig] choice: sets `bitbucket_cloud_config`.
final class Cloudbuildv2ConnectionHostBitbucketCloudConfig
    extends Cloudbuildv2ConnectionHost {
  const Cloudbuildv2ConnectionHostBitbucketCloudConfig(
    this.bitbucketCloudConfig,
  );

  final Cloudbuildv2ConnectionBitbucketCloudConfig bitbucketCloudConfig;

  @internal
  @override
  String get blockKey => 'bitbucket_cloud_config';

  @internal
  @override
  Map<String, Object?> encode() => {
    'bitbucket_cloud_config': [bitbucketCloudConfig.toArgMap()],
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'bitbucket_cloud_config': TfArg.literal([bitbucketCloudConfig.toArgMap()]),
  };
}

/// The [Cloudbuildv2ConnectionHost.bitbucketDataCenterConfig] choice: sets `bitbucket_data_center_config`.
final class Cloudbuildv2ConnectionHostBitbucketDataCenterConfig
    extends Cloudbuildv2ConnectionHost {
  const Cloudbuildv2ConnectionHostBitbucketDataCenterConfig(
    this.bitbucketDataCenterConfig,
  );

  final Cloudbuildv2ConnectionBitbucketDataCenterConfig
  bitbucketDataCenterConfig;

  @internal
  @override
  String get blockKey => 'bitbucket_data_center_config';

  @internal
  @override
  Map<String, Object?> encode() => {
    'bitbucket_data_center_config': [bitbucketDataCenterConfig.toArgMap()],
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'bitbucket_data_center_config': TfArg.literal([
      bitbucketDataCenterConfig.toArgMap(),
    ]),
  };
}

/// Factory wrapper for `google_cloudbuildv2_connection`.
///
/// A connection to a SCM like GitHub, GitHub Enterprise, Bitbucket Data
/// Center/Cloud or GitLab.
///
/// A Cloud Build v2 (2nd-gen) **connection** binds a Google Cloud project
/// to a source-code-management host (GitHub, GitHub Enterprise, GitLab,
/// Bitbucket Data Center, Bitbucket Cloud). It carries the credentials
/// the Cloud Build control plane uses to enumerate repositories, fetch
/// source, and register webhooks — every `google_cloudbuildv2_repository`
/// (see [GoogleCloudbuildv2Repository]) hangs off exactly one connection.
///
/// **SCM one-of**: the optional [host] argument picks at most one of
/// `.githubConfig(...)`, `.githubEnterpriseConfig(...)`,
/// `.gitlabConfig(...)`, `.bitbucketDataCenterConfig(...)`, or
/// `.bitbucketCloudConfig(...)` — the provider treats them as mutually
/// exclusive (`conflicts` in the upstream MagicModules definition). Omit
/// [host] to create an unconfigured connection (rare — usually a
/// placeholder during staged setup).
///
/// **Secret references**: every `*_secret_version` field on the nested
/// SCM configs takes the self-link of a
/// [GoogleSecretManagerSecretVersion] (format
/// `projects/*/secrets/*/versions/*`). The secret payload itself stays
/// in Secret Manager; the connection only stores the reference. Wire
/// these with `oauthVersion.id` so changes to the underlying
/// secret version propagate as a connection update.
///
/// Example (GitHub OAuth connection):
/// ```dart
/// final oauthSecret = add(GoogleSecretManagerSecret(
///   'oauth',
///   secretId: .literal('oauth'),
///   replication: .auto(.new()),
/// ));
/// final oauthSecretVersion = add(GoogleSecretManagerSecretVersion(
///   'oauth_v1',
///   secret: oauthSecret.ref,
///   payload: .writeOnly(
///     secretDataWo: .variable('oauth_token'),
///     secretDataWoVersion: .literal('1'),
///   ),
/// ));
/// final ghConn = GoogleCloudbuildv2Connection(
///   'github',
///   name: TfArg.literal('repo-github'),
///   location: TfArg.literal('us-central1'),
///   host: .githubConfig(
///     .new(
///       appInstallationId: TfArg.literal(123456),
///       authorizerCredential: .new(
///             oauthTokenSecretVersion: oauthSecretVersion.ref,
///           ),
///     ),
///   ),
/// );
/// ```
///
/// Cross-resource references:
/// - Consumed by [GoogleCloudbuildv2Repository] via `parent_connection`
///   = `connection.name`.
///
/// Output-only state:
/// - [installationState]: per-stage installation progress
///   (`PENDING_CREATE_APP` / `PENDING_USER_OAUTH` /
///   `PENDING_INSTALL_APP` / `COMPLETE`).
/// - [reconciling]: server-side reconciliation flag.
/// - [etag]: optimistic-concurrency token.
final class GoogleCloudbuildv2Connection extends Resource {
  GoogleCloudbuildv2Connection(
    super.localName, {
    required TfArg<String> name,
    required TfArg<String> location,
    Cloudbuildv2ConnectionHost? host,
    TfArg<bool>? disabled,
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
           'name': name,
           'location': location,
           ...?host?.argMap,
           'disabled': ?disabled,
           'annotations': ?annotations,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_cloudbuildv2_connection';

  @override
  Set<String> get sensitiveFields => _googleCloudbuildv2ConnectionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleCloudbuildv2Connection>`.
  RefTo<GoogleCloudbuildv2Connection> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `effective_annotations` attribute.
  TfRef<Map<String, String>> get effectiveAnnotations =>
      TfRef.attribute<Map<String, String>>(this, 'effective_annotations');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `installation_state` attribute.
  TfRef<List<Map<String, Object?>>> get installationState =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'installation_state');

  /// Reference to `reconciling` attribute.
  TfRef<bool> get reconciling => TfRef.attribute<bool>(this, 'reconciling');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `annotations` attribute.
  TfRef<Map<String, String>> get annotations =>
      TfRef.attribute<Map<String, String>>(this, 'annotations');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `disabled` attribute.
  TfRef<bool> get disabled => TfRef.attribute<bool>(this, 'disabled');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
