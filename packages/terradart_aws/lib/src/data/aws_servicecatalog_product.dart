// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../servicecatalog/aws_servicecatalog_product.dart';

/// Sensitive field paths for `aws_servicecatalog_product`.
const Set<String> _awsServicecatalogProductSensitive = <String>{};

/// Data Servicecatalog Product Accept enum for `accept_language`.
extension type const DataServicecatalogProductAcceptLanguage._(TfArg<String> _)
    implements TfArg<String> {
  DataServicecatalogProductAcceptLanguage.variable(String name)
    : this._(TfArg.variable(name));
  DataServicecatalogProductAcceptLanguage.expression(String template)
    : this._(TfArg.expression(template));
  const DataServicecatalogProductAcceptLanguage.arg(TfArg<String> arg)
    : this._(arg);

  static const en = DataServicecatalogProductAcceptLanguage._(
    TfArgLiteral('en'),
  );
  static const jp = DataServicecatalogProductAcceptLanguage._(
    TfArgLiteral('jp'),
  );
  static const zh = DataServicecatalogProductAcceptLanguage._(
    TfArgLiteral('zh'),
  );

  static const List<DataServicecatalogProductAcceptLanguage> values = [
    en,
    jp,
    zh,
  ];
}

/// Factory wrapper for `aws_servicecatalog_product`.
final class DataAwsServicecatalogProduct extends Data {
  DataAwsServicecatalogProduct(
    super.localName, {
    DataServicecatalogProductAcceptLanguage? acceptLanguage,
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

  static const String tfType = 'aws_servicecatalog_product';

  @override
  Set<String> get sensitiveFields => _awsServicecatalogProductSensitive;

  /// A reference to the `aws_servicecatalog_product` this data source reads, for
  /// arguments typed `RefTo<AwsServicecatalogProduct>`.
  RefTo<AwsServicecatalogProduct> get ref => refAs<AwsServicecatalogProduct>();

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

  /// Reference to `distributor` attribute.
  TfRef<String> get distributor => TfRef.attribute<String>(this, 'distributor');

  /// Reference to `has_default_path` attribute.
  TfRef<bool> get hasDefaultPath =>
      TfRef.attribute<bool>(this, 'has_default_path');

  /// Reference to `owner` attribute.
  TfRef<String> get owner => TfRef.attribute<String>(this, 'owner');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `support_description` attribute.
  TfRef<String> get supportDescription =>
      TfRef.attribute<String>(this, 'support_description');

  /// Reference to `support_email` attribute.
  TfRef<String> get supportEmail =>
      TfRef.attribute<String>(this, 'support_email');

  /// Reference to `support_url` attribute.
  TfRef<String> get supportUrl => TfRef.attribute<String>(this, 'support_url');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');

  /// Reference to `accept_language` attribute.
  TfRef<String> get acceptLanguage =>
      TfRef.attribute<String>(this, 'accept_language');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
