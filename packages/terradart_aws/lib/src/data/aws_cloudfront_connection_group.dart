// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../cloudfront/aws_cloudfront_connection_group.dart';

/// Sensitive field paths for `aws_cloudfront_connection_group`.
const Set<String> _awsCloudfrontConnectionGroupSensitive = <String>{};

/// Exactly one of `id`, `routing_endpoint` on `data.aws_cloudfront_connection_group`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.id(...)`.
sealed class DataCloudfrontConnectionGroupLookup {
  const DataCloudfrontConnectionGroupLookup();

  /// Sets `id`.
  const factory DataCloudfrontConnectionGroupLookup.id(TfArg<String> id) =
      DataCloudfrontConnectionGroupLookupId;

  /// Sets `routing_endpoint`.
  const factory DataCloudfrontConnectionGroupLookup.routingEndpoint(
    TfArg<String> routingEndpoint,
  ) = DataCloudfrontConnectionGroupLookupRoutingEndpoint;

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

/// The [DataCloudfrontConnectionGroupLookup.id] choice: sets `id`.
final class DataCloudfrontConnectionGroupLookupId
    extends DataCloudfrontConnectionGroupLookup {
  const DataCloudfrontConnectionGroupLookupId(this.id);

  final TfArg<String> id;

  @internal
  @override
  String get blockKey => 'id';

  @internal
  @override
  Map<String, Object?> encode() => {'id': id.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'id': id};
}

/// The [DataCloudfrontConnectionGroupLookup.routingEndpoint] choice: sets `routing_endpoint`.
final class DataCloudfrontConnectionGroupLookupRoutingEndpoint
    extends DataCloudfrontConnectionGroupLookup {
  const DataCloudfrontConnectionGroupLookupRoutingEndpoint(
    this.routingEndpoint,
  );

  final TfArg<String> routingEndpoint;

  @internal
  @override
  String get blockKey => 'routing_endpoint';

  @internal
  @override
  Map<String, Object?> encode() => {
    'routing_endpoint': routingEndpoint.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'routing_endpoint': routingEndpoint,
  };
}

/// Factory wrapper for `aws_cloudfront_connection_group`.
final class DataAwsCloudfrontConnectionGroup extends Data {
  DataAwsCloudfrontConnectionGroup(
    super.localName, {
    required DataCloudfrontConnectionGroupLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {...lookup.argMap});

  static const String tfType = 'aws_cloudfront_connection_group';

  @override
  Set<String> get sensitiveFields => _awsCloudfrontConnectionGroupSensitive;

  /// A reference to the `aws_cloudfront_connection_group` this data source reads, for
  /// arguments typed `RefTo<AwsCloudfrontConnectionGroup>`.
  RefTo<AwsCloudfrontConnectionGroup> get ref =>
      refAs<AwsCloudfrontConnectionGroup>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `anycast_ip_list_id` attribute.
  TfRef<String> get anycastIpListId =>
      TfRef.attribute<String>(this, 'anycast_ip_list_id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `ipv6_enabled` attribute.
  TfRef<bool> get ipv6Enabled => TfRef.attribute<bool>(this, 'ipv6_enabled');

  /// Reference to `is_default` attribute.
  TfRef<bool> get isDefault => TfRef.attribute<bool>(this, 'is_default');

  /// Reference to `last_modified_time` attribute.
  TfRef<String> get lastModifiedTime =>
      TfRef.attribute<String>(this, 'last_modified_time');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `routing_endpoint` attribute.
  TfRef<String> get routingEndpoint =>
      TfRef.attribute<String>(this, 'routing_endpoint');
}
