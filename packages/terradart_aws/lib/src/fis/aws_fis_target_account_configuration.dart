// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../fis/aws_fis_experiment_template.dart' show AwsFisExperimentTemplate;
import '../iam/aws_iam_role.dart' show AwsIamRole;

/// Sensitive field paths for `aws_fis_target_account_configuration`.
const Set<String> _awsFisTargetAccountConfigurationSensitive = <String>{};

/// Factory wrapper for `aws_fis_target_account_configuration`.
final class AwsFisTargetAccountConfiguration extends Resource {
  AwsFisTargetAccountConfiguration(
    super.localName, {
    required TfArg<String> accountId,
    TfArg<String>? description,
    required RefTo<AwsFisExperimentTemplate> experimentTemplateId,
    TfArg<String>? region,
    RefTo<AwsIamRole>? roleArn,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId,
           'description': ?description,
           'experiment_template_id': experimentTemplateId.encodeAs('id'),
           'region': ?region,
           'role_arn': ?roleArn?.encodeAs('arn'),
         },
       );

  static const String tfType = 'aws_fis_target_account_configuration';

  @override
  Set<String> get sensitiveFields => _awsFisTargetAccountConfigurationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsFisTargetAccountConfiguration>`.
  RefTo<AwsFisTargetAccountConfiguration> get ref => RefTo.of(this);

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `experiment_template_id` attribute.
  TfRef<String> get experimentTemplateId =>
      TfRef.attribute<String>(this, 'experiment_template_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `role_arn` attribute.
  TfRef<String> get roleArn => TfRef.attribute<String>(this, 'role_arn');
}
