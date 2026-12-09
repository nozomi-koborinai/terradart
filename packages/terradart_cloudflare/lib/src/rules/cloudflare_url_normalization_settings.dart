// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:terradart_core/terradart_core.dart';

import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_url_normalization_settings`.
const Set<String> _cloudflareUrlNormalizationSettingsSensitive = <String>{};

/// Url Normalization Settings enum for `scope`.
extension type const UrlNormalizationSettingsScope._(TfArg<String> _)
    implements TfArg<String> {
  UrlNormalizationSettingsScope.variable(String name)
    : this._(TfArg.variable(name));
  UrlNormalizationSettingsScope.expression(String template)
    : this._(TfArg.expression(template));
  const UrlNormalizationSettingsScope.arg(TfArg<String> arg) : this._(arg);

  static const incoming = UrlNormalizationSettingsScope._(
    TfArgLiteral('incoming'),
  );
  static const both = UrlNormalizationSettingsScope._(TfArgLiteral('both'));
  static const none = UrlNormalizationSettingsScope._(TfArgLiteral('none'));

  static const List<UrlNormalizationSettingsScope> values = [
    incoming,
    both,
    none,
  ];
}

/// Url Normalization Settings enum for `type`.
extension type const UrlNormalizationSettingsType._(TfArg<String> _)
    implements TfArg<String> {
  UrlNormalizationSettingsType.variable(String name)
    : this._(TfArg.variable(name));
  UrlNormalizationSettingsType.expression(String template)
    : this._(TfArg.expression(template));
  const UrlNormalizationSettingsType.arg(TfArg<String> arg) : this._(arg);

  static const cloudflare = UrlNormalizationSettingsType._(
    TfArgLiteral('cloudflare'),
  );
  static const rfc3986 = UrlNormalizationSettingsType._(
    TfArgLiteral('rfc3986'),
  );

  static const List<UrlNormalizationSettingsType> values = [
    cloudflare,
    rfc3986,
  ];
}

/// Factory wrapper for `cloudflare_url_normalization_settings`.
///
/// Accepted Permissions
///
/// - `Account Custom Error Rules Read` - `Account Custom Error Rules Write` -
/// `Account Custom Pages Read` - `Account Custom Pages Write` - `Account
/// Rulesets Read` - `Account Rulesets Write` - `Account WAF Read` - `Account
/// WAF Write` - `Bot Management Read` - `Bot Management Write` - `Cache
/// Settings Read` - `Cache Settings Write` - `Config Settings Read` - `Config
/// Settings Write` - `Custom Errors Read` - `Custom Errors Write` - `Custom
/// Pages Read` - `Custom Pages Write` - `Dynamic URL Redirects Read` - `Dynamic
/// URL Redirects Write` - `HTTP DDoS Managed Ruleset Read` - `HTTP DDoS Managed
/// Ruleset Write` - `L4 DDoS Managed Ruleset Read` - `L4 DDoS Managed Ruleset
/// Write` - `Logs Read` - `Logs Write` - `Magic Firewall Read` - `Magic
/// Firewall Write` - `Managed headers Read` - `Managed headers Write` - `Mass
/// URL Redirects Read` - `Mass URL Redirects Write` - `Origin Read` - `Origin
/// Write` - `Response Compression Read` - `Response Compression Write` -
/// `Sanitize Read` - `Sanitize Write` - `Select Configuration Read` - `Select
/// Configuration Write` - `Transform Rules Read` - `Transform Rules Write` -
/// `Zone Transform Rules Read` - `Zone Transform Rules Write` - `Zone WAF Read`
/// - `Zone WAF Write`
final class CloudflareUrlNormalizationSettings extends Resource {
  static const String tfType = 'cloudflare_url_normalization_settings';

  CloudflareUrlNormalizationSettings(
    super.localName, {
    required UrlNormalizationSettingsScope scope,
    required UrlNormalizationSettingsType type,
    required RefTo<CloudflareZone> zoneId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'scope': scope,
           'type': type,
           'zone_id': zoneId.encodeAs('id'),
         },
       );

  @override
  Set<String> get sensitiveFields =>
      _cloudflareUrlNormalizationSettingsSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareUrlNormalizationSettings>`.
  RefTo<CloudflareUrlNormalizationSettings> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `scope` attribute.
  TfRef<String> get scope => TfRef.attribute<String>(this, 'scope');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
