// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ssm/aws_ssm_patch_baseline.dart';

/// Sensitive field paths for `aws_ssm_patch_baseline`.
const Set<String> _awsSsmPatchBaselineSensitive = <String>{};

/// Data Ssm Patch Baseline Operating enum for `operating_system`.
extension type const DataSsmPatchBaselineOperatingSystem._(TfArg<String> _)
    implements TfArg<String> {
  DataSsmPatchBaselineOperatingSystem.variable(String name)
    : this._(TfArg.variable(name));
  DataSsmPatchBaselineOperatingSystem.expression(String template)
    : this._(TfArg.expression(template));
  const DataSsmPatchBaselineOperatingSystem.arg(TfArg<String> arg)
    : this._(arg);

  static const windows = DataSsmPatchBaselineOperatingSystem._(
    TfArgLiteral('WINDOWS'),
  );
  static const amazonLinux = DataSsmPatchBaselineOperatingSystem._(
    TfArgLiteral('AMAZON_LINUX'),
  );
  static const amazonLinux2 = DataSsmPatchBaselineOperatingSystem._(
    TfArgLiteral('AMAZON_LINUX_2'),
  );
  static const amazonLinux2022 = DataSsmPatchBaselineOperatingSystem._(
    TfArgLiteral('AMAZON_LINUX_2022'),
  );
  static const ubuntu = DataSsmPatchBaselineOperatingSystem._(
    TfArgLiteral('UBUNTU'),
  );
  static const redhatEnterpriseLinux = DataSsmPatchBaselineOperatingSystem._(
    TfArgLiteral('REDHAT_ENTERPRISE_LINUX'),
  );
  static const suse = DataSsmPatchBaselineOperatingSystem._(
    TfArgLiteral('SUSE'),
  );
  static const centos = DataSsmPatchBaselineOperatingSystem._(
    TfArgLiteral('CENTOS'),
  );
  static const oracleLinux = DataSsmPatchBaselineOperatingSystem._(
    TfArgLiteral('ORACLE_LINUX'),
  );
  static const debian = DataSsmPatchBaselineOperatingSystem._(
    TfArgLiteral('DEBIAN'),
  );
  static const macos = DataSsmPatchBaselineOperatingSystem._(
    TfArgLiteral('MACOS'),
  );
  static const raspbian = DataSsmPatchBaselineOperatingSystem._(
    TfArgLiteral('RASPBIAN'),
  );
  static const rockyLinux = DataSsmPatchBaselineOperatingSystem._(
    TfArgLiteral('ROCKY_LINUX'),
  );
  static const almaLinux = DataSsmPatchBaselineOperatingSystem._(
    TfArgLiteral('ALMA_LINUX'),
  );
  static const amazonLinux2023 = DataSsmPatchBaselineOperatingSystem._(
    TfArgLiteral('AMAZON_LINUX_2023'),
  );

  static const List<DataSsmPatchBaselineOperatingSystem> values = [
    windows,
    amazonLinux,
    amazonLinux2,
    amazonLinux2022,
    ubuntu,
    redhatEnterpriseLinux,
    suse,
    centos,
    oracleLinux,
    debian,
    macos,
    raspbian,
    rockyLinux,
    almaLinux,
    amazonLinux2023,
  ];
}

/// Factory wrapper for `aws_ssm_patch_baseline`.
final class DataAwsSsmPatchBaseline extends Data {
  DataAwsSsmPatchBaseline(
    super.localName, {
    TfArg<bool>? defaultBaseline,
    TfArg<String>? namePrefix,
    DataSsmPatchBaselineOperatingSystem? operatingSystem,
    required TfArg<String> owner,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'default_baseline': ?defaultBaseline,
           'name_prefix': ?namePrefix,
           'operating_system': ?operatingSystem,
           'owner': owner,
           'region': ?region,
         },
       );

  static const String tfType = 'aws_ssm_patch_baseline';

  @override
  Set<String> get sensitiveFields => _awsSsmPatchBaselineSensitive;

  /// A reference to the `aws_ssm_patch_baseline` this data source reads, for
  /// arguments typed `RefTo<AwsSsmPatchBaseline>`.
  RefTo<AwsSsmPatchBaseline> get ref => refAs<AwsSsmPatchBaseline>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `approval_rule` attribute.
  TfRef<List<Map<String, Object?>>> get approvalRule =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'approval_rule');

  /// Reference to `approved_patches` attribute.
  TfRef<List<String>> get approvedPatches =>
      TfRef.attribute<List<String>>(this, 'approved_patches');

  /// Reference to `approved_patches_compliance_level` attribute.
  TfRef<String> get approvedPatchesComplianceLevel =>
      TfRef.attribute<String>(this, 'approved_patches_compliance_level');

  /// Reference to `approved_patches_enable_non_security` attribute.
  TfRef<bool> get approvedPatchesEnableNonSecurity =>
      TfRef.attribute<bool>(this, 'approved_patches_enable_non_security');

  /// Reference to `available_security_updates_compliance_status` attribute.
  TfRef<String> get availableSecurityUpdatesComplianceStatus =>
      TfRef.attribute<String>(
        this,
        'available_security_updates_compliance_status',
      );

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `global_filter` attribute.
  TfRef<List<Map<String, Object?>>> get globalFilter =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'global_filter');

  /// Reference to `json` attribute.
  TfRef<String> get json => TfRef.attribute<String>(this, 'json');

  /// Reference to `rejected_patches` attribute.
  TfRef<List<String>> get rejectedPatches =>
      TfRef.attribute<List<String>>(this, 'rejected_patches');

  /// Reference to `rejected_patches_action` attribute.
  TfRef<String> get rejectedPatchesAction =>
      TfRef.attribute<String>(this, 'rejected_patches_action');

  /// Reference to `source` attribute.
  TfRef<List<Map<String, Object?>>> get source =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'source');

  /// Reference to `default_baseline` attribute.
  TfRef<bool> get defaultBaseline =>
      TfRef.attribute<bool>(this, 'default_baseline');

  /// Reference to `name_prefix` attribute.
  TfRef<String> get namePrefix => TfRef.attribute<String>(this, 'name_prefix');

  /// Reference to `operating_system` attribute.
  TfRef<String> get operatingSystem =>
      TfRef.attribute<String>(this, 'operating_system');

  /// Reference to `owner` attribute.
  TfRef<String> get owner => TfRef.attribute<String>(this, 'owner');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
