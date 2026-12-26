// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../codecommit/aws_codecommit_approval_rule_template.dart'
    show AwsCodecommitApprovalRuleTemplate;
import '../codecommit/aws_codecommit_repository.dart'
    show AwsCodecommitRepository;

/// Sensitive field paths for `aws_codecommit_approval_rule_template_association`.
const Set<String> _awsCodecommitApprovalRuleTemplateAssociationSensitive =
    <String>{};

/// Factory wrapper for `aws_codecommit_approval_rule_template_association`.
final class AwsCodecommitApprovalRuleTemplateAssociation extends Resource {
  AwsCodecommitApprovalRuleTemplateAssociation(
    super.localName, {
    required RefTo<AwsCodecommitApprovalRuleTemplate> approvalRuleTemplateName,
    TfArg<String>? region,
    required RefTo<AwsCodecommitRepository> repositoryName,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'approval_rule_template_name': approvalRuleTemplateName.encodeAs(
             'name',
           ),
           'region': ?region,
           'repository_name': repositoryName.encodeAs('repository_name'),
         },
       );

  static const String tfType =
      'aws_codecommit_approval_rule_template_association';

  @override
  Set<String> get sensitiveFields =>
      _awsCodecommitApprovalRuleTemplateAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsCodecommitApprovalRuleTemplateAssociation>`.
  RefTo<AwsCodecommitApprovalRuleTemplateAssociation> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `approval_rule_template_name` attribute.
  TfRef<String> get approvalRuleTemplateName =>
      TfRef.attribute<String>(this, 'approval_rule_template_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `repository_name` attribute.
  TfRef<String> get repositoryName =>
      TfRef.attribute<String>(this, 'repository_name');
}
