// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../lightsail/aws_lightsail_certificate.dart'
    show AwsLightsailCertificate;

/// Sensitive field paths for `aws_lightsail_distribution`.
const Set<String> _awsLightsailDistributionSensitive = <String>{};

/// Lightsail Distribution Ip Address enum for `ip_address_type`.
extension type const LightsailDistributionIpAddressType._(TfArg<String> _)
    implements TfArg<String> {
  LightsailDistributionIpAddressType.variable(String name)
    : this._(TfArg.variable(name));
  LightsailDistributionIpAddressType.expression(String template)
    : this._(TfArg.expression(template));
  const LightsailDistributionIpAddressType.arg(TfArg<String> arg) : this._(arg);

  static const dualstack = LightsailDistributionIpAddressType._(
    TfArgLiteral('dualstack'),
  );
  static const ipv4 = LightsailDistributionIpAddressType._(
    TfArgLiteral('ipv4'),
  );
  static const ipv6 = LightsailDistributionIpAddressType._(
    TfArgLiteral('ipv6'),
  );

  static const List<LightsailDistributionIpAddressType> values = [
    dualstack,
    ipv4,
    ipv6,
  ];
}

/// Typed helper for the `cache_behavior` block of
/// `aws_lightsail_distribution` (derived from provider schema).
@immutable
final class LightsailDistributionCacheBehavior {
  const LightsailDistributionCacheBehavior({
    required this.behavior,
    required this.path,
  });

  final LightsailDistributionBehavior behavior;

  final TfArg<String> path;

  @internal
  Map<String, Object?> encode() => {
    'behavior': behavior.toTfJson(),
    'path': path.toTfJson(),
  };
}

/// `behavior` — derived from the provider schema description.
extension type const LightsailDistributionBehavior._(TfArg<String> _)
    implements TfArg<String> {
  LightsailDistributionBehavior.variable(String name)
    : this._(TfArg.variable(name));
  LightsailDistributionBehavior.expression(String template)
    : this._(TfArg.expression(template));
  const LightsailDistributionBehavior.arg(TfArg<String> arg) : this._(arg);

  static const dontCache = LightsailDistributionBehavior._(
    TfArgLiteral('dont-cache'),
  );
  static const cache = LightsailDistributionBehavior._(TfArgLiteral('cache'));

  static const List<LightsailDistributionBehavior> values = [dontCache, cache];
}

/// Typed helper for the `cache_behavior_settings` block of
/// `aws_lightsail_distribution` (derived from provider schema).
@immutable
final class LightsailDistributionCacheBehaviorSettings {
  const LightsailDistributionCacheBehaviorSettings({
    this.allowedHttpMethods,
    this.cachedHttpMethods,
    this.defaultTtl,
    this.maximumTtl,
    this.minimumTtl,
    this.forwardedCookies,
    this.forwardedHeaders,
    this.forwardedQueryStrings,
  });

  final TfArg<String>? allowedHttpMethods;

  final TfArg<String>? cachedHttpMethods;

  final TfArg<num>? defaultTtl;

  final TfArg<num>? maximumTtl;

  final TfArg<num>? minimumTtl;

  final LightsailDistributionForwardedCookies? forwardedCookies;

  final LightsailDistributionForwardedHeaders? forwardedHeaders;

  final LightsailDistributionForwardedQueryStrings? forwardedQueryStrings;

  @internal
  Map<String, Object?> encode() => {
    'allowed_http_methods': ?allowedHttpMethods?.toTfJson(),
    'cached_http_methods': ?cachedHttpMethods?.toTfJson(),
    'default_ttl': ?defaultTtl?.toTfJson(),
    'maximum_ttl': ?maximumTtl?.toTfJson(),
    'minimum_ttl': ?minimumTtl?.toTfJson(),
    'forwarded_cookies': ?forwardedCookies?.encode(),
    'forwarded_headers': ?forwardedHeaders?.encode(),
    'forwarded_query_strings': ?forwardedQueryStrings?.encode(),
  };
}

/// Typed helper for the `cache_behavior_settings.forwarded_cookies` block of
/// `aws_lightsail_distribution` (derived from provider schema).
@immutable
final class LightsailDistributionForwardedCookies {
  const LightsailDistributionForwardedCookies({
    this.cookiesAllowList,
    this.option,
  });

  final TfArg<List<String>>? cookiesAllowList;

  final LightsailDistributionForwardedCookiesOption? option;

  @internal
  Map<String, Object?> encode() => {
    'cookies_allow_list': ?cookiesAllowList?.toTfJson(),
    'option': ?option?.toTfJson(),
  };
}

/// `option` — derived from the provider schema description.
extension type const LightsailDistributionForwardedCookiesOption._(
  TfArg<String> _
)
    implements TfArg<String> {
  LightsailDistributionForwardedCookiesOption.variable(String name)
    : this._(TfArg.variable(name));
  LightsailDistributionForwardedCookiesOption.expression(String template)
    : this._(TfArg.expression(template));
  const LightsailDistributionForwardedCookiesOption.arg(TfArg<String> arg)
    : this._(arg);

  static const none = LightsailDistributionForwardedCookiesOption._(
    TfArgLiteral('none'),
  );
  static const allowList = LightsailDistributionForwardedCookiesOption._(
    TfArgLiteral('allow-list'),
  );
  static const all = LightsailDistributionForwardedCookiesOption._(
    TfArgLiteral('all'),
  );

  static const List<LightsailDistributionForwardedCookiesOption> values = [
    none,
    allowList,
    all,
  ];
}

/// Typed helper for the `cache_behavior_settings.forwarded_headers` block of
/// `aws_lightsail_distribution` (derived from provider schema).
@immutable
final class LightsailDistributionForwardedHeaders {
  const LightsailDistributionForwardedHeaders({
    this.headersAllowList,
    this.option,
  });

  final List<LightsailDistributionHeadersAllowList>? headersAllowList;

  final LightsailDistributionForwardedHeadersOption? option;

  @internal
  Map<String, Object?> encode() => {
    'headers_allow_list': ?headersAllowList?.toTfJson(),
    'option': ?option?.toTfJson(),
  };
}

/// `headers_allow_list` — derived from the provider schema description.
extension type const LightsailDistributionHeadersAllowList._(TfArg<String> _)
    implements TfArg<String> {
  LightsailDistributionHeadersAllowList.variable(String name)
    : this._(TfArg.variable(name));
  LightsailDistributionHeadersAllowList.expression(String template)
    : this._(TfArg.expression(template));
  const LightsailDistributionHeadersAllowList.arg(TfArg<String> arg)
    : this._(arg);
  LightsailDistributionHeadersAllowList.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const accept = LightsailDistributionHeadersAllowList._(
    TfArgLiteral('Accept'),
  );
  static const acceptCharset = LightsailDistributionHeadersAllowList._(
    TfArgLiteral('Accept-Charset'),
  );
  static const acceptDatetime = LightsailDistributionHeadersAllowList._(
    TfArgLiteral('Accept-Datetime'),
  );
  static const acceptEncoding = LightsailDistributionHeadersAllowList._(
    TfArgLiteral('Accept-Encoding'),
  );
  static const acceptLanguage = LightsailDistributionHeadersAllowList._(
    TfArgLiteral('Accept-Language'),
  );
  static const authorization = LightsailDistributionHeadersAllowList._(
    TfArgLiteral('Authorization'),
  );
  static const cloudFrontForwardedProto =
      LightsailDistributionHeadersAllowList._(
        TfArgLiteral('CloudFront-Forwarded-Proto'),
      );
  static const cloudFrontIsDesktopViewer =
      LightsailDistributionHeadersAllowList._(
        TfArgLiteral('CloudFront-Is-Desktop-Viewer'),
      );
  static const cloudFrontIsMobileViewer =
      LightsailDistributionHeadersAllowList._(
        TfArgLiteral('CloudFront-Is-Mobile-Viewer'),
      );
  static const cloudFrontIsSmartTvViewer =
      LightsailDistributionHeadersAllowList._(
        TfArgLiteral('CloudFront-Is-SmartTV-Viewer'),
      );
  static const cloudFrontIsTabletViewer =
      LightsailDistributionHeadersAllowList._(
        TfArgLiteral('CloudFront-Is-Tablet-Viewer'),
      );
  static const cloudFrontViewerCountry =
      LightsailDistributionHeadersAllowList._(
        TfArgLiteral('CloudFront-Viewer-Country'),
      );
  static const host = LightsailDistributionHeadersAllowList._(
    TfArgLiteral('Host'),
  );
  static const origin = LightsailDistributionHeadersAllowList._(
    TfArgLiteral('Origin'),
  );
  static const referer = LightsailDistributionHeadersAllowList._(
    TfArgLiteral('Referer'),
  );

  static const List<LightsailDistributionHeadersAllowList> values = [
    accept,
    acceptCharset,
    acceptDatetime,
    acceptEncoding,
    acceptLanguage,
    authorization,
    cloudFrontForwardedProto,
    cloudFrontIsDesktopViewer,
    cloudFrontIsMobileViewer,
    cloudFrontIsSmartTvViewer,
    cloudFrontIsTabletViewer,
    cloudFrontViewerCountry,
    host,
    origin,
    referer,
  ];
}

/// `option` — derived from the provider schema description.
extension type const LightsailDistributionForwardedHeadersOption._(
  TfArg<String> _
)
    implements TfArg<String> {
  LightsailDistributionForwardedHeadersOption.variable(String name)
    : this._(TfArg.variable(name));
  LightsailDistributionForwardedHeadersOption.expression(String template)
    : this._(TfArg.expression(template));
  const LightsailDistributionForwardedHeadersOption.arg(TfArg<String> arg)
    : this._(arg);

  static const defaultCase = LightsailDistributionForwardedHeadersOption._(
    TfArgLiteral('default'),
  );
  static const allowList = LightsailDistributionForwardedHeadersOption._(
    TfArgLiteral('allow-list'),
  );
  static const all = LightsailDistributionForwardedHeadersOption._(
    TfArgLiteral('all'),
  );

  static const List<LightsailDistributionForwardedHeadersOption> values = [
    defaultCase,
    allowList,
    all,
  ];
}

/// Typed helper for the `cache_behavior_settings.forwarded_query_strings` block of
/// `aws_lightsail_distribution` (derived from provider schema).
@immutable
final class LightsailDistributionForwardedQueryStrings {
  const LightsailDistributionForwardedQueryStrings({
    this.option,
    this.queryStringsAllowedList,
  });

  final TfArg<bool>? option;

  final TfArg<List<String>>? queryStringsAllowedList;

  @internal
  Map<String, Object?> encode() => {
    'option': ?option?.toTfJson(),
    'query_strings_allowed_list': ?queryStringsAllowedList?.toTfJson(),
  };
}

/// Typed helper for the `default_cache_behavior` block of
/// `aws_lightsail_distribution` (derived from provider schema).
@immutable
final class LightsailDistributionDefaultCacheBehavior {
  const LightsailDistributionDefaultCacheBehavior({required this.behavior});

  final LightsailDistributionBehavior behavior;

  @internal
  Map<String, Object?> encode() => {'behavior': behavior.toTfJson()};
}

/// Typed helper for the `origin` block of
/// `aws_lightsail_distribution` (derived from provider schema).
@immutable
final class LightsailDistributionOrigin {
  const LightsailDistributionOrigin({
    required this.name,
    this.protocolPolicy,
    required this.regionName,
  });

  final TfArg<String> name;

  final LightsailDistributionProtocolPolicy? protocolPolicy;

  final TfArg<String> regionName;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'protocol_policy': ?protocolPolicy?.toTfJson(),
    'region_name': regionName.toTfJson(),
  };
}

/// `protocol_policy` — derived from the provider schema description.
extension type const LightsailDistributionProtocolPolicy._(TfArg<String> _)
    implements TfArg<String> {
  LightsailDistributionProtocolPolicy.variable(String name)
    : this._(TfArg.variable(name));
  LightsailDistributionProtocolPolicy.expression(String template)
    : this._(TfArg.expression(template));
  const LightsailDistributionProtocolPolicy.arg(TfArg<String> arg)
    : this._(arg);

  static const httpOnly = LightsailDistributionProtocolPolicy._(
    TfArgLiteral('http-only'),
  );
  static const httpsOnly = LightsailDistributionProtocolPolicy._(
    TfArgLiteral('https-only'),
  );

  static const List<LightsailDistributionProtocolPolicy> values = [
    httpOnly,
    httpsOnly,
  ];
}

/// Factory wrapper for `aws_lightsail_distribution`.
final class AwsLightsailDistribution extends Resource {
  AwsLightsailDistribution(
    super.localName, {
    required TfArg<String> bundleId,
    RefTo<AwsLightsailCertificate>? certificateName,
    LightsailDistributionIpAddressType? ipAddressType,
    TfArg<bool>? isEnabled,
    required TfArg<String> name,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    List<LightsailDistributionCacheBehavior>? cacheBehavior,
    LightsailDistributionCacheBehaviorSettings? cacheBehaviorSettings,
    required LightsailDistributionDefaultCacheBehavior defaultCacheBehavior,
    required LightsailDistributionOrigin origin,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'bundle_id': bundleId,
           'certificate_name': ?certificateName?.encodeAs('name'),
           'ip_address_type': ?ipAddressType,
           'is_enabled': ?isEnabled,
           'name': name,
           'region': ?region,
           'tags': ?tags,
           if (cacheBehavior != null)
             'cache_behavior': TfArg.literal([
               for (final e in cacheBehavior) e.encode(),
             ]),
           if (cacheBehaviorSettings != null)
             'cache_behavior_settings': TfArg.literal(
               cacheBehaviorSettings.encode(),
             ),
           'default_cache_behavior': TfArg.literal(
             defaultCacheBehavior.encode(),
           ),
           'origin': TfArg.literal(origin.encode()),
         },
       );

  static const String tfType = 'aws_lightsail_distribution';

  @override
  Set<String> get sensitiveFields => _awsLightsailDistributionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsLightsailDistribution>`.
  RefTo<AwsLightsailDistribution> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `alternative_domain_names` attribute.
  TfRef<List<String>> get alternativeDomainNames =>
      TfRef.attribute<List<String>>(this, 'alternative_domain_names');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `domain_name` attribute.
  TfRef<String> get domainName => TfRef.attribute<String>(this, 'domain_name');

  /// Reference to `location` attribute.
  TfRef<List<Map<String, Object?>>> get location =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'location');

  /// Reference to `origin_public_dns` attribute.
  TfRef<String> get originPublicDns =>
      TfRef.attribute<String>(this, 'origin_public_dns');

  /// Reference to `resource_type` attribute.
  TfRef<String> get resourceType =>
      TfRef.attribute<String>(this, 'resource_type');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `support_code` attribute.
  TfRef<String> get supportCode =>
      TfRef.attribute<String>(this, 'support_code');

  /// Reference to `bundle_id` attribute.
  TfRef<String> get bundleId => TfRef.attribute<String>(this, 'bundle_id');

  /// Reference to `certificate_name` attribute.
  TfRef<String> get certificateName =>
      TfRef.attribute<String>(this, 'certificate_name');

  /// Reference to `ip_address_type` attribute.
  TfRef<String> get ipAddressType =>
      TfRef.attribute<String>(this, 'ip_address_type');

  /// Reference to `is_enabled` attribute.
  TfRef<bool> get isEnabled => TfRef.attribute<bool>(this, 'is_enabled');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
