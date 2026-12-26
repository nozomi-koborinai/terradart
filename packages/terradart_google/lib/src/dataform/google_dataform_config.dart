// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../kms/google_kms_crypto_key.dart' show GoogleKmsCryptoKey;

/// Sensitive field paths for `google_dataform_config`.
const Set<String> _googleDataformConfigSensitive = <String>{};

/// Factory wrapper for `google_dataform_config`.
///
/// Config is a singleton resource used to configure the default Dataform
/// settings for a specified location.
///
/// Every location has exactly one config. Destroying this resource only
/// removes it from the Terraform state.
final class GoogleDataformConfig extends Resource {
  GoogleDataformConfig(
    super.localName, {
    required TfArg<String> region,
    RefTo<GoogleKmsCryptoKey>? defaultKmsKeyName,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': region,
           'default_kms_key_name': ?defaultKmsKeyName?.encodeAs('id'),
           'project': ?project,
         },
       );

  static const String tfType = 'google_dataform_config';

  @override
  Set<String> get sensitiveFields => _googleDataformConfigSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleDataformConfig>`.
  RefTo<GoogleDataformConfig> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `default_kms_key_name` attribute.
  TfRef<String> get defaultKmsKeyName =>
      TfRef.attribute<String>(this, 'default_kms_key_name');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
