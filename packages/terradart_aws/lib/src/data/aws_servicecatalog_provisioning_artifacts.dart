// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../servicecatalog/aws_servicecatalog_product.dart'
    show AwsServicecatalogProduct;

/// Sensitive field paths for `aws_servicecatalog_provisioning_artifacts`.
const Set<String> _awsServicecatalogProvisioningArtifactsSensitive = <String>{};

/// Data Servicecatalog Provisioning Artifacts Accept enum for `accept_language`.
extension type const DataServicecatalogProvisioningArtifactsAcceptLanguage._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataServicecatalogProvisioningArtifactsAcceptLanguage.variable(String name)
    : this._(TfArg.variable(name));
  DataServicecatalogProvisioningArtifactsAcceptLanguage.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const DataServicecatalogProvisioningArtifactsAcceptLanguage.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const en = DataServicecatalogProvisioningArtifactsAcceptLanguage._(
    TfArgLiteral('en'),
  );
  static const jp = DataServicecatalogProvisioningArtifactsAcceptLanguage._(
    TfArgLiteral('jp'),
  );
  static const zh = DataServicecatalogProvisioningArtifactsAcceptLanguage._(
    TfArgLiteral('zh'),
  );

  static const List<DataServicecatalogProvisioningArtifactsAcceptLanguage>
  values = [en, jp, zh];
}

/// Factory wrapper for `aws_servicecatalog_provisioning_artifacts`.
final class DataAwsServicecatalogProvisioningArtifacts extends Data {
  DataAwsServicecatalogProvisioningArtifacts(
    super.localName, {
    DataServicecatalogProvisioningArtifactsAcceptLanguage? acceptLanguage,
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

  static const String tfType = 'aws_servicecatalog_provisioning_artifacts';

  @override
  Set<String> get sensitiveFields =>
      _awsServicecatalogProvisioningArtifactsSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `provisioning_artifact_details` attribute.
  TfRef<List<Map<String, Object?>>> get provisioningArtifactDetails =>
      TfRef.attribute<List<Map<String, Object?>>>(
        this,
        'provisioning_artifact_details',
      );

  /// Reference to `accept_language` attribute.
  TfRef<String> get acceptLanguage =>
      TfRef.attribute<String>(this, 'accept_language');

  /// Reference to `product_id` attribute.
  TfRef<String> get productId => TfRef.attribute<String>(this, 'product_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
