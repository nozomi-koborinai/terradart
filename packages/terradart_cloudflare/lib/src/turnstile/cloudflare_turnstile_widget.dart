// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;

/// Sensitive field paths for `cloudflare_turnstile_widget`.
const Set<String> _cloudflareTurnstileWidgetSensitive = <String>{'secret'};

/// Turnstile Widget Clearance enum for `clearance_level`.
extension type const TurnstileWidgetClearanceLevel._(TfArg<String> _)
    implements TfArg<String> {
  TurnstileWidgetClearanceLevel.variable(String name)
    : this._(TfArg.variable(name));
  TurnstileWidgetClearanceLevel.expression(String template)
    : this._(TfArg.expression(template));
  const TurnstileWidgetClearanceLevel.arg(TfArg<String> arg) : this._(arg);

  static const noClearance = TurnstileWidgetClearanceLevel._(
    TfArgLiteral('no_clearance'),
  );
  static const jschallenge = TurnstileWidgetClearanceLevel._(
    TfArgLiteral('jschallenge'),
  );
  static const managed = TurnstileWidgetClearanceLevel._(
    TfArgLiteral('managed'),
  );
  static const interactive = TurnstileWidgetClearanceLevel._(
    TfArgLiteral('interactive'),
  );

  static const List<TurnstileWidgetClearanceLevel> values = [
    noClearance,
    jschallenge,
    managed,
    interactive,
  ];
}

/// Turnstile Widget enum for `mode`.
extension type const TurnstileWidgetMode._(TfArg<String> _)
    implements TfArg<String> {
  TurnstileWidgetMode.variable(String name) : this._(TfArg.variable(name));
  TurnstileWidgetMode.expression(String template)
    : this._(TfArg.expression(template));
  const TurnstileWidgetMode.arg(TfArg<String> arg) : this._(arg);

  static const nonInteractive = TurnstileWidgetMode._(
    TfArgLiteral('non-interactive'),
  );
  static const invisible = TurnstileWidgetMode._(TfArgLiteral('invisible'));
  static const managed = TurnstileWidgetMode._(TfArgLiteral('managed'));

  static const List<TurnstileWidgetMode> values = [
    nonInteractive,
    invisible,
    managed,
  ];
}

/// Turnstile Widget enum for `region`.
extension type const TurnstileWidgetRegion._(TfArg<String> _)
    implements TfArg<String> {
  TurnstileWidgetRegion.variable(String name) : this._(TfArg.variable(name));
  TurnstileWidgetRegion.expression(String template)
    : this._(TfArg.expression(template));
  const TurnstileWidgetRegion.arg(TfArg<String> arg) : this._(arg);

  static const world = TurnstileWidgetRegion._(TfArgLiteral('world'));
  static const china = TurnstileWidgetRegion._(TfArgLiteral('china'));

  static const List<TurnstileWidgetRegion> values = [world, china];
}

/// Factory wrapper for `cloudflare_turnstile_widget`.
///
/// Accepted Permissions
///
/// - `Account Settings Read` - `Account Settings Write` - `Turnstile Sites
/// Read` - `Turnstile Sites Write`
final class CloudflareTurnstileWidget extends Resource {
  static const String tfType = 'cloudflare_turnstile_widget';

  CloudflareTurnstileWidget(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    TfArg<bool>? botFightMode,
    TurnstileWidgetClearanceLevel? clearanceLevel,
    required TfArg<List<String>> domains,
    TfArg<bool>? ephemeralId,
    required TurnstileWidgetMode mode,
    required TfArg<String> name,
    TfArg<bool>? offlabel,
    TurnstileWidgetRegion? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'bot_fight_mode': ?botFightMode,
           'clearance_level': ?clearanceLevel,
           'domains': domains,
           'ephemeral_id': ?ephemeralId,
           'mode': mode,
           'name': name,
           'offlabel': ?offlabel,
           'region': ?region,
         },
       );

  @override
  Set<String> get sensitiveFields => _cloudflareTurnstileWidgetSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareTurnstileWidget>`.
  RefTo<CloudflareTurnstileWidget> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_on` attribute.
  TfRef<String> get createdOn => TfRef.attribute<String>(this, 'created_on');

  /// Reference to `deployed_via` attribute.
  TfRef<String> get deployedVia =>
      TfRef.attribute<String>(this, 'deployed_via');

  /// Reference to `last_modified_via` attribute.
  TfRef<String> get lastModifiedVia =>
      TfRef.attribute<String>(this, 'last_modified_via');

  /// Reference to `modified_on` attribute.
  TfRef<String> get modifiedOn => TfRef.attribute<String>(this, 'modified_on');

  /// Reference to `secret` attribute.
  TfRef<String> get secret => TfRef.attribute<String>(this, 'secret');

  /// Reference to `sitekey` attribute.
  TfRef<String> get sitekey => TfRef.attribute<String>(this, 'sitekey');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `bot_fight_mode` attribute.
  TfRef<bool> get botFightMode => TfRef.attribute<bool>(this, 'bot_fight_mode');

  /// Reference to `clearance_level` attribute.
  TfRef<String> get clearanceLevel =>
      TfRef.attribute<String>(this, 'clearance_level');

  /// Reference to `domains` attribute.
  TfRef<List<String>> get domains =>
      TfRef.attribute<List<String>>(this, 'domains');

  /// Reference to `ephemeral_id` attribute.
  TfRef<bool> get ephemeralId => TfRef.attribute<bool>(this, 'ephemeral_id');

  /// Reference to `mode` attribute.
  TfRef<String> get mode => TfRef.attribute<String>(this, 'mode');

  /// Reference to `offlabel` attribute.
  TfRef<bool> get offlabel => TfRef.attribute<bool>(this, 'offlabel');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
