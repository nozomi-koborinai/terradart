// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../appsync/aws_appsync_graphql_api.dart' show AwsAppsyncGraphqlApi;

/// Sensitive field paths for `aws_appsync_api_key`.
const Set<String> _awsAppsyncApiKeySensitive = <String>{'key'};

/// Factory wrapper for `aws_appsync_api_key`.
final class AwsAppsyncApiKey extends Resource {
  AwsAppsyncApiKey(
    super.localName, {
    required RefTo<AwsAppsyncGraphqlApi> apiId,
    TfArg<String>? description,
    TfArg<String>? expires,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'api_id': apiId.encodeAs('id'),
           'description': ?description,
           'expires': ?expires,
           'region': ?region,
         },
       );

  static const String tfType = 'aws_appsync_api_key';

  @override
  Set<String> get sensitiveFields => _awsAppsyncApiKeySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsAppsyncApiKey>`.
  RefTo<AwsAppsyncApiKey> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `api_key_id` attribute.
  TfRef<String> get apiKeyId => TfRef.attribute<String>(this, 'api_key_id');

  /// Reference to `key` attribute.
  TfRef<String> get key => TfRef.attribute<String>(this, 'key');

  /// Reference to `api_id` attribute.
  TfRef<String> get apiId => TfRef.attribute<String>(this, 'api_id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `expires` attribute.
  TfRef<String> get expires => TfRef.attribute<String>(this, 'expires');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
