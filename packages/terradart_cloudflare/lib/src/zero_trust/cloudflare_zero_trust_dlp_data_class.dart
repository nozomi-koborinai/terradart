// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_dlp_data_tag.dart'
    show CloudflareZeroTrustDlpDataTag;
import '../zero_trust/cloudflare_zero_trust_dlp_sensitivity_group.dart'
    show CloudflareZeroTrustDlpSensitivityGroup;
import '../zero_trust/cloudflare_zero_trust_dlp_sensitivity_level.dart'
    show CloudflareZeroTrustDlpSensitivityLevel;

/// Sensitive field paths for `cloudflare_zero_trust_dlp_data_class`.
const Set<String> _cloudflareZeroTrustDlpDataClassSensitive = <String>{};

/// Typed helper for the `sensitivity_levels` block of
/// `cloudflare_zero_trust_dlp_data_class` (derived from provider schema).
@immutable
final class ZeroTrustDlpDataClassSensitivityLevels {
  const ZeroTrustDlpDataClassSensitivityLevels({
    required this.groupId,
    required this.levelId,
  });

  final RefTo<CloudflareZeroTrustDlpSensitivityGroup> groupId;

  final RefTo<CloudflareZeroTrustDlpSensitivityLevel> levelId;

  @internal
  Map<String, Object?> encode() => {
    'group_id': groupId.encodeAs('id').toTfJson(),
    'level_id': levelId.encodeAs('id').toTfJson(),
  };
}

/// Factory wrapper for `cloudflare_zero_trust_dlp_data_class`.
///
/// Accepted Permissions
///
/// - `Zero Trust Read` - `Zero Trust Write`
final class CloudflareZeroTrustDlpDataClass extends Resource {
  CloudflareZeroTrustDlpDataClass(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required TfArg<List<RefTo<CloudflareZeroTrustDlpDataTag>>> dataTags,
    TfArg<String>? description,
    required TfArg<String> expression,
    required TfArg<String> name,
    required List<ZeroTrustDlpDataClassSensitivityLevels> sensitivityLevels,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'data_tags': dataTags.encodeAs('id'),
           'description': ?description,
           'expression': expression,
           'name': name,
           'sensitivity_levels': TfArg.literal([
             for (final e in sensitivityLevels) e.encode(),
           ]),
         },
       );

  static const String tfType = 'cloudflare_zero_trust_dlp_data_class';

  @override
  Set<String> get sensitiveFields => _cloudflareZeroTrustDlpDataClassSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareZeroTrustDlpDataClass>`.
  RefTo<CloudflareZeroTrustDlpDataClass> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `data_tags` attribute.
  TfRef<List<String>> get dataTags =>
      TfRef.attribute<List<String>>(this, 'data_tags');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `expression` attribute.
  TfRef<String> get expression => TfRef.attribute<String>(this, 'expression');
}
