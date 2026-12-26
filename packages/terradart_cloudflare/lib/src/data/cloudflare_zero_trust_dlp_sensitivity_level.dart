// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_dlp_sensitivity_group.dart'
    show CloudflareZeroTrustDlpSensitivityGroup;
import '../zero_trust/cloudflare_zero_trust_dlp_sensitivity_level.dart';

/// Sensitive field paths for `cloudflare_zero_trust_dlp_sensitivity_level`.
const Set<String> _cloudflareZeroTrustDlpSensitivityLevelSensitive = <String>{};

/// Factory wrapper for `cloudflare_zero_trust_dlp_sensitivity_level`.
///
/// Accepted Permissions
///
/// - `Zero Trust Read` - `Zero Trust Write`
final class DataCloudflareZeroTrustDlpSensitivityLevel extends Data {
  DataCloudflareZeroTrustDlpSensitivityLevel(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required RefTo<CloudflareZeroTrustDlpSensitivityGroup> sensitivityGroupId,
    required TfArg<String> sensitivityLevelId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'sensitivity_group_id': sensitivityGroupId.encodeAs('id'),
           'sensitivity_level_id': sensitivityLevelId,
         },
       );

  static const String tfType = 'cloudflare_zero_trust_dlp_sensitivity_level';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustDlpSensitivityLevelSensitive;

  /// A reference to the `cloudflare_zero_trust_dlp_sensitivity_level` this data source reads, for
  /// arguments typed `RefTo<CloudflareZeroTrustDlpSensitivityLevel>`.
  RefTo<CloudflareZeroTrustDlpSensitivityLevel> get ref =>
      refAs<CloudflareZeroTrustDlpSensitivityLevel>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `sensitivity_group_id` attribute.
  TfRef<String> get sensitivityGroupId =>
      TfRef.attribute<String>(this, 'sensitivity_group_id');

  /// Reference to `sensitivity_level_id` attribute.
  TfRef<String> get sensitivityLevelId =>
      TfRef.attribute<String>(this, 'sensitivity_level_id');
}
