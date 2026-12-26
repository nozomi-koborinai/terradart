// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../cognito/aws_cognito_user_pool.dart' show AwsCognitoUserPool;
import '../cognito/aws_cognito_user_pool_client.dart'
    show AwsCognitoUserPoolClient;

/// Sensitive field paths for `aws_cognito_user_pool_ui_customization`.
const Set<String> _awsCognitoUserPoolUiCustomizationSensitive = <String>{};

/// Factory wrapper for `aws_cognito_user_pool_ui_customization`.
final class AwsCognitoUserPoolUiCustomization extends Resource {
  AwsCognitoUserPoolUiCustomization(
    super.localName, {
    RefTo<AwsCognitoUserPoolClient>? clientId,
    TfArg<String>? css,
    TfArg<String>? imageFile,
    TfArg<String>? region,
    required RefTo<AwsCognitoUserPool> userPoolId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'client_id': ?clientId?.encodeAs('id'),
           'css': ?css,
           'image_file': ?imageFile,
           'region': ?region,
           'user_pool_id': userPoolId.encodeAs('id'),
         },
       );

  static const String tfType = 'aws_cognito_user_pool_ui_customization';

  @override
  Set<String> get sensitiveFields =>
      _awsCognitoUserPoolUiCustomizationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsCognitoUserPoolUiCustomization>`.
  RefTo<AwsCognitoUserPoolUiCustomization> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `creation_date` attribute.
  TfRef<String> get creationDate =>
      TfRef.attribute<String>(this, 'creation_date');

  /// Reference to `css_version` attribute.
  TfRef<String> get cssVersion => TfRef.attribute<String>(this, 'css_version');

  /// Reference to `image_url` attribute.
  TfRef<String> get imageUrl => TfRef.attribute<String>(this, 'image_url');

  /// Reference to `last_modified_date` attribute.
  TfRef<String> get lastModifiedDate =>
      TfRef.attribute<String>(this, 'last_modified_date');

  /// Reference to `client_id` attribute.
  TfRef<String> get clientId => TfRef.attribute<String>(this, 'client_id');

  /// Reference to `css` attribute.
  TfRef<String> get css => TfRef.attribute<String>(this, 'css');

  /// Reference to `image_file` attribute.
  TfRef<String> get imageFile => TfRef.attribute<String>(this, 'image_file');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `user_pool_id` attribute.
  TfRef<String> get userPoolId => TfRef.attribute<String>(this, 'user_pool_id');
}
