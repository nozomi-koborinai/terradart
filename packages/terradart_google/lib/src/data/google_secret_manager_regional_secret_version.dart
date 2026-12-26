// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../secret_manager/google_secret_manager_regional_secret.dart'
    show GoogleSecretManagerRegionalSecret;
import '../secret_manager/google_secret_manager_regional_secret_version.dart';

/// Sensitive field paths for `google_secret_manager_regional_secret_version`.
const Set<String> _googleSecretManagerRegionalSecretVersionSensitive = <String>{
  'secret_data',
};

/// Factory wrapper for `google_secret_manager_regional_secret_version`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleSecretManagerRegionalSecretVersion extends Data {
  DataGoogleSecretManagerRegionalSecretVersion(
    super.localName, {
    TfArg<bool>? isSecretDataBase64,
    TfArg<String>? location,
    TfArg<String>? project,
    required RefTo<GoogleSecretManagerRegionalSecret> secret,
    TfArg<String>? version,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'is_secret_data_base64': ?isSecretDataBase64,
           'location': ?location,
           'project': ?project,
           'secret': secret.encodeAs('secret_id'),
           'version': ?version,
         },
       );

  static const String tfType = 'google_secret_manager_regional_secret_version';

  @override
  Set<String> get sensitiveFields =>
      _googleSecretManagerRegionalSecretVersionSensitive;

  /// A reference to the `google_secret_manager_regional_secret_version` this data source reads, for
  /// arguments typed `RefTo<GoogleSecretManagerRegionalSecretVersion>`.
  RefTo<GoogleSecretManagerRegionalSecretVersion> get ref =>
      refAs<GoogleSecretManagerRegionalSecretVersion>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `customer_managed_encryption` attribute.
  TfRef<List<Map<String, Object?>>> get customerManagedEncryption =>
      TfRef.attribute<List<Map<String, Object?>>>(
        this,
        'customer_managed_encryption',
      );

  /// Reference to `destroy_time` attribute.
  TfRef<String> get destroyTime =>
      TfRef.attribute<String>(this, 'destroy_time');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `secret_data` attribute.
  TfRef<String> get secretData => TfRef.attribute<String>(this, 'secret_data');

  /// Reference to `is_secret_data_base64` attribute.
  TfRef<bool> get isSecretDataBase64 =>
      TfRef.attribute<bool>(this, 'is_secret_data_base64');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `secret` attribute.
  TfRef<String> get secret => TfRef.attribute<String>(this, 'secret');

  /// Reference to `version` attribute.
  TfRef<String> get version => TfRef.attribute<String>(this, 'version');
}
