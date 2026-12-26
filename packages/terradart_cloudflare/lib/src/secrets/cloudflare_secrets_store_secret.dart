// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../secrets/cloudflare_secrets_store.dart' show CloudflareSecretsStore;

/// Sensitive field paths for `cloudflare_secrets_store_secret`.
const Set<String> _cloudflareSecretsStoreSecretSensitive = <String>{'value'};

/// Secrets Store Secret enum for `scopes`.
extension type const SecretsStoreSecretScopes._(TfArg<String> _)
    implements TfArg<String> {
  SecretsStoreSecretScopes.variable(String name) : this._(TfArg.variable(name));
  SecretsStoreSecretScopes.expression(String template)
    : this._(TfArg.expression(template));
  const SecretsStoreSecretScopes.arg(TfArg<String> arg) : this._(arg);
  SecretsStoreSecretScopes.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const workers = SecretsStoreSecretScopes._(TfArgLiteral('workers'));
  static const aiGateway = SecretsStoreSecretScopes._(
    TfArgLiteral('ai_gateway'),
  );
  static const dex = SecretsStoreSecretScopes._(TfArgLiteral('dex'));
  static const access = SecretsStoreSecretScopes._(TfArgLiteral('access'));
  static const containers = SecretsStoreSecretScopes._(
    TfArgLiteral('containers'),
  );
  static const websearch = SecretsStoreSecretScopes._(
    TfArgLiteral('websearch'),
  );
  static const agents = SecretsStoreSecretScopes._(TfArgLiteral('agents'));

  static const List<SecretsStoreSecretScopes> values = [
    workers,
    aiGateway,
    dex,
    access,
    containers,
    websearch,
    agents,
  ];
}

/// Factory wrapper for `cloudflare_secrets_store_secret`.
///
/// Accepted Permissions
///
/// - `Secrets Store Read` - `Secrets Store Write`
final class CloudflareSecretsStoreSecret extends Resource {
  CloudflareSecretsStoreSecret(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    TfArg<String>? comment,
    required TfArg<String> name,
    List<SecretsStoreSecretScopes>? scopes,
    required RefTo<CloudflareSecretsStore> storeId,
    required Sensitive<String> value,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'comment': ?comment,
           'name': name,
           'scopes': ?scopes?.encode(),
           'store_id': storeId.encodeAs('id'),
           'value': value,
         },
       );

  static const String tfType = 'cloudflare_secrets_store_secret';

  @override
  Set<String> get sensitiveFields => _cloudflareSecretsStoreSecretSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareSecretsStoreSecret>`.
  RefTo<CloudflareSecretsStoreSecret> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created` attribute.
  TfRef<String> get created => TfRef.attribute<String>(this, 'created');

  /// Reference to `modified` attribute.
  TfRef<String> get modified => TfRef.attribute<String>(this, 'modified');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `comment` attribute.
  TfRef<String> get comment => TfRef.attribute<String>(this, 'comment');

  /// Reference to `scopes` attribute.
  TfRef<List<String>> get scopes =>
      TfRef.attribute<List<String>>(this, 'scopes');

  /// Reference to `store_id` attribute.
  TfRef<String> get storeId => TfRef.attribute<String>(this, 'store_id');

  /// Reference to `value` attribute.
  TfRef<String> get value => TfRef.attribute<String>(this, 'value');
}
