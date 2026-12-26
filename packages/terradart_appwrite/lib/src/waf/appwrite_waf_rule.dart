// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../project/appwrite_project.dart' show AppwriteProject;

/// Sensitive field paths for `appwrite_waf_rule`.
const Set<String> _appwriteWafRuleSensitive = <String>{
  'password',
  'password_wo',
};

/// Waf Rule Challenge enum for `challenge_type`.
extension type const WafRuleChallengeType._(TfArg<String> _)
    implements TfArg<String> {
  WafRuleChallengeType.variable(String name) : this._(TfArg.variable(name));
  WafRuleChallengeType.expression(String template)
    : this._(TfArg.expression(template));
  const WafRuleChallengeType.arg(TfArg<String> arg) : this._(arg);

  static const compute = WafRuleChallengeType._(TfArgLiteral('compute'));
  static const password = WafRuleChallengeType._(TfArgLiteral('password'));

  static const List<WafRuleChallengeType> values = [compute, password];
}

/// Waf Rule enum for `key`.
extension type const WafRuleKey._(TfArg<String> _) implements TfArg<String> {
  WafRuleKey.variable(String name) : this._(TfArg.variable(name));
  WafRuleKey.expression(String template) : this._(TfArg.expression(template));
  const WafRuleKey.arg(TfArg<String> arg) : this._(arg);

  static const ip = WafRuleKey._(TfArgLiteral('ip'));
  static const userId = WafRuleKey._(TfArgLiteral('userId'));

  static const List<WafRuleKey> values = [ip, userId];
}

/// Waf Rule Resource enum for `resource_type`.
extension type const WafRuleResourceType._(TfArg<String> _)
    implements TfArg<String> {
  WafRuleResourceType.variable(String name) : this._(TfArg.variable(name));
  WafRuleResourceType.expression(String template)
    : this._(TfArg.expression(template));
  const WafRuleResourceType.arg(TfArg<String> arg) : this._(arg);

  static const api = WafRuleResourceType._(TfArgLiteral('api'));
  static const functions = WafRuleResourceType._(TfArgLiteral('functions'));
  static const sites = WafRuleResourceType._(TfArgLiteral('sites'));

  static const List<WafRuleResourceType> values = [api, functions, sites];
}

/// Waf Rule enum for `strategy`.
extension type const WafRuleStrategy._(TfArg<String> _)
    implements TfArg<String> {
  WafRuleStrategy.variable(String name) : this._(TfArg.variable(name));
  WafRuleStrategy.expression(String template)
    : this._(TfArg.expression(template));
  const WafRuleStrategy.arg(TfArg<String> arg) : this._(arg);

  static const fixedwindow = WafRuleStrategy._(TfArgLiteral('fixedWindow'));
  static const slidingwindow = WafRuleStrategy._(TfArgLiteral('slidingWindow'));
  static const tokenbucket = WafRuleStrategy._(TfArgLiteral('tokenBucket'));

  static const List<WafRuleStrategy> values = [
    fixedwindow,
    slidingwindow,
    tokenbucket,
  ];
}

/// Waf Rule enum for `type`.
extension type const WafRuleAction._(TfArg<String> _) implements TfArg<String> {
  WafRuleAction.variable(String name) : this._(TfArg.variable(name));
  WafRuleAction.expression(String template)
    : this._(TfArg.expression(template));
  const WafRuleAction.arg(TfArg<String> arg) : this._(arg);

  static const bypass = WafRuleAction._(TfArgLiteral('bypass'));
  static const challenge = WafRuleAction._(TfArgLiteral('challenge'));
  static const deny = WafRuleAction._(TfArgLiteral('deny'));
  static const ratelimit = WafRuleAction._(TfArgLiteral('rateLimit'));
  static const redirect = WafRuleAction._(TfArgLiteral('redirect'));

  static const List<WafRuleAction> values = [
    bypass,
    challenge,
    deny,
    ratelimit,
    redirect,
  ];
}

/// At most one of `password`, `password_wo` on `appwrite_waf_rule`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.password(...)`.
sealed class WafRulePassword {
  const WafRulePassword();

  /// Sets `password`.
  const factory WafRulePassword.password(Sensitive<String> password) =
      WafRulePasswordChoice;

  /// Sets `password_wo`.
  const factory WafRulePassword.passwordWo(Sensitive<String> passwordWo) =
      WafRulePasswordWo;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();

  /// The resource arguments behind [encode], as the caller's
  /// [TfArg]s.
  @internal
  Map<String, TfArg<Object?>> get argMap;
}

/// The [WafRulePassword.password] choice: sets `password`.
final class WafRulePasswordChoice extends WafRulePassword {
  const WafRulePasswordChoice(this.password);

  final Sensitive<String> password;

  @internal
  @override
  String get blockKey => 'password';

  @internal
  @override
  Map<String, Object?> encode() => {'password': password.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'password': password};
}

/// The [WafRulePassword.passwordWo] choice: sets `password_wo`.
final class WafRulePasswordWo extends WafRulePassword {
  const WafRulePasswordWo(this.passwordWo);

  final Sensitive<String> passwordWo;

  @internal
  @override
  String get blockKey => 'password_wo';

  @internal
  @override
  Map<String, Object?> encode() => {'password_wo': passwordWo.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'password_wo': passwordWo};
}

/// Factory wrapper for `appwrite_waf_rule`.
///
/// Manages a web application firewall (WAF) rule on an Appwrite Cloud project.
final class AppwriteWafRule extends Resource {
  AppwriteWafRule(
    super.localName, {
    TfArg<num>? attempts,
    TfArg<num>? attemptsInterval,
    WafRuleChallengeType? challengeType,
    TfArg<List<String>>? conditions,
    TfArg<String>? description,
    TfArg<num>? difficulty,
    TfArg<bool>? enabled,
    TfArg<num>? interval,
    WafRuleKey? key,
    TfArg<num>? limit,
    TfArg<String>? location,
    TfArg<num>? maxBucketSize,
    required TfArg<String> name,
    WafRulePassword? password,
    TfArg<num>? passwordWoVersion,
    TfArg<num>? priority,
    RefTo<AppwriteProject>? projectId,
    TfArg<String>? resourceId,
    WafRuleResourceType? resourceType,
    TfArg<num>? statusCode,
    WafRuleStrategy? strategy,
    TfArg<num>? ttl,
    required WafRuleAction type,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'attempts': ?attempts,
           'attempts_interval': ?attemptsInterval,
           'challenge_type': ?challengeType,
           'conditions': ?conditions,
           'description': ?description,
           'difficulty': ?difficulty,
           'enabled': ?enabled,
           'interval': ?interval,
           'key': ?key,
           'limit': ?limit,
           'location': ?location,
           'max_bucket_size': ?maxBucketSize,
           'name': name,
           ...?password?.argMap,
           'password_wo_version': ?passwordWoVersion,
           'priority': ?priority,
           'project_id': ?projectId?.encodeAs('id'),
           'resource_id': ?resourceId,
           'resource_type': ?resourceType,
           'status_code': ?statusCode,
           'strategy': ?strategy,
           'ttl': ?ttl,
           'type': type,
         },
       );

  static const String tfType = 'appwrite_waf_rule';

  @override
  Set<String> get sensitiveFields => _appwriteWafRuleSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AppwriteWafRule>`.
  RefTo<AppwriteWafRule> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `attempts` attribute.
  TfRef<num> get attempts => TfRef.attribute<num>(this, 'attempts');

  /// Reference to `attempts_interval` attribute.
  TfRef<num> get attemptsInterval =>
      TfRef.attribute<num>(this, 'attempts_interval');

  /// Reference to `challenge_type` attribute.
  TfRef<String> get challengeType =>
      TfRef.attribute<String>(this, 'challenge_type');

  /// Reference to `conditions` attribute.
  TfRef<List<String>> get conditions =>
      TfRef.attribute<List<String>>(this, 'conditions');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `difficulty` attribute.
  TfRef<num> get difficulty => TfRef.attribute<num>(this, 'difficulty');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `interval` attribute.
  TfRef<num> get interval => TfRef.attribute<num>(this, 'interval');

  /// Reference to `key` attribute.
  TfRef<String> get key => TfRef.attribute<String>(this, 'key');

  /// Reference to `limit` attribute.
  TfRef<num> get limit => TfRef.attribute<num>(this, 'limit');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `max_bucket_size` attribute.
  TfRef<num> get maxBucketSize => TfRef.attribute<num>(this, 'max_bucket_size');

  /// Reference to `password` attribute.
  TfRef<String> get password => TfRef.attribute<String>(this, 'password');

  /// Reference to `password_wo_version` attribute.
  TfRef<num> get passwordWoVersion =>
      TfRef.attribute<num>(this, 'password_wo_version');

  /// Reference to `priority` attribute.
  TfRef<num> get priority => TfRef.attribute<num>(this, 'priority');

  /// Reference to `project_id` attribute.
  TfRef<String> get projectId => TfRef.attribute<String>(this, 'project_id');

  /// Reference to `resource_id` attribute.
  TfRef<String> get resourceId => TfRef.attribute<String>(this, 'resource_id');

  /// Reference to `resource_type` attribute.
  TfRef<String> get resourceType =>
      TfRef.attribute<String>(this, 'resource_type');

  /// Reference to `status_code` attribute.
  TfRef<num> get statusCode => TfRef.attribute<num>(this, 'status_code');

  /// Reference to `strategy` attribute.
  TfRef<String> get strategy => TfRef.attribute<String>(this, 'strategy');

  /// Reference to `ttl` attribute.
  TfRef<num> get ttl => TfRef.attribute<num>(this, 'ttl');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');
}
