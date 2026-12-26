// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../cloudfront/aws_cloudfront_cache_policy.dart';

/// Sensitive field paths for `aws_cloudfront_cache_policy`.
const Set<String> _awsCloudfrontCachePolicySensitive = <String>{};

/// Exactly one of `id`, `name` on `data.aws_cloudfront_cache_policy`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.id(...)`.
sealed class DataCloudfrontCachePolicyLookup {
  const DataCloudfrontCachePolicyLookup();

  /// Sets `id`.
  const factory DataCloudfrontCachePolicyLookup.id(TfArg<String> id) =
      DataCloudfrontCachePolicyLookupId;

  /// Sets `name`.
  const factory DataCloudfrontCachePolicyLookup.name(TfArg<String> name) =
      DataCloudfrontCachePolicyLookupName;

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

/// The [DataCloudfrontCachePolicyLookup.id] choice: sets `id`.
final class DataCloudfrontCachePolicyLookupId
    extends DataCloudfrontCachePolicyLookup {
  const DataCloudfrontCachePolicyLookupId(this.id);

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

/// The [DataCloudfrontCachePolicyLookup.name] choice: sets `name`.
final class DataCloudfrontCachePolicyLookupName
    extends DataCloudfrontCachePolicyLookup {
  const DataCloudfrontCachePolicyLookupName(this.name);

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

/// Factory wrapper for `aws_cloudfront_cache_policy`.
final class DataAwsCloudfrontCachePolicy extends Data {
  DataAwsCloudfrontCachePolicy(
    super.localName, {
    required DataCloudfrontCachePolicyLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {...lookup.argMap});

  static const String tfType = 'aws_cloudfront_cache_policy';

  @override
  Set<String> get sensitiveFields => _awsCloudfrontCachePolicySensitive;

  /// A reference to the `aws_cloudfront_cache_policy` this data source reads, for
  /// arguments typed `RefTo<AwsCloudfrontCachePolicy>`.
  RefTo<AwsCloudfrontCachePolicy> get ref => refAs<AwsCloudfrontCachePolicy>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `comment` attribute.
  TfRef<String> get comment => TfRef.attribute<String>(this, 'comment');

  /// Reference to `default_ttl` attribute.
  TfRef<num> get defaultTtl => TfRef.attribute<num>(this, 'default_ttl');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `max_ttl` attribute.
  TfRef<num> get maxTtl => TfRef.attribute<num>(this, 'max_ttl');

  /// Reference to `min_ttl` attribute.
  TfRef<num> get minTtl => TfRef.attribute<num>(this, 'min_ttl');

  /// Reference to `parameters_in_cache_key_and_forwarded_to_origin` attribute.
  TfRef<List<Map<String, Object?>>>
  get parametersInCacheKeyAndForwardedToOrigin =>
      TfRef.attribute<List<Map<String, Object?>>>(
        this,
        'parameters_in_cache_key_and_forwarded_to_origin',
      );
}
