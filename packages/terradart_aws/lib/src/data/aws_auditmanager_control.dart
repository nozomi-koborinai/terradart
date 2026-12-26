// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../auditmanager/aws_auditmanager_control.dart';

/// Sensitive field paths for `aws_auditmanager_control`.
const Set<String> _awsAuditmanagerControlSensitive = <String>{};

/// Data Auditmanager Control enum for `type`.
extension type const DataAuditmanagerControlType._(TfArg<String> _)
    implements TfArg<String> {
  DataAuditmanagerControlType.variable(String name)
    : this._(TfArg.variable(name));
  DataAuditmanagerControlType.expression(String template)
    : this._(TfArg.expression(template));
  const DataAuditmanagerControlType.arg(TfArg<String> arg) : this._(arg);

  static const standard = DataAuditmanagerControlType._(
    TfArgLiteral('Standard'),
  );
  static const custom = DataAuditmanagerControlType._(TfArgLiteral('Custom'));
  static const core = DataAuditmanagerControlType._(TfArgLiteral('Core'));

  static const List<DataAuditmanagerControlType> values = [
    standard,
    custom,
    core,
  ];
}

/// Factory wrapper for `aws_auditmanager_control`.
final class DataAwsAuditmanagerControl extends Data {
  DataAwsAuditmanagerControl(
    super.localName, {
    required TfArg<String> name,
    TfArg<String>? region,
    required DataAuditmanagerControlType type,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'name': name, 'region': ?region, 'type': type},
       );

  static const String tfType = 'aws_auditmanager_control';

  @override
  Set<String> get sensitiveFields => _awsAuditmanagerControlSensitive;

  /// A reference to the `aws_auditmanager_control` this data source reads, for
  /// arguments typed `RefTo<AwsAuditmanagerControl>`.
  RefTo<AwsAuditmanagerControl> get ref => refAs<AwsAuditmanagerControl>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `action_plan_instructions` attribute.
  TfRef<String> get actionPlanInstructions =>
      TfRef.attribute<String>(this, 'action_plan_instructions');

  /// Reference to `action_plan_title` attribute.
  TfRef<String> get actionPlanTitle =>
      TfRef.attribute<String>(this, 'action_plan_title');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `control_mapping_sources` attribute.
  TfRef<List<Map<String, Object?>>> get controlMappingSources =>
      TfRef.attribute<List<Map<String, Object?>>>(
        this,
        'control_mapping_sources',
      );

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `testing_information` attribute.
  TfRef<String> get testingInformation =>
      TfRef.attribute<String>(this, 'testing_information');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');
}
