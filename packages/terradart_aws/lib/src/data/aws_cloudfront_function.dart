// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../cloudfront/aws_cloudfront_function.dart';

/// Sensitive field paths for `aws_cloudfront_function`.
const Set<String> _awsCloudfrontFunctionSensitive = <String>{};

/// Data Cloudfront Function enum for `stage`.
extension type const DataCloudfrontFunctionStage._(TfArg<String> _)
    implements TfArg<String> {
  DataCloudfrontFunctionStage.variable(String name)
    : this._(TfArg.variable(name));
  DataCloudfrontFunctionStage.expression(String template)
    : this._(TfArg.expression(template));
  const DataCloudfrontFunctionStage.arg(TfArg<String> arg) : this._(arg);

  static const development = DataCloudfrontFunctionStage._(
    TfArgLiteral('DEVELOPMENT'),
  );
  static const live = DataCloudfrontFunctionStage._(TfArgLiteral('LIVE'));

  static const List<DataCloudfrontFunctionStage> values = [development, live];
}

/// Factory wrapper for `aws_cloudfront_function`.
final class DataAwsCloudfrontFunction extends Data {
  DataAwsCloudfrontFunction(
    super.localName, {
    required TfArg<String> name,
    required DataCloudfrontFunctionStage stage,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {'name': name, 'stage': stage});

  static const String tfType = 'aws_cloudfront_function';

  @override
  Set<String> get sensitiveFields => _awsCloudfrontFunctionSensitive;

  /// A reference to the `aws_cloudfront_function` this data source reads, for
  /// arguments typed `RefTo<AwsCloudfrontFunction>`.
  RefTo<AwsCloudfrontFunction> get ref => refAs<AwsCloudfrontFunction>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `code` attribute.
  TfRef<String> get code => TfRef.attribute<String>(this, 'code');

  /// Reference to `comment` attribute.
  TfRef<String> get comment => TfRef.attribute<String>(this, 'comment');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `key_value_store_associations` attribute.
  TfRef<List<String>> get keyValueStoreAssociations =>
      TfRef.attribute<List<String>>(this, 'key_value_store_associations');

  /// Reference to `last_modified_time` attribute.
  TfRef<String> get lastModifiedTime =>
      TfRef.attribute<String>(this, 'last_modified_time');

  /// Reference to `runtime` attribute.
  TfRef<String> get runtime => TfRef.attribute<String>(this, 'runtime');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `stage` attribute.
  TfRef<String> get stage => TfRef.attribute<String>(this, 'stage');
}
