// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../servicecatalog/aws_servicecatalog_portfolio.dart';

/// Sensitive field paths for `aws_servicecatalog_portfolio`.
const Set<String> _awsServicecatalogPortfolioSensitive = <String>{};

/// Data Servicecatalog Portfolio Accept enum for `accept_language`.
extension type const DataServicecatalogPortfolioAcceptLanguage._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataServicecatalogPortfolioAcceptLanguage.variable(String name)
    : this._(TfArg.variable(name));
  DataServicecatalogPortfolioAcceptLanguage.expression(String template)
    : this._(TfArg.expression(template));
  const DataServicecatalogPortfolioAcceptLanguage.arg(TfArg<String> arg)
    : this._(arg);

  static const en = DataServicecatalogPortfolioAcceptLanguage._(
    TfArgLiteral('en'),
  );
  static const jp = DataServicecatalogPortfolioAcceptLanguage._(
    TfArgLiteral('jp'),
  );
  static const zh = DataServicecatalogPortfolioAcceptLanguage._(
    TfArgLiteral('zh'),
  );

  static const List<DataServicecatalogPortfolioAcceptLanguage> values = [
    en,
    jp,
    zh,
  ];
}

/// Factory wrapper for `aws_servicecatalog_portfolio`.
final class DataAwsServicecatalogPortfolio extends Data {
  DataAwsServicecatalogPortfolio(
    super.localName, {
    DataServicecatalogPortfolioAcceptLanguage? acceptLanguage,
    required TfArg<String> id,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'accept_language': ?acceptLanguage,
           'id': id,
           'region': ?region,
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_servicecatalog_portfolio';

  @override
  Set<String> get sensitiveFields => _awsServicecatalogPortfolioSensitive;

  /// A reference to the `aws_servicecatalog_portfolio` this data source reads, for
  /// arguments typed `RefTo<AwsServicecatalogPortfolio>`.
  RefTo<AwsServicecatalogPortfolio> get ref =>
      refAs<AwsServicecatalogPortfolio>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `created_time` attribute.
  TfRef<String> get createdTime =>
      TfRef.attribute<String>(this, 'created_time');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `provider_name` attribute.
  TfRef<String> get providerName =>
      TfRef.attribute<String>(this, 'provider_name');

  /// Reference to `accept_language` attribute.
  TfRef<String> get acceptLanguage =>
      TfRef.attribute<String>(this, 'accept_language');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
