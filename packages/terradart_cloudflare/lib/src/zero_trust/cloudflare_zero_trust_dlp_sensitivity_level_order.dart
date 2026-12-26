// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_dlp_sensitivity_group.dart'
    show CloudflareZeroTrustDlpSensitivityGroup;
import '../zero_trust/cloudflare_zero_trust_dlp_sensitivity_level.dart'
    show CloudflareZeroTrustDlpSensitivityLevel;

/// Sensitive field paths for `cloudflare_zero_trust_dlp_sensitivity_level_order`.
const Set<String> _cloudflareZeroTrustDlpSensitivityLevelOrderSensitive =
    <String>{};

/// Factory wrapper for `cloudflare_zero_trust_dlp_sensitivity_level_order`.
///
/// Accepted Permissions
///
/// - `Zero Trust Read` - `Zero Trust Write`
final class CloudflareZeroTrustDlpSensitivityLevelOrder extends Resource {
  CloudflareZeroTrustDlpSensitivityLevelOrder(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required TfArg<List<RefTo<CloudflareZeroTrustDlpSensitivityLevel>>>
    levelIds,
    required RefTo<CloudflareZeroTrustDlpSensitivityGroup> sensitivityGroupId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'level_ids': levelIds.encodeAs('id'),
           'sensitivity_group_id': sensitivityGroupId.encodeAs('id'),
         },
       );

  static const String tfType =
      'cloudflare_zero_trust_dlp_sensitivity_level_order';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustDlpSensitivityLevelOrderSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareZeroTrustDlpSensitivityLevelOrder>`.
  RefTo<CloudflareZeroTrustDlpSensitivityLevelOrder> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `level_ids` attribute.
  TfRef<List<String>> get levelIds =>
      TfRef.attribute<List<String>>(this, 'level_ids');

  /// Reference to `sensitivity_group_id` attribute.
  TfRef<String> get sensitivityGroupId =>
      TfRef.attribute<String>(this, 'sensitivity_group_id');
}
