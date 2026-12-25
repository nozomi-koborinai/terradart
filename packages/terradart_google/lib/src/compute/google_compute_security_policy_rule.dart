// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_security_policy.dart'
    show GoogleComputeSecurityPolicy;
import 'google_compute_security_policy.dart'
    show
        SecurityPolicyRuleMatchVersionedExpr,
        SecurityPolicyRuleRateLimitEnforceOnKey,
        SecurityPolicyWafExclusionOperator;

/// Sensitive field paths for `google_compute_security_policy_rule`.
const Set<String> _googleComputeSecurityPolicyRuleSensitive = <String>{};

/// Compute Security Policy Rule enum for `action`.
extension type const ComputeSecurityPolicyRuleAction._(TfArg<String> _)
    implements TfArg<String> {
  ComputeSecurityPolicyRuleAction.variable(String name)
    : this._(TfArg.variable(name));
  ComputeSecurityPolicyRuleAction.expression(String template)
    : this._(TfArg.expression(template));
  const ComputeSecurityPolicyRuleAction.arg(TfArg<String> arg) : this._(arg);

  static const allow = ComputeSecurityPolicyRuleAction._(TfArgLiteral('allow'));
  static const deny403 = ComputeSecurityPolicyRuleAction._(
    TfArgLiteral('deny(403)'),
  );
  static const deny404 = ComputeSecurityPolicyRuleAction._(
    TfArgLiteral('deny(404)'),
  );
  static const deny502 = ComputeSecurityPolicyRuleAction._(
    TfArgLiteral('deny(502)'),
  );
  static const rateBasedBan = ComputeSecurityPolicyRuleAction._(
    TfArgLiteral('rate_based_ban'),
  );
  static const redirect = ComputeSecurityPolicyRuleAction._(
    TfArgLiteral('redirect'),
  );
  static const throttle = ComputeSecurityPolicyRuleAction._(
    TfArgLiteral('throttle'),
  );

  static const List<ComputeSecurityPolicyRuleAction> values = [
    allow,
    deny403,
    deny404,
    deny502,
    rateBasedBan,
    redirect,
    throttle,
  ];
}

/// `match` block — condition that fires this standalone rule.
@immutable
class ComputeSecurityPolicyRuleMatch {
  const ComputeSecurityPolicyRuleMatch({this.versionedExpr, this.config});

  final SecurityPolicyRuleMatchVersionedExpr? versionedExpr;
  final ComputeSecurityPolicyRuleMatchConfig? config;

  Map<String, Object?> toArgMap() => {
    if (versionedExpr != null) 'versioned_expr': versionedExpr!.toTfJson(),
    if (config != null) 'config': config!.toArgMap(),
  };
}

@immutable
class ComputeSecurityPolicyRuleMatchConfig {
  const ComputeSecurityPolicyRuleMatchConfig({required this.srcIpRanges});

  final TfArg<List<String>> srcIpRanges;

  Map<String, Object?> toArgMap() => {'src_ip_ranges': srcIpRanges.toTfJson()};
}

/// Action for requests over a `rate_limit_options` threshold.
extension type const ComputeSecurityPolicyRuleExceedAction._(TfArg<String> _)
    implements TfArg<String> {
  ComputeSecurityPolicyRuleExceedAction.variable(String name)
    : this._(TfArg.variable(name));
  ComputeSecurityPolicyRuleExceedAction.expression(String template)
    : this._(TfArg.expression(template));
  const ComputeSecurityPolicyRuleExceedAction.arg(TfArg<String> arg)
    : this._(arg);

  static const redirect = ComputeSecurityPolicyRuleExceedAction._(
    TfArgLiteral('redirect'),
  );
  static const deny403 = ComputeSecurityPolicyRuleExceedAction._(
    TfArgLiteral('deny(403)'),
  );
  static const deny404 = ComputeSecurityPolicyRuleExceedAction._(
    TfArgLiteral('deny(404)'),
  );
  static const deny429 = ComputeSecurityPolicyRuleExceedAction._(
    TfArgLiteral('deny(429)'),
  );
  static const deny502 = ComputeSecurityPolicyRuleExceedAction._(
    TfArgLiteral('deny(502)'),
  );

  static const List<ComputeSecurityPolicyRuleExceedAction> values = [
    redirect,
    deny403,
    deny404,
    deny429,
    deny502,
  ];
}

@immutable
class ComputeSecurityPolicyRuleRateLimitOptions {
  const ComputeSecurityPolicyRuleRateLimitOptions({
    this.exceedAction,
    this.enforceOnKey,
    this.enforceOnKeyName,
    this.enforceOnKeyConfigs,
  });

  final ComputeSecurityPolicyRuleExceedAction? exceedAction;
  final SecurityPolicyRuleRateLimitEnforceOnKey? enforceOnKey;
  final TfArg<String>? enforceOnKeyName;
  final List<ComputeSecurityPolicyRuleRateLimitEnforceOnKeyConfig>?
  enforceOnKeyConfigs;

  Map<String, Object?> toArgMap() => {
    if (exceedAction != null) 'exceed_action': exceedAction!.toTfJson(),
    if (enforceOnKey != null) 'enforce_on_key': enforceOnKey!.toTfJson(),
    if (enforceOnKeyName != null)
      'enforce_on_key_name': enforceOnKeyName!.toTfJson(),
    if (enforceOnKeyConfigs != null)
      'enforce_on_key_configs': enforceOnKeyConfigs!
          .map((c) => c.toArgMap())
          .toList(),
  };
}

@immutable
class ComputeSecurityPolicyRuleRateLimitEnforceOnKeyConfig {
  const ComputeSecurityPolicyRuleRateLimitEnforceOnKeyConfig({
    this.enforceOnKeyType,
    this.enforceOnKeyName,
  });

  final SecurityPolicyRuleRateLimitEnforceOnKey? enforceOnKeyType;
  final TfArg<String>? enforceOnKeyName;

  Map<String, Object?> toArgMap() => {
    if (enforceOnKeyType != null)
      'enforce_on_key_type': enforceOnKeyType!.toTfJson(),
    if (enforceOnKeyName != null)
      'enforce_on_key_name': enforceOnKeyName!.toTfJson(),
  };
}

@immutable
class ComputeSecurityPolicyRulePreconfiguredWafConfig {
  const ComputeSecurityPolicyRulePreconfiguredWafConfig({this.exclusion});

  final List<ComputeSecurityPolicyRulePreconfiguredWafExclusion>? exclusion;

  Map<String, Object?> toArgMap() => {
    if (exclusion != null)
      'exclusion': exclusion!.map((e) => e.toArgMap()).toList(),
  };
}

@immutable
class ComputeSecurityPolicyRulePreconfiguredWafExclusion {
  const ComputeSecurityPolicyRulePreconfiguredWafExclusion({
    this.requestCookie,
    this.requestHeader,
    this.requestQueryParam,
    this.requestUri,
  });

  final ComputeSecurityPolicyRulePreconfiguredWafExclusionMatch? requestCookie;
  final ComputeSecurityPolicyRulePreconfiguredWafExclusionMatch? requestHeader;
  final ComputeSecurityPolicyRulePreconfiguredWafExclusionMatch?
  requestQueryParam;
  final ComputeSecurityPolicyRulePreconfiguredWafExclusionMatch? requestUri;

  Map<String, Object?> toArgMap() => {
    if (requestCookie != null) 'request_cookie': [requestCookie!.toArgMap()],
    if (requestHeader != null) 'request_header': [requestHeader!.toArgMap()],
    if (requestQueryParam != null)
      'request_query_param': [requestQueryParam!.toArgMap()],
    if (requestUri != null) 'request_uri': [requestUri!.toArgMap()],
  };
}

@immutable
class ComputeSecurityPolicyRulePreconfiguredWafExclusionMatch {
  const ComputeSecurityPolicyRulePreconfiguredWafExclusionMatch({
    this.operator,
    this.value,
  });

  final SecurityPolicyWafExclusionOperator? operator;
  final TfArg<String>? value;

  Map<String, Object?> toArgMap() => {
    if (operator != null) 'operator': operator!.toTfJson(),
    if (value != null) 'value': value!.toTfJson(),
  };
}

/// Typed helper for the `header_action` block of
/// `google_compute_security_policy_rule` (derived from provider schema).
@immutable
final class ComputeSecurityPolicyRuleHeaderAction {
  const ComputeSecurityPolicyRuleHeaderAction({this.requestHeadersToAdds});

  final List<ComputeSecurityPolicyRuleRequestHeadersToAdds>?
  requestHeadersToAdds;

  @internal
  Map<String, Object?> encode() => {
    if (requestHeadersToAdds != null)
      'request_headers_to_adds': [
        for (final e in requestHeadersToAdds!) e.encode(),
      ],
  };
}

/// Typed helper for the `header_action.request_headers_to_adds` block of
/// `google_compute_security_policy_rule` (derived from provider schema).
@immutable
final class ComputeSecurityPolicyRuleRequestHeadersToAdds {
  const ComputeSecurityPolicyRuleRequestHeadersToAdds({
    this.headerName,
    this.headerValue,
  });

  final TfArg<String>? headerName;

  final TfArg<String>? headerValue;

  @internal
  Map<String, Object?> encode() => {
    'header_name': ?headerName?.toTfJson(),
    'header_value': ?headerValue?.toTfJson(),
  };
}

/// Typed helper for the `redirect_options` block of
/// `google_compute_security_policy_rule` (derived from provider schema).
@immutable
final class ComputeSecurityPolicyRuleRedirectOptions {
  const ComputeSecurityPolicyRuleRedirectOptions({this.target, this.type});

  final TfArg<String>? target;

  final ComputeSecurityPolicyRuleType? type;

  @internal
  Map<String, Object?> encode() => {
    'target': ?target?.toTfJson(),
    'type': ?type?.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const ComputeSecurityPolicyRuleType._(TfArg<String> _)
    implements TfArg<String> {
  ComputeSecurityPolicyRuleType.variable(String name)
    : this._(TfArg.variable(name));
  ComputeSecurityPolicyRuleType.expression(String template)
    : this._(TfArg.expression(template));
  const ComputeSecurityPolicyRuleType.arg(TfArg<String> arg) : this._(arg);

  static const external302 = ComputeSecurityPolicyRuleType._(
    TfArgLiteral('EXTERNAL_302'),
  );
  static const googleRecaptcha = ComputeSecurityPolicyRuleType._(
    TfArgLiteral('GOOGLE_RECAPTCHA'),
  );

  static const List<ComputeSecurityPolicyRuleType> values = [
    external302,
    googleRecaptcha,
  ];
}

/// Factory wrapper for `google_compute_security_policy_rule`.
///
/// A rule for the SecurityPolicy.
final class GoogleComputeSecurityPolicyRule extends Resource {
  GoogleComputeSecurityPolicyRule(
    super.localName, {
    required ComputeSecurityPolicyRuleAction action,
    TfArg<String>? description,
    TfArg<bool>? preview,
    required TfArg<num> priority,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    required RefTo<GoogleComputeSecurityPolicy> securityPolicy,
    ComputeSecurityPolicyRuleHeaderAction? headerAction,
    ComputeSecurityPolicyRuleMatch? match,
    ComputeSecurityPolicyRulePreconfiguredWafConfig? preconfiguredWafConfig,
    ComputeSecurityPolicyRuleRateLimitOptions? rateLimitOptions,
    ComputeSecurityPolicyRuleRedirectOptions? redirectOptions,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'action': action,
           'description': ?description,
           'preview': ?preview,
           'priority': priority,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
           'security_policy': securityPolicy.encodeAs('name'),
           if (headerAction != null)
             'header_action': TfArg.literal(headerAction.encode()),
           if (match != null) 'match': TfArg.literal([match.toArgMap()]),
           if (preconfiguredWafConfig != null)
             'preconfigured_waf_config': TfArg.literal([
               preconfiguredWafConfig.toArgMap(),
             ]),
           if (rateLimitOptions != null)
             'rate_limit_options': TfArg.literal([rateLimitOptions.toArgMap()]),
           if (redirectOptions != null)
             'redirect_options': TfArg.literal(redirectOptions.encode()),
         },
       );

  static const String tfType = 'google_compute_security_policy_rule';

  @override
  Set<String> get sensitiveFields => _googleComputeSecurityPolicyRuleSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleComputeSecurityPolicyRule>`.
  RefTo<GoogleComputeSecurityPolicyRule> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `action` attribute.
  TfRef<String> get action => TfRef.attribute<String>(this, 'action');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `preview` attribute.
  TfRef<bool> get preview => TfRef.attribute<bool>(this, 'preview');

  /// Reference to `priority` attribute.
  TfRef<num> get priority => TfRef.attribute<num>(this, 'priority');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `security_policy` attribute.
  TfRef<String> get securityPolicy =>
      TfRef.attribute<String>(this, 'security_policy');
}
