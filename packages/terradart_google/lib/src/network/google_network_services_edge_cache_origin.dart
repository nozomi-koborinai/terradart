// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../secret_manager/google_secret_manager_secret_version.dart'
    show GoogleSecretManagerSecretVersion;

/// Sensitive field paths for `google_network_services_edge_cache_origin`.
const Set<String> _googleNetworkServicesEdgeCacheOriginSensitive = <String>{};

/// Network Services Edge Cache Origin enum for `protocol`.
extension type const NetworkServicesEdgeCacheOriginProtocol._(TfArg<String> _)
    implements TfArg<String> {
  NetworkServicesEdgeCacheOriginProtocol.variable(String name)
    : this._(TfArg.variable(name));
  NetworkServicesEdgeCacheOriginProtocol.expression(String template)
    : this._(TfArg.expression(template));
  const NetworkServicesEdgeCacheOriginProtocol.arg(TfArg<String> arg)
    : this._(arg);

  static const http2 = NetworkServicesEdgeCacheOriginProtocol._(
    TfArgLiteral('HTTP2'),
  );
  static const https = NetworkServicesEdgeCacheOriginProtocol._(
    TfArgLiteral('HTTPS'),
  );
  static const http = NetworkServicesEdgeCacheOriginProtocol._(
    TfArgLiteral('HTTP'),
  );

  static const List<NetworkServicesEdgeCacheOriginProtocol> values = [
    http2,
    https,
    http,
  ];
}

/// Network Services Edge Cache Origin Retry enum for `retry_conditions`.
extension type const NetworkServicesEdgeCacheOriginRetryConditions._(
  TfArg<String> _
)
    implements TfArg<String> {
  NetworkServicesEdgeCacheOriginRetryConditions.variable(String name)
    : this._(TfArg.variable(name));
  NetworkServicesEdgeCacheOriginRetryConditions.expression(String template)
    : this._(TfArg.expression(template));
  const NetworkServicesEdgeCacheOriginRetryConditions.arg(TfArg<String> arg)
    : this._(arg);
  NetworkServicesEdgeCacheOriginRetryConditions.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const connectFailure = NetworkServicesEdgeCacheOriginRetryConditions._(
    TfArgLiteral('CONNECT_FAILURE'),
  );
  static const http5xx = NetworkServicesEdgeCacheOriginRetryConditions._(
    TfArgLiteral('HTTP_5XX'),
  );
  static const gatewayError = NetworkServicesEdgeCacheOriginRetryConditions._(
    TfArgLiteral('GATEWAY_ERROR'),
  );
  static const retriable4xx = NetworkServicesEdgeCacheOriginRetryConditions._(
    TfArgLiteral('RETRIABLE_4XX'),
  );
  static const notFound = NetworkServicesEdgeCacheOriginRetryConditions._(
    TfArgLiteral('NOT_FOUND'),
  );
  static const forbidden = NetworkServicesEdgeCacheOriginRetryConditions._(
    TfArgLiteral('FORBIDDEN'),
  );

  static const List<NetworkServicesEdgeCacheOriginRetryConditions> values = [
    connectFailure,
    http5xx,
    gatewayError,
    retriable4xx,
    notFound,
    forbidden,
  ];
}

/// Typed helper for the `aws_v4_authentication` block of
/// `google_network_services_edge_cache_origin` (derived from provider schema).
@immutable
final class NetworkServicesEdgeCacheOriginAwsV4Authentication {
  const NetworkServicesEdgeCacheOriginAwsV4Authentication({
    required this.accessKeyId,
    required this.originRegion,
    required this.secretAccessKeyVersion,
  });

  final TfArg<String> accessKeyId;

  final TfArg<String> originRegion;

  final RefTo<GoogleSecretManagerSecretVersion> secretAccessKeyVersion;

  @internal
  Map<String, Object?> encode() => {
    'access_key_id': accessKeyId.toTfJson(),
    'origin_region': originRegion.toTfJson(),
    'secret_access_key_version': secretAccessKeyVersion
        .encodeAs('id')
        .toTfJson(),
  };
}

/// Typed helper for the `flex_shielding` block of
/// `google_network_services_edge_cache_origin` (derived from provider schema).
@immutable
final class NetworkServicesEdgeCacheOriginFlexShielding {
  const NetworkServicesEdgeCacheOriginFlexShielding({
    this.flexShieldingRegions,
  });

  final TfArg<List<String>>? flexShieldingRegions;

  @internal
  Map<String, Object?> encode() => {
    'flex_shielding_regions': ?flexShieldingRegions?.toTfJson(),
  };
}

/// Typed helper for the `origin_override_action` block of
/// `google_network_services_edge_cache_origin` (derived from provider schema).
@immutable
final class NetworkServicesEdgeCacheOriginOverrideAction {
  const NetworkServicesEdgeCacheOriginOverrideAction({
    this.headerAction,
    this.urlRewrite,
  });

  final NetworkServicesEdgeCacheOriginHeaderAction? headerAction;

  final NetworkServicesEdgeCacheOriginUrlRewrite? urlRewrite;

  @internal
  Map<String, Object?> encode() => {
    'header_action': ?headerAction?.encode(),
    'url_rewrite': ?urlRewrite?.encode(),
  };
}

/// Typed helper for the `origin_override_action.header_action` block of
/// `google_network_services_edge_cache_origin` (derived from provider schema).
@immutable
final class NetworkServicesEdgeCacheOriginHeaderAction {
  const NetworkServicesEdgeCacheOriginHeaderAction({this.requestHeadersToAdd});

  final List<NetworkServicesEdgeCacheOriginRequestHeadersToAdd>?
  requestHeadersToAdd;

  @internal
  Map<String, Object?> encode() => {
    if (requestHeadersToAdd != null)
      'request_headers_to_add': [
        for (final e in requestHeadersToAdd!) e.encode(),
      ],
  };
}

/// Typed helper for the `origin_override_action.header_action.request_headers_to_add` block of
/// `google_network_services_edge_cache_origin` (derived from provider schema).
@immutable
final class NetworkServicesEdgeCacheOriginRequestHeadersToAdd {
  const NetworkServicesEdgeCacheOriginRequestHeadersToAdd({
    required this.headerName,
    required this.headerValue,
    this.replace,
  });

  final TfArg<String> headerName;

  final TfArg<String> headerValue;

  final TfArg<bool>? replace;

  @internal
  Map<String, Object?> encode() => {
    'header_name': headerName.toTfJson(),
    'header_value': headerValue.toTfJson(),
    'replace': ?replace?.toTfJson(),
  };
}

/// Typed helper for the `origin_override_action.url_rewrite` block of
/// `google_network_services_edge_cache_origin` (derived from provider schema).
@immutable
final class NetworkServicesEdgeCacheOriginUrlRewrite {
  const NetworkServicesEdgeCacheOriginUrlRewrite({this.hostRewrite});

  final TfArg<String>? hostRewrite;

  @internal
  Map<String, Object?> encode() => {'host_rewrite': ?hostRewrite?.toTfJson()};
}

/// Typed helper for the `origin_redirect` block of
/// `google_network_services_edge_cache_origin` (derived from provider schema).
@immutable
final class NetworkServicesEdgeCacheOriginRedirect {
  const NetworkServicesEdgeCacheOriginRedirect({this.redirectConditions});

  final List<NetworkServicesEdgeCacheOriginRedirectConditions>?
  redirectConditions;

  @internal
  Map<String, Object?> encode() => {
    'redirect_conditions': ?redirectConditions?.toTfJson(),
  };
}

/// `redirect_conditions` — derived from the provider schema description.
extension type const NetworkServicesEdgeCacheOriginRedirectConditions._(
  TfArg<String> _
)
    implements TfArg<String> {
  NetworkServicesEdgeCacheOriginRedirectConditions.variable(String name)
    : this._(TfArg.variable(name));
  NetworkServicesEdgeCacheOriginRedirectConditions.expression(String template)
    : this._(TfArg.expression(template));
  const NetworkServicesEdgeCacheOriginRedirectConditions.arg(TfArg<String> arg)
    : this._(arg);
  NetworkServicesEdgeCacheOriginRedirectConditions.allOf(
    TfArg<List<String>> whole,
  ) : this._(TfArgAll(whole));

  static const movedPermanently =
      NetworkServicesEdgeCacheOriginRedirectConditions._(
        TfArgLiteral('MOVED_PERMANENTLY'),
      );
  static const found = NetworkServicesEdgeCacheOriginRedirectConditions._(
    TfArgLiteral('FOUND'),
  );
  static const seeOther = NetworkServicesEdgeCacheOriginRedirectConditions._(
    TfArgLiteral('SEE_OTHER'),
  );
  static const temporaryRedirect =
      NetworkServicesEdgeCacheOriginRedirectConditions._(
        TfArgLiteral('TEMPORARY_REDIRECT'),
      );
  static const permanentRedirect =
      NetworkServicesEdgeCacheOriginRedirectConditions._(
        TfArgLiteral('PERMANENT_REDIRECT'),
      );

  static const List<NetworkServicesEdgeCacheOriginRedirectConditions> values = [
    movedPermanently,
    found,
    seeOther,
    temporaryRedirect,
    permanentRedirect,
  ];
}

/// Typed helper for the `timeout` block of
/// `google_network_services_edge_cache_origin` (derived from provider schema).
@immutable
final class NetworkServicesEdgeCacheOriginTimeout {
  const NetworkServicesEdgeCacheOriginTimeout({
    this.connectTimeout,
    this.maxAttemptsTimeout,
    this.readTimeout,
    this.responseTimeout,
  });

  final TfArg<String>? connectTimeout;

  final TfArg<String>? maxAttemptsTimeout;

  final TfArg<String>? readTimeout;

  final TfArg<String>? responseTimeout;

  @internal
  Map<String, Object?> encode() => {
    'connect_timeout': ?connectTimeout?.toTfJson(),
    'max_attempts_timeout': ?maxAttemptsTimeout?.toTfJson(),
    'read_timeout': ?readTimeout?.toTfJson(),
    'response_timeout': ?responseTimeout?.toTfJson(),
  };
}

/// Factory wrapper for `google_network_services_edge_cache_origin`.
///
/// EdgeCacheOrigin represents a HTTP-reachable backend for an EdgeCacheService.
///
/// Media CDN **Edge Cache origin** — origin host that Edge Cache services
/// fetch from (cache fill / miss path).
///
/// **Cost / apply:** gcp-cost: Networking `E505-1604-58F8` Media CDN Capacity
/// Reservation per Tbps North America SKU `7393-8C37-77E1` **$20,000/mo**
/// (plus Edge Cache Data Transfer North America `E2B8-D4FA-6E05`
/// **$0.02/GiBy**). billing-behavior: origins define the Media CDN fill path;
/// traffic and optional capacity reservations in this family bill heavily.
/// **Never** wire into apply-smoke.
///
/// Enable `networkservices.googleapis.com` before apply. [originAddress] is
/// required.
final class GoogleNetworkServicesEdgeCacheOrigin extends Resource {
  GoogleNetworkServicesEdgeCacheOrigin(
    super.localName, {
    required TfArg<String> name,
    required TfArg<String> originAddress,
    TfArg<String>? description,
    NetworkServicesEdgeCacheOriginProtocol? protocol,
    TfArg<num>? port,
    TfArg<num>? maxAttempts,
    List<NetworkServicesEdgeCacheOriginRetryConditions>? retryConditions,
    RefTo<GoogleNetworkServicesEdgeCacheOrigin>? failoverOrigin,
    NetworkServicesEdgeCacheOriginTimeout? timeout,
    NetworkServicesEdgeCacheOriginAwsV4Authentication? awsV4Authentication,
    NetworkServicesEdgeCacheOriginFlexShielding? flexShielding,
    NetworkServicesEdgeCacheOriginOverrideAction? originOverrideAction,
    NetworkServicesEdgeCacheOriginRedirect? originRedirect,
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
           'origin_address': originAddress,
           'description': ?description,
           'protocol': ?protocol,
           'port': ?port,
           'max_attempts': ?maxAttempts,
           'retry_conditions': ?retryConditions?.encode(),
           'failover_origin': ?failoverOrigin?.encodeAs('id'),
           if (timeout != null) 'timeout': TfArg.literal(timeout.encode()),
           if (awsV4Authentication != null)
             'aws_v4_authentication': TfArg.literal(
               awsV4Authentication.encode(),
             ),
           if (flexShielding != null)
             'flex_shielding': TfArg.literal(flexShielding.encode()),
           if (originOverrideAction != null)
             'origin_override_action': TfArg.literal(
               originOverrideAction.encode(),
             ),
           if (originRedirect != null)
             'origin_redirect': TfArg.literal(originRedirect.encode()),
           'labels': ?labels,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_network_services_edge_cache_origin';

  @override
  Set<String> get sensitiveFields =>
      _googleNetworkServicesEdgeCacheOriginSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleNetworkServicesEdgeCacheOrigin>`.
  RefTo<GoogleNetworkServicesEdgeCacheOrigin> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `failover_origin` attribute.
  TfRef<String> get failoverOrigin =>
      TfRef.attribute<String>(this, 'failover_origin');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `max_attempts` attribute.
  TfRef<num> get maxAttempts => TfRef.attribute<num>(this, 'max_attempts');

  /// Reference to `origin_address` attribute.
  TfRef<String> get originAddress =>
      TfRef.attribute<String>(this, 'origin_address');

  /// Reference to `port` attribute.
  TfRef<num> get port => TfRef.attribute<num>(this, 'port');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `protocol` attribute.
  TfRef<String> get protocol => TfRef.attribute<String>(this, 'protocol');

  /// Reference to `retry_conditions` attribute.
  TfRef<List<String>> get retryConditions =>
      TfRef.attribute<List<String>>(this, 'retry_conditions');
}
