// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../elb/aws_alb_listener.dart' show AwsAlbListener;
import '../elb/aws_alb_target_group.dart' show AwsAlbTargetGroup;

/// Sensitive field paths for `aws_alb_listener_rule`.
const Set<String> _awsAlbListenerRuleSensitive = <String>{
  'action.authenticate_oidc.client_secret',
};

/// Typed helper for the `action` block of
/// `aws_alb_listener_rule` (derived from provider schema).
@immutable
final class AlbListenerRuleAction {
  const AlbListenerRuleAction({
    this.order,
    this.targetGroupArn,
    required this.type,
    this.authenticateCognito,
    this.authenticateOidc,
    this.fixedResponse,
    this.forward,
    this.jwtValidation,
    this.redirect,
  });

  final TfArg<num>? order;

  final RefTo<AwsAlbTargetGroup>? targetGroupArn;

  final AlbListenerRuleActionType type;

  final AlbListenerRuleAuthenticateCognito? authenticateCognito;

  final AlbListenerRuleAuthenticateOidc? authenticateOidc;

  final AlbListenerRuleFixedResponse? fixedResponse;

  final AlbListenerRuleForward? forward;

  final AlbListenerRuleJwtValidation? jwtValidation;

  final AlbListenerRuleRedirect? redirect;

  @internal
  Map<String, Object?> encode() => {
    'order': ?order?.toTfJson(),
    'target_group_arn': ?targetGroupArn?.encodeAs('arn').toTfJson(),
    'type': type.toTfJson(),
    'authenticate_cognito': ?authenticateCognito?.encode(),
    'authenticate_oidc': ?authenticateOidc?.encode(),
    'fixed_response': ?fixedResponse?.encode(),
    'forward': ?forward?.encode(),
    'jwt_validation': ?jwtValidation?.encode(),
    'redirect': ?redirect?.encode(),
  };
}

/// `type` — derived from the provider schema description.
extension type const AlbListenerRuleActionType._(TfArg<String> _)
    implements TfArg<String> {
  AlbListenerRuleActionType.variable(String name)
    : this._(TfArg.variable(name));
  AlbListenerRuleActionType.expression(String template)
    : this._(TfArg.expression(template));
  const AlbListenerRuleActionType.arg(TfArg<String> arg) : this._(arg);

  static const forward = AlbListenerRuleActionType._(TfArgLiteral('forward'));
  static const authenticateOidc = AlbListenerRuleActionType._(
    TfArgLiteral('authenticate-oidc'),
  );
  static const authenticateCognito = AlbListenerRuleActionType._(
    TfArgLiteral('authenticate-cognito'),
  );
  static const redirect = AlbListenerRuleActionType._(TfArgLiteral('redirect'));
  static const fixedResponse = AlbListenerRuleActionType._(
    TfArgLiteral('fixed-response'),
  );
  static const jwtValidation = AlbListenerRuleActionType._(
    TfArgLiteral('jwt-validation'),
  );

  static const List<AlbListenerRuleActionType> values = [
    forward,
    authenticateOidc,
    authenticateCognito,
    redirect,
    fixedResponse,
    jwtValidation,
  ];
}

/// Typed helper for the `action.authenticate_cognito` block of
/// `aws_alb_listener_rule` (derived from provider schema).
@immutable
final class AlbListenerRuleAuthenticateCognito {
  const AlbListenerRuleAuthenticateCognito({
    this.authenticationRequestExtraParams,
    this.onUnauthenticatedRequest,
    this.scope,
    this.sessionCookieName,
    this.sessionTimeout,
    required this.userPoolArn,
    required this.userPoolClientId,
    required this.userPoolDomain,
  });

  final TfArg<Map<String, String>>? authenticationRequestExtraParams;

  final AlbListenerRuleOnUnauthenticatedRequest? onUnauthenticatedRequest;

  final TfArg<String>? scope;

  final TfArg<String>? sessionCookieName;

  final TfArg<num>? sessionTimeout;

  final TfArg<String> userPoolArn;

  final TfArg<String> userPoolClientId;

  final TfArg<String> userPoolDomain;

  @internal
  Map<String, Object?> encode() => {
    'authentication_request_extra_params': ?authenticationRequestExtraParams
        ?.toTfJson(),
    'on_unauthenticated_request': ?onUnauthenticatedRequest?.toTfJson(),
    'scope': ?scope?.toTfJson(),
    'session_cookie_name': ?sessionCookieName?.toTfJson(),
    'session_timeout': ?sessionTimeout?.toTfJson(),
    'user_pool_arn': userPoolArn.toTfJson(),
    'user_pool_client_id': userPoolClientId.toTfJson(),
    'user_pool_domain': userPoolDomain.toTfJson(),
  };
}

/// `on_unauthenticated_request` — derived from the provider schema description.
extension type const AlbListenerRuleOnUnauthenticatedRequest._(TfArg<String> _)
    implements TfArg<String> {
  AlbListenerRuleOnUnauthenticatedRequest.variable(String name)
    : this._(TfArg.variable(name));
  AlbListenerRuleOnUnauthenticatedRequest.expression(String template)
    : this._(TfArg.expression(template));
  const AlbListenerRuleOnUnauthenticatedRequest.arg(TfArg<String> arg)
    : this._(arg);

  static const deny = AlbListenerRuleOnUnauthenticatedRequest._(
    TfArgLiteral('deny'),
  );
  static const allow = AlbListenerRuleOnUnauthenticatedRequest._(
    TfArgLiteral('allow'),
  );
  static const authenticate = AlbListenerRuleOnUnauthenticatedRequest._(
    TfArgLiteral('authenticate'),
  );

  static const List<AlbListenerRuleOnUnauthenticatedRequest> values = [
    deny,
    allow,
    authenticate,
  ];
}

/// Typed helper for the `action.authenticate_oidc` block of
/// `aws_alb_listener_rule` (derived from provider schema).
@immutable
final class AlbListenerRuleAuthenticateOidc {
  const AlbListenerRuleAuthenticateOidc({
    this.authenticationRequestExtraParams,
    required this.authorizationEndpoint,
    required this.clientId,
    required this.clientSecret,
    required this.issuer,
    this.onUnauthenticatedRequest,
    this.scope,
    this.sessionCookieName,
    this.sessionTimeout,
    required this.tokenEndpoint,
    required this.userInfoEndpoint,
  });

  final TfArg<Map<String, String>>? authenticationRequestExtraParams;

  final TfArg<String> authorizationEndpoint;

  final TfArg<String> clientId;

  final Sensitive<String> clientSecret;

  final TfArg<String> issuer;

  final AlbListenerRuleOnUnauthenticatedRequest? onUnauthenticatedRequest;

  final TfArg<String>? scope;

  final TfArg<String>? sessionCookieName;

  final TfArg<num>? sessionTimeout;

  final TfArg<String> tokenEndpoint;

  final TfArg<String> userInfoEndpoint;

  @internal
  Map<String, Object?> encode() => {
    'authentication_request_extra_params': ?authenticationRequestExtraParams
        ?.toTfJson(),
    'authorization_endpoint': authorizationEndpoint.toTfJson(),
    'client_id': clientId.toTfJson(),
    'client_secret': clientSecret.toTfJson(),
    'issuer': issuer.toTfJson(),
    'on_unauthenticated_request': ?onUnauthenticatedRequest?.toTfJson(),
    'scope': ?scope?.toTfJson(),
    'session_cookie_name': ?sessionCookieName?.toTfJson(),
    'session_timeout': ?sessionTimeout?.toTfJson(),
    'token_endpoint': tokenEndpoint.toTfJson(),
    'user_info_endpoint': userInfoEndpoint.toTfJson(),
  };
}

/// Typed helper for the `action.fixed_response` block of
/// `aws_alb_listener_rule` (derived from provider schema).
@immutable
final class AlbListenerRuleFixedResponse {
  const AlbListenerRuleFixedResponse({
    required this.contentType,
    this.messageBody,
    this.statusCode,
  });

  final AlbListenerRuleContentType contentType;

  final TfArg<String>? messageBody;

  final TfArg<String>? statusCode;

  @internal
  Map<String, Object?> encode() => {
    'content_type': contentType.toTfJson(),
    'message_body': ?messageBody?.toTfJson(),
    'status_code': ?statusCode?.toTfJson(),
  };
}

/// `content_type` — derived from the provider schema description.
extension type const AlbListenerRuleContentType._(TfArg<String> _)
    implements TfArg<String> {
  AlbListenerRuleContentType.variable(String name)
    : this._(TfArg.variable(name));
  AlbListenerRuleContentType.expression(String template)
    : this._(TfArg.expression(template));
  const AlbListenerRuleContentType.arg(TfArg<String> arg) : this._(arg);

  static const textPlain = AlbListenerRuleContentType._(
    TfArgLiteral('text/plain'),
  );
  static const textCss = AlbListenerRuleContentType._(TfArgLiteral('text/css'));
  static const textHtml = AlbListenerRuleContentType._(
    TfArgLiteral('text/html'),
  );
  static const applicationJavascript = AlbListenerRuleContentType._(
    TfArgLiteral('application/javascript'),
  );
  static const applicationJson = AlbListenerRuleContentType._(
    TfArgLiteral('application/json'),
  );

  static const List<AlbListenerRuleContentType> values = [
    textPlain,
    textCss,
    textHtml,
    applicationJavascript,
    applicationJson,
  ];
}

/// Typed helper for the `action.forward` block of
/// `aws_alb_listener_rule` (derived from provider schema).
@immutable
final class AlbListenerRuleForward {
  const AlbListenerRuleForward({this.stickiness, required this.targetGroup});

  final AlbListenerRuleStickiness? stickiness;

  final List<AlbListenerRuleTargetGroup> targetGroup;

  @internal
  Map<String, Object?> encode() => {
    'stickiness': ?stickiness?.encode(),
    'target_group': [for (final e in targetGroup) e.encode()],
  };
}

/// Typed helper for the `action.forward.stickiness` block of
/// `aws_alb_listener_rule` (derived from provider schema).
@immutable
final class AlbListenerRuleStickiness {
  const AlbListenerRuleStickiness({required this.duration, this.enabled});

  final TfArg<num> duration;

  final TfArg<bool>? enabled;

  @internal
  Map<String, Object?> encode() => {
    'duration': duration.toTfJson(),
    'enabled': ?enabled?.toTfJson(),
  };
}

/// Typed helper for the `action.forward.target_group` block of
/// `aws_alb_listener_rule` (derived from provider schema).
@immutable
final class AlbListenerRuleTargetGroup {
  const AlbListenerRuleTargetGroup({required this.arn, this.weight});

  final TfArg<String> arn;

  final TfArg<num>? weight;

  @internal
  Map<String, Object?> encode() => {
    'arn': arn.toTfJson(),
    'weight': ?weight?.toTfJson(),
  };
}

/// Typed helper for the `action.jwt_validation` block of
/// `aws_alb_listener_rule` (derived from provider schema).
@immutable
final class AlbListenerRuleJwtValidation {
  const AlbListenerRuleJwtValidation({
    required this.issuer,
    required this.jwksEndpoint,
    this.additionalClaim,
  });

  final TfArg<String> issuer;

  final TfArg<String> jwksEndpoint;

  final List<AlbListenerRuleAdditionalClaim>? additionalClaim;

  @internal
  Map<String, Object?> encode() => {
    'issuer': issuer.toTfJson(),
    'jwks_endpoint': jwksEndpoint.toTfJson(),
    if (additionalClaim != null)
      'additional_claim': [for (final e in additionalClaim!) e.encode()],
  };
}

/// Typed helper for the `action.jwt_validation.additional_claim` block of
/// `aws_alb_listener_rule` (derived from provider schema).
@immutable
final class AlbListenerRuleAdditionalClaim {
  const AlbListenerRuleAdditionalClaim({
    required this.format,
    required this.name,
    required this.values,
  });

  final AlbListenerRuleFormat format;

  final TfArg<String> name;

  final TfArg<List<String>> values;

  @internal
  Map<String, Object?> encode() => {
    'format': format.toTfJson(),
    'name': name.toTfJson(),
    'values': values.toTfJson(),
  };
}

/// `format` — derived from the provider schema description.
extension type const AlbListenerRuleFormat._(TfArg<String> _)
    implements TfArg<String> {
  AlbListenerRuleFormat.variable(String name) : this._(TfArg.variable(name));
  AlbListenerRuleFormat.expression(String template)
    : this._(TfArg.expression(template));
  const AlbListenerRuleFormat.arg(TfArg<String> arg) : this._(arg);

  static const singleString = AlbListenerRuleFormat._(
    TfArgLiteral('single-string'),
  );
  static const stringArray = AlbListenerRuleFormat._(
    TfArgLiteral('string-array'),
  );
  static const spaceSeparatedValues = AlbListenerRuleFormat._(
    TfArgLiteral('space-separated-values'),
  );

  static const List<AlbListenerRuleFormat> values = [
    singleString,
    stringArray,
    spaceSeparatedValues,
  ];
}

/// Typed helper for the `action.redirect` block of
/// `aws_alb_listener_rule` (derived from provider schema).
@immutable
final class AlbListenerRuleRedirect {
  const AlbListenerRuleRedirect({
    this.host,
    this.path,
    this.port,
    this.protocol,
    this.query,
    required this.statusCode,
  });

  final TfArg<String>? host;

  final TfArg<String>? path;

  final TfArg<String>? port;

  final AlbListenerRuleProtocol? protocol;

  final TfArg<String>? query;

  final AlbListenerRuleStatusCode statusCode;

  @internal
  Map<String, Object?> encode() => {
    'host': ?host?.toTfJson(),
    'path': ?path?.toTfJson(),
    'port': ?port?.toTfJson(),
    'protocol': ?protocol?.toTfJson(),
    'query': ?query?.toTfJson(),
    'status_code': statusCode.toTfJson(),
  };
}

/// `protocol` — derived from the provider schema description.
extension type const AlbListenerRuleProtocol._(TfArg<String> _)
    implements TfArg<String> {
  AlbListenerRuleProtocol.variable(String name) : this._(TfArg.variable(name));
  AlbListenerRuleProtocol.expression(String template)
    : this._(TfArg.expression(template));
  const AlbListenerRuleProtocol.arg(TfArg<String> arg) : this._(arg);

  static const protocol = AlbListenerRuleProtocol._(
    TfArgLiteral('#{protocol}'),
  );
  static const http = AlbListenerRuleProtocol._(TfArgLiteral('HTTP'));
  static const https = AlbListenerRuleProtocol._(TfArgLiteral('HTTPS'));

  static const List<AlbListenerRuleProtocol> values = [protocol, http, https];
}

/// `status_code` — derived from the provider schema description.
extension type const AlbListenerRuleStatusCode._(TfArg<String> _)
    implements TfArg<String> {
  AlbListenerRuleStatusCode.variable(String name)
    : this._(TfArg.variable(name));
  AlbListenerRuleStatusCode.expression(String template)
    : this._(TfArg.expression(template));
  const AlbListenerRuleStatusCode.arg(TfArg<String> arg) : this._(arg);

  static const http301 = AlbListenerRuleStatusCode._(TfArgLiteral('HTTP_301'));
  static const http302 = AlbListenerRuleStatusCode._(TfArgLiteral('HTTP_302'));

  static const List<AlbListenerRuleStatusCode> values = [http301, http302];
}

/// Typed helper for the `condition` block of
/// `aws_alb_listener_rule` (derived from provider schema).
@immutable
final class AlbListenerRuleCondition {
  const AlbListenerRuleCondition({
    this.hostHeader,
    this.httpHeader,
    this.httpRequestMethod,
    this.pathPattern,
    this.queryString,
    this.sourceIp,
  });

  final AlbListenerRuleHostHeader? hostHeader;

  final AlbListenerRuleHttpHeader? httpHeader;

  final AlbListenerRuleHttpRequestMethod? httpRequestMethod;

  final AlbListenerRulePathPattern? pathPattern;

  final List<AlbListenerRuleQueryString>? queryString;

  final AlbListenerRuleSourceIp? sourceIp;

  @internal
  Map<String, Object?> encode() => {
    'host_header': ?hostHeader?.encode(),
    'http_header': ?httpHeader?.encode(),
    'http_request_method': ?httpRequestMethod?.encode(),
    'path_pattern': ?pathPattern?.encode(),
    if (queryString != null)
      'query_string': [for (final e in queryString!) e.encode()],
    'source_ip': ?sourceIp?.encode(),
  };
}

/// Typed helper for the `condition.host_header` block of
/// `aws_alb_listener_rule` (derived from provider schema).
@immutable
final class AlbListenerRuleHostHeader {
  const AlbListenerRuleHostHeader({this.regexValues, this.values});

  final TfArg<List<String>>? regexValues;

  final TfArg<List<String>>? values;

  @internal
  Map<String, Object?> encode() => {
    'regex_values': ?regexValues?.toTfJson(),
    'values': ?values?.toTfJson(),
  };
}

/// Typed helper for the `condition.http_header` block of
/// `aws_alb_listener_rule` (derived from provider schema).
@immutable
final class AlbListenerRuleHttpHeader {
  const AlbListenerRuleHttpHeader({
    required this.httpHeaderName,
    this.regexValues,
    this.values,
  });

  final TfArg<String> httpHeaderName;

  final TfArg<List<String>>? regexValues;

  final TfArg<List<String>>? values;

  @internal
  Map<String, Object?> encode() => {
    'http_header_name': httpHeaderName.toTfJson(),
    'regex_values': ?regexValues?.toTfJson(),
    'values': ?values?.toTfJson(),
  };
}

/// Typed helper for the `condition.http_request_method` block of
/// `aws_alb_listener_rule` (derived from provider schema).
@immutable
final class AlbListenerRuleHttpRequestMethod {
  const AlbListenerRuleHttpRequestMethod({required this.values});

  final TfArg<List<String>> values;

  @internal
  Map<String, Object?> encode() => {'values': values.toTfJson()};
}

/// Typed helper for the `condition.path_pattern` block of
/// `aws_alb_listener_rule` (derived from provider schema).
@immutable
final class AlbListenerRulePathPattern {
  const AlbListenerRulePathPattern({this.regexValues, this.values});

  final TfArg<List<String>>? regexValues;

  final TfArg<List<String>>? values;

  @internal
  Map<String, Object?> encode() => {
    'regex_values': ?regexValues?.toTfJson(),
    'values': ?values?.toTfJson(),
  };
}

/// Typed helper for the `condition.query_string` block of
/// `aws_alb_listener_rule` (derived from provider schema).
@immutable
final class AlbListenerRuleQueryString {
  const AlbListenerRuleQueryString({this.key, required this.value});

  final TfArg<String>? key;

  final TfArg<String> value;

  @internal
  Map<String, Object?> encode() => {
    'key': ?key?.toTfJson(),
    'value': value.toTfJson(),
  };
}

/// Typed helper for the `condition.source_ip` block of
/// `aws_alb_listener_rule` (derived from provider schema).
@immutable
final class AlbListenerRuleSourceIp {
  const AlbListenerRuleSourceIp({this.ipAddressType, this.values});

  final AlbListenerRuleIpAddressType? ipAddressType;

  final TfArg<List<String>>? values;

  @internal
  Map<String, Object?> encode() => {
    'ip_address_type': ?ipAddressType?.toTfJson(),
    'values': ?values?.toTfJson(),
  };
}

/// `ip_address_type` — derived from the provider schema description.
extension type const AlbListenerRuleIpAddressType._(TfArg<String> _)
    implements TfArg<String> {
  AlbListenerRuleIpAddressType.variable(String name)
    : this._(TfArg.variable(name));
  AlbListenerRuleIpAddressType.expression(String template)
    : this._(TfArg.expression(template));
  const AlbListenerRuleIpAddressType.arg(TfArg<String> arg) : this._(arg);

  static const ipv4 = AlbListenerRuleIpAddressType._(TfArgLiteral('ipv4'));
  static const ipv6 = AlbListenerRuleIpAddressType._(TfArgLiteral('ipv6'));

  static const List<AlbListenerRuleIpAddressType> values = [ipv4, ipv6];
}

/// Typed helper for the `transform` block of
/// `aws_alb_listener_rule` (derived from provider schema).
@immutable
final class AlbListenerRuleTransform {
  const AlbListenerRuleTransform({
    required this.type,
    this.hostHeaderRewriteConfig,
    this.urlRewriteConfig,
  });

  final AlbListenerRuleTransformType type;

  final AlbListenerRuleHostHeaderRewriteConfig? hostHeaderRewriteConfig;

  final AlbListenerRuleUrlRewriteConfig? urlRewriteConfig;

  @internal
  Map<String, Object?> encode() => {
    'type': type.toTfJson(),
    'host_header_rewrite_config': ?hostHeaderRewriteConfig?.encode(),
    'url_rewrite_config': ?urlRewriteConfig?.encode(),
  };
}

/// `type` — derived from the provider schema description.
extension type const AlbListenerRuleTransformType._(TfArg<String> _)
    implements TfArg<String> {
  AlbListenerRuleTransformType.variable(String name)
    : this._(TfArg.variable(name));
  AlbListenerRuleTransformType.expression(String template)
    : this._(TfArg.expression(template));
  const AlbListenerRuleTransformType.arg(TfArg<String> arg) : this._(arg);

  static const hostHeaderRewrite = AlbListenerRuleTransformType._(
    TfArgLiteral('host-header-rewrite'),
  );
  static const urlRewrite = AlbListenerRuleTransformType._(
    TfArgLiteral('url-rewrite'),
  );

  static const List<AlbListenerRuleTransformType> values = [
    hostHeaderRewrite,
    urlRewrite,
  ];
}

/// Typed helper for the `transform.host_header_rewrite_config` block of
/// `aws_alb_listener_rule` (derived from provider schema).
@immutable
final class AlbListenerRuleHostHeaderRewriteConfig {
  const AlbListenerRuleHostHeaderRewriteConfig({this.rewrite});

  final AlbListenerRuleRewrite? rewrite;

  @internal
  Map<String, Object?> encode() => {'rewrite': ?rewrite?.encode()};
}

/// Typed helper for the `transform.host_header_rewrite_config.rewrite` block of
/// `aws_alb_listener_rule` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class AlbListenerRuleRewrite {
  const AlbListenerRuleRewrite({required this.regex, required this.replace});

  final TfArg<String> regex;

  final TfArg<String> replace;

  @internal
  Map<String, Object?> encode() => {
    'regex': regex.toTfJson(),
    'replace': replace.toTfJson(),
  };
}

/// Typed helper for the `transform.url_rewrite_config` block of
/// `aws_alb_listener_rule` (derived from provider schema).
@immutable
final class AlbListenerRuleUrlRewriteConfig {
  const AlbListenerRuleUrlRewriteConfig({this.rewrite});

  final AlbListenerRuleRewrite? rewrite;

  @internal
  Map<String, Object?> encode() => {'rewrite': ?rewrite?.encode()};
}

/// Factory wrapper for `aws_alb_listener_rule`.
final class AwsAlbListenerRule extends Resource {
  AwsAlbListenerRule(
    super.localName, {
    required RefTo<AwsAlbListener> listenerArn,
    TfArg<num>? priority,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    required List<AlbListenerRuleAction> action,
    required List<AlbListenerRuleCondition> condition,
    List<AlbListenerRuleTransform>? transform,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'listener_arn': listenerArn.encodeAs('arn'),
           'priority': ?priority,
           'region': ?region,
           'tags': ?tags,
           'action': TfArg.literal([for (final e in action) e.encode()]),
           'condition': TfArg.literal([for (final e in condition) e.encode()]),
           if (transform != null)
             'transform': TfArg.literal([
               for (final e in transform) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_alb_listener_rule';

  @override
  Set<String> get sensitiveFields => _awsAlbListenerRuleSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsAlbListenerRule>`.
  RefTo<AwsAlbListenerRule> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `listener_arn` attribute.
  TfRef<String> get listenerArn =>
      TfRef.attribute<String>(this, 'listener_arn');

  /// Reference to `priority` attribute.
  TfRef<num> get priority => TfRef.attribute<num>(this, 'priority');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
