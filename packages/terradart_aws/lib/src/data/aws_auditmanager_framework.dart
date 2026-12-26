// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../auditmanager/aws_auditmanager_framework.dart';

/// Sensitive field paths for `aws_auditmanager_framework`.
const Set<String> _awsAuditmanagerFrameworkSensitive = <String>{};

/// Data Auditmanager Framework enum for `framework_type`.
extension type const DataAuditmanagerFrameworkType._(TfArg<String> _)
    implements TfArg<String> {
  DataAuditmanagerFrameworkType.variable(String name)
    : this._(TfArg.variable(name));
  DataAuditmanagerFrameworkType.expression(String template)
    : this._(TfArg.expression(template));
  const DataAuditmanagerFrameworkType.arg(TfArg<String> arg) : this._(arg);

  static const standard = DataAuditmanagerFrameworkType._(
    TfArgLiteral('Standard'),
  );
  static const custom = DataAuditmanagerFrameworkType._(TfArgLiteral('Custom'));

  static const List<DataAuditmanagerFrameworkType> values = [standard, custom];
}

/// Factory wrapper for `aws_auditmanager_framework`.
final class DataAwsAuditmanagerFramework extends Data {
  DataAwsAuditmanagerFramework(
    super.localName, {
    required DataAuditmanagerFrameworkType frameworkType,
    required TfArg<String> name,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'framework_type': frameworkType,
           'name': name,
           'region': ?region,
         },
       );

  static const String tfType = 'aws_auditmanager_framework';

  @override
  Set<String> get sensitiveFields => _awsAuditmanagerFrameworkSensitive;

  /// A reference to the `aws_auditmanager_framework` this data source reads, for
  /// arguments typed `RefTo<AwsAuditmanagerFramework>`.
  RefTo<AwsAuditmanagerFramework> get ref => refAs<AwsAuditmanagerFramework>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `compliance_type` attribute.
  TfRef<String> get complianceType =>
      TfRef.attribute<String>(this, 'compliance_type');

  /// Reference to `control_sets` attribute.
  TfRef<List<Map<String, Object?>>> get controlSets =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'control_sets');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `framework_type` attribute.
  TfRef<String> get frameworkType =>
      TfRef.attribute<String>(this, 'framework_type');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
