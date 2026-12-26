// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../wafv2/aws_wafv2_ip_set.dart' show AwsWafv2IpSet;
import '../wafv2/aws_wafv2_regex_pattern_set.dart' show AwsWafv2RegexPatternSet;
import '../wafv2/aws_wafv2_rule_group.dart' show AwsWafv2RuleGroup;
import '../wafv2/aws_wafv2_web_acl.dart' show AwsWafv2WebAcl;

/// Sensitive field paths for `aws_wafv2_web_acl_rule`.
const Set<String> _awsWafv2WebAclRuleSensitive = <String>{};

/// At most one of `action`, `override_action` on `aws_wafv2_web_acl_rule`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.action(...)`.
sealed class Wafv2WebAclRuleBehavior {
  const Wafv2WebAclRuleBehavior();

  /// Sets `action`.
  const factory Wafv2WebAclRuleBehavior.action(Wafv2WebAclRuleAction action) =
      Wafv2WebAclRuleBehaviorAction;

  /// Sets `override_action`.
  const factory Wafv2WebAclRuleBehavior.overrideAction(
    Wafv2WebAclRuleOverrideAction overrideAction,
  ) = Wafv2WebAclRuleBehaviorOverrideAction;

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

/// The [Wafv2WebAclRuleBehavior.action] choice: sets `action`.
final class Wafv2WebAclRuleBehaviorAction extends Wafv2WebAclRuleBehavior {
  const Wafv2WebAclRuleBehaviorAction(this.action);

  final Wafv2WebAclRuleAction action;

  @internal
  @override
  String get blockKey => 'action';

  @internal
  @override
  Map<String, Object?> encode() => {
    'action': [action.encode()],
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'action': TfArg.literal([action.encode()]),
  };
}

/// The [Wafv2WebAclRuleBehavior.overrideAction] choice: sets `override_action`.
final class Wafv2WebAclRuleBehaviorOverrideAction
    extends Wafv2WebAclRuleBehavior {
  const Wafv2WebAclRuleBehaviorOverrideAction(this.overrideAction);

  final Wafv2WebAclRuleOverrideAction overrideAction;

  @internal
  @override
  String get blockKey => 'override_action';

  @internal
  @override
  Map<String, Object?> encode() => {
    'override_action': [overrideAction.encode()],
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'override_action': TfArg.literal([overrideAction.encode()]),
  };
}

/// Typed helper for the `action` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleAction {
  const Wafv2WebAclRuleAction({
    this.allow,
    this.block,
    this.captcha,
    this.challenge,
    this.count,
  });

  final Wafv2WebAclRuleAllow? allow;

  final Wafv2WebAclRuleBlock? block;

  final Wafv2WebAclRuleAllow? captcha;

  final Wafv2WebAclRuleAllow? challenge;

  final Wafv2WebAclRuleAllow? count;

  @internal
  Map<String, Object?> encode() => {
    if (allow != null) 'allow': [allow!.encode()],
    if (block != null) 'block': [block!.encode()],
    if (captcha != null) 'captcha': [captcha!.encode()],
    if (challenge != null) 'challenge': [challenge!.encode()],
    if (count != null) 'count': [count!.encode()],
  };
}

/// Typed helper for the `action.allow` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleAllow {
  const Wafv2WebAclRuleAllow({this.customRequestHandling});

  final Wafv2WebAclRuleCustomRequestHandling? customRequestHandling;

  @internal
  Map<String, Object?> encode() => {
    if (customRequestHandling != null)
      'custom_request_handling': [customRequestHandling!.encode()],
  };
}

/// Typed helper for the `action.allow.custom_request_handling` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleCustomRequestHandling {
  const Wafv2WebAclRuleCustomRequestHandling({this.insertHeader});

  final List<Wafv2WebAclRuleInsertHeader>? insertHeader;

  @internal
  Map<String, Object?> encode() => {
    if (insertHeader != null)
      'insert_header': [for (final e in insertHeader!) e.encode()],
  };
}

/// Typed helper for the `action.allow.custom_request_handling.insert_header` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleInsertHeader {
  const Wafv2WebAclRuleInsertHeader({required this.name, required this.value});

  final TfArg<String> name;

  final TfArg<String> value;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'value': value.toTfJson(),
  };
}

/// Typed helper for the `action.block` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleBlock {
  const Wafv2WebAclRuleBlock({this.customResponse});

  final Wafv2WebAclRuleCustomResponse? customResponse;

  @internal
  Map<String, Object?> encode() => {
    if (customResponse != null) 'custom_response': [customResponse!.encode()],
  };
}

/// Typed helper for the `action.block.custom_response` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleCustomResponse {
  const Wafv2WebAclRuleCustomResponse({
    this.customResponseBodyKey,
    required this.responseCode,
    this.responseHeader,
  });

  final TfArg<String>? customResponseBodyKey;

  final TfArg<num> responseCode;

  final List<Wafv2WebAclRuleInsertHeader>? responseHeader;

  @internal
  Map<String, Object?> encode() => {
    'custom_response_body_key': ?customResponseBodyKey?.toTfJson(),
    'response_code': responseCode.toTfJson(),
    if (responseHeader != null)
      'response_header': [for (final e in responseHeader!) e.encode()],
  };
}

/// Typed helper for the `captcha_config` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleCaptchaConfig {
  const Wafv2WebAclRuleCaptchaConfig({this.immunityTimeProperty});

  final Wafv2WebAclRuleImmunityTimeProperty? immunityTimeProperty;

  @internal
  Map<String, Object?> encode() => {
    if (immunityTimeProperty != null)
      'immunity_time_property': [immunityTimeProperty!.encode()],
  };
}

/// Typed helper for the `captcha_config.immunity_time_property` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleImmunityTimeProperty {
  const Wafv2WebAclRuleImmunityTimeProperty({this.immunityTime});

  final TfArg<num>? immunityTime;

  @internal
  Map<String, Object?> encode() => {'immunity_time': ?immunityTime?.toTfJson()};
}

/// Typed helper for the `override_action` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
@immutable
final class Wafv2WebAclRuleOverrideAction {
  const Wafv2WebAclRuleOverrideAction({this.count, this.none});

  final Wafv2WebAclRuleCount? count;

  final Wafv2WebAclRuleCount? none;

  @internal
  Map<String, Object?> encode() => {
    if (count != null) 'count': [count!.encode()],
    if (none != null) 'none': [none!.encode()],
  };
}

/// Typed helper for the `override_action.count` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleCount {
  const Wafv2WebAclRuleCount();

  @internal
  Map<String, Object?> encode() => {};
}

/// Typed helper for the `rule_label` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleNamed {
  const Wafv2WebAclRuleNamed({required this.name});

  final TfArg<String> name;

  @internal
  Map<String, Object?> encode() => {'name': name.toTfJson()};
}

/// Typed helper for the `statement` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
@immutable
final class Wafv2WebAclRuleStatement {
  const Wafv2WebAclRuleStatement({
    this.andStatement,
    this.asnMatchStatement,
    this.byteMatchStatement,
    this.geoMatchStatement,
    this.ipSetReferenceStatement,
    this.labelMatchStatement,
    this.managedRuleGroupStatement,
    this.notStatement,
    this.orStatement,
    this.rateBasedStatement,
    this.regexMatchStatement,
    this.regexPatternSetReferenceStatement,
    this.ruleGroupReferenceStatement,
    this.sizeConstraintStatement,
    this.sqliMatchStatement,
    this.xssMatchStatement,
  });

  final Wafv2WebAclRuleAndStatement? andStatement;

  final Wafv2WebAclRuleAsnMatchStatement? asnMatchStatement;

  final Wafv2WebAclRuleByteMatchStatement? byteMatchStatement;

  final Wafv2WebAclRuleGeoMatchStatement? geoMatchStatement;

  final Wafv2WebAclRuleIpSetReferenceStatement? ipSetReferenceStatement;

  final Wafv2WebAclRuleLabelMatchStatement? labelMatchStatement;

  final Wafv2WebAclRuleManagedRuleGroupStatement? managedRuleGroupStatement;

  final Wafv2WebAclRuleNotStatement? notStatement;

  final Wafv2WebAclRuleOrStatement? orStatement;

  final Wafv2WebAclRuleRateBasedStatement? rateBasedStatement;

  final Wafv2WebAclRuleRegexMatchStatement? regexMatchStatement;

  final Wafv2WebAclRuleRegexPatternSetReferenceStatement?
  regexPatternSetReferenceStatement;

  final Wafv2WebAclRuleStatementRuleGroupReferenceStatement?
  ruleGroupReferenceStatement;

  final Wafv2WebAclRuleSizeConstraintStatement? sizeConstraintStatement;

  final Wafv2WebAclRuleSqliMatchStatement? sqliMatchStatement;

  final Wafv2WebAclRuleXssMatchStatement? xssMatchStatement;

  @internal
  Map<String, Object?> encode() => {
    if (andStatement != null) 'and_statement': [andStatement!.encode()],
    if (asnMatchStatement != null)
      'asn_match_statement': [asnMatchStatement!.encode()],
    if (byteMatchStatement != null)
      'byte_match_statement': [byteMatchStatement!.encode()],
    if (geoMatchStatement != null)
      'geo_match_statement': [geoMatchStatement!.encode()],
    if (ipSetReferenceStatement != null)
      'ip_set_reference_statement': [ipSetReferenceStatement!.encode()],
    if (labelMatchStatement != null)
      'label_match_statement': [labelMatchStatement!.encode()],
    if (managedRuleGroupStatement != null)
      'managed_rule_group_statement': [managedRuleGroupStatement!.encode()],
    if (notStatement != null) 'not_statement': [notStatement!.encode()],
    if (orStatement != null) 'or_statement': [orStatement!.encode()],
    if (rateBasedStatement != null)
      'rate_based_statement': [rateBasedStatement!.encode()],
    if (regexMatchStatement != null)
      'regex_match_statement': [regexMatchStatement!.encode()],
    if (regexPatternSetReferenceStatement != null)
      'regex_pattern_set_reference_statement': [
        regexPatternSetReferenceStatement!.encode(),
      ],
    if (ruleGroupReferenceStatement != null)
      'rule_group_reference_statement': [ruleGroupReferenceStatement!.encode()],
    if (sizeConstraintStatement != null)
      'size_constraint_statement': [sizeConstraintStatement!.encode()],
    if (sqliMatchStatement != null)
      'sqli_match_statement': [sqliMatchStatement!.encode()],
    if (xssMatchStatement != null)
      'xss_match_statement': [xssMatchStatement!.encode()],
  };
}

/// Typed helper for the `statement.and_statement` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
@immutable
final class Wafv2WebAclRuleAndStatement {
  const Wafv2WebAclRuleAndStatement({required this.statement});

  final List<Wafv2WebAclRuleAndStatementStatement> statement;

  @internal
  Map<String, Object?> encode() => {
    'statement': [for (final e in statement) e.encode()],
  };
}

/// Typed helper for the `statement.and_statement.statement` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
@immutable
final class Wafv2WebAclRuleAndStatementStatement {
  const Wafv2WebAclRuleAndStatementStatement({
    this.asnMatchStatement,
    this.byteMatchStatement,
    this.geoMatchStatement,
    this.ipSetReferenceStatement,
    this.labelMatchStatement,
    this.notStatement,
    this.orStatement,
    this.regexMatchStatement,
    this.regexPatternSetReferenceStatement,
    this.sizeConstraintStatement,
    this.sqliMatchStatement,
    this.xssMatchStatement,
  });

  final Wafv2WebAclRuleAsnMatchStatement? asnMatchStatement;

  final Wafv2WebAclRuleByteMatchStatement? byteMatchStatement;

  final Wafv2WebAclRuleGeoMatchStatement? geoMatchStatement;

  final Wafv2WebAclRuleIpSetReferenceStatement? ipSetReferenceStatement;

  final Wafv2WebAclRuleLabelMatchStatement? labelMatchStatement;

  final Wafv2WebAclRuleStatementNotStatement? notStatement;

  final Wafv2WebAclRuleStatementOrStatement? orStatement;

  final Wafv2WebAclRuleRegexMatchStatement? regexMatchStatement;

  final Wafv2WebAclRuleRegexPatternSetReferenceStatement?
  regexPatternSetReferenceStatement;

  final Wafv2WebAclRuleSizeConstraintStatement? sizeConstraintStatement;

  final Wafv2WebAclRuleSqliMatchStatement? sqliMatchStatement;

  final Wafv2WebAclRuleXssMatchStatement? xssMatchStatement;

  @internal
  Map<String, Object?> encode() => {
    if (asnMatchStatement != null)
      'asn_match_statement': [asnMatchStatement!.encode()],
    if (byteMatchStatement != null)
      'byte_match_statement': [byteMatchStatement!.encode()],
    if (geoMatchStatement != null)
      'geo_match_statement': [geoMatchStatement!.encode()],
    if (ipSetReferenceStatement != null)
      'ip_set_reference_statement': [ipSetReferenceStatement!.encode()],
    if (labelMatchStatement != null)
      'label_match_statement': [labelMatchStatement!.encode()],
    if (notStatement != null) 'not_statement': [notStatement!.encode()],
    if (orStatement != null) 'or_statement': [orStatement!.encode()],
    if (regexMatchStatement != null)
      'regex_match_statement': [regexMatchStatement!.encode()],
    if (regexPatternSetReferenceStatement != null)
      'regex_pattern_set_reference_statement': [
        regexPatternSetReferenceStatement!.encode(),
      ],
    if (sizeConstraintStatement != null)
      'size_constraint_statement': [sizeConstraintStatement!.encode()],
    if (sqliMatchStatement != null)
      'sqli_match_statement': [sqliMatchStatement!.encode()],
    if (xssMatchStatement != null)
      'xss_match_statement': [xssMatchStatement!.encode()],
  };
}

/// Typed helper for the `statement.asn_match_statement` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleAsnMatchStatement {
  const Wafv2WebAclRuleAsnMatchStatement({
    required this.asnList,
    this.forwardedIpConfig,
  });

  final TfArg<List<num>> asnList;

  final Wafv2WebAclRuleForwardedIpConfig? forwardedIpConfig;

  @internal
  Map<String, Object?> encode() => {
    'asn_list': asnList.toTfJson(),
    if (forwardedIpConfig != null)
      'forwarded_ip_config': [forwardedIpConfig!.encode()],
  };
}

/// Typed helper for the `statement.asn_match_statement.forwarded_ip_config` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleForwardedIpConfig {
  const Wafv2WebAclRuleForwardedIpConfig({
    required this.fallbackBehavior,
    required this.headerName,
  });

  final TfArg<String> fallbackBehavior;

  final TfArg<String> headerName;

  @internal
  Map<String, Object?> encode() => {
    'fallback_behavior': fallbackBehavior.toTfJson(),
    'header_name': headerName.toTfJson(),
  };
}

/// Typed helper for the `statement.byte_match_statement` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleByteMatchStatement {
  const Wafv2WebAclRuleByteMatchStatement({
    required this.positionalConstraint,
    required this.searchString,
    this.fieldToMatch,
    this.textTransformation,
  });

  final TfArg<String> positionalConstraint;

  final TfArg<String> searchString;

  final Wafv2WebAclRuleFieldToMatch? fieldToMatch;

  final List<Wafv2WebAclRuleTextTransformation>? textTransformation;

  @internal
  Map<String, Object?> encode() => {
    'positional_constraint': positionalConstraint.toTfJson(),
    'search_string': searchString.toTfJson(),
    if (fieldToMatch != null) 'field_to_match': [fieldToMatch!.encode()],
    if (textTransformation != null)
      'text_transformation': [for (final e in textTransformation!) e.encode()],
  };
}

/// Typed helper for the `statement.byte_match_statement.field_to_match` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleFieldToMatch {
  const Wafv2WebAclRuleFieldToMatch({
    this.allQueryArguments,
    this.body,
    this.cookies,
    this.headerOrder,
    this.headers,
    this.ja3Fingerprint,
    this.ja4Fingerprint,
    this.jsonBody,
    this.method,
    this.queryString,
    this.singleHeader,
    this.singleQueryArgument,
    this.uriFragment,
    this.uriPath,
  });

  final Wafv2WebAclRuleCount? allQueryArguments;

  final Wafv2WebAclRuleBody? body;

  final Wafv2WebAclRuleCookies? cookies;

  final List<Wafv2WebAclRuleHeaderOrder>? headerOrder;

  final List<Wafv2WebAclRuleHeaders>? headers;

  final Wafv2WebAclRuleJa3Fingerprint? ja3Fingerprint;

  final Wafv2WebAclRuleJa3Fingerprint? ja4Fingerprint;

  final Wafv2WebAclRuleJsonBody? jsonBody;

  final Wafv2WebAclRuleCount? method;

  final Wafv2WebAclRuleCount? queryString;

  final Wafv2WebAclRuleNamed? singleHeader;

  final Wafv2WebAclRuleNamed? singleQueryArgument;

  final Wafv2WebAclRuleUriFragment? uriFragment;

  final Wafv2WebAclRuleCount? uriPath;

  @internal
  Map<String, Object?> encode() => {
    if (allQueryArguments != null)
      'all_query_arguments': [allQueryArguments!.encode()],
    if (body != null) 'body': [body!.encode()],
    if (cookies != null) 'cookies': [cookies!.encode()],
    if (headerOrder != null)
      'header_order': [for (final e in headerOrder!) e.encode()],
    if (headers != null) 'headers': [for (final e in headers!) e.encode()],
    if (ja3Fingerprint != null) 'ja3_fingerprint': [ja3Fingerprint!.encode()],
    if (ja4Fingerprint != null) 'ja4_fingerprint': [ja4Fingerprint!.encode()],
    if (jsonBody != null) 'json_body': [jsonBody!.encode()],
    if (method != null) 'method': [method!.encode()],
    if (queryString != null) 'query_string': [queryString!.encode()],
    if (singleHeader != null) 'single_header': [singleHeader!.encode()],
    if (singleQueryArgument != null)
      'single_query_argument': [singleQueryArgument!.encode()],
    if (uriFragment != null) 'uri_fragment': [uriFragment!.encode()],
    if (uriPath != null) 'uri_path': [uriPath!.encode()],
  };
}

/// Typed helper for the `statement.byte_match_statement.field_to_match.body` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleBody {
  const Wafv2WebAclRuleBody({this.oversizeHandling});

  final TfArg<String>? oversizeHandling;

  @internal
  Map<String, Object?> encode() => {
    'oversize_handling': ?oversizeHandling?.toTfJson(),
  };
}

/// Typed helper for the `statement.byte_match_statement.field_to_match.cookies` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleCookies {
  const Wafv2WebAclRuleCookies({
    required this.matchScope,
    required this.oversizeHandling,
    this.matchPattern,
  });

  final TfArg<String> matchScope;

  final TfArg<String> oversizeHandling;

  final List<Wafv2WebAclRuleCookiesMatchPattern>? matchPattern;

  @internal
  Map<String, Object?> encode() => {
    'match_scope': matchScope.toTfJson(),
    'oversize_handling': oversizeHandling.toTfJson(),
    if (matchPattern != null)
      'match_pattern': [for (final e in matchPattern!) e.encode()],
  };
}

/// Typed helper for the `statement.byte_match_statement.field_to_match.cookies.match_pattern` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleCookiesMatchPattern {
  const Wafv2WebAclRuleCookiesMatchPattern({
    this.excludedCookies,
    this.includedCookies,
    this.all,
  });

  final TfArg<List<String>>? excludedCookies;

  final TfArg<List<String>>? includedCookies;

  final Wafv2WebAclRuleCount? all;

  @internal
  Map<String, Object?> encode() => {
    'excluded_cookies': ?excludedCookies?.toTfJson(),
    'included_cookies': ?includedCookies?.toTfJson(),
    if (all != null) 'all': [all!.encode()],
  };
}

/// Typed helper for the `statement.byte_match_statement.field_to_match.header_order` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleHeaderOrder {
  const Wafv2WebAclRuleHeaderOrder({required this.oversizeHandling});

  final TfArg<String> oversizeHandling;

  @internal
  Map<String, Object?> encode() => {
    'oversize_handling': oversizeHandling.toTfJson(),
  };
}

/// Typed helper for the `statement.byte_match_statement.field_to_match.headers` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleHeaders {
  const Wafv2WebAclRuleHeaders({
    required this.matchScope,
    required this.oversizeHandling,
    this.matchPattern,
  });

  final TfArg<String> matchScope;

  final TfArg<String> oversizeHandling;

  final Wafv2WebAclRuleHeadersMatchPattern? matchPattern;

  @internal
  Map<String, Object?> encode() => {
    'match_scope': matchScope.toTfJson(),
    'oversize_handling': oversizeHandling.toTfJson(),
    if (matchPattern != null) 'match_pattern': [matchPattern!.encode()],
  };
}

/// Typed helper for the `statement.byte_match_statement.field_to_match.headers.match_pattern` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleHeadersMatchPattern {
  const Wafv2WebAclRuleHeadersMatchPattern({
    this.excludedHeaders,
    this.includedHeaders,
    this.all,
  });

  final TfArg<List<String>>? excludedHeaders;

  final TfArg<List<String>>? includedHeaders;

  final Wafv2WebAclRuleCount? all;

  @internal
  Map<String, Object?> encode() => {
    'excluded_headers': ?excludedHeaders?.toTfJson(),
    'included_headers': ?includedHeaders?.toTfJson(),
    if (all != null) 'all': [all!.encode()],
  };
}

/// Typed helper for the `statement.byte_match_statement.field_to_match.ja3_fingerprint` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleJa3Fingerprint {
  const Wafv2WebAclRuleJa3Fingerprint({required this.fallbackBehavior});

  final TfArg<String> fallbackBehavior;

  @internal
  Map<String, Object?> encode() => {
    'fallback_behavior': fallbackBehavior.toTfJson(),
  };
}

/// Typed helper for the `statement.byte_match_statement.field_to_match.json_body` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleJsonBody {
  const Wafv2WebAclRuleJsonBody({
    this.invalidFallbackBehavior,
    required this.matchScope,
    this.oversizeHandling,
    this.matchPattern,
  });

  final TfArg<String>? invalidFallbackBehavior;

  final TfArg<String> matchScope;

  final TfArg<String>? oversizeHandling;

  final Wafv2WebAclRuleJsonBodyMatchPattern? matchPattern;

  @internal
  Map<String, Object?> encode() => {
    'invalid_fallback_behavior': ?invalidFallbackBehavior?.toTfJson(),
    'match_scope': matchScope.toTfJson(),
    'oversize_handling': ?oversizeHandling?.toTfJson(),
    if (matchPattern != null) 'match_pattern': [matchPattern!.encode()],
  };
}

/// Typed helper for the `statement.byte_match_statement.field_to_match.json_body.match_pattern` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleJsonBodyMatchPattern {
  const Wafv2WebAclRuleJsonBodyMatchPattern({this.includedPaths, this.all});

  final TfArg<List<String>>? includedPaths;

  final Wafv2WebAclRuleCount? all;

  @internal
  Map<String, Object?> encode() => {
    'included_paths': ?includedPaths?.toTfJson(),
    if (all != null) 'all': [all!.encode()],
  };
}

/// Typed helper for the `statement.byte_match_statement.field_to_match.uri_fragment` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleUriFragment {
  const Wafv2WebAclRuleUriFragment({this.fallbackBehavior});

  final TfArg<String>? fallbackBehavior;

  @internal
  Map<String, Object?> encode() => {
    'fallback_behavior': ?fallbackBehavior?.toTfJson(),
  };
}

/// Typed helper for the `statement.byte_match_statement.text_transformation` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleTextTransformation {
  const Wafv2WebAclRuleTextTransformation({
    required this.priority,
    required this.type,
  });

  final TfArg<num> priority;

  final TfArg<String> type;

  @internal
  Map<String, Object?> encode() => {
    'priority': priority.toTfJson(),
    'type': type.toTfJson(),
  };
}

/// Typed helper for the `statement.geo_match_statement` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleGeoMatchStatement {
  const Wafv2WebAclRuleGeoMatchStatement({
    required this.countryCodes,
    this.forwardedIpConfig,
  });

  final TfArg<List<String>> countryCodes;

  final Wafv2WebAclRuleForwardedIpConfig? forwardedIpConfig;

  @internal
  Map<String, Object?> encode() => {
    'country_codes': countryCodes.toTfJson(),
    if (forwardedIpConfig != null)
      'forwarded_ip_config': [forwardedIpConfig!.encode()],
  };
}

/// Typed helper for the `statement.ip_set_reference_statement` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleIpSetReferenceStatement {
  const Wafv2WebAclRuleIpSetReferenceStatement({
    required this.arn,
    this.ipSetForwardedIpConfig,
  });

  final RefTo<AwsWafv2IpSet> arn;

  final Wafv2WebAclRuleIpSetForwardedIpConfig? ipSetForwardedIpConfig;

  @internal
  Map<String, Object?> encode() => {
    'arn': arn.encodeAs('arn').toTfJson(),
    if (ipSetForwardedIpConfig != null)
      'ip_set_forwarded_ip_config': [ipSetForwardedIpConfig!.encode()],
  };
}

/// Typed helper for the `statement.ip_set_reference_statement.ip_set_forwarded_ip_config` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleIpSetForwardedIpConfig {
  const Wafv2WebAclRuleIpSetForwardedIpConfig({
    required this.fallbackBehavior,
    required this.headerName,
    required this.position,
  });

  final TfArg<String> fallbackBehavior;

  final TfArg<String> headerName;

  final TfArg<String> position;

  @internal
  Map<String, Object?> encode() => {
    'fallback_behavior': fallbackBehavior.toTfJson(),
    'header_name': headerName.toTfJson(),
    'position': position.toTfJson(),
  };
}

/// Typed helper for the `statement.label_match_statement` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleLabelMatchStatement {
  const Wafv2WebAclRuleLabelMatchStatement({
    required this.key,
    required this.scope,
  });

  final TfArg<String> key;

  final Wafv2WebAclRuleScope scope;

  @internal
  Map<String, Object?> encode() => {
    'key': key.toTfJson(),
    'scope': scope.toTfJson(),
  };
}

/// `scope` — derived from the provider schema description.
extension type const Wafv2WebAclRuleScope._(TfArg<String> _)
    implements TfArg<String> {
  Wafv2WebAclRuleScope.variable(String name) : this._(TfArg.variable(name));
  Wafv2WebAclRuleScope.expression(String template)
    : this._(TfArg.expression(template));
  const Wafv2WebAclRuleScope.arg(TfArg<String> arg) : this._(arg);

  static const label = Wafv2WebAclRuleScope._(TfArgLiteral('LABEL'));
  static const namespace = Wafv2WebAclRuleScope._(TfArgLiteral('NAMESPACE'));

  static const List<Wafv2WebAclRuleScope> values = [label, namespace];
}

/// Typed helper for the `statement.and_statement.statement.not_statement` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleStatementNotStatement {
  const Wafv2WebAclRuleStatementNotStatement({required this.statement});

  final Wafv2WebAclRuleNotStatementStatement statement;

  @internal
  Map<String, Object?> encode() => {
    'statement': [statement.encode()],
  };
}

/// Typed helper for the `statement.and_statement.statement.not_statement.statement` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleNotStatementStatement {
  const Wafv2WebAclRuleNotStatementStatement({
    this.andStatement,
    this.asnMatchStatement,
    this.byteMatchStatement,
    this.geoMatchStatement,
    this.ipSetReferenceStatement,
    this.labelMatchStatement,
    this.notStatement,
    this.orStatement,
    this.regexMatchStatement,
    this.regexPatternSetReferenceStatement,
    this.sizeConstraintStatement,
    this.sqliMatchStatement,
    this.xssMatchStatement,
  });

  final Wafv2WebAclRuleStatementAndStatement? andStatement;

  final Wafv2WebAclRuleAsnMatchStatement? asnMatchStatement;

  final Wafv2WebAclRuleByteMatchStatement? byteMatchStatement;

  final Wafv2WebAclRuleGeoMatchStatement? geoMatchStatement;

  final Wafv2WebAclRuleIpSetReferenceStatement? ipSetReferenceStatement;

  final Wafv2WebAclRuleLabelMatchStatement? labelMatchStatement;

  final Wafv2WebAclRuleNotStatementNotStatement? notStatement;

  final Wafv2WebAclRuleStatementAndStatement? orStatement;

  final Wafv2WebAclRuleRegexMatchStatement? regexMatchStatement;

  final Wafv2WebAclRuleRegexPatternSetReferenceStatement?
  regexPatternSetReferenceStatement;

  final Wafv2WebAclRuleSizeConstraintStatement? sizeConstraintStatement;

  final Wafv2WebAclRuleSqliMatchStatement? sqliMatchStatement;

  final Wafv2WebAclRuleXssMatchStatement? xssMatchStatement;

  @internal
  Map<String, Object?> encode() => {
    if (andStatement != null) 'and_statement': [andStatement!.encode()],
    if (asnMatchStatement != null)
      'asn_match_statement': [asnMatchStatement!.encode()],
    if (byteMatchStatement != null)
      'byte_match_statement': [byteMatchStatement!.encode()],
    if (geoMatchStatement != null)
      'geo_match_statement': [geoMatchStatement!.encode()],
    if (ipSetReferenceStatement != null)
      'ip_set_reference_statement': [ipSetReferenceStatement!.encode()],
    if (labelMatchStatement != null)
      'label_match_statement': [labelMatchStatement!.encode()],
    if (notStatement != null) 'not_statement': [notStatement!.encode()],
    if (orStatement != null) 'or_statement': [orStatement!.encode()],
    if (regexMatchStatement != null)
      'regex_match_statement': [regexMatchStatement!.encode()],
    if (regexPatternSetReferenceStatement != null)
      'regex_pattern_set_reference_statement': [
        regexPatternSetReferenceStatement!.encode(),
      ],
    if (sizeConstraintStatement != null)
      'size_constraint_statement': [sizeConstraintStatement!.encode()],
    if (sqliMatchStatement != null)
      'sqli_match_statement': [sqliMatchStatement!.encode()],
    if (xssMatchStatement != null)
      'xss_match_statement': [xssMatchStatement!.encode()],
  };
}

/// Typed helper for the `statement.and_statement.statement.not_statement.statement.and_statement` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleStatementAndStatement {
  const Wafv2WebAclRuleStatementAndStatement({required this.statement});

  final List<Wafv2WebAclRuleStatementAndStatementStatement> statement;

  @internal
  Map<String, Object?> encode() => {
    'statement': [for (final e in statement) e.encode()],
  };
}

/// Typed helper for the `statement.and_statement.statement.not_statement.statement.and_statement.statement` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleStatementAndStatementStatement {
  const Wafv2WebAclRuleStatementAndStatementStatement({
    this.asnMatchStatement,
    this.byteMatchStatement,
    this.geoMatchStatement,
    this.ipSetReferenceStatement,
    this.labelMatchStatement,
    this.regexMatchStatement,
    this.regexPatternSetReferenceStatement,
    this.sizeConstraintStatement,
    this.sqliMatchStatement,
    this.xssMatchStatement,
  });

  final Wafv2WebAclRuleAsnMatchStatement? asnMatchStatement;

  final Wafv2WebAclRuleByteMatchStatement? byteMatchStatement;

  final Wafv2WebAclRuleGeoMatchStatement? geoMatchStatement;

  final Wafv2WebAclRuleIpSetReferenceStatement? ipSetReferenceStatement;

  final Wafv2WebAclRuleLabelMatchStatement? labelMatchStatement;

  final Wafv2WebAclRuleRegexMatchStatement? regexMatchStatement;

  final Wafv2WebAclRuleRegexPatternSetReferenceStatement?
  regexPatternSetReferenceStatement;

  final Wafv2WebAclRuleSizeConstraintStatement? sizeConstraintStatement;

  final Wafv2WebAclRuleSqliMatchStatement? sqliMatchStatement;

  final Wafv2WebAclRuleXssMatchStatement? xssMatchStatement;

  @internal
  Map<String, Object?> encode() => {
    if (asnMatchStatement != null)
      'asn_match_statement': [asnMatchStatement!.encode()],
    if (byteMatchStatement != null)
      'byte_match_statement': [byteMatchStatement!.encode()],
    if (geoMatchStatement != null)
      'geo_match_statement': [geoMatchStatement!.encode()],
    if (ipSetReferenceStatement != null)
      'ip_set_reference_statement': [ipSetReferenceStatement!.encode()],
    if (labelMatchStatement != null)
      'label_match_statement': [labelMatchStatement!.encode()],
    if (regexMatchStatement != null)
      'regex_match_statement': [regexMatchStatement!.encode()],
    if (regexPatternSetReferenceStatement != null)
      'regex_pattern_set_reference_statement': [
        regexPatternSetReferenceStatement!.encode(),
      ],
    if (sizeConstraintStatement != null)
      'size_constraint_statement': [sizeConstraintStatement!.encode()],
    if (sqliMatchStatement != null)
      'sqli_match_statement': [sqliMatchStatement!.encode()],
    if (xssMatchStatement != null)
      'xss_match_statement': [xssMatchStatement!.encode()],
  };
}

/// Typed helper for the `statement.regex_match_statement` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleRegexMatchStatement {
  const Wafv2WebAclRuleRegexMatchStatement({
    required this.regexString,
    this.fieldToMatch,
    this.textTransformation,
  });

  final TfArg<String> regexString;

  final Wafv2WebAclRuleFieldToMatch? fieldToMatch;

  final List<Wafv2WebAclRuleTextTransformation>? textTransformation;

  @internal
  Map<String, Object?> encode() => {
    'regex_string': regexString.toTfJson(),
    if (fieldToMatch != null) 'field_to_match': [fieldToMatch!.encode()],
    if (textTransformation != null)
      'text_transformation': [for (final e in textTransformation!) e.encode()],
  };
}

/// Typed helper for the `statement.regex_pattern_set_reference_statement` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleRegexPatternSetReferenceStatement {
  const Wafv2WebAclRuleRegexPatternSetReferenceStatement({
    required this.arn,
    this.fieldToMatch,
    this.textTransformation,
  });

  final RefTo<AwsWafv2RegexPatternSet> arn;

  final Wafv2WebAclRuleFieldToMatch? fieldToMatch;

  final List<Wafv2WebAclRuleTextTransformation>? textTransformation;

  @internal
  Map<String, Object?> encode() => {
    'arn': arn.encodeAs('arn').toTfJson(),
    if (fieldToMatch != null) 'field_to_match': [fieldToMatch!.encode()],
    if (textTransformation != null)
      'text_transformation': [for (final e in textTransformation!) e.encode()],
  };
}

/// Typed helper for the `statement.size_constraint_statement` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleSizeConstraintStatement {
  const Wafv2WebAclRuleSizeConstraintStatement({
    required this.comparisonOperator,
    required this.size,
    this.fieldToMatch,
    this.textTransformation,
  });

  final TfArg<String> comparisonOperator;

  final TfArg<num> size;

  final Wafv2WebAclRuleFieldToMatch? fieldToMatch;

  final List<Wafv2WebAclRuleTextTransformation>? textTransformation;

  @internal
  Map<String, Object?> encode() => {
    'comparison_operator': comparisonOperator.toTfJson(),
    'size': size.toTfJson(),
    if (fieldToMatch != null) 'field_to_match': [fieldToMatch!.encode()],
    if (textTransformation != null)
      'text_transformation': [for (final e in textTransformation!) e.encode()],
  };
}

/// Typed helper for the `statement.sqli_match_statement` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleSqliMatchStatement {
  const Wafv2WebAclRuleSqliMatchStatement({
    this.sensitivityLevel,
    this.fieldToMatch,
    this.textTransformation,
  });

  final Wafv2WebAclRuleSensitivityLevel? sensitivityLevel;

  final Wafv2WebAclRuleFieldToMatch? fieldToMatch;

  final List<Wafv2WebAclRuleTextTransformation>? textTransformation;

  @internal
  Map<String, Object?> encode() => {
    'sensitivity_level': ?sensitivityLevel?.toTfJson(),
    if (fieldToMatch != null) 'field_to_match': [fieldToMatch!.encode()],
    if (textTransformation != null)
      'text_transformation': [for (final e in textTransformation!) e.encode()],
  };
}

/// `sensitivity_level` — derived from the provider schema description.
extension type const Wafv2WebAclRuleSensitivityLevel._(TfArg<String> _)
    implements TfArg<String> {
  Wafv2WebAclRuleSensitivityLevel.variable(String name)
    : this._(TfArg.variable(name));
  Wafv2WebAclRuleSensitivityLevel.expression(String template)
    : this._(TfArg.expression(template));
  const Wafv2WebAclRuleSensitivityLevel.arg(TfArg<String> arg) : this._(arg);

  static const high = Wafv2WebAclRuleSensitivityLevel._(TfArgLiteral('HIGH'));
  static const low = Wafv2WebAclRuleSensitivityLevel._(TfArgLiteral('LOW'));

  static const List<Wafv2WebAclRuleSensitivityLevel> values = [high, low];
}

/// Typed helper for the `statement.xss_match_statement` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleXssMatchStatement {
  const Wafv2WebAclRuleXssMatchStatement({
    this.fieldToMatch,
    this.textTransformation,
  });

  final Wafv2WebAclRuleFieldToMatch? fieldToMatch;

  final List<Wafv2WebAclRuleTextTransformation>? textTransformation;

  @internal
  Map<String, Object?> encode() => {
    if (fieldToMatch != null) 'field_to_match': [fieldToMatch!.encode()],
    if (textTransformation != null)
      'text_transformation': [for (final e in textTransformation!) e.encode()],
  };
}

/// Typed helper for the `statement.and_statement.statement.not_statement.statement.not_statement` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleNotStatementNotStatement {
  const Wafv2WebAclRuleNotStatementNotStatement({required this.statement});

  final Wafv2WebAclRuleStatementAndStatementStatement statement;

  @internal
  Map<String, Object?> encode() => {
    'statement': [statement.encode()],
  };
}

/// Typed helper for the `statement.and_statement.statement.or_statement` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleStatementOrStatement {
  const Wafv2WebAclRuleStatementOrStatement({required this.statement});

  final List<Wafv2WebAclRuleStatementStatement> statement;

  @internal
  Map<String, Object?> encode() => {
    'statement': [for (final e in statement) e.encode()],
  };
}

/// Typed helper for the `statement.and_statement.statement.or_statement.statement` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleStatementStatement {
  const Wafv2WebAclRuleStatementStatement({
    this.andStatement,
    this.asnMatchStatement,
    this.byteMatchStatement,
    this.geoMatchStatement,
    this.ipSetReferenceStatement,
    this.labelMatchStatement,
    this.notStatement,
    this.regexMatchStatement,
    this.regexPatternSetReferenceStatement,
    this.sizeConstraintStatement,
    this.sqliMatchStatement,
    this.xssMatchStatement,
  });

  final Wafv2WebAclRuleStatementAndStatement? andStatement;

  final Wafv2WebAclRuleAsnMatchStatement? asnMatchStatement;

  final Wafv2WebAclRuleByteMatchStatement? byteMatchStatement;

  final Wafv2WebAclRuleGeoMatchStatement? geoMatchStatement;

  final Wafv2WebAclRuleIpSetReferenceStatement? ipSetReferenceStatement;

  final Wafv2WebAclRuleLabelMatchStatement? labelMatchStatement;

  final Wafv2WebAclRuleNotStatementNotStatement? notStatement;

  final Wafv2WebAclRuleRegexMatchStatement? regexMatchStatement;

  final Wafv2WebAclRuleRegexPatternSetReferenceStatement?
  regexPatternSetReferenceStatement;

  final Wafv2WebAclRuleSizeConstraintStatement? sizeConstraintStatement;

  final Wafv2WebAclRuleSqliMatchStatement? sqliMatchStatement;

  final Wafv2WebAclRuleXssMatchStatement? xssMatchStatement;

  @internal
  Map<String, Object?> encode() => {
    if (andStatement != null) 'and_statement': [andStatement!.encode()],
    if (asnMatchStatement != null)
      'asn_match_statement': [asnMatchStatement!.encode()],
    if (byteMatchStatement != null)
      'byte_match_statement': [byteMatchStatement!.encode()],
    if (geoMatchStatement != null)
      'geo_match_statement': [geoMatchStatement!.encode()],
    if (ipSetReferenceStatement != null)
      'ip_set_reference_statement': [ipSetReferenceStatement!.encode()],
    if (labelMatchStatement != null)
      'label_match_statement': [labelMatchStatement!.encode()],
    if (notStatement != null) 'not_statement': [notStatement!.encode()],
    if (regexMatchStatement != null)
      'regex_match_statement': [regexMatchStatement!.encode()],
    if (regexPatternSetReferenceStatement != null)
      'regex_pattern_set_reference_statement': [
        regexPatternSetReferenceStatement!.encode(),
      ],
    if (sizeConstraintStatement != null)
      'size_constraint_statement': [sizeConstraintStatement!.encode()],
    if (sqliMatchStatement != null)
      'sqli_match_statement': [sqliMatchStatement!.encode()],
    if (xssMatchStatement != null)
      'xss_match_statement': [xssMatchStatement!.encode()],
  };
}

/// Typed helper for the `statement.managed_rule_group_statement` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
@immutable
final class Wafv2WebAclRuleManagedRuleGroupStatement {
  const Wafv2WebAclRuleManagedRuleGroupStatement({
    required this.name,
    required this.vendorName,
    this.version,
    this.managedRuleGroupConfigs,
    this.ruleActionOverride,
    this.scopeDownStatement,
  });

  final TfArg<String> name;

  final TfArg<String> vendorName;

  final TfArg<String>? version;

  final List<Wafv2WebAclRuleManagedRuleGroupConfigs>? managedRuleGroupConfigs;

  final List<Wafv2WebAclRuleManagedRuleGroupStatementRuleActionOverride>?
  ruleActionOverride;

  final Wafv2WebAclRuleScopeDownStatement? scopeDownStatement;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'vendor_name': vendorName.toTfJson(),
    'version': ?version?.toTfJson(),
    if (managedRuleGroupConfigs != null)
      'managed_rule_group_configs': [
        for (final e in managedRuleGroupConfigs!) e.encode(),
      ],
    if (ruleActionOverride != null)
      'rule_action_override': [for (final e in ruleActionOverride!) e.encode()],
    if (scopeDownStatement != null)
      'scope_down_statement': [scopeDownStatement!.encode()],
  };
}

/// Typed helper for the `statement.managed_rule_group_statement.managed_rule_group_configs` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
@immutable
final class Wafv2WebAclRuleManagedRuleGroupConfigs {
  const Wafv2WebAclRuleManagedRuleGroupConfigs({
    this.loginPath,
    this.payloadType,
    this.awsManagedRulesAcfpRuleSet,
    this.awsManagedRulesAntiDdosRuleSet,
    this.awsManagedRulesAtpRuleSet,
    this.awsManagedRulesBotControlRuleSet,
    this.passwordField,
    this.usernameField,
  });

  final TfArg<String>? loginPath;

  final TfArg<String>? payloadType;

  final Wafv2WebAclRuleAwsManagedRulesAcfpRuleSet? awsManagedRulesAcfpRuleSet;

  final Wafv2WebAclRuleAwsManagedRulesAntiDdosRuleSet?
  awsManagedRulesAntiDdosRuleSet;

  final Wafv2WebAclRuleAwsManagedRulesAtpRuleSet? awsManagedRulesAtpRuleSet;

  final Wafv2WebAclRuleAwsManagedRulesBotControlRuleSet?
  awsManagedRulesBotControlRuleSet;

  final Wafv2WebAclRulePasswordField? passwordField;

  final Wafv2WebAclRulePasswordField? usernameField;

  @internal
  Map<String, Object?> encode() => {
    'login_path': ?loginPath?.toTfJson(),
    'payload_type': ?payloadType?.toTfJson(),
    if (awsManagedRulesAcfpRuleSet != null)
      'aws_managed_rules_acfp_rule_set': [awsManagedRulesAcfpRuleSet!.encode()],
    if (awsManagedRulesAntiDdosRuleSet != null)
      'aws_managed_rules_anti_ddos_rule_set': [
        awsManagedRulesAntiDdosRuleSet!.encode(),
      ],
    if (awsManagedRulesAtpRuleSet != null)
      'aws_managed_rules_atp_rule_set': [awsManagedRulesAtpRuleSet!.encode()],
    if (awsManagedRulesBotControlRuleSet != null)
      'aws_managed_rules_bot_control_rule_set': [
        awsManagedRulesBotControlRuleSet!.encode(),
      ],
    if (passwordField != null) 'password_field': [passwordField!.encode()],
    if (usernameField != null) 'username_field': [usernameField!.encode()],
  };
}

/// Typed helper for the `statement.managed_rule_group_statement.managed_rule_group_configs.aws_managed_rules_acfp_rule_set` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
@immutable
final class Wafv2WebAclRuleAwsManagedRulesAcfpRuleSet {
  const Wafv2WebAclRuleAwsManagedRulesAcfpRuleSet({
    required this.creationPath,
    this.enableRegexInPath,
    required this.registrationPagePath,
    this.requestInspection,
    this.responseInspection,
  });

  final TfArg<String> creationPath;

  final TfArg<bool>? enableRegexInPath;

  final TfArg<String> registrationPagePath;

  final Wafv2WebAclRuleAwsManagedRulesAcfpRuleSetRequestInspection?
  requestInspection;

  final Wafv2WebAclRuleResponseInspection? responseInspection;

  @internal
  Map<String, Object?> encode() => {
    'creation_path': creationPath.toTfJson(),
    'enable_regex_in_path': ?enableRegexInPath?.toTfJson(),
    'registration_page_path': registrationPagePath.toTfJson(),
    if (requestInspection != null)
      'request_inspection': [requestInspection!.encode()],
    if (responseInspection != null)
      'response_inspection': [responseInspection!.encode()],
  };
}

/// Typed helper for the `statement.managed_rule_group_statement.managed_rule_group_configs.aws_managed_rules_acfp_rule_set.request_inspection` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
@immutable
final class Wafv2WebAclRuleAwsManagedRulesAcfpRuleSetRequestInspection {
  const Wafv2WebAclRuleAwsManagedRulesAcfpRuleSetRequestInspection({
    required this.payloadType,
    this.addressFields,
    this.emailField,
    this.passwordField,
    this.phoneNumberFields,
    this.usernameField,
  });

  final TfArg<String> payloadType;

  final Wafv2WebAclRuleAddressFields? addressFields;

  final Wafv2WebAclRulePasswordField? emailField;

  final Wafv2WebAclRulePasswordField? passwordField;

  final Wafv2WebAclRuleAddressFields? phoneNumberFields;

  final Wafv2WebAclRulePasswordField? usernameField;

  @internal
  Map<String, Object?> encode() => {
    'payload_type': payloadType.toTfJson(),
    if (addressFields != null) 'address_fields': [addressFields!.encode()],
    if (emailField != null) 'email_field': [emailField!.encode()],
    if (passwordField != null) 'password_field': [passwordField!.encode()],
    if (phoneNumberFields != null)
      'phone_number_fields': [phoneNumberFields!.encode()],
    if (usernameField != null) 'username_field': [usernameField!.encode()],
  };
}

/// Typed helper for the `statement.managed_rule_group_statement.managed_rule_group_configs.aws_managed_rules_acfp_rule_set.request_inspection.address_fields` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleAddressFields {
  const Wafv2WebAclRuleAddressFields({required this.identifiers});

  final TfArg<List<String>> identifiers;

  @internal
  Map<String, Object?> encode() => {'identifiers': identifiers.toTfJson()};
}

/// Typed helper for the `statement.managed_rule_group_statement.managed_rule_group_configs.password_field` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRulePasswordField {
  const Wafv2WebAclRulePasswordField({required this.identifier});

  final TfArg<String> identifier;

  @internal
  Map<String, Object?> encode() => {'identifier': identifier.toTfJson()};
}

/// Typed helper for the `statement.managed_rule_group_statement.managed_rule_group_configs.aws_managed_rules_acfp_rule_set.response_inspection` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleResponseInspection {
  const Wafv2WebAclRuleResponseInspection({
    this.bodyContains,
    this.header,
    this.json,
    this.statusCode,
  });

  final Wafv2WebAclRuleBodyContains? bodyContains;

  final Wafv2WebAclRuleHeader? header;

  final Wafv2WebAclRuleJson? json;

  final Wafv2WebAclRuleStatusCode? statusCode;

  @internal
  Map<String, Object?> encode() => {
    if (bodyContains != null) 'body_contains': [bodyContains!.encode()],
    if (header != null) 'header': [header!.encode()],
    if (json != null) 'json': [json!.encode()],
    if (statusCode != null) 'status_code': [statusCode!.encode()],
  };
}

/// Typed helper for the `statement.managed_rule_group_statement.managed_rule_group_configs.aws_managed_rules_acfp_rule_set.response_inspection.body_contains` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleBodyContains {
  const Wafv2WebAclRuleBodyContains({
    required this.failureStrings,
    required this.successStrings,
  });

  final TfArg<List<String>> failureStrings;

  final TfArg<List<String>> successStrings;

  @internal
  Map<String, Object?> encode() => {
    'failure_strings': failureStrings.toTfJson(),
    'success_strings': successStrings.toTfJson(),
  };
}

/// Typed helper for the `statement.managed_rule_group_statement.managed_rule_group_configs.aws_managed_rules_acfp_rule_set.response_inspection.header` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleHeader {
  const Wafv2WebAclRuleHeader({
    required this.failureValues,
    required this.name,
    required this.successValues,
  });

  final TfArg<List<String>> failureValues;

  final TfArg<String> name;

  final TfArg<List<String>> successValues;

  @internal
  Map<String, Object?> encode() => {
    'failure_values': failureValues.toTfJson(),
    'name': name.toTfJson(),
    'success_values': successValues.toTfJson(),
  };
}

/// Typed helper for the `statement.managed_rule_group_statement.managed_rule_group_configs.aws_managed_rules_acfp_rule_set.response_inspection.json` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleJson {
  const Wafv2WebAclRuleJson({
    required this.failureValues,
    required this.identifier,
    required this.successValues,
  });

  final TfArg<List<String>> failureValues;

  final TfArg<String> identifier;

  final TfArg<List<String>> successValues;

  @internal
  Map<String, Object?> encode() => {
    'failure_values': failureValues.toTfJson(),
    'identifier': identifier.toTfJson(),
    'success_values': successValues.toTfJson(),
  };
}

/// Typed helper for the `statement.managed_rule_group_statement.managed_rule_group_configs.aws_managed_rules_acfp_rule_set.response_inspection.status_code` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleStatusCode {
  const Wafv2WebAclRuleStatusCode({
    required this.failureCodes,
    required this.successCodes,
  });

  final TfArg<List<num>> failureCodes;

  final TfArg<List<num>> successCodes;

  @internal
  Map<String, Object?> encode() => {
    'failure_codes': failureCodes.toTfJson(),
    'success_codes': successCodes.toTfJson(),
  };
}

/// Typed helper for the `statement.managed_rule_group_statement.managed_rule_group_configs.aws_managed_rules_anti_ddos_rule_set` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
@immutable
final class Wafv2WebAclRuleAwsManagedRulesAntiDdosRuleSet {
  const Wafv2WebAclRuleAwsManagedRulesAntiDdosRuleSet({
    this.sensitivityToBlock,
    this.clientSideActionConfig,
  });

  final TfArg<String>? sensitivityToBlock;

  final Wafv2WebAclRuleClientSideActionConfig? clientSideActionConfig;

  @internal
  Map<String, Object?> encode() => {
    'sensitivity_to_block': ?sensitivityToBlock?.toTfJson(),
    if (clientSideActionConfig != null)
      'client_side_action_config': [clientSideActionConfig!.encode()],
  };
}

/// Typed helper for the `statement.managed_rule_group_statement.managed_rule_group_configs.aws_managed_rules_anti_ddos_rule_set.client_side_action_config` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
@immutable
final class Wafv2WebAclRuleClientSideActionConfig {
  const Wafv2WebAclRuleClientSideActionConfig({this.challenge});

  final Wafv2WebAclRuleChallenge? challenge;

  @internal
  Map<String, Object?> encode() => {
    if (challenge != null) 'challenge': [challenge!.encode()],
  };
}

/// Typed helper for the `statement.managed_rule_group_statement.managed_rule_group_configs.aws_managed_rules_anti_ddos_rule_set.client_side_action_config.challenge` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
@immutable
final class Wafv2WebAclRuleChallenge {
  const Wafv2WebAclRuleChallenge({
    this.sensitivity,
    required this.usageOfAction,
    this.exemptUriRegularExpression,
  });

  final TfArg<String>? sensitivity;

  final TfArg<String> usageOfAction;

  final List<Wafv2WebAclRuleExemptUriRegularExpression>?
  exemptUriRegularExpression;

  @internal
  Map<String, Object?> encode() => {
    'sensitivity': ?sensitivity?.toTfJson(),
    'usage_of_action': usageOfAction.toTfJson(),
    if (exemptUriRegularExpression != null)
      'exempt_uri_regular_expression': [
        for (final e in exemptUriRegularExpression!) e.encode(),
      ],
  };
}

/// Typed helper for the `statement.managed_rule_group_statement.managed_rule_group_configs.aws_managed_rules_anti_ddos_rule_set.client_side_action_config.challenge.exempt_uri_regular_expression` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
@immutable
final class Wafv2WebAclRuleExemptUriRegularExpression {
  const Wafv2WebAclRuleExemptUriRegularExpression({this.regexString});

  final TfArg<String>? regexString;

  @internal
  Map<String, Object?> encode() => {'regex_string': ?regexString?.toTfJson()};
}

/// Typed helper for the `statement.managed_rule_group_statement.managed_rule_group_configs.aws_managed_rules_atp_rule_set` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
@immutable
final class Wafv2WebAclRuleAwsManagedRulesAtpRuleSet {
  const Wafv2WebAclRuleAwsManagedRulesAtpRuleSet({
    this.enableRegexInPath,
    required this.loginPath,
    this.requestInspection,
    this.responseInspection,
  });

  final TfArg<bool>? enableRegexInPath;

  final TfArg<String> loginPath;

  final Wafv2WebAclRuleAwsManagedRulesAtpRuleSetRequestInspection?
  requestInspection;

  final Wafv2WebAclRuleResponseInspection? responseInspection;

  @internal
  Map<String, Object?> encode() => {
    'enable_regex_in_path': ?enableRegexInPath?.toTfJson(),
    'login_path': loginPath.toTfJson(),
    if (requestInspection != null)
      'request_inspection': [requestInspection!.encode()],
    if (responseInspection != null)
      'response_inspection': [responseInspection!.encode()],
  };
}

/// Typed helper for the `statement.managed_rule_group_statement.managed_rule_group_configs.aws_managed_rules_atp_rule_set.request_inspection` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
@immutable
final class Wafv2WebAclRuleAwsManagedRulesAtpRuleSetRequestInspection {
  const Wafv2WebAclRuleAwsManagedRulesAtpRuleSetRequestInspection({
    required this.payloadType,
    this.passwordField,
    this.usernameField,
  });

  final TfArg<String> payloadType;

  final Wafv2WebAclRulePasswordField? passwordField;

  final Wafv2WebAclRulePasswordField? usernameField;

  @internal
  Map<String, Object?> encode() => {
    'payload_type': payloadType.toTfJson(),
    if (passwordField != null) 'password_field': [passwordField!.encode()],
    if (usernameField != null) 'username_field': [usernameField!.encode()],
  };
}

/// Typed helper for the `statement.managed_rule_group_statement.managed_rule_group_configs.aws_managed_rules_bot_control_rule_set` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
@immutable
final class Wafv2WebAclRuleAwsManagedRulesBotControlRuleSet {
  const Wafv2WebAclRuleAwsManagedRulesBotControlRuleSet({
    this.enableMachineLearning,
    required this.inspectionLevel,
  });

  final TfArg<bool>? enableMachineLearning;

  final TfArg<String> inspectionLevel;

  @internal
  Map<String, Object?> encode() => {
    'enable_machine_learning': ?enableMachineLearning?.toTfJson(),
    'inspection_level': inspectionLevel.toTfJson(),
  };
}

/// Typed helper for the `statement.managed_rule_group_statement.rule_action_override` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleManagedRuleGroupStatementRuleActionOverride {
  const Wafv2WebAclRuleManagedRuleGroupStatementRuleActionOverride({
    required this.name,
    this.actionToUse,
  });

  final TfArg<String> name;

  final Wafv2WebAclRuleAction? actionToUse;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    if (actionToUse != null) 'action_to_use': [actionToUse!.encode()],
  };
}

/// Typed helper for the `statement.managed_rule_group_statement.scope_down_statement` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleScopeDownStatement {
  const Wafv2WebAclRuleScopeDownStatement({
    this.andStatement,
    this.asnMatchStatement,
    this.byteMatchStatement,
    this.geoMatchStatement,
    this.ipSetReferenceStatement,
    this.labelMatchStatement,
    this.notStatement,
    this.orStatement,
    this.regexMatchStatement,
    this.regexPatternSetReferenceStatement,
    this.sizeConstraintStatement,
    this.sqliMatchStatement,
    this.xssMatchStatement,
  });

  final Wafv2WebAclRuleScopeDownStatementAndStatement? andStatement;

  final Wafv2WebAclRuleAsnMatchStatement? asnMatchStatement;

  final Wafv2WebAclRuleByteMatchStatement? byteMatchStatement;

  final Wafv2WebAclRuleGeoMatchStatement? geoMatchStatement;

  final Wafv2WebAclRuleIpSetReferenceStatement? ipSetReferenceStatement;

  final Wafv2WebAclRuleLabelMatchStatement? labelMatchStatement;

  final Wafv2WebAclRuleStatementNotStatement? notStatement;

  final Wafv2WebAclRuleStatementOrStatement? orStatement;

  final Wafv2WebAclRuleRegexMatchStatement? regexMatchStatement;

  final Wafv2WebAclRuleRegexPatternSetReferenceStatement?
  regexPatternSetReferenceStatement;

  final Wafv2WebAclRuleSizeConstraintStatement? sizeConstraintStatement;

  final Wafv2WebAclRuleSqliMatchStatement? sqliMatchStatement;

  final Wafv2WebAclRuleXssMatchStatement? xssMatchStatement;

  @internal
  Map<String, Object?> encode() => {
    if (andStatement != null) 'and_statement': [andStatement!.encode()],
    if (asnMatchStatement != null)
      'asn_match_statement': [asnMatchStatement!.encode()],
    if (byteMatchStatement != null)
      'byte_match_statement': [byteMatchStatement!.encode()],
    if (geoMatchStatement != null)
      'geo_match_statement': [geoMatchStatement!.encode()],
    if (ipSetReferenceStatement != null)
      'ip_set_reference_statement': [ipSetReferenceStatement!.encode()],
    if (labelMatchStatement != null)
      'label_match_statement': [labelMatchStatement!.encode()],
    if (notStatement != null) 'not_statement': [notStatement!.encode()],
    if (orStatement != null) 'or_statement': [orStatement!.encode()],
    if (regexMatchStatement != null)
      'regex_match_statement': [regexMatchStatement!.encode()],
    if (regexPatternSetReferenceStatement != null)
      'regex_pattern_set_reference_statement': [
        regexPatternSetReferenceStatement!.encode(),
      ],
    if (sizeConstraintStatement != null)
      'size_constraint_statement': [sizeConstraintStatement!.encode()],
    if (sqliMatchStatement != null)
      'sqli_match_statement': [sqliMatchStatement!.encode()],
    if (xssMatchStatement != null)
      'xss_match_statement': [xssMatchStatement!.encode()],
  };
}

/// Typed helper for the `statement.managed_rule_group_statement.scope_down_statement.and_statement` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleScopeDownStatementAndStatement {
  const Wafv2WebAclRuleScopeDownStatementAndStatement({
    required this.statement,
  });

  final List<Wafv2WebAclRuleScopeDownStatementStatement> statement;

  @internal
  Map<String, Object?> encode() => {
    'statement': [for (final e in statement) e.encode()],
  };
}

/// Typed helper for the `statement.managed_rule_group_statement.scope_down_statement.and_statement.statement` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleScopeDownStatementStatement {
  const Wafv2WebAclRuleScopeDownStatementStatement({
    this.asnMatchStatement,
    this.byteMatchStatement,
    this.geoMatchStatement,
    this.ipSetReferenceStatement,
    this.labelMatchStatement,
    this.notStatement,
    this.orStatement,
    this.regexMatchStatement,
    this.regexPatternSetReferenceStatement,
    this.sizeConstraintStatement,
    this.sqliMatchStatement,
    this.xssMatchStatement,
  });

  final Wafv2WebAclRuleAsnMatchStatement? asnMatchStatement;

  final Wafv2WebAclRuleByteMatchStatement? byteMatchStatement;

  final Wafv2WebAclRuleGeoMatchStatement? geoMatchStatement;

  final Wafv2WebAclRuleIpSetReferenceStatement? ipSetReferenceStatement;

  final Wafv2WebAclRuleLabelMatchStatement? labelMatchStatement;

  final Wafv2WebAclRuleNotStatementNotStatement? notStatement;

  final Wafv2WebAclRuleStatementAndStatement? orStatement;

  final Wafv2WebAclRuleRegexMatchStatement? regexMatchStatement;

  final Wafv2WebAclRuleRegexPatternSetReferenceStatement?
  regexPatternSetReferenceStatement;

  final Wafv2WebAclRuleSizeConstraintStatement? sizeConstraintStatement;

  final Wafv2WebAclRuleSqliMatchStatement? sqliMatchStatement;

  final Wafv2WebAclRuleXssMatchStatement? xssMatchStatement;

  @internal
  Map<String, Object?> encode() => {
    if (asnMatchStatement != null)
      'asn_match_statement': [asnMatchStatement!.encode()],
    if (byteMatchStatement != null)
      'byte_match_statement': [byteMatchStatement!.encode()],
    if (geoMatchStatement != null)
      'geo_match_statement': [geoMatchStatement!.encode()],
    if (ipSetReferenceStatement != null)
      'ip_set_reference_statement': [ipSetReferenceStatement!.encode()],
    if (labelMatchStatement != null)
      'label_match_statement': [labelMatchStatement!.encode()],
    if (notStatement != null) 'not_statement': [notStatement!.encode()],
    if (orStatement != null) 'or_statement': [orStatement!.encode()],
    if (regexMatchStatement != null)
      'regex_match_statement': [regexMatchStatement!.encode()],
    if (regexPatternSetReferenceStatement != null)
      'regex_pattern_set_reference_statement': [
        regexPatternSetReferenceStatement!.encode(),
      ],
    if (sizeConstraintStatement != null)
      'size_constraint_statement': [sizeConstraintStatement!.encode()],
    if (sqliMatchStatement != null)
      'sqli_match_statement': [sqliMatchStatement!.encode()],
    if (xssMatchStatement != null)
      'xss_match_statement': [xssMatchStatement!.encode()],
  };
}

/// Typed helper for the `statement.not_statement` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
@immutable
final class Wafv2WebAclRuleNotStatement {
  const Wafv2WebAclRuleNotStatement({required this.statement});

  final Wafv2WebAclRuleScopeDownStatement statement;

  @internal
  Map<String, Object?> encode() => {
    'statement': [statement.encode()],
  };
}

/// Typed helper for the `statement.or_statement` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
@immutable
final class Wafv2WebAclRuleOrStatement {
  const Wafv2WebAclRuleOrStatement({required this.statement});

  final List<Wafv2WebAclRuleOrStatementStatement> statement;

  @internal
  Map<String, Object?> encode() => {
    'statement': [for (final e in statement) e.encode()],
  };
}

/// Typed helper for the `statement.or_statement.statement` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
@immutable
final class Wafv2WebAclRuleOrStatementStatement {
  const Wafv2WebAclRuleOrStatementStatement({
    this.andStatement,
    this.asnMatchStatement,
    this.byteMatchStatement,
    this.geoMatchStatement,
    this.ipSetReferenceStatement,
    this.labelMatchStatement,
    this.notStatement,
    this.regexMatchStatement,
    this.regexPatternSetReferenceStatement,
    this.sizeConstraintStatement,
    this.sqliMatchStatement,
    this.xssMatchStatement,
  });

  final Wafv2WebAclRuleScopeDownStatementAndStatement? andStatement;

  final Wafv2WebAclRuleAsnMatchStatement? asnMatchStatement;

  final Wafv2WebAclRuleByteMatchStatement? byteMatchStatement;

  final Wafv2WebAclRuleGeoMatchStatement? geoMatchStatement;

  final Wafv2WebAclRuleIpSetReferenceStatement? ipSetReferenceStatement;

  final Wafv2WebAclRuleLabelMatchStatement? labelMatchStatement;

  final Wafv2WebAclRuleStatementNotStatement? notStatement;

  final Wafv2WebAclRuleRegexMatchStatement? regexMatchStatement;

  final Wafv2WebAclRuleRegexPatternSetReferenceStatement?
  regexPatternSetReferenceStatement;

  final Wafv2WebAclRuleSizeConstraintStatement? sizeConstraintStatement;

  final Wafv2WebAclRuleSqliMatchStatement? sqliMatchStatement;

  final Wafv2WebAclRuleXssMatchStatement? xssMatchStatement;

  @internal
  Map<String, Object?> encode() => {
    if (andStatement != null) 'and_statement': [andStatement!.encode()],
    if (asnMatchStatement != null)
      'asn_match_statement': [asnMatchStatement!.encode()],
    if (byteMatchStatement != null)
      'byte_match_statement': [byteMatchStatement!.encode()],
    if (geoMatchStatement != null)
      'geo_match_statement': [geoMatchStatement!.encode()],
    if (ipSetReferenceStatement != null)
      'ip_set_reference_statement': [ipSetReferenceStatement!.encode()],
    if (labelMatchStatement != null)
      'label_match_statement': [labelMatchStatement!.encode()],
    if (notStatement != null) 'not_statement': [notStatement!.encode()],
    if (regexMatchStatement != null)
      'regex_match_statement': [regexMatchStatement!.encode()],
    if (regexPatternSetReferenceStatement != null)
      'regex_pattern_set_reference_statement': [
        regexPatternSetReferenceStatement!.encode(),
      ],
    if (sizeConstraintStatement != null)
      'size_constraint_statement': [sizeConstraintStatement!.encode()],
    if (sqliMatchStatement != null)
      'sqli_match_statement': [sqliMatchStatement!.encode()],
    if (xssMatchStatement != null)
      'xss_match_statement': [xssMatchStatement!.encode()],
  };
}

/// Typed helper for the `statement.rate_based_statement` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
@immutable
final class Wafv2WebAclRuleRateBasedStatement {
  const Wafv2WebAclRuleRateBasedStatement({
    required this.aggregateKeyType,
    this.evaluationWindowSec,
    required this.limit,
    this.customKeys,
    this.forwardedIpConfig,
    this.scopeDownStatement,
  });

  final Wafv2WebAclRuleAggregateKeyType aggregateKeyType;

  final TfArg<num>? evaluationWindowSec;

  final TfArg<num> limit;

  final List<Wafv2WebAclRuleCustomKeys>? customKeys;

  final Wafv2WebAclRuleForwardedIpConfig? forwardedIpConfig;

  final Wafv2WebAclRuleScopeDownStatement? scopeDownStatement;

  @internal
  Map<String, Object?> encode() => {
    'aggregate_key_type': aggregateKeyType.toTfJson(),
    'evaluation_window_sec': ?evaluationWindowSec?.toTfJson(),
    'limit': limit.toTfJson(),
    if (customKeys != null)
      'custom_keys': [for (final e in customKeys!) e.encode()],
    if (forwardedIpConfig != null)
      'forwarded_ip_config': [forwardedIpConfig!.encode()],
    if (scopeDownStatement != null)
      'scope_down_statement': [scopeDownStatement!.encode()],
  };
}

/// `aggregate_key_type` — derived from the provider schema description.
extension type const Wafv2WebAclRuleAggregateKeyType._(TfArg<String> _)
    implements TfArg<String> {
  Wafv2WebAclRuleAggregateKeyType.variable(String name)
    : this._(TfArg.variable(name));
  Wafv2WebAclRuleAggregateKeyType.expression(String template)
    : this._(TfArg.expression(template));
  const Wafv2WebAclRuleAggregateKeyType.arg(TfArg<String> arg) : this._(arg);

  static const ip = Wafv2WebAclRuleAggregateKeyType._(TfArgLiteral('IP'));
  static const forwardedIp = Wafv2WebAclRuleAggregateKeyType._(
    TfArgLiteral('FORWARDED_IP'),
  );
  static const customKeys = Wafv2WebAclRuleAggregateKeyType._(
    TfArgLiteral('CUSTOM_KEYS'),
  );
  static const constant = Wafv2WebAclRuleAggregateKeyType._(
    TfArgLiteral('CONSTANT'),
  );

  static const List<Wafv2WebAclRuleAggregateKeyType> values = [
    ip,
    forwardedIp,
    customKeys,
    constant,
  ];
}

/// Typed helper for the `statement.rate_based_statement.custom_keys` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
@immutable
final class Wafv2WebAclRuleCustomKeys {
  const Wafv2WebAclRuleCustomKeys({
    this.asn,
    this.cookie,
    this.forwardedIp,
    this.header,
    this.httpMethod,
    this.ip,
    this.ja3Fingerprint,
    this.ja4Fingerprint,
    this.labelNamespace,
    this.queryArgument,
    this.queryString,
    this.uriPath,
  });

  final Wafv2WebAclRuleCount? asn;

  final Wafv2WebAclRuleCookie? cookie;

  final Wafv2WebAclRuleCount? forwardedIp;

  final Wafv2WebAclRuleCookie? header;

  final Wafv2WebAclRuleCount? httpMethod;

  final Wafv2WebAclRuleCount? ip;

  final Wafv2WebAclRuleJa3Fingerprint? ja3Fingerprint;

  final Wafv2WebAclRuleJa3Fingerprint? ja4Fingerprint;

  final Wafv2WebAclRuleLabelNamespace? labelNamespace;

  final Wafv2WebAclRuleCookie? queryArgument;

  final Wafv2WebAclRuleQueryString? queryString;

  final Wafv2WebAclRuleQueryString? uriPath;

  @internal
  Map<String, Object?> encode() => {
    if (asn != null) 'asn': [asn!.encode()],
    if (cookie != null) 'cookie': [cookie!.encode()],
    if (forwardedIp != null) 'forwarded_ip': [forwardedIp!.encode()],
    if (header != null) 'header': [header!.encode()],
    if (httpMethod != null) 'http_method': [httpMethod!.encode()],
    if (ip != null) 'ip': [ip!.encode()],
    if (ja3Fingerprint != null) 'ja3_fingerprint': [ja3Fingerprint!.encode()],
    if (ja4Fingerprint != null) 'ja4_fingerprint': [ja4Fingerprint!.encode()],
    if (labelNamespace != null) 'label_namespace': [labelNamespace!.encode()],
    if (queryArgument != null) 'query_argument': [queryArgument!.encode()],
    if (queryString != null) 'query_string': [queryString!.encode()],
    if (uriPath != null) 'uri_path': [uriPath!.encode()],
  };
}

/// Typed helper for the `statement.rate_based_statement.custom_keys.cookie` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleCookie {
  const Wafv2WebAclRuleCookie({required this.name, this.textTransformation});

  final TfArg<String> name;

  final List<Wafv2WebAclRuleTextTransformation>? textTransformation;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    if (textTransformation != null)
      'text_transformation': [for (final e in textTransformation!) e.encode()],
  };
}

/// Typed helper for the `statement.rate_based_statement.custom_keys.label_namespace` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
@immutable
final class Wafv2WebAclRuleLabelNamespace {
  const Wafv2WebAclRuleLabelNamespace({required this.namespace});

  final TfArg<String> namespace;

  @internal
  Map<String, Object?> encode() => {'namespace': namespace.toTfJson()};
}

/// Typed helper for the `statement.rate_based_statement.custom_keys.query_string` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class Wafv2WebAclRuleQueryString {
  const Wafv2WebAclRuleQueryString({this.textTransformation});

  final List<Wafv2WebAclRuleTextTransformation>? textTransformation;

  @internal
  Map<String, Object?> encode() => {
    if (textTransformation != null)
      'text_transformation': [for (final e in textTransformation!) e.encode()],
  };
}

/// Typed helper for the `statement.rule_group_reference_statement` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
@immutable
final class Wafv2WebAclRuleStatementRuleGroupReferenceStatement {
  const Wafv2WebAclRuleStatementRuleGroupReferenceStatement({
    required this.arn,
    this.excludedRule,
    this.ruleActionOverride,
  });

  final RefTo<AwsWafv2RuleGroup> arn;

  final List<Wafv2WebAclRuleNamed>? excludedRule;

  final List<Wafv2WebAclRuleManagedRuleGroupStatementRuleActionOverride>?
  ruleActionOverride;

  @internal
  Map<String, Object?> encode() => {
    'arn': arn.encodeAs('arn').toTfJson(),
    if (excludedRule != null)
      'excluded_rule': [for (final e in excludedRule!) e.encode()],
    if (ruleActionOverride != null)
      'rule_action_override': [for (final e in ruleActionOverride!) e.encode()],
  };
}

/// Typed helper for the `visibility_config` block of
/// `aws_wafv2_web_acl_rule` (derived from provider schema).
@immutable
final class Wafv2WebAclRuleVisibilityConfig {
  const Wafv2WebAclRuleVisibilityConfig({
    required this.cloudwatchMetricsEnabled,
    required this.metricName,
    required this.sampledRequestsEnabled,
  });

  final TfArg<bool> cloudwatchMetricsEnabled;

  final TfArg<String> metricName;

  final TfArg<bool> sampledRequestsEnabled;

  @internal
  Map<String, Object?> encode() => {
    'cloudwatch_metrics_enabled': cloudwatchMetricsEnabled.toTfJson(),
    'metric_name': metricName.toTfJson(),
    'sampled_requests_enabled': sampledRequestsEnabled.toTfJson(),
  };
}

/// Factory wrapper for `aws_wafv2_web_acl_rule`.
final class AwsWafv2WebAclRule extends Resource {
  AwsWafv2WebAclRule(
    super.localName, {
    required TfArg<String> name,
    required TfArg<num> priority,
    TfArg<String>? region,
    required RefTo<AwsWafv2WebAcl> webAclArn,
    Wafv2WebAclRuleBehavior? behavior,
    Wafv2WebAclRuleCaptchaConfig? captchaConfig,
    Wafv2WebAclRuleCaptchaConfig? challengeConfig,
    List<Wafv2WebAclRuleNamed>? ruleLabel,
    Wafv2WebAclRuleStatement? statement,
    Wafv2WebAclRuleVisibilityConfig? visibilityConfig,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'priority': priority,
           'region': ?region,
           'web_acl_arn': webAclArn.encodeAs('arn'),
           ...?behavior?.argMap,
           if (captchaConfig != null)
             'captcha_config': TfArg.literal([captchaConfig.encode()]),
           if (challengeConfig != null)
             'challenge_config': TfArg.literal([challengeConfig.encode()]),
           if (ruleLabel != null)
             'rule_label': TfArg.literal([
               for (final e in ruleLabel) e.encode(),
             ]),
           if (statement != null)
             'statement': TfArg.literal([statement.encode()]),
           if (visibilityConfig != null)
             'visibility_config': TfArg.literal([visibilityConfig.encode()]),
         },
       );

  static const String tfType = 'aws_wafv2_web_acl_rule';

  @override
  Set<String> get sensitiveFields => _awsWafv2WebAclRuleSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsWafv2WebAclRule>`.
  RefTo<AwsWafv2WebAclRule> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `priority` attribute.
  TfRef<num> get priority => TfRef.attribute<num>(this, 'priority');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `web_acl_arn` attribute.
  TfRef<String> get webAclArn => TfRef.attribute<String>(this, 'web_acl_arn');
}
