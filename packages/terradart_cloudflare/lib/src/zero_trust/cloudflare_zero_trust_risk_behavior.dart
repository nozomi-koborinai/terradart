// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;

/// Sensitive field paths for `cloudflare_zero_trust_risk_behavior`.
const Set<String> _cloudflareZeroTrustRiskBehaviorSensitive = <String>{};

/// Typed helper for the `behaviors` block of
/// `cloudflare_zero_trust_risk_behavior` (derived from provider schema).
@immutable
final class ZeroTrustRiskBehaviorBehaviors {
  const ZeroTrustRiskBehaviorBehaviors({
    required this.enabled,
    this.points,
    this.riskLevel,
  });

  final TfArg<bool> enabled;

  final TfArg<num>? points;

  final ZeroTrustRiskBehaviorRiskLevel? riskLevel;

  @internal
  Map<String, Object?> encode() => {
    'enabled': enabled.toTfJson(),
    'points': ?points?.toTfJson(),
    'risk_level': ?riskLevel?.toTfJson(),
  };
}

/// `risk_level` — derived from the provider schema description.
extension type const ZeroTrustRiskBehaviorRiskLevel._(TfArg<String> _)
    implements TfArg<String> {
  ZeroTrustRiskBehaviorRiskLevel.variable(String name)
    : this._(TfArg.variable(name));
  ZeroTrustRiskBehaviorRiskLevel.expression(String template)
    : this._(TfArg.expression(template));
  const ZeroTrustRiskBehaviorRiskLevel.arg(TfArg<String> arg) : this._(arg);

  static const info = ZeroTrustRiskBehaviorRiskLevel._(TfArgLiteral('info'));
  static const low = ZeroTrustRiskBehaviorRiskLevel._(TfArgLiteral('low'));
  static const medium = ZeroTrustRiskBehaviorRiskLevel._(
    TfArgLiteral('medium'),
  );
  static const high = ZeroTrustRiskBehaviorRiskLevel._(TfArgLiteral('high'));

  static const List<ZeroTrustRiskBehaviorRiskLevel> values = [
    info,
    low,
    medium,
    high,
  ];
}

/// Factory wrapper for `cloudflare_zero_trust_risk_behavior`.
///
/// Accepted Permissions
///
/// - `Zero Trust Read` - `Zero Trust Write`
final class CloudflareZeroTrustRiskBehavior extends Resource {
  static const String tfType = 'cloudflare_zero_trust_risk_behavior';

  CloudflareZeroTrustRiskBehavior(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required Map<String, ZeroTrustRiskBehaviorBehaviors> behaviors,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'behaviors': TfArg.literal({
             for (final e in behaviors.entries) e.key: e.value.encode(),
           }),
         },
       );

  @override
  Set<String> get sensitiveFields => _cloudflareZeroTrustRiskBehaviorSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareZeroTrustRiskBehavior>`.
  RefTo<CloudflareZeroTrustRiskBehavior> get ref => RefTo.of(this);

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');
}
