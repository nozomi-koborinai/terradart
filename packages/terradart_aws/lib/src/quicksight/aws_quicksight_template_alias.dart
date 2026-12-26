// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../quicksight/aws_quicksight_template.dart' show AwsQuicksightTemplate;

/// Sensitive field paths for `aws_quicksight_template_alias`.
const Set<String> _awsQuicksightTemplateAliasSensitive = <String>{};

/// Factory wrapper for `aws_quicksight_template_alias`.
final class AwsQuicksightTemplateAlias extends Resource {
  AwsQuicksightTemplateAlias(
    super.localName, {
    required TfArg<String> aliasName,
    TfArg<String>? awsAccountId,
    TfArg<String>? region,
    required RefTo<AwsQuicksightTemplate> templateId,
    required TfArg<num> templateVersionNumber,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'alias_name': aliasName,
           'aws_account_id': ?awsAccountId,
           'region': ?region,
           'template_id': templateId.encodeAs('template_id'),
           'template_version_number': templateVersionNumber,
         },
       );

  static const String tfType = 'aws_quicksight_template_alias';

  @override
  Set<String> get sensitiveFields => _awsQuicksightTemplateAliasSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsQuicksightTemplateAlias>`.
  RefTo<AwsQuicksightTemplateAlias> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `alias_name` attribute.
  TfRef<String> get aliasName => TfRef.attribute<String>(this, 'alias_name');

  /// Reference to `aws_account_id` attribute.
  TfRef<String> get awsAccountId =>
      TfRef.attribute<String>(this, 'aws_account_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `template_id` attribute.
  TfRef<String> get templateId => TfRef.attribute<String>(this, 'template_id');

  /// Reference to `template_version_number` attribute.
  TfRef<num> get templateVersionNumber =>
      TfRef.attribute<num>(this, 'template_version_number');
}
