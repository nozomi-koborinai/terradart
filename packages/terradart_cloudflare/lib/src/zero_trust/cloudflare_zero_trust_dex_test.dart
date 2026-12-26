// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_dex_rule.dart'
    show CloudflareZeroTrustDexRule;

/// Sensitive field paths for `cloudflare_zero_trust_dex_test`.
const Set<String> _cloudflareZeroTrustDexTestSensitive = <String>{};

/// Typed helper for the `data` block of
/// `cloudflare_zero_trust_dex_test` (derived from provider schema).
@immutable
final class ZeroTrustDexTestData {
  const ZeroTrustDexTestData({this.host, this.kind, this.method});

  final TfArg<String>? host;

  final TfArg<String>? kind;

  final TfArg<String>? method;

  @internal
  Map<String, Object?> encode() => {
    'host': ?host?.toTfJson(),
    'kind': ?kind?.toTfJson(),
    'method': ?method?.toTfJson(),
  };
}

/// Typed helper for the `target_policies` block of
/// `cloudflare_zero_trust_dex_test` (derived from provider schema).
@immutable
final class ZeroTrustDexTestTargetPolicies {
  const ZeroTrustDexTestTargetPolicies({required this.id});

  final RefTo<CloudflareZeroTrustDexRule> id;

  @internal
  Map<String, Object?> encode() => {'id': id.encodeAs('id').toTfJson()};
}

/// Factory wrapper for `cloudflare_zero_trust_dex_test`.
///
/// Accepted Permissions
///
/// - `Cloudflare DEX Read` - `Cloudflare DEX Write` - `Zero Trust Read` - `Zero
/// Trust Report`
final class CloudflareZeroTrustDexTest extends Resource {
  CloudflareZeroTrustDexTest(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    TfArg<String>? description,
    required TfArg<bool> enabled,
    required TfArg<String> interval,
    required TfArg<String> name,
    required ZeroTrustDexTestData data,
    List<ZeroTrustDexTestTargetPolicies>? targetPolicies,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'description': ?description,
           'enabled': enabled,
           'interval': interval,
           'name': name,
           'data': TfArg.literal(data.encode()),
           if (targetPolicies != null)
             'target_policies': TfArg.literal([
               for (final e in targetPolicies) e.encode(),
             ]),
         },
       );

  static const String tfType = 'cloudflare_zero_trust_dex_test';

  @override
  Set<String> get sensitiveFields => _cloudflareZeroTrustDexTestSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareZeroTrustDexTest>`.
  RefTo<CloudflareZeroTrustDexTest> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `targeted` attribute.
  TfRef<bool> get targeted => TfRef.attribute<bool>(this, 'targeted');

  /// Reference to `test_id` attribute.
  TfRef<String> get testId => TfRef.attribute<String>(this, 'test_id');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `interval` attribute.
  TfRef<String> get interval => TfRef.attribute<String>(this, 'interval');
}
