// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../iam/aws_iam_openid_connect_provider.dart';

/// Sensitive field paths for `aws_iam_openid_connect_provider`.
const Set<String> _awsIamOpenidConnectProviderSensitive = <String>{};

/// Exactly one of `arn`, `url` on `data.aws_iam_openid_connect_provider`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.arn(...)`.
sealed class DataIamOpenidConnectProviderLookup {
  const DataIamOpenidConnectProviderLookup();

  /// Sets `arn`.
  const factory DataIamOpenidConnectProviderLookup.arn(TfArg<String> arn) =
      DataIamOpenidConnectProviderLookupArn;

  /// Sets `url`.
  const factory DataIamOpenidConnectProviderLookup.url(TfArg<String> url) =
      DataIamOpenidConnectProviderLookupUrl;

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

/// The [DataIamOpenidConnectProviderLookup.arn] choice: sets `arn`.
final class DataIamOpenidConnectProviderLookupArn
    extends DataIamOpenidConnectProviderLookup {
  const DataIamOpenidConnectProviderLookupArn(this.arn);

  final TfArg<String> arn;

  @internal
  @override
  String get blockKey => 'arn';

  @internal
  @override
  Map<String, Object?> encode() => {'arn': arn.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'arn': arn};
}

/// The [DataIamOpenidConnectProviderLookup.url] choice: sets `url`.
final class DataIamOpenidConnectProviderLookupUrl
    extends DataIamOpenidConnectProviderLookup {
  const DataIamOpenidConnectProviderLookupUrl(this.url);

  final TfArg<String> url;

  @internal
  @override
  String get blockKey => 'url';

  @internal
  @override
  Map<String, Object?> encode() => {'url': url.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'url': url};
}

/// Factory wrapper for `aws_iam_openid_connect_provider`.
final class DataAwsIamOpenidConnectProvider extends Data {
  DataAwsIamOpenidConnectProvider(
    super.localName, {
    required DataIamOpenidConnectProviderLookup lookup,
    TfArg<Map<String, String>>? tags,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {...lookup.argMap, 'tags': ?tags});

  static const String tfType = 'aws_iam_openid_connect_provider';

  @override
  Set<String> get sensitiveFields => _awsIamOpenidConnectProviderSensitive;

  /// A reference to the `aws_iam_openid_connect_provider` this data source reads, for
  /// arguments typed `RefTo<AwsIamOpenidConnectProvider>`.
  RefTo<AwsIamOpenidConnectProvider> get ref =>
      refAs<AwsIamOpenidConnectProvider>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `client_id_list` attribute.
  TfRef<List<String>> get clientIdList =>
      TfRef.attribute<List<String>>(this, 'client_id_list');

  /// Reference to `thumbprint_list` attribute.
  TfRef<List<String>> get thumbprintList =>
      TfRef.attribute<List<String>>(this, 'thumbprint_list');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `url` attribute.
  TfRef<String> get url => TfRef.attribute<String>(this, 'url');
}
