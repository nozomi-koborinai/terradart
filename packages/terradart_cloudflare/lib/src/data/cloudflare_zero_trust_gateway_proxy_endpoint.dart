// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';
import '../zero_trust/cloudflare_zero_trust_gateway_proxy_endpoint.dart';
import '../account/cloudflare_account.dart' show CloudflareAccount;

/// Sensitive field paths for `cloudflare_zero_trust_gateway_proxy_endpoint`.
const Set<String> _cloudflareZeroTrustGatewayProxyEndpointSensitive =
    <String>{};

/// Typed helper for the `filter` block of
/// `cloudflare_zero_trust_gateway_proxy_endpoint` (derived from provider schema).
@immutable
final class DataZeroTrustGatewayProxyEndpointFilter {
  const DataZeroTrustGatewayProxyEndpointFilter({
    this.direction,
    this.filter,
    this.orderBy,
    this.search,
  });

  final DataZeroTrustGatewayProxyEndpointDirection? direction;

  final TfArg<List<String>>? filter;

  final DataZeroTrustGatewayProxyEndpointOrderBy? orderBy;

  final TfArg<String>? search;

  @internal
  Map<String, Object?> encode() => {
    'direction': ?direction?.toTfJson(),
    'filter': ?filter?.toTfJson(),
    'order_by': ?orderBy?.toTfJson(),
    'search': ?search?.toTfJson(),
  };
}

/// `direction` — derived from the provider schema description.
extension type const DataZeroTrustGatewayProxyEndpointDirection._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataZeroTrustGatewayProxyEndpointDirection.variable(String name)
    : this._(TfArg.variable(name));
  DataZeroTrustGatewayProxyEndpointDirection.expression(String template)
    : this._(TfArg.expression(template));
  const DataZeroTrustGatewayProxyEndpointDirection.arg(TfArg<String> arg)
    : this._(arg);

  static const asc = DataZeroTrustGatewayProxyEndpointDirection._(
    TfArgLiteral('asc'),
  );
  static const desc = DataZeroTrustGatewayProxyEndpointDirection._(
    TfArgLiteral('desc'),
  );

  static const List<DataZeroTrustGatewayProxyEndpointDirection> values = [
    asc,
    desc,
  ];
}

/// `order_by` — derived from the provider schema description.
extension type const DataZeroTrustGatewayProxyEndpointOrderBy._(TfArg<String> _)
    implements TfArg<String> {
  DataZeroTrustGatewayProxyEndpointOrderBy.variable(String name)
    : this._(TfArg.variable(name));
  DataZeroTrustGatewayProxyEndpointOrderBy.expression(String template)
    : this._(TfArg.expression(template));
  const DataZeroTrustGatewayProxyEndpointOrderBy.arg(TfArg<String> arg)
    : this._(arg);

  static const name = DataZeroTrustGatewayProxyEndpointOrderBy._(
    TfArgLiteral('name'),
  );
  static const createdAt = DataZeroTrustGatewayProxyEndpointOrderBy._(
    TfArgLiteral('created_at'),
  );
  static const updatedAt = DataZeroTrustGatewayProxyEndpointOrderBy._(
    TfArgLiteral('updated_at'),
  );

  static const List<DataZeroTrustGatewayProxyEndpointOrderBy> values = [
    name,
    createdAt,
    updatedAt,
  ];
}

/// Factory wrapper for `cloudflare_zero_trust_gateway_proxy_endpoint`.
///
/// Accepted Permissions
///
/// - `Zero Trust Read` - `Zero Trust Write`
final class DataCloudflareZeroTrustGatewayProxyEndpoint extends Data {
  static const String tfType = 'cloudflare_zero_trust_gateway_proxy_endpoint';

  DataCloudflareZeroTrustGatewayProxyEndpoint(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    TfArg<String>? proxyEndpointId,
    DataZeroTrustGatewayProxyEndpointFilter? filter,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': ?accountId?.encodeAs('id'),
           'proxy_endpoint_id': ?proxyEndpointId,
           if (filter != null) 'filter': TfArg.literal(filter.encode()),
         },
       );

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustGatewayProxyEndpointSensitive;

  /// A reference to the `cloudflare_zero_trust_gateway_proxy_endpoint` this data source reads, for
  /// arguments typed `RefTo<CloudflareZeroTrustGatewayProxyEndpoint>`.
  RefTo<CloudflareZeroTrustGatewayProxyEndpoint> get ref =>
      RefTo.read(this); // ignore: invalid_use_of_internal_member

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `kind` attribute.
  TfRef<String> get kindAttr => TfRef.attribute<String>(this, 'kind');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `ips` attribute.
  TfRef<List<String>> get ips => TfRef.attribute<List<String>>(this, 'ips');

  /// Reference to `subdomain` attribute.
  TfRef<String> get subdomain => TfRef.attribute<String>(this, 'subdomain');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `proxy_endpoint_id` attribute.
  TfRef<String> get proxyEndpointId =>
      TfRef.attribute<String>(this, 'proxy_endpoint_id');
}
