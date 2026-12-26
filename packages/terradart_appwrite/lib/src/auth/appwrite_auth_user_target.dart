// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../auth/appwrite_auth_user.dart' show AppwriteAuthUser;
import '../messaging/appwrite_messaging_provider.dart'
    show AppwriteMessagingProvider;
import '../project/appwrite_project.dart' show AppwriteProject;

/// Sensitive field paths for `appwrite_auth_user_target`.
const Set<String> _appwriteAuthUserTargetSensitive = <String>{};

/// Auth User Target Provider enum for `provider_type`.
extension type const AuthUserTargetProviderType._(TfArg<String> _)
    implements TfArg<String> {
  AuthUserTargetProviderType.variable(String name)
    : this._(TfArg.variable(name));
  AuthUserTargetProviderType.expression(String template)
    : this._(TfArg.expression(template));
  const AuthUserTargetProviderType.arg(TfArg<String> arg) : this._(arg);

  static const email = AuthUserTargetProviderType._(TfArgLiteral('email'));
  static const sms = AuthUserTargetProviderType._(TfArgLiteral('sms'));
  static const push = AuthUserTargetProviderType._(TfArgLiteral('push'));

  static const List<AuthUserTargetProviderType> values = [email, sms, push];
}

/// Factory wrapper for `appwrite_auth_user_target`.
///
/// Manages a messaging target of an Appwrite user: an email address, phone
/// number or push token that messages can be sent to, and that
/// appwrite_messaging_subscriber can subscribe to a topic.
final class AppwriteAuthUserTarget extends Resource {
  AppwriteAuthUserTarget(
    super.localName, {
    required TfArg<String> identifier,
    TfArg<String>? name,
    RefTo<AppwriteProject>? projectId,
    RefTo<AppwriteMessagingProvider>? providerId,
    required AuthUserTargetProviderType providerType,
    required RefTo<AppwriteAuthUser> userId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'identifier': identifier,
           'name': ?name,
           'project_id': ?projectId?.encodeAs('id'),
           'provider_id': ?providerId?.encodeAs('id'),
           'provider_type': providerType,
           'user_id': userId.encodeAs('id'),
         },
       );

  static const String tfType = 'appwrite_auth_user_target';

  @override
  Set<String> get sensitiveFields => _appwriteAuthUserTargetSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AppwriteAuthUserTarget>`.
  RefTo<AppwriteAuthUserTarget> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `expired` attribute.
  TfRef<bool> get expired => TfRef.attribute<bool>(this, 'expired');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `identifier` attribute.
  TfRef<String> get identifier => TfRef.attribute<String>(this, 'identifier');

  /// Reference to `project_id` attribute.
  TfRef<String> get projectId => TfRef.attribute<String>(this, 'project_id');

  /// Reference to `provider_id` attribute.
  TfRef<String> get providerId => TfRef.attribute<String>(this, 'provider_id');

  /// Reference to `provider_type` attribute.
  TfRef<String> get providerType =>
      TfRef.attribute<String>(this, 'provider_type');

  /// Reference to `user_id` attribute.
  TfRef<String> get userId => TfRef.attribute<String>(this, 'user_id');
}
