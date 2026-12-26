// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_dlp_sensitivity_group.dart'
    show CloudflareZeroTrustDlpSensitivityGroup;
import '../zero_trust/cloudflare_zero_trust_dlp_sensitivity_level_order.dart';

/// Sensitive field paths for `cloudflare_zero_trust_dlp_sensitivity_level_order`.
const Set<String> _cloudflareZeroTrustDlpSensitivityLevelOrderSensitive =
    <String>{};

/// Factory wrapper for `cloudflare_zero_trust_dlp_sensitivity_level_order`.
///
/// Accepted Permissions
///
/// - `Zero Trust Read` - `Zero Trust Write`
final class DataCloudflareZeroTrustDlpSensitivityLevelOrder extends Data {
  DataCloudflareZeroTrustDlpSensitivityLevelOrder(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required RefTo<CloudflareZeroTrustDlpSensitivityGroup> sensitivityGroupId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'sensitivity_group_id': sensitivityGroupId.encodeAs('id'),
         },
       );

  static const String tfType =
      'cloudflare_zero_trust_dlp_sensitivity_level_order';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustDlpSensitivityLevelOrderSensitive;

  /// A reference to the `cloudflare_zero_trust_dlp_sensitivity_level_order` this data source reads, for
  /// arguments typed `RefTo<CloudflareZeroTrustDlpSensitivityLevelOrder>`.
  RefTo<CloudflareZeroTrustDlpSensitivityLevelOrder> get ref =>
      refAs<CloudflareZeroTrustDlpSensitivityLevelOrder>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `level_ids` attribute.
  TfRef<List<String>> get levelIds =>
      TfRef.attribute<List<String>>(this, 'level_ids');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `sensitivity_group_id` attribute.
  TfRef<String> get sensitivityGroupId =>
      TfRef.attribute<String>(this, 'sensitivity_group_id');
}
