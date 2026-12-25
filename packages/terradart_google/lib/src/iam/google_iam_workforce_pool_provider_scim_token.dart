// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../iam/google_iam_workforce_pool.dart' show GoogleIamWorkforcePool;
import '../iam/google_iam_workforce_pool_provider.dart'
    show GoogleIamWorkforcePoolProvider;
import '../iam/google_iam_workforce_pool_provider_scim_tenant.dart'
    show GoogleIamWorkforcePoolProviderScimTenant;

/// Sensitive field paths for `google_iam_workforce_pool_provider_scim_token`.
const Set<String> _googleIamWorkforcePoolProviderScimTokenSensitive = <String>{
  'security_token',
};

/// Factory wrapper for `google_iam_workforce_pool_provider_scim_token`.
///
/// Represents a SCIM Token for a Workforce Pool Provider Scim Tenant. The SCIM
/// Token is used for authenticating SCIM provisioning requests during the
/// synchronization of user/group identities from external identity provider
/// into Google Cloud using the System for Cross-domain Identity Management
/// (SCIM) protocol. This needs to be provided in the Secret (Long Lived) Token
/// field when configuring SCIM on an IdP.
///
/// Workforce pool SCIM token — leftover factory on the
/// apply-excluded path (synth + `terraform validate` only).
///
/// Needs an organization / folder / external artifact that
/// standalone terradart-validate cannot supply. Do not apply.
final class GoogleIamWorkforcePoolProviderScimToken extends Resource {
  GoogleIamWorkforcePoolProviderScimToken(
    super.localName, {
    TfArg<String>? deletionPolicy,
    TfArg<String>? displayName,
    required TfArg<String> location,
    required RefTo<GoogleIamWorkforcePoolProvider> providerId,
    required RefTo<GoogleIamWorkforcePoolProviderScimTenant> scimTenantId,
    required TfArg<String> scimTokenId,
    required RefTo<GoogleIamWorkforcePool> workforcePoolId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'deletion_policy': ?deletionPolicy,
           'display_name': ?displayName,
           'location': location,
           'provider_id': providerId.encodeAs('provider_id'),
           'scim_tenant_id': scimTenantId.encodeAs('scim_tenant_id'),
           'scim_token_id': scimTokenId,
           'workforce_pool_id': workforcePoolId.encodeAs('workforce_pool_id'),
         },
       );

  static const String tfType = 'google_iam_workforce_pool_provider_scim_token';

  @override
  Set<String> get sensitiveFields =>
      _googleIamWorkforcePoolProviderScimTokenSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleIamWorkforcePoolProviderScimToken>`.
  RefTo<GoogleIamWorkforcePoolProviderScimToken> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `security_token` attribute.
  TfRef<String> get securityToken =>
      TfRef.attribute<String>(this, 'security_token');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `display_name` attribute.
  TfRef<String> get displayName =>
      TfRef.attribute<String>(this, 'display_name');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `provider_id` attribute.
  TfRef<String> get providerId => TfRef.attribute<String>(this, 'provider_id');

  /// Reference to `scim_tenant_id` attribute.
  TfRef<String> get scimTenantId =>
      TfRef.attribute<String>(this, 'scim_tenant_id');

  /// Reference to `scim_token_id` attribute.
  TfRef<String> get scimTokenId =>
      TfRef.attribute<String>(this, 'scim_token_id');

  /// Reference to `workforce_pool_id` attribute.
  TfRef<String> get workforcePoolId =>
      TfRef.attribute<String>(this, 'workforce_pool_id');
}
