// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../project/appwrite_project.dart' show AppwriteProject;

/// Sensitive field paths for `appwrite_project_oauth_provider`.
const Set<String> _appwriteProjectOauthProviderSensitive = <String>{
  'client_secret',
  'client_secret_wo',
};

/// Project Oauth Provider enum for `provider_id`.
extension type const ProjectOauthProviderName._(TfArg<String> _)
    implements TfArg<String> {
  ProjectOauthProviderName.variable(String name) : this._(TfArg.variable(name));
  ProjectOauthProviderName.expression(String template)
    : this._(TfArg.expression(template));
  const ProjectOauthProviderName.arg(TfArg<String> arg) : this._(arg);

  static const amazon = ProjectOauthProviderName._(TfArgLiteral('amazon'));
  static const apple = ProjectOauthProviderName._(TfArgLiteral('apple'));
  static const appwrite = ProjectOauthProviderName._(TfArgLiteral('appwrite'));
  static const atlassian = ProjectOauthProviderName._(
    TfArgLiteral('atlassian'),
  );
  static const auth0 = ProjectOauthProviderName._(TfArgLiteral('auth0'));
  static const authentik = ProjectOauthProviderName._(
    TfArgLiteral('authentik'),
  );
  static const autodesk = ProjectOauthProviderName._(TfArgLiteral('autodesk'));
  static const bird = ProjectOauthProviderName._(TfArgLiteral('bird'));
  static const bitbucket = ProjectOauthProviderName._(
    TfArgLiteral('bitbucket'),
  );
  static const bitly = ProjectOauthProviderName._(TfArgLiteral('bitly'));
  static const box = ProjectOauthProviderName._(TfArgLiteral('box'));
  static const cloudflare = ProjectOauthProviderName._(
    TfArgLiteral('cloudflare'),
  );
  static const dailymotion = ProjectOauthProviderName._(
    TfArgLiteral('dailymotion'),
  );
  static const discord = ProjectOauthProviderName._(TfArgLiteral('discord'));
  static const disqus = ProjectOauthProviderName._(TfArgLiteral('disqus'));
  static const dropbox = ProjectOauthProviderName._(TfArgLiteral('dropbox'));
  static const etsy = ProjectOauthProviderName._(TfArgLiteral('etsy'));
  static const facebook = ProjectOauthProviderName._(TfArgLiteral('facebook'));
  static const figma = ProjectOauthProviderName._(TfArgLiteral('figma'));
  static const fusionauth = ProjectOauthProviderName._(
    TfArgLiteral('fusionauth'),
  );
  static const github = ProjectOauthProviderName._(TfArgLiteral('github'));
  static const gitlab = ProjectOauthProviderName._(TfArgLiteral('gitlab'));
  static const google = ProjectOauthProviderName._(TfArgLiteral('google'));
  static const huggingface = ProjectOauthProviderName._(
    TfArgLiteral('huggingface'),
  );
  static const instagram = ProjectOauthProviderName._(
    TfArgLiteral('instagram'),
  );
  static const kakao = ProjectOauthProviderName._(TfArgLiteral('kakao'));
  static const keycloak = ProjectOauthProviderName._(TfArgLiteral('keycloak'));
  static const kick = ProjectOauthProviderName._(TfArgLiteral('kick'));
  static const line = ProjectOauthProviderName._(TfArgLiteral('line'));
  static const linear = ProjectOauthProviderName._(TfArgLiteral('linear'));
  static const linkedin = ProjectOauthProviderName._(TfArgLiteral('linkedin'));
  static const microsoft = ProjectOauthProviderName._(
    TfArgLiteral('microsoft'),
  );
  static const naver = ProjectOauthProviderName._(TfArgLiteral('naver'));
  static const netlify = ProjectOauthProviderName._(TfArgLiteral('netlify'));
  static const notion = ProjectOauthProviderName._(TfArgLiteral('notion'));
  static const oidc = ProjectOauthProviderName._(TfArgLiteral('oidc'));
  static const okta = ProjectOauthProviderName._(TfArgLiteral('okta'));
  static const patreon = ProjectOauthProviderName._(TfArgLiteral('patreon'));
  static const paypal = ProjectOauthProviderName._(TfArgLiteral('paypal'));
  static const paypalSandbox = ProjectOauthProviderName._(
    TfArgLiteral('paypalSandbox'),
  );
  static const podio = ProjectOauthProviderName._(TfArgLiteral('podio'));
  static const railway = ProjectOauthProviderName._(TfArgLiteral('railway'));
  static const reddit = ProjectOauthProviderName._(TfArgLiteral('reddit'));
  static const resend = ProjectOauthProviderName._(TfArgLiteral('resend'));
  static const roblox = ProjectOauthProviderName._(TfArgLiteral('roblox'));
  static const salesforce = ProjectOauthProviderName._(
    TfArgLiteral('salesforce'),
  );
  static const slack = ProjectOauthProviderName._(TfArgLiteral('slack'));
  static const spotify = ProjectOauthProviderName._(TfArgLiteral('spotify'));
  static const strava = ProjectOauthProviderName._(TfArgLiteral('strava'));
  static const stripe = ProjectOauthProviderName._(TfArgLiteral('stripe'));
  static const supabase = ProjectOauthProviderName._(TfArgLiteral('supabase'));
  static const tiktok = ProjectOauthProviderName._(TfArgLiteral('tiktok'));
  static const tradeshift = ProjectOauthProviderName._(
    TfArgLiteral('tradeshift'),
  );
  static const tradeshiftBox = ProjectOauthProviderName._(
    TfArgLiteral('tradeshiftBox'),
  );
  static const twitch = ProjectOauthProviderName._(TfArgLiteral('twitch'));
  static const vercel = ProjectOauthProviderName._(TfArgLiteral('vercel'));
  static const vipps = ProjectOauthProviderName._(TfArgLiteral('vipps'));
  static const vippsSandbox = ProjectOauthProviderName._(
    TfArgLiteral('vippsSandbox'),
  );
  static const vk = ProjectOauthProviderName._(TfArgLiteral('vk'));
  static const webflow = ProjectOauthProviderName._(TfArgLiteral('webflow'));
  static const wordpress = ProjectOauthProviderName._(
    TfArgLiteral('wordpress'),
  );
  static const workos = ProjectOauthProviderName._(TfArgLiteral('workos'));
  static const x = ProjectOauthProviderName._(TfArgLiteral('x'));
  static const yahoo = ProjectOauthProviderName._(TfArgLiteral('yahoo'));
  static const yandex = ProjectOauthProviderName._(TfArgLiteral('yandex'));
  static const zoho = ProjectOauthProviderName._(TfArgLiteral('zoho'));
  static const zoom = ProjectOauthProviderName._(TfArgLiteral('zoom'));

  static const List<ProjectOauthProviderName> values = [
    amazon,
    apple,
    appwrite,
    atlassian,
    auth0,
    authentik,
    autodesk,
    bird,
    bitbucket,
    bitly,
    box,
    cloudflare,
    dailymotion,
    discord,
    disqus,
    dropbox,
    etsy,
    facebook,
    figma,
    fusionauth,
    github,
    gitlab,
    google,
    huggingface,
    instagram,
    kakao,
    keycloak,
    kick,
    line,
    linear,
    linkedin,
    microsoft,
    naver,
    netlify,
    notion,
    oidc,
    okta,
    patreon,
    paypal,
    paypalSandbox,
    podio,
    railway,
    reddit,
    resend,
    roblox,
    salesforce,
    slack,
    spotify,
    strava,
    stripe,
    supabase,
    tiktok,
    tradeshift,
    tradeshiftBox,
    twitch,
    vercel,
    vipps,
    vippsSandbox,
    vk,
    webflow,
    wordpress,
    workos,
    x,
    yahoo,
    yandex,
    zoho,
    zoom,
  ];
}

/// At most one of `client_secret`, `client_secret_wo` on `appwrite_project_oauth_provider`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.clientSecret(...)`.
sealed class ProjectOauthProviderClientSecret {
  const ProjectOauthProviderClientSecret();

  /// Sets `client_secret`.
  const factory ProjectOauthProviderClientSecret.clientSecret(
    Sensitive<String> clientSecret,
  ) = ProjectOauthProviderClientSecretChoice;

  /// Sets `client_secret_wo`.
  const factory ProjectOauthProviderClientSecret.clientSecretWo(
    Sensitive<String> clientSecretWo,
  ) = ProjectOauthProviderClientSecretWo;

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

/// The [ProjectOauthProviderClientSecret.clientSecret] choice: sets `client_secret`.
final class ProjectOauthProviderClientSecretChoice
    extends ProjectOauthProviderClientSecret {
  const ProjectOauthProviderClientSecretChoice(this.clientSecret);

  final Sensitive<String> clientSecret;

  @internal
  @override
  String get blockKey => 'client_secret';

  @internal
  @override
  Map<String, Object?> encode() => {'client_secret': clientSecret.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'client_secret': clientSecret};
}

/// The [ProjectOauthProviderClientSecret.clientSecretWo] choice: sets `client_secret_wo`.
final class ProjectOauthProviderClientSecretWo
    extends ProjectOauthProviderClientSecret {
  const ProjectOauthProviderClientSecretWo(this.clientSecretWo);

  final Sensitive<String> clientSecretWo;

  @internal
  @override
  String get blockKey => 'client_secret_wo';

  @internal
  @override
  Map<String, Object?> encode() => {
    'client_secret_wo': clientSecretWo.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'client_secret_wo': clientSecretWo,
  };
}

/// Factory wrapper for `appwrite_project_oauth_provider`.
///
/// Configures an OAuth2 sign-in provider of an Appwrite project. Every provider
/// exists in every project, so creating this resource sets the provider up and
/// destroying it disables the provider and clears its credentials.
///
/// [providerId] decides which of the other inputs apply; the provider rejects
/// an input that the chosen provider does not take.
///
/// The `.clientSecretWo` variant of the secret stays out of Terraform state.
/// Raise [clientSecretWoVersion] to apply a new one.
final class AppwriteProjectOauthProvider extends Resource {
  AppwriteProjectOauthProvider(
    super.localName, {
    required ProjectOauthProviderName providerId,
    TfArg<String>? clientId,
    ProjectOauthProviderClientSecret? clientSecret,
    TfArg<num>? clientSecretWoVersion,
    TfArg<bool>? enabled,
    TfArg<List<String>>? prompt,
    TfArg<num>? maxAge,
    TfArg<String>? keyId,
    TfArg<String>? teamId,
    TfArg<String>? tenant,
    TfArg<String>? domain,
    TfArg<String>? endpoint,
    TfArg<String>? realmName,
    TfArg<String>? authorizationServerId,
    TfArg<String>? wellKnownUrl,
    TfArg<String>? authorizationUrl,
    TfArg<String>? tokenUrl,
    TfArg<String>? userInfoUrl,
    TfArg<bool>? nativeEnabled,
    TfArg<List<String>>? nativeClientIds,
    RefTo<AppwriteProject>? projectId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'provider_id': providerId,
           'client_id': ?clientId,
           ...?clientSecret?.argMap,
           'client_secret_wo_version': ?clientSecretWoVersion,
           'enabled': ?enabled,
           'prompt': ?prompt,
           'max_age': ?maxAge,
           'key_id': ?keyId,
           'team_id': ?teamId,
           'tenant': ?tenant,
           'domain': ?domain,
           'endpoint': ?endpoint,
           'realm_name': ?realmName,
           'authorization_server_id': ?authorizationServerId,
           'well_known_url': ?wellKnownUrl,
           'authorization_url': ?authorizationUrl,
           'token_url': ?tokenUrl,
           'user_info_url': ?userInfoUrl,
           'native_enabled': ?nativeEnabled,
           'native_client_ids': ?nativeClientIds,
           'project_id': ?projectId?.encodeAs('id'),
         },
       );

  static const String tfType = 'appwrite_project_oauth_provider';

  @override
  Set<String> get sensitiveFields => _appwriteProjectOauthProviderSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AppwriteProjectOauthProvider>`.
  RefTo<AppwriteProjectOauthProvider> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `authorization_server_id` attribute.
  TfRef<String> get authorizationServerId =>
      TfRef.attribute<String>(this, 'authorization_server_id');

  /// Reference to `authorization_url` attribute.
  TfRef<String> get authorizationUrl =>
      TfRef.attribute<String>(this, 'authorization_url');

  /// Reference to `client_id` attribute.
  TfRef<String> get clientId => TfRef.attribute<String>(this, 'client_id');

  /// Reference to `client_secret` attribute.
  TfRef<String> get clientSecret =>
      TfRef.attribute<String>(this, 'client_secret');

  /// Reference to `client_secret_wo_version` attribute.
  TfRef<num> get clientSecretWoVersion =>
      TfRef.attribute<num>(this, 'client_secret_wo_version');

  /// Reference to `domain` attribute.
  TfRef<String> get domain => TfRef.attribute<String>(this, 'domain');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `endpoint` attribute.
  TfRef<String> get endpoint => TfRef.attribute<String>(this, 'endpoint');

  /// Reference to `key_id` attribute.
  TfRef<String> get keyId => TfRef.attribute<String>(this, 'key_id');

  /// Reference to `max_age` attribute.
  TfRef<num> get maxAge => TfRef.attribute<num>(this, 'max_age');

  /// Reference to `native_client_ids` attribute.
  TfRef<List<String>> get nativeClientIds =>
      TfRef.attribute<List<String>>(this, 'native_client_ids');

  /// Reference to `native_enabled` attribute.
  TfRef<bool> get nativeEnabled =>
      TfRef.attribute<bool>(this, 'native_enabled');

  /// Reference to `project_id` attribute.
  TfRef<String> get projectId => TfRef.attribute<String>(this, 'project_id');

  /// Reference to `prompt` attribute.
  TfRef<List<String>> get prompt =>
      TfRef.attribute<List<String>>(this, 'prompt');

  /// Reference to `provider_id` attribute.
  TfRef<String> get providerId => TfRef.attribute<String>(this, 'provider_id');

  /// Reference to `realm_name` attribute.
  TfRef<String> get realmName => TfRef.attribute<String>(this, 'realm_name');

  /// Reference to `team_id` attribute.
  TfRef<String> get teamId => TfRef.attribute<String>(this, 'team_id');

  /// Reference to `tenant` attribute.
  TfRef<String> get tenant => TfRef.attribute<String>(this, 'tenant');

  /// Reference to `token_url` attribute.
  TfRef<String> get tokenUrl => TfRef.attribute<String>(this, 'token_url');

  /// Reference to `user_info_url` attribute.
  TfRef<String> get userInfoUrl =>
      TfRef.attribute<String>(this, 'user_info_url');

  /// Reference to `well_known_url` attribute.
  TfRef<String> get wellKnownUrl =>
      TfRef.attribute<String>(this, 'well_known_url');
}
