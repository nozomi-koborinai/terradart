// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../servicecatalog/aws_servicecatalog_constraint.dart'
    show AwsServicecatalogConstraint;
import '../servicecatalog/aws_servicecatalog_product.dart'
    show AwsServicecatalogProduct;

/// Sensitive field paths for `aws_servicecatalog_portfolio_constraints`.
const Set<String> _awsServicecatalogPortfolioConstraintsSensitive = <String>{};

/// Factory wrapper for `aws_servicecatalog_portfolio_constraints`.
final class DataAwsServicecatalogPortfolioConstraints extends Data {
  DataAwsServicecatalogPortfolioConstraints(
    super.localName, {
    TfArg<String>? acceptLanguage,
    required RefTo<AwsServicecatalogConstraint> portfolioId,
    RefTo<AwsServicecatalogProduct>? productId,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'accept_language': ?acceptLanguage,
           'portfolio_id': portfolioId.encodeAs('portfolio_id'),
           'product_id': ?productId?.encodeAs('id'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_servicecatalog_portfolio_constraints';

  @override
  Set<String> get sensitiveFields =>
      _awsServicecatalogPortfolioConstraintsSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `details` attribute.
  TfRef<List<Map<String, Object?>>> get details =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'details');

  /// Reference to `accept_language` attribute.
  TfRef<String> get acceptLanguage =>
      TfRef.attribute<String>(this, 'accept_language');

  /// Reference to `portfolio_id` attribute.
  TfRef<String> get portfolioId =>
      TfRef.attribute<String>(this, 'portfolio_id');

  /// Reference to `product_id` attribute.
  TfRef<String> get productId => TfRef.attribute<String>(this, 'product_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
