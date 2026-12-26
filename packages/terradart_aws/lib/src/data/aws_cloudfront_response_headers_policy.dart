// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../cloudfront/aws_cloudfront_response_headers_policy.dart';

/// Sensitive field paths for `aws_cloudfront_response_headers_policy`.
const Set<String> _awsCloudfrontResponseHeadersPolicySensitive = <String>{};

/// Exactly one of `id`, `name` on `data.aws_cloudfront_response_headers_policy`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.id(...)`.
sealed class DataCloudfrontResponseHeadersPolicyLookup {
  const DataCloudfrontResponseHeadersPolicyLookup();

  /// Sets `id`.
  const factory DataCloudfrontResponseHeadersPolicyLookup.id(TfArg<String> id) =
      DataCloudfrontResponseHeadersPolicyLookupId;

  /// Sets `name`.
  const factory DataCloudfrontResponseHeadersPolicyLookup.name(
    TfArg<String> name,
  ) = DataCloudfrontResponseHeadersPolicyLookupName;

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

/// The [DataCloudfrontResponseHeadersPolicyLookup.id] choice: sets `id`.
final class DataCloudfrontResponseHeadersPolicyLookupId
    extends DataCloudfrontResponseHeadersPolicyLookup {
  const DataCloudfrontResponseHeadersPolicyLookupId(this.id);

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

/// The [DataCloudfrontResponseHeadersPolicyLookup.name] choice: sets `name`.
final class DataCloudfrontResponseHeadersPolicyLookupName
    extends DataCloudfrontResponseHeadersPolicyLookup {
  const DataCloudfrontResponseHeadersPolicyLookupName(this.name);

  final TfArg<String> name;

  @internal
  @override
  String get blockKey => 'name';

  @internal
  @override
  Map<String, Object?> encode() => {'name': name.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'name': name};
}

/// Factory wrapper for `aws_cloudfront_response_headers_policy`.
final class DataAwsCloudfrontResponseHeadersPolicy extends Data {
  DataAwsCloudfrontResponseHeadersPolicy(
    super.localName, {
    required DataCloudfrontResponseHeadersPolicyLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {...lookup.argMap});

  static const String tfType = 'aws_cloudfront_response_headers_policy';

  @override
  Set<String> get sensitiveFields =>
      _awsCloudfrontResponseHeadersPolicySensitive;

  /// A reference to the `aws_cloudfront_response_headers_policy` this data source reads, for
  /// arguments typed `RefTo<AwsCloudfrontResponseHeadersPolicy>`.
  RefTo<AwsCloudfrontResponseHeadersPolicy> get ref =>
      refAs<AwsCloudfrontResponseHeadersPolicy>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `comment` attribute.
  TfRef<String> get comment => TfRef.attribute<String>(this, 'comment');

  /// Reference to `cors_config` attribute.
  TfRef<List<Map<String, Object?>>> get corsConfig =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'cors_config');

  /// Reference to `custom_headers_config` attribute.
  TfRef<List<Map<String, Object?>>> get customHeadersConfig =>
      TfRef.attribute<List<Map<String, Object?>>>(
        this,
        'custom_headers_config',
      );

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `remove_headers_config` attribute.
  TfRef<List<Map<String, Object?>>> get removeHeadersConfig =>
      TfRef.attribute<List<Map<String, Object?>>>(
        this,
        'remove_headers_config',
      );

  /// Reference to `security_headers_config` attribute.
  TfRef<List<Map<String, Object?>>> get securityHeadersConfig =>
      TfRef.attribute<List<Map<String, Object?>>>(
        this,
        'security_headers_config',
      );

  /// Reference to `server_timing_headers_config` attribute.
  TfRef<List<Map<String, Object?>>> get serverTimingHeadersConfig =>
      TfRef.attribute<List<Map<String, Object?>>>(
        this,
        'server_timing_headers_config',
      );
}
