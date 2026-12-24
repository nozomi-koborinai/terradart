// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../project/supabase_project.dart' show SupabaseProject;

/// Sensitive field paths for `supabase_third_party_auth`.
const Set<String> _supabaseThirdPartyAuthSensitive = <String>{};

/// Exactly one of `oidc_issuer_url`, `jwks_url`, `custom_jwks` on `supabase_third_party_auth`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.oidcIssuerUrl(...)`.
sealed class ThirdPartyAuthJwks {
  const ThirdPartyAuthJwks();

  /// Sets `oidc_issuer_url`.
  const factory ThirdPartyAuthJwks.oidcIssuerUrl(TfArg<String> oidcIssuerUrl) =
      ThirdPartyAuthJwksOidcIssuerUrl;

  /// Sets `jwks_url`.
  const factory ThirdPartyAuthJwks.jwksUrl(TfArg<String> jwksUrl) =
      ThirdPartyAuthJwksUrl;

  /// Sets `custom_jwks`.
  const factory ThirdPartyAuthJwks.customJwks(TfArg<String> customJwks) =
      ThirdPartyAuthCustomJwks;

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

/// The [ThirdPartyAuthJwks.oidcIssuerUrl] choice: sets `oidc_issuer_url`.
final class ThirdPartyAuthJwksOidcIssuerUrl extends ThirdPartyAuthJwks {
  const ThirdPartyAuthJwksOidcIssuerUrl(this.oidcIssuerUrl);

  final TfArg<String> oidcIssuerUrl;

  @internal
  @override
  String get blockKey => 'oidc_issuer_url';

  @internal
  @override
  Map<String, Object?> encode() => {
    'oidc_issuer_url': oidcIssuerUrl.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'oidc_issuer_url': oidcIssuerUrl};
}

/// The [ThirdPartyAuthJwks.jwksUrl] choice: sets `jwks_url`.
final class ThirdPartyAuthJwksUrl extends ThirdPartyAuthJwks {
  const ThirdPartyAuthJwksUrl(this.jwksUrl);

  final TfArg<String> jwksUrl;

  @internal
  @override
  String get blockKey => 'jwks_url';

  @internal
  @override
  Map<String, Object?> encode() => {'jwks_url': jwksUrl.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'jwks_url': jwksUrl};
}

/// The [ThirdPartyAuthJwks.customJwks] choice: sets `custom_jwks`.
final class ThirdPartyAuthCustomJwks extends ThirdPartyAuthJwks {
  const ThirdPartyAuthCustomJwks(this.customJwks);

  final TfArg<String> customJwks;

  @internal
  @override
  String get blockKey => 'custom_jwks';

  @internal
  @override
  Map<String, Object?> encode() => {'custom_jwks': customJwks.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'custom_jwks': customJwks};
}

/// Factory wrapper for `supabase_third_party_auth`.
///
/// Registers a third-party auth provider with a Supabase project, so the
/// project accepts JSON Web Tokens (JWTs) the provider issues. The provider
/// must sign its JWTs with asymmetric keys and include a `kid` header. See
/// [Third-party
/// auth](https://supabase.com/docs/guides/auth/third-party/overview) in the
/// Supabase docs. Configure exactly one of `oidc_issuer_url` or `jwks_url`.
/// `custom_jwks` is deprecated. Changing any of them replaces the integration.
final class SupabaseThirdPartyAuth extends Resource {
  SupabaseThirdPartyAuth(
    super.localName, {
    required ThirdPartyAuthJwks jwks,
    required RefTo<SupabaseProject> projectRef,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...jwks.argMap, 'project_ref': projectRef.encodeAs('id')},
       );

  static const String tfType = 'supabase_third_party_auth';

  @override
  Set<String> get sensitiveFields => _supabaseThirdPartyAuthSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<SupabaseThirdPartyAuth>`.
  RefTo<SupabaseThirdPartyAuth> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `inserted_at` attribute.
  TfRef<String> get insertedAt => TfRef.attribute<String>(this, 'inserted_at');

  /// Reference to `resolved_at` attribute.
  TfRef<String> get resolvedAt => TfRef.attribute<String>(this, 'resolved_at');

  /// Reference to `resolved_jwks` attribute.
  TfRef<String> get resolvedJwks =>
      TfRef.attribute<String>(this, 'resolved_jwks');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `custom_jwks` attribute.
  TfRef<String> get customJwks => TfRef.attribute<String>(this, 'custom_jwks');

  /// Reference to `jwks_url` attribute.
  TfRef<String> get jwksUrl => TfRef.attribute<String>(this, 'jwks_url');

  /// Reference to `oidc_issuer_url` attribute.
  TfRef<String> get oidcIssuerUrl =>
      TfRef.attribute<String>(this, 'oidc_issuer_url');

  /// Reference to `project_ref` attribute.
  TfRef<String> get projectRef => TfRef.attribute<String>(this, 'project_ref');
}
