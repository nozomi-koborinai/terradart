// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_account_regions`.
const Set<String> _awsAccountRegionsSensitive = <String>{};

/// Data Account Regions Region Opt Status enum for `region_opt_status_contains`.
extension type const DataAccountRegionsRegionOptStatusContains._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataAccountRegionsRegionOptStatusContains.variable(String name)
    : this._(TfArg.variable(name));
  DataAccountRegionsRegionOptStatusContains.expression(String template)
    : this._(TfArg.expression(template));
  const DataAccountRegionsRegionOptStatusContains.arg(TfArg<String> arg)
    : this._(arg);
  DataAccountRegionsRegionOptStatusContains.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const enabled = DataAccountRegionsRegionOptStatusContains._(
    TfArgLiteral('ENABLED'),
  );
  static const enabling = DataAccountRegionsRegionOptStatusContains._(
    TfArgLiteral('ENABLING'),
  );
  static const disabling = DataAccountRegionsRegionOptStatusContains._(
    TfArgLiteral('DISABLING'),
  );
  static const disabled = DataAccountRegionsRegionOptStatusContains._(
    TfArgLiteral('DISABLED'),
  );
  static const enabledByDefault = DataAccountRegionsRegionOptStatusContains._(
    TfArgLiteral('ENABLED_BY_DEFAULT'),
  );

  static const List<DataAccountRegionsRegionOptStatusContains> values = [
    enabled,
    enabling,
    disabling,
    disabled,
    enabledByDefault,
  ];
}

/// Factory wrapper for `aws_account_regions`.
final class DataAwsAccountRegions extends Data {
  DataAwsAccountRegions(
    super.localName, {
    TfArg<String>? accountId,
    List<DataAccountRegionsRegionOptStatusContains>? regionOptStatusContains,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': ?accountId,
           'region_opt_status_contains': ?regionOptStatusContains?.encode(),
         },
       );

  static const String tfType = 'aws_account_regions';

  @override
  Set<String> get sensitiveFields => _awsAccountRegionsSensitive;

  /// Reference to `regions` attribute.
  TfRef<List<Map<String, Object?>>> get regions =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'regions');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `region_opt_status_contains` attribute.
  TfRef<List<String>> get regionOptStatusContains =>
      TfRef.attribute<List<String>>(this, 'region_opt_status_contains');
}
