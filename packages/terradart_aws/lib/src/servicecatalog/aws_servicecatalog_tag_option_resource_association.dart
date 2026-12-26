// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../servicecatalog/aws_servicecatalog_tag_option.dart'
    show AwsServicecatalogTagOption;

/// Sensitive field paths for `aws_servicecatalog_tag_option_resource_association`.
const Set<String> _awsServicecatalogTagOptionResourceAssociationSensitive =
    <String>{};

/// Factory wrapper for `aws_servicecatalog_tag_option_resource_association`.
final class AwsServicecatalogTagOptionResourceAssociation extends Resource {
  AwsServicecatalogTagOptionResourceAssociation(
    super.localName, {
    TfArg<String>? region,
    required TfArg<String> resourceId,
    required RefTo<AwsServicecatalogTagOption> tagOptionId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'resource_id': resourceId,
           'tag_option_id': tagOptionId.encodeAs('id'),
         },
       );

  static const String tfType =
      'aws_servicecatalog_tag_option_resource_association';

  @override
  Set<String> get sensitiveFields =>
      _awsServicecatalogTagOptionResourceAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsServicecatalogTagOptionResourceAssociation>`.
  RefTo<AwsServicecatalogTagOptionResourceAssociation> get ref =>
      RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `resource_arn` attribute.
  TfRef<String> get resourceArn =>
      TfRef.attribute<String>(this, 'resource_arn');

  /// Reference to `resource_created_time` attribute.
  TfRef<String> get resourceCreatedTime =>
      TfRef.attribute<String>(this, 'resource_created_time');

  /// Reference to `resource_description` attribute.
  TfRef<String> get resourceDescription =>
      TfRef.attribute<String>(this, 'resource_description');

  /// Reference to `resource_name` attribute.
  TfRef<String> get resourceName =>
      TfRef.attribute<String>(this, 'resource_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `resource_id` attribute.
  TfRef<String> get resourceId => TfRef.attribute<String>(this, 'resource_id');

  /// Reference to `tag_option_id` attribute.
  TfRef<String> get tagOptionId =>
      TfRef.attribute<String>(this, 'tag_option_id');
}
