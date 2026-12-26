// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../s3/aws_s3_bucket.dart' show AwsS3Bucket;

/// Sensitive field paths for `aws_s3_objects`.
const Set<String> _awsS3ObjectsSensitive = <String>{};

/// Data S3 Objects Encoding enum for `encoding_type`.
extension type const DataS3ObjectsEncodingType._(TfArg<String> _)
    implements TfArg<String> {
  DataS3ObjectsEncodingType.variable(String name)
    : this._(TfArg.variable(name));
  DataS3ObjectsEncodingType.expression(String template)
    : this._(TfArg.expression(template));
  const DataS3ObjectsEncodingType.arg(TfArg<String> arg) : this._(arg);

  static const url = DataS3ObjectsEncodingType._(TfArgLiteral('url'));

  static const List<DataS3ObjectsEncodingType> values = [url];
}

/// Data S3 Objects Request enum for `request_payer`.
extension type const DataS3ObjectsRequestPayer._(TfArg<String> _)
    implements TfArg<String> {
  DataS3ObjectsRequestPayer.variable(String name)
    : this._(TfArg.variable(name));
  DataS3ObjectsRequestPayer.expression(String template)
    : this._(TfArg.expression(template));
  const DataS3ObjectsRequestPayer.arg(TfArg<String> arg) : this._(arg);

  static const requester = DataS3ObjectsRequestPayer._(
    TfArgLiteral('requester'),
  );

  static const List<DataS3ObjectsRequestPayer> values = [requester];
}

/// Factory wrapper for `aws_s3_objects`.
final class DataAwsS3Objects extends Data {
  DataAwsS3Objects(
    super.localName, {
    required RefTo<AwsS3Bucket> bucket,
    TfArg<String>? delimiter,
    DataS3ObjectsEncodingType? encodingType,
    TfArg<bool>? fetchOwner,
    TfArg<num>? maxKeys,
    TfArg<String>? prefix,
    TfArg<String>? region,
    DataS3ObjectsRequestPayer? requestPayer,
    TfArg<String>? startAfter,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'bucket': bucket.encodeAs('id'),
           'delimiter': ?delimiter,
           'encoding_type': ?encodingType,
           'fetch_owner': ?fetchOwner,
           'max_keys': ?maxKeys,
           'prefix': ?prefix,
           'region': ?region,
           'request_payer': ?requestPayer,
           'start_after': ?startAfter,
         },
       );

  static const String tfType = 'aws_s3_objects';

  @override
  Set<String> get sensitiveFields => _awsS3ObjectsSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `common_prefixes` attribute.
  TfRef<List<String>> get commonPrefixes =>
      TfRef.attribute<List<String>>(this, 'common_prefixes');

  /// Reference to `keys` attribute.
  TfRef<List<String>> get keys => TfRef.attribute<List<String>>(this, 'keys');

  /// Reference to `owners` attribute.
  TfRef<List<String>> get owners =>
      TfRef.attribute<List<String>>(this, 'owners');

  /// Reference to `request_charged` attribute.
  TfRef<String> get requestCharged =>
      TfRef.attribute<String>(this, 'request_charged');

  /// Reference to `bucket` attribute.
  TfRef<String> get bucket => TfRef.attribute<String>(this, 'bucket');

  /// Reference to `delimiter` attribute.
  TfRef<String> get delimiter => TfRef.attribute<String>(this, 'delimiter');

  /// Reference to `encoding_type` attribute.
  TfRef<String> get encodingType =>
      TfRef.attribute<String>(this, 'encoding_type');

  /// Reference to `fetch_owner` attribute.
  TfRef<bool> get fetchOwner => TfRef.attribute<bool>(this, 'fetch_owner');

  /// Reference to `max_keys` attribute.
  TfRef<num> get maxKeys => TfRef.attribute<num>(this, 'max_keys');

  /// Reference to `prefix` attribute.
  TfRef<String> get prefix => TfRef.attribute<String>(this, 'prefix');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `request_payer` attribute.
  TfRef<String> get requestPayer =>
      TfRef.attribute<String>(this, 'request_payer');

  /// Reference to `start_after` attribute.
  TfRef<String> get startAfter => TfRef.attribute<String>(this, 'start_after');
}
