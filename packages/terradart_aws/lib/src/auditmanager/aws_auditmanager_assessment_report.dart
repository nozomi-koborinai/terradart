// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../auditmanager/aws_auditmanager_assessment.dart'
    show AwsAuditmanagerAssessment;

/// Sensitive field paths for `aws_auditmanager_assessment_report`.
const Set<String> _awsAuditmanagerAssessmentReportSensitive = <String>{};

/// Factory wrapper for `aws_auditmanager_assessment_report`.
final class AwsAuditmanagerAssessmentReport extends Resource {
  AwsAuditmanagerAssessmentReport(
    super.localName, {
    required RefTo<AwsAuditmanagerAssessment> assessmentId,
    TfArg<String>? description,
    required TfArg<String> name,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'assessment_id': assessmentId.encodeAs('id'),
           'description': ?description,
           'name': name,
           'region': ?region,
         },
       );

  static const String tfType = 'aws_auditmanager_assessment_report';

  @override
  Set<String> get sensitiveFields => _awsAuditmanagerAssessmentReportSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsAuditmanagerAssessmentReport>`.
  RefTo<AwsAuditmanagerAssessmentReport> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `author` attribute.
  TfRef<String> get author => TfRef.attribute<String>(this, 'author');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `assessment_id` attribute.
  TfRef<String> get assessmentId =>
      TfRef.attribute<String>(this, 'assessment_id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
