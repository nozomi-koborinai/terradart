// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../recaptcha/google_recaptcha_enterprise_key.dart'
    show GoogleRecaptchaEnterpriseKey;

/// Sensitive field paths for `google_compute_security_policy`.
const Set<String> _googleComputeSecurityPolicySensitive = <String>{};

// ===========================================================================
// Top-level enums
// ===========================================================================

/// `type` -- intended use of the security policy. Forces replacement
/// when changed. The default (when unset on create) is
/// [SecurityPolicyType.cloudArmor].
extension type const SecurityPolicyType._(TfArg<String> _)
    implements TfArg<String> {
  SecurityPolicyType.variable(String name) : this._(TfArg.variable(name));
  SecurityPolicyType.expression(String template)
    : this._(TfArg.expression(template));
  const SecurityPolicyType.arg(TfArg<String> arg) : this._(arg);

  /// Backend-service policies. Filter incoming HTTP requests targeting
  /// backend services BEFORE they hit the origin servers. The default.
  static const cloudArmor = SecurityPolicyType._(TfArgLiteral('CLOUD_ARMOR'));

  /// Edge policies. Filter incoming HTTP requests targeting backend
  /// services (including Cloud CDN-enabled) and backend buckets
  /// (Cloud Storage) at Google's cache layer, BEFORE the request is
  /// served from cache. Use for cache-poisoning / cache-bypass
  /// protection.
  static const cloudArmorEdge = SecurityPolicyType._(
    TfArgLiteral('CLOUD_ARMOR_EDGE'),
  );

  /// Network Load Balancing policies. Filter L3/L4 packets at the
  /// network edge for external Network Load Balancers.
  static const cloudArmorNetwork = SecurityPolicyType._(
    TfArgLiteral('CLOUD_ARMOR_NETWORK'),
  );

  static const List<SecurityPolicyType> values = [
    cloudArmor,
    cloudArmorEdge,
    cloudArmorNetwork,
  ];
}

/// `rule.action` -- what Cloud Armor does when the [ComputeSecurityPolicyRules]
/// matches. The `deny(NNN)` actions return a fixed HTTP status to the
/// client; `rateBasedBan` and `throttle` REQUIRE
/// [ComputeSecurityPolicyRules.rateLimitOptions]; `redirect` REQUIRES
/// [ComputeSecurityPolicyRules.redirectOptions]. The Terraform value
/// preserves the literal provider strings (parentheses and digits
/// included) -- the Dart variants pick identifier-safe names.
extension type const SecurityPolicyRuleAction._(TfArg<String> _)
    implements TfArg<String> {
  SecurityPolicyRuleAction.variable(String name) : this._(TfArg.variable(name));
  SecurityPolicyRuleAction.expression(String template)
    : this._(TfArg.expression(template));
  const SecurityPolicyRuleAction.arg(TfArg<String> arg) : this._(arg);

  /// Pass the request through to the backend.
  static const allow = SecurityPolicyRuleAction._(TfArgLiteral('allow'));

  /// Block with HTTP 403 Forbidden.
  static const deny403 = SecurityPolicyRuleAction._(TfArgLiteral('deny(403)'));

  /// Block with HTTP 404 Not Found. Useful when you want to hide the
  /// existence of an endpoint (vs. signalling "blocked" with 403).
  static const deny404 = SecurityPolicyRuleAction._(TfArgLiteral('deny(404)'));

  /// Block with HTTP 502 Bad Gateway.
  static const deny502 = SecurityPolicyRuleAction._(TfArgLiteral('deny(502)'));

  /// Rate-based ban: once the client trips the threshold configured
  /// in [ComputeSecurityPolicyRules.rateLimitOptions], the key is banned for
  /// `banDurationSec`.
  static const rateBasedBan = SecurityPolicyRuleAction._(
    TfArgLiteral('rate_based_ban'),
  );

  /// Redirect (HTTP 302 or to a Google reCAPTCHA challenge). Pair with
  /// [ComputeSecurityPolicyRules.redirectOptions].
  static const redirect = SecurityPolicyRuleAction._(TfArgLiteral('redirect'));

  /// Throttle requests over the configured rate-limit threshold.
  /// Pair with [ComputeSecurityPolicyRules.rateLimitOptions].
  static const throttle = SecurityPolicyRuleAction._(TfArgLiteral('throttle'));

  static const List<SecurityPolicyRuleAction> values = [
    allow,
    deny403,
    deny404,
    deny502,
    rateBasedBan,
    redirect,
    throttle,
  ];
}

/// `match.versioned_expr` -- Cloud Armor's only built-in predicate
/// today. Pair with [ComputeSecurityPolicyRulesMatchConfig.srcIpRanges] to
/// match by source IP / CIDR. For richer matching (geo, path, headers),
/// use [ComputeSecurityPolicyRulesMatchExpr] (CEL) instead.
extension type const SecurityPolicyRuleMatchVersionedExpr._(TfArg<String> _)
    implements TfArg<String> {
  SecurityPolicyRuleMatchVersionedExpr.variable(String name)
    : this._(TfArg.variable(name));
  SecurityPolicyRuleMatchVersionedExpr.expression(String template)
    : this._(TfArg.expression(template));
  const SecurityPolicyRuleMatchVersionedExpr.arg(TfArg<String> arg)
    : this._(arg);

  /// Source-IP-v1 predicate. Reads `match.config.src_ip_ranges` and
  /// matches IPv4/IPv6 CIDR ranges (or `'*'` for any).
  static const srcIpsV1 = SecurityPolicyRuleMatchVersionedExpr._(
    TfArgLiteral('SRC_IPS_V1'),
  );

  static const List<SecurityPolicyRuleMatchVersionedExpr> values = [srcIpsV1];
}

/// `advanced_options_config.json_parsing` -- whether Cloud Armor
/// parses JSON request bodies during WAF evaluation. `standard` is
/// required for the JSON-aware preconfigured WAF rules to inspect
/// body content; otherwise default `disabled` keeps inspection limited
/// to URI / headers / query string.
extension type const SecurityPolicyJsonParsing._(TfArg<String> _)
    implements TfArg<String> {
  SecurityPolicyJsonParsing.variable(String name)
    : this._(TfArg.variable(name));
  SecurityPolicyJsonParsing.expression(String template)
    : this._(TfArg.expression(template));
  const SecurityPolicyJsonParsing.arg(TfArg<String> arg) : this._(arg);

  static const disabled = SecurityPolicyJsonParsing._(TfArgLiteral('DISABLED'));
  static const standard = SecurityPolicyJsonParsing._(TfArgLiteral('STANDARD'));
  static const standardWithGraphql = SecurityPolicyJsonParsing._(
    TfArgLiteral('STANDARD_WITH_GRAPHQL'),
  );

  static const List<SecurityPolicyJsonParsing> values = [
    disabled,
    standard,
    standardWithGraphql,
  ];
}

/// `advanced_options_config.log_level` -- verbosity of Cloud Armor's
/// Cloud Logging output. `verbose` includes preconfigured-WAF rule
/// match details and is the recommended setting during policy tuning;
/// switch back to `normal` for steady-state to control log volume.
extension type const SecurityPolicyLogLevel._(TfArg<String> _)
    implements TfArg<String> {
  SecurityPolicyLogLevel.variable(String name) : this._(TfArg.variable(name));
  SecurityPolicyLogLevel.expression(String template)
    : this._(TfArg.expression(template));
  const SecurityPolicyLogLevel.arg(TfArg<String> arg) : this._(arg);

  static const normal = SecurityPolicyLogLevel._(TfArgLiteral('NORMAL'));
  static const verbose = SecurityPolicyLogLevel._(TfArgLiteral('VERBOSE'));

  static const List<SecurityPolicyLogLevel> values = [normal, verbose];
}

/// `rate_limit_options.enforce_on_key` / `enforce_on_key_configs.enforce_on_key_type`.
extension type const SecurityPolicyRuleRateLimitEnforceOnKey._(TfArg<String> _)
    implements TfArg<String> {
  SecurityPolicyRuleRateLimitEnforceOnKey.variable(String name)
    : this._(TfArg.variable(name));
  SecurityPolicyRuleRateLimitEnforceOnKey.expression(String template)
    : this._(TfArg.expression(template));
  const SecurityPolicyRuleRateLimitEnforceOnKey.arg(TfArg<String> arg)
    : this._(arg);

  static const all = SecurityPolicyRuleRateLimitEnforceOnKey._(
    TfArgLiteral('ALL'),
  );
  static const ip = SecurityPolicyRuleRateLimitEnforceOnKey._(
    TfArgLiteral('IP'),
  );
  static const httpHeader = SecurityPolicyRuleRateLimitEnforceOnKey._(
    TfArgLiteral('HTTP_HEADER'),
  );
  static const xffIp = SecurityPolicyRuleRateLimitEnforceOnKey._(
    TfArgLiteral('XFF_IP'),
  );
  static const httpCookie = SecurityPolicyRuleRateLimitEnforceOnKey._(
    TfArgLiteral('HTTP_COOKIE'),
  );
  static const httpPath = SecurityPolicyRuleRateLimitEnforceOnKey._(
    TfArgLiteral('HTTP_PATH'),
  );
  static const sni = SecurityPolicyRuleRateLimitEnforceOnKey._(
    TfArgLiteral('SNI'),
  );
  static const regionCode = SecurityPolicyRuleRateLimitEnforceOnKey._(
    TfArgLiteral('REGION_CODE'),
  );
  static const tlsJa3Fingerprint = SecurityPolicyRuleRateLimitEnforceOnKey._(
    TfArgLiteral('TLS_JA3_FINGERPRINT'),
  );
  static const tlsJa4Fingerprint = SecurityPolicyRuleRateLimitEnforceOnKey._(
    TfArgLiteral('TLS_JA4_FINGERPRINT'),
  );
  static const userIp = SecurityPolicyRuleRateLimitEnforceOnKey._(
    TfArgLiteral('USER_IP'),
  );
  static const asn = SecurityPolicyRuleRateLimitEnforceOnKey._(
    TfArgLiteral('ASN'),
  );

  static const List<SecurityPolicyRuleRateLimitEnforceOnKey> values = [
    all,
    ip,
    httpHeader,
    xffIp,
    httpCookie,
    httpPath,
    sni,
    regionCode,
    tlsJa3Fingerprint,
    tlsJa4Fingerprint,
    userIp,
    asn,
  ];
}

/// Operator for preconfigured WAF exclusion match clauses.
extension type const SecurityPolicyWafExclusionOperator._(TfArg<String> _)
    implements TfArg<String> {
  SecurityPolicyWafExclusionOperator.variable(String name)
    : this._(TfArg.variable(name));
  SecurityPolicyWafExclusionOperator.expression(String template)
    : this._(TfArg.expression(template));
  const SecurityPolicyWafExclusionOperator.arg(TfArg<String> arg) : this._(arg);

  static const contains = SecurityPolicyWafExclusionOperator._(
    TfArgLiteral('CONTAINS'),
  );
  static const endsWith = SecurityPolicyWafExclusionOperator._(
    TfArgLiteral('ENDS_WITH'),
  );
  static const equals = SecurityPolicyWafExclusionOperator._(
    TfArgLiteral('EQUALS'),
  );
  static const equalsAny = SecurityPolicyWafExclusionOperator._(
    TfArgLiteral('EQUALS_ANY'),
  );
  static const startsWith = SecurityPolicyWafExclusionOperator._(
    TfArgLiteral('STARTS_WITH'),
  );

  static const List<SecurityPolicyWafExclusionOperator> values = [
    contains,
    endsWith,
    equals,
    equalsAny,
    startsWith,
  ];
}

// ===========================================================================
// rules[] -- the heart of the policy
// ===========================================================================

/// One entry in `rule[]`. Rules are evaluated from highest priority
/// (lowest numeric value) to lowest priority. The first match wins
/// and its [action] is enforced. Cloud Armor REQUIRES a default rule
/// at priority `2147483647` matching all traffic (`'*'`) -- if you
/// omit it the provider injects one with [SecurityPolicyRuleAction.allow],
/// which silently disables a deny-list policy. Always author the
/// default rule explicitly.
@immutable
class ComputeSecurityPolicyRules {
  const ComputeSecurityPolicyRules({
    required this.priority,
    required this.action,
    required this.match,
    this.description,
    this.preview,
    this.rateLimitOptions,
    this.redirectOptions,
    this.headerAction,
  });

  /// Unique positive integer indicating evaluation order. Lower =
  /// higher priority. Reserve `2147483647` for the default rule.
  final TfArg<int> priority;

  /// What Cloud Armor does when this rule matches. Certain actions
  /// require sibling blocks: `rateBasedBan` / `throttle` need
  /// [rateLimitOptions], `redirect` needs [redirectOptions].
  final SecurityPolicyRuleAction action;

  /// Match condition. Pick exactly one of
  /// [ComputeSecurityPolicyRulesMatch.config] (versioned predicate over
  /// source IPs) or [ComputeSecurityPolicyRulesMatch.expr] (CEL expression).
  final ComputeSecurityPolicyRulesMatch match;

  /// Free-form description. Max 64 chars per the schema.
  final TfArg<String>? description;

  /// Staging flag. When `true`, the rule's [action] is NOT enforced
  /// but matches are logged with a `preview` annotation -- use
  /// to validate a new rule against production traffic before flipping
  /// it live.
  final TfArg<bool>? preview;

  /// Required when [action] is [SecurityPolicyRuleAction.rateBasedBan]
  /// or [SecurityPolicyRuleAction.throttle]; forbidden otherwise.
  final ComputeSecurityPolicyRulesRateLimitOptions? rateLimitOptions;

  /// Required when [action] is [SecurityPolicyRuleAction.redirect];
  /// forbidden otherwise.
  final ComputeSecurityPolicyRulesRedirectOptions? redirectOptions;

  /// Optional header rewrites applied alongside the match action
  /// (e.g. tagging a request with an internal `X-Cloud-Armor-Rule`
  /// header for downstream observability).
  final ComputeSecurityPolicyRulesHeaderAction? headerAction;

  Map<String, Object?> toArgMap() => {
    'priority': priority.toTfJson(),
    'action': action.toTfJson(),
    'match': [match.toArgMap()],
    if (description != null) 'description': description!.toTfJson(),
    if (preview != null) 'preview': preview!.toTfJson(),
    if (rateLimitOptions != null)
      'rate_limit_options': [rateLimitOptions!.toArgMap()],
    if (redirectOptions != null)
      'redirect_options': [redirectOptions!.toArgMap()],
    if (headerAction != null) 'header_action': [headerAction!.toArgMap()],
  };
}

/// `rule.match` -- the condition under which a rule fires.
/// Mutually-exclusive variants:
/// - [ComputeSecurityPolicyRulesMatch.config] -- built-in predicate
///   (`versionedExpr` + `config.srcIpRanges`). Use for IP / CIDR
///   allow-lists or deny-lists. Fast path; no CEL evaluation.
/// - [ComputeSecurityPolicyRulesMatch.expr] -- user-defined CEL expression.
///   Use for anything beyond source-IP matching (geo, path, header,
///   request size, ...). See
///   https://cloud.google.com/armor/docs/rules-language-reference.
sealed class ComputeSecurityPolicyRulesMatch {
  const ComputeSecurityPolicyRulesMatch();

  /// Built-in predicate variant: `versionedExpr` over `config`.
  const factory ComputeSecurityPolicyRulesMatch.config({
    required SecurityPolicyRuleMatchVersionedExpr versionedExpr,
    required ComputeSecurityPolicyRulesMatchConfig config,
  }) = ComputeSecurityPolicyRulesMatchConfigChoice;

  /// User-defined CEL expression variant.
  const factory ComputeSecurityPolicyRulesMatch.expr(
    ComputeSecurityPolicyRulesMatchExpr expr,
  ) = ComputeSecurityPolicyRulesMatchExprChoice;

  @internal
  Map<String, Object?> toArgMap();
}

/// The [ComputeSecurityPolicyRulesMatch.config] variant.
final class ComputeSecurityPolicyRulesMatchConfigChoice
    extends ComputeSecurityPolicyRulesMatch {
  const ComputeSecurityPolicyRulesMatchConfigChoice({
    required this.versionedExpr,
    required this.config,
  });

  final SecurityPolicyRuleMatchVersionedExpr versionedExpr;
  final ComputeSecurityPolicyRulesMatchConfig config;

  /// The key `terradart migrate` tells this variant by. It has two
  /// required fields, so the key cannot be inferred.
  @internal
  String get blockKey => 'versioned_expr';

  @override
  @internal
  Map<String, Object?> toArgMap() => {
    'versioned_expr': versionedExpr.toTfJson(),
    'config': [config.toArgMap()],
  };
}

/// The [ComputeSecurityPolicyRulesMatch.expr] variant.
final class ComputeSecurityPolicyRulesMatchExprChoice
    extends ComputeSecurityPolicyRulesMatch {
  const ComputeSecurityPolicyRulesMatchExprChoice(this.expr);

  final ComputeSecurityPolicyRulesMatchExpr expr;

  @override
  @internal
  Map<String, Object?> toArgMap() => {
    'expr': [expr.toArgMap()],
  };
}

/// `match.config` -- payload for the `SRC_IPS_V1` predicate. The only
/// field today is [srcIpRanges]; the schema limits this to 10 entries
/// per rule. Pass `.literal(['*'])` to match ALL inbound IPs (the
/// canonical default-deny / default-allow shape).
@immutable
class ComputeSecurityPolicyRulesMatchConfig {
  const ComputeSecurityPolicyRulesMatchConfig({required this.srcIpRanges});

  /// IPv4/IPv6 CIDR ranges to match against the request's source IP.
  /// Max 10 entries. Use `'*'` to match any.
  final TfArg<List<String>> srcIpRanges;

  Map<String, Object?> toArgMap() => {'src_ip_ranges': srcIpRanges.toTfJson()};
}

/// `match.expr` -- a user-defined Common Expression Language (CEL)
/// predicate evaluated against the request. The expression is passed
/// to Cloud Armor as an opaque string; the Dart wrapper does NOT
/// type-check CEL syntax, so callers are responsible for matching
/// Cloud Armor's CEL dialect (see
/// https://cloud.google.com/armor/docs/rules-language-reference).
///
/// Example expressions:
/// - `origin.region_code == 'JP'` -- only Japanese-geocoded traffic.
/// - `request.path.matches('/admin/.*')` -- requests to any admin URL.
@immutable
class ComputeSecurityPolicyRulesMatchExpr {
  const ComputeSecurityPolicyRulesMatchExpr({required this.expression});

  /// CEL expression. Pass as a raw [String] -- the wrapper does not
  /// validate CEL syntax; invalid expressions surface as Cloud Armor
  /// apply-time errors.
  final TfArg<String> expression;

  Map<String, Object?> toArgMap() => {'expression': expression.toTfJson()};
}

/// Action for requests over a `rule.rate_limit_options` threshold.
extension type const ComputeSecurityPolicyExceedAction._(TfArg<String> _)
    implements TfArg<String> {
  ComputeSecurityPolicyExceedAction.variable(String name)
    : this._(TfArg.variable(name));
  ComputeSecurityPolicyExceedAction.expression(String template)
    : this._(TfArg.expression(template));
  const ComputeSecurityPolicyExceedAction.arg(TfArg<String> arg) : this._(arg);

  static const redirect = ComputeSecurityPolicyExceedAction._(
    TfArgLiteral('redirect'),
  );
  static const deny403 = ComputeSecurityPolicyExceedAction._(
    TfArgLiteral('deny(403)'),
  );
  static const deny404 = ComputeSecurityPolicyExceedAction._(
    TfArgLiteral('deny(404)'),
  );
  static const deny429 = ComputeSecurityPolicyExceedAction._(
    TfArgLiteral('deny(429)'),
  );
  static const deny502 = ComputeSecurityPolicyExceedAction._(
    TfArgLiteral('deny(502)'),
  );

  static const List<ComputeSecurityPolicyExceedAction> values = [
    redirect,
    deny403,
    deny404,
    deny429,
    deny502,
  ];
}

/// `rule.rate_limit_options` -- threshold + action plumbing for
/// [SecurityPolicyRuleAction.throttle] and
/// [SecurityPolicyRuleAction.rateBasedBan]. Throttle simply rejects
/// requests over the threshold; rate-based ban additionally locks the
/// offending key out for [banDurationSec] seconds once it trips
/// [banThreshold].
@immutable
class ComputeSecurityPolicyRulesRateLimitOptions {
  const ComputeSecurityPolicyRulesRateLimitOptions({
    required this.conformAction,
    required this.exceedAction,
    required this.rateLimitThreshold,
    this.banDurationSec,
    this.banThreshold,
    this.enforceOnKey,
    this.enforceOnKeyName,
    this.enforceOnKeyConfigs,
    this.exceedRedirectOptions,
  });

  /// Action for under-threshold requests. The schema only accepts
  /// `'allow'` today.
  final TfArg<String> conformAction;

  /// Action for over-threshold requests: deny with a status code, or
  /// [ComputeSecurityPolicyExceedAction.redirect] (paired with
  /// [exceedRedirectOptions]).
  final ComputeSecurityPolicyExceedAction exceedAction;

  /// Required rate-limit threshold (counts per interval).
  final ComputeSecurityPolicyRulesRateLimitThreshold rateLimitThreshold;

  /// Only honored when the rule action is
  /// [SecurityPolicyRuleAction.rateBasedBan]. Seconds the key remains
  /// banned after the rate falls below threshold.
  final TfArg<int>? banDurationSec;

  /// Only honored when the rule action is
  /// [SecurityPolicyRuleAction.rateBasedBan]. Trip threshold for
  /// converting a throttle into a ban.
  final ComputeSecurityPolicyRulesRateLimitThreshold? banThreshold;

  /// Which request attribute the threshold is keyed on.
  final SecurityPolicyRuleRateLimitEnforceOnKey? enforceOnKey;

  /// Header / cookie name when [enforceOnKey] is `HTTP_HEADER` or
  /// `HTTP_COOKIE`.
  final TfArg<String>? enforceOnKeyName;

  /// Composite key (combine multiple attributes). Mutually exclusive
  /// with the single-attribute [enforceOnKey] / [enforceOnKeyName].
  final List<ComputeSecurityPolicyRulesEnforceOnKeyConfig>? enforceOnKeyConfigs;

  /// Redirect target when [exceedAction] is
  /// [ComputeSecurityPolicyExceedAction.redirect].
  final ComputeSecurityPolicyRulesRedirectOptions? exceedRedirectOptions;

  Map<String, Object?> toArgMap() => {
    'conform_action': conformAction.toTfJson(),
    'exceed_action': exceedAction.toTfJson(),
    'rate_limit_threshold': [rateLimitThreshold.toArgMap()],
    if (banDurationSec != null) 'ban_duration_sec': banDurationSec!.toTfJson(),
    if (banThreshold != null) 'ban_threshold': [banThreshold!.toArgMap()],
    if (enforceOnKey != null) 'enforce_on_key': enforceOnKey!.toTfJson(),
    if (enforceOnKeyName != null)
      'enforce_on_key_name': enforceOnKeyName!.toTfJson(),
    if (enforceOnKeyConfigs != null)
      'enforce_on_key_configs': enforceOnKeyConfigs!
          .map((c) => c.toArgMap())
          .toList(),
    if (exceedRedirectOptions != null)
      'exceed_redirect_options': [exceedRedirectOptions!.toArgMap()],
  };
}

/// `rate_limit_threshold` / `ban_threshold` shape. Count of requests
/// per fixed [intervalSec] window.
@immutable
class ComputeSecurityPolicyRulesRateLimitThreshold {
  const ComputeSecurityPolicyRulesRateLimitThreshold({
    required this.count,
    required this.intervalSec,
  });

  final TfArg<int> count;
  final TfArg<int> intervalSec;

  Map<String, Object?> toArgMap() => {
    'count': count.toTfJson(),
    'interval_sec': intervalSec.toTfJson(),
  };
}

/// One entry in `rate_limit_options.enforce_on_key_configs`. Lets a
/// rule key on a composite of attributes (e.g. "(client IP, region)").
@immutable
class ComputeSecurityPolicyRulesEnforceOnKeyConfig {
  const ComputeSecurityPolicyRulesEnforceOnKeyConfig({
    this.enforceOnKeyType,
    this.enforceOnKeyName,
  });

  /// Attribute type for composite rate-limit keys.
  final SecurityPolicyRuleRateLimitEnforceOnKey? enforceOnKeyType;

  /// Header / cookie name when [enforceOnKeyType] is `HTTP_HEADER` or
  /// `HTTP_COOKIE`.
  final TfArg<String>? enforceOnKeyName;

  Map<String, Object?> toArgMap() => {
    if (enforceOnKeyType != null)
      'enforce_on_key_type': enforceOnKeyType!.toTfJson(),
    if (enforceOnKeyName != null)
      'enforce_on_key_name': enforceOnKeyName!.toTfJson(),
  };
}

/// `redirect_options.type` / `exceed_redirect_options.type` -- where a
/// redirect action sends the request.
extension type const SecurityPolicyRedirectType._(TfArg<String> _)
    implements TfArg<String> {
  SecurityPolicyRedirectType.variable(String name)
    : this._(TfArg.variable(name));
  SecurityPolicyRedirectType.expression(String template)
    : this._(TfArg.expression(template));
  const SecurityPolicyRedirectType.arg(TfArg<String> arg) : this._(arg);

  /// A 302 to [ComputeSecurityPolicyRulesRedirectOptions.target].
  static const external302 = SecurityPolicyRedirectType._(
    TfArgLiteral('EXTERNAL_302'),
  );

  /// A Google-hosted reCAPTCHA challenge; set no target.
  static const googleRecaptcha = SecurityPolicyRedirectType._(
    TfArgLiteral('GOOGLE_RECAPTCHA'),
  );

  static const List<SecurityPolicyRedirectType> values = [
    external302,
    googleRecaptcha,
  ];
}

/// `rule.redirect_options` -- redirect target shape, also reused as
/// `rate_limit_options.exceed_redirect_options`. Two flavors:
/// `'EXTERNAL_302'` requires [target] (an HTTPS URL Cloud Armor 302s
/// to); `'GOOGLE_RECAPTCHA'` swaps the request for a Google-hosted
/// reCAPTCHA challenge and MUST NOT set [target].
@immutable
class ComputeSecurityPolicyRulesRedirectOptions {
  const ComputeSecurityPolicyRulesRedirectOptions({
    required this.type,
    this.target,
  });

  /// The redirect flavor.
  final SecurityPolicyRedirectType type;

  /// HTTPS redirect target. Required for
  /// [SecurityPolicyRedirectType.external302]; rejected for
  /// [SecurityPolicyRedirectType.googleRecaptcha].
  final TfArg<String>? target;

  Map<String, Object?> toArgMap() => {
    'type': type.toTfJson(),
    if (target != null) 'target': target!.toTfJson(),
  };
}

/// `rule.header_action` -- request-header rewrites applied alongside
/// the rule's match action. Useful for tagging matched requests so
/// downstream services (or Cloud Logging) can see which Cloud Armor
/// rule fired.
@immutable
class ComputeSecurityPolicyRulesHeaderAction {
  const ComputeSecurityPolicyRulesHeaderAction({
    required this.requestHeadersToAdds,
  }) : assert(
         requestHeadersToAdds.length >= 1,
         'ComputeSecurityPolicyRulesHeaderAction.requestHeadersToAdds must have '
         'at least one entry (schema enforces min_items=1).',
       );

  /// At least one per the schema's `min_items=1`.
  final List<ComputeSecurityPolicyRulesHeaderAdd> requestHeadersToAdds;

  Map<String, Object?> toArgMap() => {
    'request_headers_to_adds': requestHeadersToAdds
        .map((h) => h.toArgMap())
        .toList(),
  };
}

/// One header rewrite in [ComputeSecurityPolicyRulesHeaderAction.requestHeadersToAdds].
/// `headerValue` is optional -- omitting it adds the header with an
/// empty string value.
@immutable
class ComputeSecurityPolicyRulesHeaderAdd {
  const ComputeSecurityPolicyRulesHeaderAdd({
    required this.headerName,
    this.headerValue,
  });

  final TfArg<String> headerName;
  final TfArg<String>? headerValue;

  Map<String, Object?> toArgMap() => {
    'header_name': headerName.toTfJson(),
    if (headerValue != null) 'header_value': headerValue!.toTfJson(),
  };
}

// ===========================================================================
// advanced_options_config (single block, max_items=1)
// ===========================================================================

/// `advanced_options_config.request_body_inspection_size`. The provider
/// compares it case-insensitively; these are the canonical spellings.
extension type const ComputeSecurityPolicyRequestBodyInspectionSize._(
  TfArg<String> _
)
    implements TfArg<String> {
  ComputeSecurityPolicyRequestBodyInspectionSize.variable(String name)
    : this._(TfArg.variable(name));
  ComputeSecurityPolicyRequestBodyInspectionSize.expression(String template)
    : this._(TfArg.expression(template));
  const ComputeSecurityPolicyRequestBodyInspectionSize.arg(TfArg<String> arg)
    : this._(arg);

  static const v8kb = ComputeSecurityPolicyRequestBodyInspectionSize._(
    TfArgLiteral('8KB'),
  );
  static const v16kb = ComputeSecurityPolicyRequestBodyInspectionSize._(
    TfArgLiteral('16KB'),
  );
  static const v32kb = ComputeSecurityPolicyRequestBodyInspectionSize._(
    TfArgLiteral('32KB'),
  );
  static const v48kb = ComputeSecurityPolicyRequestBodyInspectionSize._(
    TfArgLiteral('48KB'),
  );
  static const v64kb = ComputeSecurityPolicyRequestBodyInspectionSize._(
    TfArgLiteral('64KB'),
  );

  static const List<ComputeSecurityPolicyRequestBodyInspectionSize> values = [
    v8kb,
    v16kb,
    v32kb,
    v48kb,
    v64kb,
  ];
}

/// `advanced_options_config` -- knobs that apply across the whole
/// policy: JSON-body inspection for preconfigured WAF rules, log
/// verbosity, and client-IP resolution headers.
@immutable
class ComputeSecurityPolicyAdvancedOptionsConfig {
  const ComputeSecurityPolicyAdvancedOptionsConfig({
    this.jsonParsing,
    this.logLevel,
    this.requestBodyInspectionSize,
    this.userIpRequestHeaders,
    this.jsonCustomConfig,
  });

  /// JSON-body parsing mode. Required to be [SecurityPolicyJsonParsing.standard]
  /// for the JSON-aware preconfigured WAF rules to inspect bodies.
  final SecurityPolicyJsonParsing? jsonParsing;

  /// Cloud Logging verbosity for this policy.
  final SecurityPolicyLogLevel? logLevel;

  /// Max request body size to inspect with WAF. Larger values catch
  /// more attacks at the cost of latency / cost.
  final ComputeSecurityPolicyRequestBodyInspectionSize?
  requestBodyInspectionSize;

  /// Headers Cloud Armor consults to derive the client IP (in addition
  /// to the L4 source). Case-insensitive header names; typically
  /// `'X-Forwarded-For'` or a vendor-specific equivalent.
  final TfArg<List<String>>? userIpRequestHeaders;

  /// Custom Content-Type → JSON parser mapping. Only honored when
  /// [jsonParsing] is [SecurityPolicyJsonParsing.standard].
  final ComputeSecurityPolicyJsonCustomConfig? jsonCustomConfig;

  Map<String, Object?> toArgMap() => {
    if (jsonParsing != null) 'json_parsing': jsonParsing!.toTfJson(),
    if (logLevel != null) 'log_level': logLevel!.toTfJson(),
    if (requestBodyInspectionSize != null)
      'request_body_inspection_size': requestBodyInspectionSize!.toTfJson(),
    if (userIpRequestHeaders != null)
      'user_ip_request_headers': userIpRequestHeaders!.toTfJson(),
    if (jsonCustomConfig != null)
      'json_custom_config': [jsonCustomConfig!.toArgMap()],
  };
}

/// `advanced_options_config.json_custom_config` -- list of additional
/// Content-Type values Cloud Armor should treat as JSON for WAF body
/// inspection (beyond the default `application/json`).
@immutable
class ComputeSecurityPolicyJsonCustomConfig {
  const ComputeSecurityPolicyJsonCustomConfig({required this.contentTypes});

  /// Additional Content-Type header values to apply JSON parsing to.
  final TfArg<List<String>> contentTypes;

  Map<String, Object?> toArgMap() => {'content_types': contentTypes.toTfJson()};
}

// ===========================================================================
// adaptive_protection_config (single block, max_items=1)
// ===========================================================================

/// `adaptive_protection_config` -- Google's ML-driven layer-7 DDoS
/// auto-mitigation. When enabled, Cloud Armor watches traffic patterns
/// and proposes / auto-deploys rules during a suspected attack.
@immutable
class ComputeSecurityPolicyAdaptiveProtectionConfig {
  const ComputeSecurityPolicyAdaptiveProtectionConfig({
    this.layer7DdosDefenseConfig,
  });

  final ComputeSecurityPolicyLayer7DdosDefenseConfig? layer7DdosDefenseConfig;

  Map<String, Object?> toArgMap() => {
    if (layer7DdosDefenseConfig != null)
      'layer_7_ddos_defense_config': [layer7DdosDefenseConfig!.toArgMap()],
  };
}

/// `adaptive_protection_config.layer_7_ddos_defense_config.rule_visibility`.
extension type const SecurityPolicyRuleVisibility._(TfArg<String> _)
    implements TfArg<String> {
  SecurityPolicyRuleVisibility.variable(String name)
    : this._(TfArg.variable(name));
  SecurityPolicyRuleVisibility.expression(String template)
    : this._(TfArg.expression(template));
  const SecurityPolicyRuleVisibility.arg(TfArg<String> arg) : this._(arg);

  static const standard = SecurityPolicyRuleVisibility._(
    TfArgLiteral('STANDARD'),
  );
  static const premium = SecurityPolicyRuleVisibility._(
    TfArgLiteral('PREMIUM'),
  );

  static const List<SecurityPolicyRuleVisibility> values = [standard, premium];
}

/// `layer_7_ddos_defense_config` block. Pair [enable] with [ruleVisibility]
/// (typically `.standard`); per-segment thresholds can be tuned via
/// [thresholdConfigs] for tenants with predictable traffic shape.
@immutable
class ComputeSecurityPolicyLayer7DdosDefenseConfig {
  const ComputeSecurityPolicyLayer7DdosDefenseConfig({
    this.enable,
    this.ruleVisibility,
    this.thresholdConfigs,
  });

  /// Master switch for L7 adaptive protection on this policy.
  final TfArg<bool>? enable;

  /// Which rule details are surfaced in attack alerts: `standard`
  /// (anonymised) or `premium` (full rule body). Premium requires
  /// Managed Protection Plus.
  final SecurityPolicyRuleVisibility? ruleVisibility;

  /// Per-named-config threshold overrides. Each entry must have a
  /// unique [ComputeSecurityPolicyAdaptiveProtectionThresholdConfig.name].
  final List<ComputeSecurityPolicyAdaptiveProtectionThresholdConfig>?
  thresholdConfigs;

  Map<String, Object?> toArgMap() => {
    if (enable != null) 'enable': enable!.toTfJson(),
    if (ruleVisibility != null) 'rule_visibility': ruleVisibility!.toTfJson(),
    if (thresholdConfigs != null)
      'threshold_configs': thresholdConfigs!.map((t) => t.toArgMap()).toList(),
  };
}

/// One entry in `threshold_configs`. The numeric knobs are passed
/// through verbatim -- consult the Cloud Armor adaptive-protection
/// docs for tuning guidance.
@immutable
class ComputeSecurityPolicyAdaptiveProtectionThresholdConfig {
  const ComputeSecurityPolicyAdaptiveProtectionThresholdConfig({
    required this.name,
    this.autoDeployConfidenceThreshold,
    this.autoDeployExpirationSec,
    this.autoDeployImpactedBaselineThreshold,
    this.autoDeployLoadThreshold,
    this.detectionAbsoluteQps,
    this.detectionLoadThreshold,
    this.detectionRelativeToBaselineQps,
    this.trafficGranularityConfigs,
  });

  /// Unique config name (1-63 chars, RFC1035).
  final TfArg<String> name;

  final TfArg<double>? autoDeployConfidenceThreshold;
  final TfArg<double>? autoDeployExpirationSec;
  final TfArg<double>? autoDeployImpactedBaselineThreshold;
  final TfArg<double>? autoDeployLoadThreshold;
  final TfArg<double>? detectionAbsoluteQps;
  final TfArg<double>? detectionLoadThreshold;
  final TfArg<double>? detectionRelativeToBaselineQps;

  /// Per-traffic-segment thresholds (e.g. region, header value). Each
  /// entry constitutes a separate traffic unit for evaluation.
  final List<ComputeSecurityPolicyTrafficGranularityConfig>?
  trafficGranularityConfigs;

  Map<String, Object?> toArgMap() => {
    'name': name.toTfJson(),
    if (autoDeployConfidenceThreshold != null)
      'auto_deploy_confidence_threshold': autoDeployConfidenceThreshold!
          .toTfJson(),
    if (autoDeployExpirationSec != null)
      'auto_deploy_expiration_sec': autoDeployExpirationSec!.toTfJson(),
    if (autoDeployImpactedBaselineThreshold != null)
      'auto_deploy_impacted_baseline_threshold':
          autoDeployImpactedBaselineThreshold!.toTfJson(),
    if (autoDeployLoadThreshold != null)
      'auto_deploy_load_threshold': autoDeployLoadThreshold!.toTfJson(),
    if (detectionAbsoluteQps != null)
      'detection_absolute_qps': detectionAbsoluteQps!.toTfJson(),
    if (detectionLoadThreshold != null)
      'detection_load_threshold': detectionLoadThreshold!.toTfJson(),
    if (detectionRelativeToBaselineQps != null)
      'detection_relative_to_baseline_qps': detectionRelativeToBaselineQps!
          .toTfJson(),
    if (trafficGranularityConfigs != null)
      'traffic_granularity_configs': trafficGranularityConfigs!
          .map((t) => t.toArgMap())
          .toList(),
  };
}

/// `traffic_granularity_configs.type` -- the request attribute a
/// granular traffic unit is keyed on.
extension type const SecurityPolicyTrafficGranularityType._(TfArg<String> _)
    implements TfArg<String> {
  SecurityPolicyTrafficGranularityType.variable(String name)
    : this._(TfArg.variable(name));
  SecurityPolicyTrafficGranularityType.expression(String template)
    : this._(TfArg.expression(template));
  const SecurityPolicyTrafficGranularityType.arg(TfArg<String> arg)
    : this._(arg);

  /// The `Host` header.
  static const httpHeaderHost = SecurityPolicyTrafficGranularityType._(
    TfArgLiteral('HTTP_HEADER_HOST'),
  );

  /// The URL path.
  static const httpPath = SecurityPolicyTrafficGranularityType._(
    TfArgLiteral('HTTP_PATH'),
  );

  static const List<SecurityPolicyTrafficGranularityType> values = [
    httpHeaderHost,
    httpPath,
  ];
}

/// One entry in `traffic_granularity_configs`. [enableEachUniqueValue]
/// (true) and [value] (non-empty string) are mutually exclusive: the
/// schema rejects setting both.
@immutable
class ComputeSecurityPolicyTrafficGranularityConfig {
  const ComputeSecurityPolicyTrafficGranularityConfig({
    required this.type,
    this.enableEachUniqueValue,
    this.value,
  });

  /// Granularity dimension.
  final SecurityPolicyTrafficGranularityType type;

  /// When true, each unique value of [type] constitutes a separate
  /// traffic unit. Mutually exclusive with [value].
  final TfArg<bool>? enableEachUniqueValue;

  /// Pin a specific value to constitute a granular traffic unit.
  /// Mutually exclusive with [enableEachUniqueValue].
  final TfArg<String>? value;

  Map<String, Object?> toArgMap() => {
    'type': type.toTfJson(),
    if (enableEachUniqueValue != null)
      'enable_each_unique_value': enableEachUniqueValue!.toTfJson(),
    if (value != null) 'value': value!.toTfJson(),
  };
}

// ===========================================================================
// recaptcha_options_config (single block, max_items=1)
// ===========================================================================

/// `recaptcha_options_config` -- policy-wide reCAPTCHA site key used
/// for redirect-to-reCAPTCHA actions. Only the redirect site key is
/// exposed by Terraform today; if unset, Cloud Armor uses a Google-
/// managed key.
@immutable
class ComputeSecurityPolicyRecaptchaOptionsConfig {
  const ComputeSecurityPolicyRecaptchaOptionsConfig({
    required this.redirectSiteKey,
  });

  /// reCAPTCHA site key (callers are responsible for ensuring it is
  /// valid and created from the reCAPTCHA API). Required by the schema.
  final RefTo<GoogleRecaptchaEnterpriseKey> redirectSiteKey;

  Map<String, Object?> toArgMap() => {
    'redirect_site_key': redirectSiteKey.encodeAs('name').toTfJson(),
  };
}

/// Factory wrapper for `google_compute_security_policy`.
///
/// Google Cloud Armor: a layer-7 WAF / DDoS / rate-limiting policy that
/// attaches to one or more `google_compute_backend_service` (via that
/// resource's `securityPolicy` field) or to backend buckets for edge
/// variants.
///
/// Required identity:
/// - [localName]: Terraform local name (the address segment after
///   `google_compute_security_policy.`).
/// - `name`: GCP resource name (1-63 chars, lowercase RFC1035).
///
/// Policy intent:
/// - [type]: pick [SecurityPolicyType.cloudArmor] for backend-service
///   policies (the default and most common), [SecurityPolicyType.cloudArmorEdge]
///   for edge policies that filter at Google's cache layer (cache-bypass
///   protection, applied to backend services and backend buckets), or
///   [SecurityPolicyType.cloudArmorNetwork] for Network Load Balancing.
/// - [rules]: at least one [ComputeSecurityPolicyRules]. Cloud Armor
///   always needs a default rule (priority `2147483647`, match `'*'`) --
///   if you omit it the provider auto-injects one with action `allow`,
///   which is rarely what you want for a deny-list policy. Author the
///   default-deny explicitly.
///
/// [selfLink] is the canonical reference
/// `google_compute_backend_service.security_policy` expects. Use
/// [name] when wiring the policy name. [fingerprint] is used by the
/// API for optimistic locking on updates.
///
/// Example (deny-by-default with a JP allow-list):
/// ```dart
/// final policy = GoogleComputeSecurityPolicy(
///   'edge_deny_all',
///   name: TfArg.literal('edge-deny-all'),
///   type: SecurityPolicyType.cloudArmorEdge,
///   rules: [
///     // Higher-priority allow for JP traffic.
///     ComputeSecurityPolicyRules(
///       priority: TfArg.literal(1000),
///       action: SecurityPolicyRuleAction.allow,
///       match: ComputeSecurityPolicyRulesMatch.expr(
///         .new(
///           expression: TfArg.literal("origin.region_code == 'JP'"),
///         ),
///       ),
///       description: TfArg.literal('allow JP'),
///     ),
///     // Default-deny (lowest priority, match all).
///     ComputeSecurityPolicyRules(
///       priority: TfArg.literal(2147483647),
///       action: SecurityPolicyRuleAction.deny403,
///       match: ComputeSecurityPolicyRulesMatch.config(
///         versionedExpr: SecurityPolicyRuleMatchVersionedExpr.srcIpsV1,
///         config: .new(srcIpRanges: .literal(['*'])),
///       ),
///       description: TfArg.literal('default deny'),
///     ),
///   ],
/// );
/// ```
///
/// Example (rate-limit on `/api/*`, redirect overflow to a CAPTCHA):
/// ```dart
/// ComputeSecurityPolicyRules(
///   priority: TfArg.literal(500),
///   action: SecurityPolicyRuleAction.throttle,
///   match: ComputeSecurityPolicyRulesMatch.expr(
///     .new(
///       expression: TfArg.literal("request.path.matches('/api/.*')"),
///     ),
///   ),
///   rateLimitOptions: .new(
///     conformAction: TfArg.literal('allow'),
///     exceedAction: .redirect,
///     rateLimitThreshold: .new(
///       count: TfArg.literal(100),
///       intervalSec: TfArg.literal(60),
///     ),
///     exceedRedirectOptions: .new(
///       type: .googleRecaptcha,
///     ),
///   ),
/// );
/// ```
///
/// All nested classes are prefixed with `SecurityPolicy` to avoid
/// collisions with other Cloud Armor / load-balancing wrappers that
/// reuse the same Terraform field names (`config`, `expr`, `match`,
/// `header_action`, ...).
final class GoogleComputeSecurityPolicy extends Resource {
  GoogleComputeSecurityPolicy(
    super.localName, {
    required TfArg<String> name,
    TfArg<String>? description,
    SecurityPolicyType? type,
    required List<ComputeSecurityPolicyRules> rules,
    ComputeSecurityPolicyAdaptiveProtectionConfig? adaptiveProtectionConfig,
    ComputeSecurityPolicyAdvancedOptionsConfig? advancedOptionsConfig,
    ComputeSecurityPolicyRecaptchaOptionsConfig? recaptchaOptionsConfig,
    TfArg<Map<String, String>>? labels,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'description': ?description,
           'type': ?type,
           'rule': TfArg.literal(rules.map((r) => r.toArgMap()).toList()),
           if (adaptiveProtectionConfig != null)
             'adaptive_protection_config': TfArg.literal([
               adaptiveProtectionConfig.toArgMap(),
             ]),
           if (advancedOptionsConfig != null)
             'advanced_options_config': TfArg.literal([
               advancedOptionsConfig.toArgMap(),
             ]),
           if (recaptchaOptionsConfig != null)
             'recaptcha_options_config': TfArg.literal([
               recaptchaOptionsConfig.toArgMap(),
             ]),
           'labels': ?labels,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_compute_security_policy';

  @override
  Set<String> get sensitiveFields => _googleComputeSecurityPolicySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleComputeSecurityPolicy>`.
  RefTo<GoogleComputeSecurityPolicy> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `fingerprint` attribute.
  TfRef<String> get fingerprint => TfRef.attribute<String>(this, 'fingerprint');

  /// Reference to `label_fingerprint` attribute.
  TfRef<String> get labelFingerprint =>
      TfRef.attribute<String>(this, 'label_fingerprint');

  /// Reference to `self_link` attribute.
  TfRef<String> get selfLink => TfRef.attribute<String>(this, 'self_link');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');
}
