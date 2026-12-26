// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_pinpointsmsvoicev2_protect_configuration`.
const Set<String> _awsPinpointsmsvoicev2ProtectConfigurationSensitive =
    <String>{};

/// Pinpointsmsvoicev2 Protect Configuration Mms Default enum for `mms_default_status`.
extension type const Pinpointsmsvoicev2ProtectConfigurationMmsDefaultStatus._(
  TfArg<String> _
)
    implements TfArg<String> {
  Pinpointsmsvoicev2ProtectConfigurationMmsDefaultStatus.variable(String name)
    : this._(TfArg.variable(name));
  Pinpointsmsvoicev2ProtectConfigurationMmsDefaultStatus.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const Pinpointsmsvoicev2ProtectConfigurationMmsDefaultStatus.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const allow = Pinpointsmsvoicev2ProtectConfigurationMmsDefaultStatus._(
    TfArgLiteral('ALLOW'),
  );
  static const block = Pinpointsmsvoicev2ProtectConfigurationMmsDefaultStatus._(
    TfArgLiteral('BLOCK'),
  );

  static const List<Pinpointsmsvoicev2ProtectConfigurationMmsDefaultStatus>
  values = [allow, block];
}

/// Pinpointsmsvoicev2 Protect Configuration Rcs Default enum for `rcs_default_status`.
extension type const Pinpointsmsvoicev2ProtectConfigurationRcsDefaultStatus._(
  TfArg<String> _
)
    implements TfArg<String> {
  Pinpointsmsvoicev2ProtectConfigurationRcsDefaultStatus.variable(String name)
    : this._(TfArg.variable(name));
  Pinpointsmsvoicev2ProtectConfigurationRcsDefaultStatus.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const Pinpointsmsvoicev2ProtectConfigurationRcsDefaultStatus.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const allow = Pinpointsmsvoicev2ProtectConfigurationRcsDefaultStatus._(
    TfArgLiteral('ALLOW'),
  );
  static const block = Pinpointsmsvoicev2ProtectConfigurationRcsDefaultStatus._(
    TfArgLiteral('BLOCK'),
  );

  static const List<Pinpointsmsvoicev2ProtectConfigurationRcsDefaultStatus>
  values = [allow, block];
}

/// Pinpointsmsvoicev2 Protect Configuration Sms Default enum for `sms_default_status`.
extension type const Pinpointsmsvoicev2ProtectConfigurationSmsDefaultStatus._(
  TfArg<String> _
)
    implements TfArg<String> {
  Pinpointsmsvoicev2ProtectConfigurationSmsDefaultStatus.variable(String name)
    : this._(TfArg.variable(name));
  Pinpointsmsvoicev2ProtectConfigurationSmsDefaultStatus.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const Pinpointsmsvoicev2ProtectConfigurationSmsDefaultStatus.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const allow = Pinpointsmsvoicev2ProtectConfigurationSmsDefaultStatus._(
    TfArgLiteral('ALLOW'),
  );
  static const block = Pinpointsmsvoicev2ProtectConfigurationSmsDefaultStatus._(
    TfArgLiteral('BLOCK'),
  );
  static const filter =
      Pinpointsmsvoicev2ProtectConfigurationSmsDefaultStatus._(
        TfArgLiteral('FILTER'),
      );
  static const monitor =
      Pinpointsmsvoicev2ProtectConfigurationSmsDefaultStatus._(
        TfArgLiteral('MONITOR'),
      );

  static const List<Pinpointsmsvoicev2ProtectConfigurationSmsDefaultStatus>
  values = [allow, block, filter, monitor];
}

/// Pinpointsmsvoicev2 Protect Configuration Voice Default enum for `voice_default_status`.
extension type const Pinpointsmsvoicev2ProtectConfigurationVoiceDefaultStatus._(
  TfArg<String> _
)
    implements TfArg<String> {
  Pinpointsmsvoicev2ProtectConfigurationVoiceDefaultStatus.variable(String name)
    : this._(TfArg.variable(name));
  Pinpointsmsvoicev2ProtectConfigurationVoiceDefaultStatus.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const Pinpointsmsvoicev2ProtectConfigurationVoiceDefaultStatus.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const allow =
      Pinpointsmsvoicev2ProtectConfigurationVoiceDefaultStatus._(
        TfArgLiteral('ALLOW'),
      );
  static const block =
      Pinpointsmsvoicev2ProtectConfigurationVoiceDefaultStatus._(
        TfArgLiteral('BLOCK'),
      );

  static const List<Pinpointsmsvoicev2ProtectConfigurationVoiceDefaultStatus>
  values = [allow, block];
}

/// Factory wrapper for `aws_pinpointsmsvoicev2_protect_configuration`.
final class AwsPinpointsmsvoicev2ProtectConfiguration extends Resource {
  AwsPinpointsmsvoicev2ProtectConfiguration(
    super.localName, {
    TfArg<bool>? deletionProtectionEnabled,
    TfArg<Map<String, String>>? mmsCountryRules,
    Pinpointsmsvoicev2ProtectConfigurationMmsDefaultStatus? mmsDefaultStatus,
    TfArg<Map<String, String>>? rcsCountryRules,
    Pinpointsmsvoicev2ProtectConfigurationRcsDefaultStatus? rcsDefaultStatus,
    TfArg<String>? region,
    TfArg<Map<String, String>>? smsCountryRules,
    Pinpointsmsvoicev2ProtectConfigurationSmsDefaultStatus? smsDefaultStatus,
    TfArg<Map<String, String>>? tags,
    TfArg<Map<String, String>>? voiceCountryRules,
    Pinpointsmsvoicev2ProtectConfigurationVoiceDefaultStatus?
    voiceDefaultStatus,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'deletion_protection_enabled': ?deletionProtectionEnabled,
           'mms_country_rules': ?mmsCountryRules,
           'mms_default_status': ?mmsDefaultStatus,
           'rcs_country_rules': ?rcsCountryRules,
           'rcs_default_status': ?rcsDefaultStatus,
           'region': ?region,
           'sms_country_rules': ?smsCountryRules,
           'sms_default_status': ?smsDefaultStatus,
           'tags': ?tags,
           'voice_country_rules': ?voiceCountryRules,
           'voice_default_status': ?voiceDefaultStatus,
         },
       );

  static const String tfType = 'aws_pinpointsmsvoicev2_protect_configuration';

  @override
  Set<String> get sensitiveFields =>
      _awsPinpointsmsvoicev2ProtectConfigurationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsPinpointsmsvoicev2ProtectConfiguration>`.
  RefTo<AwsPinpointsmsvoicev2ProtectConfiguration> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `account_default` attribute.
  TfRef<bool> get accountDefault =>
      TfRef.attribute<bool>(this, 'account_default');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `created_timestamp` attribute.
  TfRef<String> get createdTimestamp =>
      TfRef.attribute<String>(this, 'created_timestamp');

  /// Reference to `tags_all` attribute.
  TfRef<Map<String, String>> get tagsAll =>
      TfRef.attribute<Map<String, String>>(this, 'tags_all');

  /// Reference to `deletion_protection_enabled` attribute.
  TfRef<bool> get deletionProtectionEnabled =>
      TfRef.attribute<bool>(this, 'deletion_protection_enabled');

  /// Reference to `mms_country_rules` attribute.
  TfRef<Map<String, String>> get mmsCountryRules =>
      TfRef.attribute<Map<String, String>>(this, 'mms_country_rules');

  /// Reference to `mms_default_status` attribute.
  TfRef<String> get mmsDefaultStatus =>
      TfRef.attribute<String>(this, 'mms_default_status');

  /// Reference to `rcs_country_rules` attribute.
  TfRef<Map<String, String>> get rcsCountryRules =>
      TfRef.attribute<Map<String, String>>(this, 'rcs_country_rules');

  /// Reference to `rcs_default_status` attribute.
  TfRef<String> get rcsDefaultStatus =>
      TfRef.attribute<String>(this, 'rcs_default_status');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `sms_country_rules` attribute.
  TfRef<Map<String, String>> get smsCountryRules =>
      TfRef.attribute<Map<String, String>>(this, 'sms_country_rules');

  /// Reference to `sms_default_status` attribute.
  TfRef<String> get smsDefaultStatus =>
      TfRef.attribute<String>(this, 'sms_default_status');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `voice_country_rules` attribute.
  TfRef<Map<String, String>> get voiceCountryRules =>
      TfRef.attribute<Map<String, String>>(this, 'voice_country_rules');

  /// Reference to `voice_default_status` attribute.
  TfRef<String> get voiceDefaultStatus =>
      TfRef.attribute<String>(this, 'voice_default_status');
}
