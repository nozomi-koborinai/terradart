// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_servicecatalogappregistry_attribute_group_associations`.
const Set<String>
_awsServicecatalogappregistryAttributeGroupAssociationsSensitive = <String>{};

/// Factory wrapper for `aws_servicecatalogappregistry_attribute_group_associations`.
final class DataAwsServicecatalogappregistryAttributeGroupAssociations
    extends Data {
  DataAwsServicecatalogappregistryAttributeGroupAssociations(
    super.localName, {
    TfArg<String>? id,
    TfArg<String>? name,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'id': ?id, 'name': ?name, 'region': ?region},
       );

  static const String tfType =
      'aws_servicecatalogappregistry_attribute_group_associations';

  @override
  Set<String> get sensitiveFields =>
      _awsServicecatalogappregistryAttributeGroupAssociationsSensitive;

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `attribute_group_ids` attribute.
  TfRef<List<String>> get attributeGroupIds =>
      TfRef.attribute<List<String>>(this, 'attribute_group_ids');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
