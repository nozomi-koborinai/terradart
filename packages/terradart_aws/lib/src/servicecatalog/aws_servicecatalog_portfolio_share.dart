// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../servicecatalog/aws_servicecatalog_portfolio.dart'
    show AwsServicecatalogPortfolio;

/// Sensitive field paths for `aws_servicecatalog_portfolio_share`.
const Set<String> _awsServicecatalogPortfolioShareSensitive = <String>{};

/// Servicecatalog Portfolio Share Accept enum for `accept_language`.
extension type const ServicecatalogPortfolioShareAcceptLanguage._(
  TfArg<String> _
)
    implements TfArg<String> {
  ServicecatalogPortfolioShareAcceptLanguage.variable(String name)
    : this._(TfArg.variable(name));
  ServicecatalogPortfolioShareAcceptLanguage.expression(String template)
    : this._(TfArg.expression(template));
  const ServicecatalogPortfolioShareAcceptLanguage.arg(TfArg<String> arg)
    : this._(arg);

  static const en = ServicecatalogPortfolioShareAcceptLanguage._(
    TfArgLiteral('en'),
  );
  static const jp = ServicecatalogPortfolioShareAcceptLanguage._(
    TfArgLiteral('jp'),
  );
  static const zh = ServicecatalogPortfolioShareAcceptLanguage._(
    TfArgLiteral('zh'),
  );

  static const List<ServicecatalogPortfolioShareAcceptLanguage> values = [
    en,
    jp,
    zh,
  ];
}

/// Servicecatalog Portfolio Share enum for `type`.
extension type const ServicecatalogPortfolioShareType._(TfArg<String> _)
    implements TfArg<String> {
  ServicecatalogPortfolioShareType.variable(String name)
    : this._(TfArg.variable(name));
  ServicecatalogPortfolioShareType.expression(String template)
    : this._(TfArg.expression(template));
  const ServicecatalogPortfolioShareType.arg(TfArg<String> arg) : this._(arg);

  static const account = ServicecatalogPortfolioShareType._(
    TfArgLiteral('ACCOUNT'),
  );
  static const organization = ServicecatalogPortfolioShareType._(
    TfArgLiteral('ORGANIZATION'),
  );
  static const organizationalUnit = ServicecatalogPortfolioShareType._(
    TfArgLiteral('ORGANIZATIONAL_UNIT'),
  );
  static const organizationMemberAccount = ServicecatalogPortfolioShareType._(
    TfArgLiteral('ORGANIZATION_MEMBER_ACCOUNT'),
  );

  static const List<ServicecatalogPortfolioShareType> values = [
    account,
    organization,
    organizationalUnit,
    organizationMemberAccount,
  ];
}

/// Factory wrapper for `aws_servicecatalog_portfolio_share`.
final class AwsServicecatalogPortfolioShare extends Resource {
  AwsServicecatalogPortfolioShare(
    super.localName, {
    ServicecatalogPortfolioShareAcceptLanguage? acceptLanguage,
    required RefTo<AwsServicecatalogPortfolio> portfolioId,
    required TfArg<String> principalId,
    TfArg<String>? region,
    TfArg<bool>? sharePrincipals,
    TfArg<bool>? shareTagOptions,
    required ServicecatalogPortfolioShareType type,
    TfArg<bool>? waitForAcceptance,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'accept_language': ?acceptLanguage,
           'portfolio_id': portfolioId.encodeAs('id'),
           'principal_id': principalId,
           'region': ?region,
           'share_principals': ?sharePrincipals,
           'share_tag_options': ?shareTagOptions,
           'type': type,
           'wait_for_acceptance': ?waitForAcceptance,
         },
       );

  static const String tfType = 'aws_servicecatalog_portfolio_share';

  @override
  Set<String> get sensitiveFields => _awsServicecatalogPortfolioShareSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsServicecatalogPortfolioShare>`.
  RefTo<AwsServicecatalogPortfolioShare> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `accepted` attribute.
  TfRef<bool> get accepted => TfRef.attribute<bool>(this, 'accepted');

  /// Reference to `accept_language` attribute.
  TfRef<String> get acceptLanguage =>
      TfRef.attribute<String>(this, 'accept_language');

  /// Reference to `portfolio_id` attribute.
  TfRef<String> get portfolioId =>
      TfRef.attribute<String>(this, 'portfolio_id');

  /// Reference to `principal_id` attribute.
  TfRef<String> get principalId =>
      TfRef.attribute<String>(this, 'principal_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `share_principals` attribute.
  TfRef<bool> get sharePrincipals =>
      TfRef.attribute<bool>(this, 'share_principals');

  /// Reference to `share_tag_options` attribute.
  TfRef<bool> get shareTagOptions =>
      TfRef.attribute<bool>(this, 'share_tag_options');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');

  /// Reference to `wait_for_acceptance` attribute.
  TfRef<bool> get waitForAcceptance =>
      TfRef.attribute<bool>(this, 'wait_for_acceptance');
}
