// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../servicecatalogappregistry/aws_servicecatalogappregistry_application.dart'
    show AwsServicecatalogappregistryApplication;
import '../servicecatalogappregistry/aws_servicecatalogappregistry_attribute_group.dart'
    show AwsServicecatalogappregistryAttributeGroup;

/// Sensitive field paths for `aws_servicecatalogappregistry_attribute_group_association`.
const Set<String>
_awsServicecatalogappregistryAttributeGroupAssociationSensitive = <String>{};

/// Factory wrapper for `aws_servicecatalogappregistry_attribute_group_association`.
final class AwsServicecatalogappregistryAttributeGroupAssociation
    extends Resource {
  AwsServicecatalogappregistryAttributeGroupAssociation(
    super.localName, {
    required RefTo<AwsServicecatalogappregistryApplication> applicationId,
    required RefTo<AwsServicecatalogappregistryAttributeGroup> attributeGroupId,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'application_id': applicationId.encodeAs('id'),
           'attribute_group_id': attributeGroupId.encodeAs('id'),
           'region': ?region,
         },
       );

  static const String tfType =
      'aws_servicecatalogappregistry_attribute_group_association';

  @override
  Set<String> get sensitiveFields =>
      _awsServicecatalogappregistryAttributeGroupAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsServicecatalogappregistryAttributeGroupAssociation>`.
  RefTo<AwsServicecatalogappregistryAttributeGroupAssociation> get ref =>
      RefTo.of(this);

  /// Reference to `application_id` attribute.
  TfRef<String> get applicationId =>
      TfRef.attribute<String>(this, 'application_id');

  /// Reference to `attribute_group_id` attribute.
  TfRef<String> get attributeGroupId =>
      TfRef.attribute<String>(this, 'attribute_group_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
