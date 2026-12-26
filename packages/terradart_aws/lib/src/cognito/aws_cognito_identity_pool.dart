// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../cognito/aws_cognito_user_pool_client.dart'
    show AwsCognitoUserPoolClient;
import '../iam/aws_iam_openid_connect_provider.dart'
    show AwsIamOpenidConnectProvider;
import '../iam/aws_iam_saml_provider.dart' show AwsIamSamlProvider;

/// Sensitive field paths for `aws_cognito_identity_pool`.
const Set<String> _awsCognitoIdentityPoolSensitive = <String>{};

/// Typed helper for the `cognito_identity_providers` block of
/// `aws_cognito_identity_pool` (derived from provider schema).
@immutable
final class CognitoIdentityPoolCognitoIdentityProviders {
  const CognitoIdentityPoolCognitoIdentityProviders({
    this.clientId,
    this.providerName,
    this.serverSideTokenCheck,
  });

  final RefTo<AwsCognitoUserPoolClient>? clientId;

  final TfArg<String>? providerName;

  final TfArg<bool>? serverSideTokenCheck;

  @internal
  Map<String, Object?> encode() => {
    'client_id': ?clientId?.encodeAs('id').toTfJson(),
    'provider_name': ?providerName?.toTfJson(),
    'server_side_token_check': ?serverSideTokenCheck?.toTfJson(),
  };
}

/// Factory wrapper for `aws_cognito_identity_pool`.
final class AwsCognitoIdentityPool extends Resource {
  AwsCognitoIdentityPool(
    super.localName, {
    TfArg<bool>? allowClassicFlow,
    TfArg<bool>? allowUnauthenticatedIdentities,
    TfArg<String>? developerProviderName,
    required TfArg<String> identityPoolName,
    TfArg<List<RefTo<AwsIamOpenidConnectProvider>>>? openidConnectProviderArns,
    TfArg<String>? region,
    TfArg<List<RefTo<AwsIamSamlProvider>>>? samlProviderArns,
    TfArg<Map<String, String>>? supportedLoginProviders,
    TfArg<Map<String, String>>? tags,
    List<CognitoIdentityPoolCognitoIdentityProviders>? cognitoIdentityProviders,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'allow_classic_flow': ?allowClassicFlow,
           'allow_unauthenticated_identities': ?allowUnauthenticatedIdentities,
           'developer_provider_name': ?developerProviderName,
           'identity_pool_name': identityPoolName,
           'openid_connect_provider_arns': ?openidConnectProviderArns?.encodeAs(
             'arn',
           ),
           'region': ?region,
           'saml_provider_arns': ?samlProviderArns?.encodeAs('arn'),
           'supported_login_providers': ?supportedLoginProviders,
           'tags': ?tags,
           if (cognitoIdentityProviders != null)
             'cognito_identity_providers': TfArg.literal([
               for (final e in cognitoIdentityProviders) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_cognito_identity_pool';

  @override
  Set<String> get sensitiveFields => _awsCognitoIdentityPoolSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsCognitoIdentityPool>`.
  RefTo<AwsCognitoIdentityPool> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `allow_classic_flow` attribute.
  TfRef<bool> get allowClassicFlow =>
      TfRef.attribute<bool>(this, 'allow_classic_flow');

  /// Reference to `allow_unauthenticated_identities` attribute.
  TfRef<bool> get allowUnauthenticatedIdentities =>
      TfRef.attribute<bool>(this, 'allow_unauthenticated_identities');

  /// Reference to `developer_provider_name` attribute.
  TfRef<String> get developerProviderName =>
      TfRef.attribute<String>(this, 'developer_provider_name');

  /// Reference to `identity_pool_name` attribute.
  TfRef<String> get identityPoolName =>
      TfRef.attribute<String>(this, 'identity_pool_name');

  /// Reference to `openid_connect_provider_arns` attribute.
  TfRef<List<String>> get openidConnectProviderArns =>
      TfRef.attribute<List<String>>(this, 'openid_connect_provider_arns');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `saml_provider_arns` attribute.
  TfRef<List<String>> get samlProviderArns =>
      TfRef.attribute<List<String>>(this, 'saml_provider_arns');

  /// Reference to `supported_login_providers` attribute.
  TfRef<Map<String, String>> get supportedLoginProviders =>
      TfRef.attribute<Map<String, String>>(this, 'supported_login_providers');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
