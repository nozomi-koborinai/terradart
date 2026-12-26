// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../cloudfront/aws_cloudfront_origin_request_policy.dart';

/// Sensitive field paths for `aws_cloudfront_origin_request_policy`.
const Set<String> _awsCloudfrontOriginRequestPolicySensitive = <String>{};

/// Exactly one of `id`, `name` on `data.aws_cloudfront_origin_request_policy`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.id(...)`.
sealed class DataCloudfrontOriginRequestPolicyLookup {
  const DataCloudfrontOriginRequestPolicyLookup();

  /// Sets `id`.
  const factory DataCloudfrontOriginRequestPolicyLookup.id(TfArg<String> id) =
      DataCloudfrontOriginRequestPolicyLookupId;

  /// Sets `name`.
  const factory DataCloudfrontOriginRequestPolicyLookup.name(
    TfArg<String> name,
  ) = DataCloudfrontOriginRequestPolicyLookupName;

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

/// The [DataCloudfrontOriginRequestPolicyLookup.id] choice: sets `id`.
final class DataCloudfrontOriginRequestPolicyLookupId
    extends DataCloudfrontOriginRequestPolicyLookup {
  const DataCloudfrontOriginRequestPolicyLookupId(this.id);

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

/// The [DataCloudfrontOriginRequestPolicyLookup.name] choice: sets `name`.
final class DataCloudfrontOriginRequestPolicyLookupName
    extends DataCloudfrontOriginRequestPolicyLookup {
  const DataCloudfrontOriginRequestPolicyLookupName(this.name);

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

/// Factory wrapper for `aws_cloudfront_origin_request_policy`.
final class DataAwsCloudfrontOriginRequestPolicy extends Data {
  DataAwsCloudfrontOriginRequestPolicy(
    super.localName, {
    required DataCloudfrontOriginRequestPolicyLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {...lookup.argMap});

  static const String tfType = 'aws_cloudfront_origin_request_policy';

  @override
  Set<String> get sensitiveFields => _awsCloudfrontOriginRequestPolicySensitive;

  /// A reference to the `aws_cloudfront_origin_request_policy` this data source reads, for
  /// arguments typed `RefTo<AwsCloudfrontOriginRequestPolicy>`.
  RefTo<AwsCloudfrontOriginRequestPolicy> get ref =>
      refAs<AwsCloudfrontOriginRequestPolicy>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `comment` attribute.
  TfRef<String> get comment => TfRef.attribute<String>(this, 'comment');

  /// Reference to `cookies_config` attribute.
  TfRef<List<Map<String, Object?>>> get cookiesConfig =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'cookies_config');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `headers_config` attribute.
  TfRef<List<Map<String, Object?>>> get headersConfig =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'headers_config');

  /// Reference to `query_strings_config` attribute.
  TfRef<List<Map<String, Object?>>> get queryStringsConfig =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'query_strings_config');
}
