// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../appfabric/aws_appfabric_app_authorization.dart'
    show AwsAppfabricAppAuthorization;
import '../appfabric/aws_appfabric_app_bundle.dart' show AwsAppfabricAppBundle;

/// Sensitive field paths for `aws_appfabric_app_authorization_connection`.
const Set<String> _awsAppfabricAppAuthorizationConnectionSensitive = <String>{};

/// Typed helper for the `auth_request` block of
/// `aws_appfabric_app_authorization_connection` (derived from provider schema).
@immutable
final class AppfabricAppAuthorizationConnectionAuthRequest {
  const AppfabricAppAuthorizationConnectionAuthRequest({
    required this.code,
    required this.redirectUri,
  });

  final TfArg<String> code;

  final TfArg<String> redirectUri;

  @internal
  Map<String, Object?> encode() => {
    'code': code.toTfJson(),
    'redirect_uri': redirectUri.toTfJson(),
  };
}

/// Factory wrapper for `aws_appfabric_app_authorization_connection`.
final class AwsAppfabricAppAuthorizationConnection extends Resource {
  AwsAppfabricAppAuthorizationConnection(
    super.localName, {
    required RefTo<AwsAppfabricAppAuthorization> appAuthorizationArn,
    required RefTo<AwsAppfabricAppBundle> appBundleArn,
    TfArg<String>? region,
    List<AppfabricAppAuthorizationConnectionAuthRequest>? authRequest,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'app_authorization_arn': appAuthorizationArn.encodeAs('arn'),
           'app_bundle_arn': appBundleArn.encodeAs('arn'),
           'region': ?region,
           if (authRequest != null)
             'auth_request': TfArg.literal([
               for (final e in authRequest) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_appfabric_app_authorization_connection';

  @override
  Set<String> get sensitiveFields =>
      _awsAppfabricAppAuthorizationConnectionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsAppfabricAppAuthorizationConnection>`.
  RefTo<AwsAppfabricAppAuthorizationConnection> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `app` attribute.
  TfRef<String> get app => TfRef.attribute<String>(this, 'app');

  /// Reference to `tenant` attribute.
  TfRef<List<Map<String, Object?>>> get tenant =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'tenant');

  /// Reference to `app_authorization_arn` attribute.
  TfRef<String> get appAuthorizationArn =>
      TfRef.attribute<String>(this, 'app_authorization_arn');

  /// Reference to `app_bundle_arn` attribute.
  TfRef<String> get appBundleArn =>
      TfRef.attribute<String>(this, 'app_bundle_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
