// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_ecs_account_setting_default`.
const Set<String> _awsEcsAccountSettingDefaultSensitive = <String>{};

/// Ecs Account Setting Default enum for `name`.
extension type const EcsAccountSettingDefaultName._(TfArg<String> _)
    implements TfArg<String> {
  EcsAccountSettingDefaultName.variable(String name)
    : this._(TfArg.variable(name));
  EcsAccountSettingDefaultName.expression(String template)
    : this._(TfArg.expression(template));
  const EcsAccountSettingDefaultName.arg(TfArg<String> arg) : this._(arg);

  static const serviceLongArnFormat = EcsAccountSettingDefaultName._(
    TfArgLiteral('serviceLongArnFormat'),
  );
  static const taskLongArnFormat = EcsAccountSettingDefaultName._(
    TfArgLiteral('taskLongArnFormat'),
  );
  static const containerInstanceLongArnFormat = EcsAccountSettingDefaultName._(
    TfArgLiteral('containerInstanceLongArnFormat'),
  );
  static const awsvpcTrunking = EcsAccountSettingDefaultName._(
    TfArgLiteral('awsvpcTrunking'),
  );
  static const containerInsights = EcsAccountSettingDefaultName._(
    TfArgLiteral('containerInsights'),
  );
  static const fargateFipsmode = EcsAccountSettingDefaultName._(
    TfArgLiteral('fargateFIPSMode'),
  );
  static const tagResourceAuthorization = EcsAccountSettingDefaultName._(
    TfArgLiteral('tagResourceAuthorization'),
  );
  static const fargateTaskRetirementWaitPeriod = EcsAccountSettingDefaultName._(
    TfArgLiteral('fargateTaskRetirementWaitPeriod'),
  );
  static const guardDutyActivate = EcsAccountSettingDefaultName._(
    TfArgLiteral('guardDutyActivate'),
  );
  static const defaultLogDriverMode = EcsAccountSettingDefaultName._(
    TfArgLiteral('defaultLogDriverMode'),
  );
  static const fargateEventWindows = EcsAccountSettingDefaultName._(
    TfArgLiteral('fargateEventWindows'),
  );
  static const dualStackIpv6 = EcsAccountSettingDefaultName._(
    TfArgLiteral('dualStackIPv6'),
  );

  static const List<EcsAccountSettingDefaultName> values = [
    serviceLongArnFormat,
    taskLongArnFormat,
    containerInstanceLongArnFormat,
    awsvpcTrunking,
    containerInsights,
    fargateFipsmode,
    tagResourceAuthorization,
    fargateTaskRetirementWaitPeriod,
    guardDutyActivate,
    defaultLogDriverMode,
    fargateEventWindows,
    dualStackIpv6,
  ];
}

/// Factory wrapper for `aws_ecs_account_setting_default`.
final class AwsEcsAccountSettingDefault extends Resource {
  AwsEcsAccountSettingDefault(
    super.localName, {
    required EcsAccountSettingDefaultName name,
    TfArg<String>? region,
    required TfArg<String> value,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'name': name, 'region': ?region, 'value': value},
       );

  static const String tfType = 'aws_ecs_account_setting_default';

  @override
  Set<String> get sensitiveFields => _awsEcsAccountSettingDefaultSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsEcsAccountSettingDefault>`.
  RefTo<AwsEcsAccountSettingDefault> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `principal_arn` attribute.
  TfRef<String> get principalArn =>
      TfRef.attribute<String>(this, 'principal_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `value` attribute.
  TfRef<String> get value => TfRef.attribute<String>(this, 'value');
}
