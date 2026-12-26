// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../servicecatalog/aws_servicecatalog_product.dart'
    show AwsServicecatalogProduct;

/// Sensitive field paths for `aws_servicecatalog_launch_paths`.
const Set<String> _awsServicecatalogLaunchPathsSensitive = <String>{};

/// Data Servicecatalog Launch Paths Accept enum for `accept_language`.
extension type const DataServicecatalogLaunchPathsAcceptLanguage._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataServicecatalogLaunchPathsAcceptLanguage.variable(String name)
    : this._(TfArg.variable(name));
  DataServicecatalogLaunchPathsAcceptLanguage.expression(String template)
    : this._(TfArg.expression(template));
  const DataServicecatalogLaunchPathsAcceptLanguage.arg(TfArg<String> arg)
    : this._(arg);

  static const en = DataServicecatalogLaunchPathsAcceptLanguage._(
    TfArgLiteral('en'),
  );
  static const jp = DataServicecatalogLaunchPathsAcceptLanguage._(
    TfArgLiteral('jp'),
  );
  static const zh = DataServicecatalogLaunchPathsAcceptLanguage._(
    TfArgLiteral('zh'),
  );

  static const List<DataServicecatalogLaunchPathsAcceptLanguage> values = [
    en,
    jp,
    zh,
  ];
}

/// Factory wrapper for `aws_servicecatalog_launch_paths`.
final class DataAwsServicecatalogLaunchPaths extends Data {
  DataAwsServicecatalogLaunchPaths(
    super.localName, {
    DataServicecatalogLaunchPathsAcceptLanguage? acceptLanguage,
    required RefTo<AwsServicecatalogProduct> productId,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'accept_language': ?acceptLanguage,
           'product_id': productId.encodeAs('id'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_servicecatalog_launch_paths';

  @override
  Set<String> get sensitiveFields => _awsServicecatalogLaunchPathsSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `summaries` attribute.
  TfRef<List<Map<String, Object?>>> get summaries =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'summaries');

  /// Reference to `accept_language` attribute.
  TfRef<String> get acceptLanguage =>
      TfRef.attribute<String>(this, 'accept_language');

  /// Reference to `product_id` attribute.
  TfRef<String> get productId => TfRef.attribute<String>(this, 'product_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
