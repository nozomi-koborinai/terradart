// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../mssql/azurerm_mssql_server.dart' show AzurermMssqlServer;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_mssql_elasticpool`.
const Set<String> _azurermMssqlElasticpoolSensitive = <String>{};

/// Mssql Elasticpool Enclave enum for `enclave_type`.
extension type const MssqlElasticpoolEnclaveType._(TfArg<String> _)
    implements TfArg<String> {
  MssqlElasticpoolEnclaveType.variable(String name)
    : this._(TfArg.variable(name));
  MssqlElasticpoolEnclaveType.expression(String template)
    : this._(TfArg.expression(template));
  const MssqlElasticpoolEnclaveType.arg(TfArg<String> arg) : this._(arg);

  static const defaultCase = MssqlElasticpoolEnclaveType._(
    TfArgLiteral('Default'),
  );
  static const vbs = MssqlElasticpoolEnclaveType._(TfArgLiteral('VBS'));

  static const List<MssqlElasticpoolEnclaveType> values = [defaultCase, vbs];
}

/// Mssql Elasticpool License enum for `license_type`.
extension type const MssqlElasticpoolLicenseType._(TfArg<String> _)
    implements TfArg<String> {
  MssqlElasticpoolLicenseType.variable(String name)
    : this._(TfArg.variable(name));
  MssqlElasticpoolLicenseType.expression(String template)
    : this._(TfArg.expression(template));
  const MssqlElasticpoolLicenseType.arg(TfArg<String> arg) : this._(arg);

  static const basePrice = MssqlElasticpoolLicenseType._(
    TfArgLiteral('BasePrice'),
  );
  static const licenseIncluded = MssqlElasticpoolLicenseType._(
    TfArgLiteral('LicenseIncluded'),
  );

  static const List<MssqlElasticpoolLicenseType> values = [
    basePrice,
    licenseIncluded,
  ];
}

/// Mssql Elasticpool Maintenance Configuration enum for `maintenance_configuration_name`.
extension type const MssqlElasticpoolMaintenanceConfigurationName._(
  TfArg<String> _
)
    implements TfArg<String> {
  MssqlElasticpoolMaintenanceConfigurationName.variable(String name)
    : this._(TfArg.variable(name));
  MssqlElasticpoolMaintenanceConfigurationName.expression(String template)
    : this._(TfArg.expression(template));
  const MssqlElasticpoolMaintenanceConfigurationName.arg(TfArg<String> arg)
    : this._(arg);

  static const sqlDefault = MssqlElasticpoolMaintenanceConfigurationName._(
    TfArgLiteral('SQL_Default'),
  );
  static const sqlEastUsDb1 = MssqlElasticpoolMaintenanceConfigurationName._(
    TfArgLiteral('SQL_EastUS_DB_1'),
  );
  static const sqlEastUs2Db1 = MssqlElasticpoolMaintenanceConfigurationName._(
    TfArgLiteral('SQL_EastUS2_DB_1'),
  );
  static const sqlSoutheastAsiaDb1 =
      MssqlElasticpoolMaintenanceConfigurationName._(
        TfArgLiteral('SQL_SoutheastAsia_DB_1'),
      );
  static const sqlAustraliaEastDb1 =
      MssqlElasticpoolMaintenanceConfigurationName._(
        TfArgLiteral('SQL_AustraliaEast_DB_1'),
      );
  static const sqlNorthEuropeDb1 =
      MssqlElasticpoolMaintenanceConfigurationName._(
        TfArgLiteral('SQL_NorthEurope_DB_1'),
      );
  static const sqlSouthCentralUsDb1 =
      MssqlElasticpoolMaintenanceConfigurationName._(
        TfArgLiteral('SQL_SouthCentralUS_DB_1'),
      );
  static const sqlWestUs2Db1 = MssqlElasticpoolMaintenanceConfigurationName._(
    TfArgLiteral('SQL_WestUS2_DB_1'),
  );
  static const sqlUksouthDb1 = MssqlElasticpoolMaintenanceConfigurationName._(
    TfArgLiteral('SQL_UKSouth_DB_1'),
  );
  static const sqlWestEuropeDb1 =
      MssqlElasticpoolMaintenanceConfigurationName._(
        TfArgLiteral('SQL_WestEurope_DB_1'),
      );
  static const sqlEastUsDb2 = MssqlElasticpoolMaintenanceConfigurationName._(
    TfArgLiteral('SQL_EastUS_DB_2'),
  );
  static const sqlEastUs2Db2 = MssqlElasticpoolMaintenanceConfigurationName._(
    TfArgLiteral('SQL_EastUS2_DB_2'),
  );
  static const sqlWestUs2Db2 = MssqlElasticpoolMaintenanceConfigurationName._(
    TfArgLiteral('SQL_WestUS2_DB_2'),
  );
  static const sqlSoutheastAsiaDb2 =
      MssqlElasticpoolMaintenanceConfigurationName._(
        TfArgLiteral('SQL_SoutheastAsia_DB_2'),
      );
  static const sqlAustraliaEastDb2 =
      MssqlElasticpoolMaintenanceConfigurationName._(
        TfArgLiteral('SQL_AustraliaEast_DB_2'),
      );
  static const sqlNorthEuropeDb2 =
      MssqlElasticpoolMaintenanceConfigurationName._(
        TfArgLiteral('SQL_NorthEurope_DB_2'),
      );
  static const sqlSouthCentralUsDb2 =
      MssqlElasticpoolMaintenanceConfigurationName._(
        TfArgLiteral('SQL_SouthCentralUS_DB_2'),
      );
  static const sqlUksouthDb2 = MssqlElasticpoolMaintenanceConfigurationName._(
    TfArgLiteral('SQL_UKSouth_DB_2'),
  );
  static const sqlWestEuropeDb2 =
      MssqlElasticpoolMaintenanceConfigurationName._(
        TfArgLiteral('SQL_WestEurope_DB_2'),
      );
  static const sqlAustraliaSoutheastDb1 =
      MssqlElasticpoolMaintenanceConfigurationName._(
        TfArgLiteral('SQL_AustraliaSoutheast_DB_1'),
      );
  static const sqlBrazilSouthDb1 =
      MssqlElasticpoolMaintenanceConfigurationName._(
        TfArgLiteral('SQL_BrazilSouth_DB_1'),
      );
  static const sqlCanadaCentralDb1 =
      MssqlElasticpoolMaintenanceConfigurationName._(
        TfArgLiteral('SQL_CanadaCentral_DB_1'),
      );
  static const sqlCanadaEastDb1 =
      MssqlElasticpoolMaintenanceConfigurationName._(
        TfArgLiteral('SQL_CanadaEast_DB_1'),
      );
  static const sqlCentralUsDb1 = MssqlElasticpoolMaintenanceConfigurationName._(
    TfArgLiteral('SQL_CentralUS_DB_1'),
  );
  static const sqlEastAsiaDb1 = MssqlElasticpoolMaintenanceConfigurationName._(
    TfArgLiteral('SQL_EastAsia_DB_1'),
  );
  static const sqlFranceCentralDb1 =
      MssqlElasticpoolMaintenanceConfigurationName._(
        TfArgLiteral('SQL_FranceCentral_DB_1'),
      );
  static const sqlGermanyWestCentralDb1 =
      MssqlElasticpoolMaintenanceConfigurationName._(
        TfArgLiteral('SQL_GermanyWestCentral_DB_1'),
      );
  static const sqlCentralIndiaDb1 =
      MssqlElasticpoolMaintenanceConfigurationName._(
        TfArgLiteral('SQL_CentralIndia_DB_1'),
      );
  static const sqlSouthIndiaDb1 =
      MssqlElasticpoolMaintenanceConfigurationName._(
        TfArgLiteral('SQL_SouthIndia_DB_1'),
      );
  static const sqlJapanEastDb1 = MssqlElasticpoolMaintenanceConfigurationName._(
    TfArgLiteral('SQL_JapanEast_DB_1'),
  );
  static const sqlJapanWestDb1 = MssqlElasticpoolMaintenanceConfigurationName._(
    TfArgLiteral('SQL_JapanWest_DB_1'),
  );
  static const sqlNorthCentralUsDb1 =
      MssqlElasticpoolMaintenanceConfigurationName._(
        TfArgLiteral('SQL_NorthCentralUS_DB_1'),
      );
  static const sqlUkwestDb1 = MssqlElasticpoolMaintenanceConfigurationName._(
    TfArgLiteral('SQL_UKWest_DB_1'),
  );
  static const sqlWestUsDb1 = MssqlElasticpoolMaintenanceConfigurationName._(
    TfArgLiteral('SQL_WestUS_DB_1'),
  );
  static const sqlAustraliaSoutheastDb2 =
      MssqlElasticpoolMaintenanceConfigurationName._(
        TfArgLiteral('SQL_AustraliaSoutheast_DB_2'),
      );
  static const sqlBrazilSouthDb2 =
      MssqlElasticpoolMaintenanceConfigurationName._(
        TfArgLiteral('SQL_BrazilSouth_DB_2'),
      );
  static const sqlCanadaCentralDb2 =
      MssqlElasticpoolMaintenanceConfigurationName._(
        TfArgLiteral('SQL_CanadaCentral_DB_2'),
      );
  static const sqlCanadaEastDb2 =
      MssqlElasticpoolMaintenanceConfigurationName._(
        TfArgLiteral('SQL_CanadaEast_DB_2'),
      );
  static const sqlCentralUsDb2 = MssqlElasticpoolMaintenanceConfigurationName._(
    TfArgLiteral('SQL_CentralUS_DB_2'),
  );
  static const sqlEastAsiaDb2 = MssqlElasticpoolMaintenanceConfigurationName._(
    TfArgLiteral('SQL_EastAsia_DB_2'),
  );
  static const sqlFranceCentralDb2 =
      MssqlElasticpoolMaintenanceConfigurationName._(
        TfArgLiteral('SQL_FranceCentral_DB_2'),
      );
  static const sqlGermanyWestCentralDb2 =
      MssqlElasticpoolMaintenanceConfigurationName._(
        TfArgLiteral('SQL_GermanyWestCentral_DB_2'),
      );
  static const sqlCentralIndiaDb2 =
      MssqlElasticpoolMaintenanceConfigurationName._(
        TfArgLiteral('SQL_CentralIndia_DB_2'),
      );
  static const sqlSouthIndiaDb2 =
      MssqlElasticpoolMaintenanceConfigurationName._(
        TfArgLiteral('SQL_SouthIndia_DB_2'),
      );
  static const sqlJapanEastDb2 = MssqlElasticpoolMaintenanceConfigurationName._(
    TfArgLiteral('SQL_JapanEast_DB_2'),
  );
  static const sqlJapanWestDb2 = MssqlElasticpoolMaintenanceConfigurationName._(
    TfArgLiteral('SQL_JapanWest_DB_2'),
  );
  static const sqlNorthCentralUsDb2 =
      MssqlElasticpoolMaintenanceConfigurationName._(
        TfArgLiteral('SQL_NorthCentralUS_DB_2'),
      );
  static const sqlUkwestDb2 = MssqlElasticpoolMaintenanceConfigurationName._(
    TfArgLiteral('SQL_UKWest_DB_2'),
  );
  static const sqlWestUsDb2 = MssqlElasticpoolMaintenanceConfigurationName._(
    TfArgLiteral('SQL_WestUS_DB_2'),
  );
  static const sqlWestCentralUsDb1 =
      MssqlElasticpoolMaintenanceConfigurationName._(
        TfArgLiteral('SQL_WestCentralUS_DB_1'),
      );
  static const sqlFranceSouthDb1 =
      MssqlElasticpoolMaintenanceConfigurationName._(
        TfArgLiteral('SQL_FranceSouth_DB_1'),
      );
  static const sqlWestCentralUsDb2 =
      MssqlElasticpoolMaintenanceConfigurationName._(
        TfArgLiteral('SQL_WestCentralUS_DB_2'),
      );
  static const sqlFranceSouthDb2 =
      MssqlElasticpoolMaintenanceConfigurationName._(
        TfArgLiteral('SQL_FranceSouth_DB_2'),
      );
  static const sqlSwitzerlandNorthDb1 =
      MssqlElasticpoolMaintenanceConfigurationName._(
        TfArgLiteral('SQL_SwitzerlandNorth_DB_1'),
      );
  static const sqlSwitzerlandNorthDb2 =
      MssqlElasticpoolMaintenanceConfigurationName._(
        TfArgLiteral('SQL_SwitzerlandNorth_DB_2'),
      );
  static const sqlBrazilSoutheastDb1 =
      MssqlElasticpoolMaintenanceConfigurationName._(
        TfArgLiteral('SQL_BrazilSoutheast_DB_1'),
      );
  static const sqlUaenorthDb1 = MssqlElasticpoolMaintenanceConfigurationName._(
    TfArgLiteral('SQL_UAENorth_DB_1'),
  );
  static const sqlBrazilSoutheastDb2 =
      MssqlElasticpoolMaintenanceConfigurationName._(
        TfArgLiteral('SQL_BrazilSoutheast_DB_2'),
      );
  static const sqlUaenorthDb2 = MssqlElasticpoolMaintenanceConfigurationName._(
    TfArgLiteral('SQL_UAENorth_DB_2'),
  );
  static const sqlSouthAfricaNorthDb1 =
      MssqlElasticpoolMaintenanceConfigurationName._(
        TfArgLiteral('SQL_SouthAfricaNorth_DB_1'),
      );
  static const sqlSouthAfricaNorthDb2 =
      MssqlElasticpoolMaintenanceConfigurationName._(
        TfArgLiteral('SQL_SouthAfricaNorth_DB_2'),
      );
  static const sqlWestUs3Db1 = MssqlElasticpoolMaintenanceConfigurationName._(
    TfArgLiteral('SQL_WestUS3_DB_1'),
  );
  static const sqlWestUs3Db2 = MssqlElasticpoolMaintenanceConfigurationName._(
    TfArgLiteral('SQL_WestUS3_DB_2'),
  );
  static const sqlSwedenCentralDb1 =
      MssqlElasticpoolMaintenanceConfigurationName._(
        TfArgLiteral('SQL_SwedenCentral_DB_1'),
      );
  static const sqlSwedenCentralDb2 =
      MssqlElasticpoolMaintenanceConfigurationName._(
        TfArgLiteral('SQL_SwedenCentral_DB_2'),
      );

  static const List<MssqlElasticpoolMaintenanceConfigurationName> values = [
    sqlDefault,
    sqlEastUsDb1,
    sqlEastUs2Db1,
    sqlSoutheastAsiaDb1,
    sqlAustraliaEastDb1,
    sqlNorthEuropeDb1,
    sqlSouthCentralUsDb1,
    sqlWestUs2Db1,
    sqlUksouthDb1,
    sqlWestEuropeDb1,
    sqlEastUsDb2,
    sqlEastUs2Db2,
    sqlWestUs2Db2,
    sqlSoutheastAsiaDb2,
    sqlAustraliaEastDb2,
    sqlNorthEuropeDb2,
    sqlSouthCentralUsDb2,
    sqlUksouthDb2,
    sqlWestEuropeDb2,
    sqlAustraliaSoutheastDb1,
    sqlBrazilSouthDb1,
    sqlCanadaCentralDb1,
    sqlCanadaEastDb1,
    sqlCentralUsDb1,
    sqlEastAsiaDb1,
    sqlFranceCentralDb1,
    sqlGermanyWestCentralDb1,
    sqlCentralIndiaDb1,
    sqlSouthIndiaDb1,
    sqlJapanEastDb1,
    sqlJapanWestDb1,
    sqlNorthCentralUsDb1,
    sqlUkwestDb1,
    sqlWestUsDb1,
    sqlAustraliaSoutheastDb2,
    sqlBrazilSouthDb2,
    sqlCanadaCentralDb2,
    sqlCanadaEastDb2,
    sqlCentralUsDb2,
    sqlEastAsiaDb2,
    sqlFranceCentralDb2,
    sqlGermanyWestCentralDb2,
    sqlCentralIndiaDb2,
    sqlSouthIndiaDb2,
    sqlJapanEastDb2,
    sqlJapanWestDb2,
    sqlNorthCentralUsDb2,
    sqlUkwestDb2,
    sqlWestUsDb2,
    sqlWestCentralUsDb1,
    sqlFranceSouthDb1,
    sqlWestCentralUsDb2,
    sqlFranceSouthDb2,
    sqlSwitzerlandNorthDb1,
    sqlSwitzerlandNorthDb2,
    sqlBrazilSoutheastDb1,
    sqlUaenorthDb1,
    sqlBrazilSoutheastDb2,
    sqlUaenorthDb2,
    sqlSouthAfricaNorthDb1,
    sqlSouthAfricaNorthDb2,
    sqlWestUs3Db1,
    sqlWestUs3Db2,
    sqlSwedenCentralDb1,
    sqlSwedenCentralDb2,
  ];
}

/// At most one of `max_size_bytes`, `max_size_gb` on `azurerm_mssql_elasticpool`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.maxSizeBytes(...)`.
sealed class MssqlElasticpoolMaxSize {
  const MssqlElasticpoolMaxSize();

  /// Sets `max_size_bytes`.
  const factory MssqlElasticpoolMaxSize.maxSizeBytes(TfArg<num> maxSizeBytes) =
      MssqlElasticpoolMaxSizeBytes;

  /// Sets `max_size_gb`.
  const factory MssqlElasticpoolMaxSize.maxSizeGb(TfArg<num> maxSizeGb) =
      MssqlElasticpoolMaxSizeGb;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();

  /// The resource arguments behind [encode], as the caller's
  /// [TfArg]s.
  @internal
  Map<String, TfArg<Object?>> get argMap;
}

/// The [MssqlElasticpoolMaxSize.maxSizeBytes] choice: sets `max_size_bytes`.
final class MssqlElasticpoolMaxSizeBytes extends MssqlElasticpoolMaxSize {
  const MssqlElasticpoolMaxSizeBytes(this.maxSizeBytes);

  final TfArg<num> maxSizeBytes;

  @internal
  @override
  String get blockKey => 'max_size_bytes';

  @internal
  @override
  Map<String, Object?> encode() => {'max_size_bytes': maxSizeBytes.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'max_size_bytes': maxSizeBytes};
}

/// The [MssqlElasticpoolMaxSize.maxSizeGb] choice: sets `max_size_gb`.
final class MssqlElasticpoolMaxSizeGb extends MssqlElasticpoolMaxSize {
  const MssqlElasticpoolMaxSizeGb(this.maxSizeGb);

  final TfArg<num> maxSizeGb;

  @internal
  @override
  String get blockKey => 'max_size_gb';

  @internal
  @override
  Map<String, Object?> encode() => {'max_size_gb': maxSizeGb.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'max_size_gb': maxSizeGb};
}

/// Typed helper for the `per_database_settings` block of
/// `azurerm_mssql_elasticpool` (derived from provider schema).
@immutable
final class MssqlElasticpoolPerDatabaseSettings {
  const MssqlElasticpoolPerDatabaseSettings({
    required this.maxCapacity,
    required this.minCapacity,
  });

  final TfArg<num> maxCapacity;

  final TfArg<num> minCapacity;

  @internal
  Map<String, Object?> encode() => {
    'max_capacity': maxCapacity.toTfJson(),
    'min_capacity': minCapacity.toTfJson(),
  };
}

/// Typed helper for the `sku` block of
/// `azurerm_mssql_elasticpool` (derived from provider schema).
@immutable
final class MssqlElasticpoolSku {
  const MssqlElasticpoolSku({
    required this.capacity,
    this.family,
    required this.name,
    required this.tier,
  });

  final TfArg<num> capacity;

  final MssqlElasticpoolFamily? family;

  final MssqlElasticpoolSkuName name;

  final MssqlElasticpoolTier tier;

  @internal
  Map<String, Object?> encode() => {
    'capacity': capacity.toTfJson(),
    'family': ?family?.toTfJson(),
    'name': name.toTfJson(),
    'tier': tier.toTfJson(),
  };
}

/// `family` — derived from the provider schema description.
extension type const MssqlElasticpoolFamily._(TfArg<String> _)
    implements TfArg<String> {
  MssqlElasticpoolFamily.variable(String name) : this._(TfArg.variable(name));
  MssqlElasticpoolFamily.expression(String template)
    : this._(TfArg.expression(template));
  const MssqlElasticpoolFamily.arg(TfArg<String> arg) : this._(arg);

  static const gen4 = MssqlElasticpoolFamily._(TfArgLiteral('Gen4'));
  static const gen5 = MssqlElasticpoolFamily._(TfArgLiteral('Gen5'));
  static const fsv2 = MssqlElasticpoolFamily._(TfArgLiteral('Fsv2'));
  static const dc = MssqlElasticpoolFamily._(TfArgLiteral('DC'));
  static const moprms = MssqlElasticpoolFamily._(TfArgLiteral('MOPRMS'));
  static const prms = MssqlElasticpoolFamily._(TfArgLiteral('PRMS'));

  static const List<MssqlElasticpoolFamily> values = [
    gen4,
    gen5,
    fsv2,
    dc,
    moprms,
    prms,
  ];
}

/// `name` — derived from the provider schema description.
extension type const MssqlElasticpoolSkuName._(TfArg<String> _)
    implements TfArg<String> {
  MssqlElasticpoolSkuName.variable(String name) : this._(TfArg.variable(name));
  MssqlElasticpoolSkuName.expression(String template)
    : this._(TfArg.expression(template));
  const MssqlElasticpoolSkuName.arg(TfArg<String> arg) : this._(arg);

  static const basicPool = MssqlElasticpoolSkuName._(TfArgLiteral('BasicPool'));
  static const standardPool = MssqlElasticpoolSkuName._(
    TfArgLiteral('StandardPool'),
  );
  static const premiumPool = MssqlElasticpoolSkuName._(
    TfArgLiteral('PremiumPool'),
  );
  static const gpGen4 = MssqlElasticpoolSkuName._(TfArgLiteral('GP_Gen4'));
  static const gpGen5 = MssqlElasticpoolSkuName._(TfArgLiteral('GP_Gen5'));
  static const gpFsv2 = MssqlElasticpoolSkuName._(TfArgLiteral('GP_Fsv2'));
  static const gpDc = MssqlElasticpoolSkuName._(TfArgLiteral('GP_DC'));
  static const bcGen4 = MssqlElasticpoolSkuName._(TfArgLiteral('BC_Gen4'));
  static const bcGen5 = MssqlElasticpoolSkuName._(TfArgLiteral('BC_Gen5'));
  static const bcDc = MssqlElasticpoolSkuName._(TfArgLiteral('BC_DC'));
  static const hsGen5 = MssqlElasticpoolSkuName._(TfArgLiteral('HS_Gen5'));
  static const hsPrms = MssqlElasticpoolSkuName._(TfArgLiteral('HS_PRMS'));
  static const hsMoprms = MssqlElasticpoolSkuName._(TfArgLiteral('HS_MOPRMS'));

  static const List<MssqlElasticpoolSkuName> values = [
    basicPool,
    standardPool,
    premiumPool,
    gpGen4,
    gpGen5,
    gpFsv2,
    gpDc,
    bcGen4,
    bcGen5,
    bcDc,
    hsGen5,
    hsPrms,
    hsMoprms,
  ];
}

/// `tier` — derived from the provider schema description.
extension type const MssqlElasticpoolTier._(TfArg<String> _)
    implements TfArg<String> {
  MssqlElasticpoolTier.variable(String name) : this._(TfArg.variable(name));
  MssqlElasticpoolTier.expression(String template)
    : this._(TfArg.expression(template));
  const MssqlElasticpoolTier.arg(TfArg<String> arg) : this._(arg);

  static const basic = MssqlElasticpoolTier._(TfArgLiteral('Basic'));
  static const standard = MssqlElasticpoolTier._(TfArgLiteral('Standard'));
  static const premium = MssqlElasticpoolTier._(TfArgLiteral('Premium'));
  static const generalPurpose = MssqlElasticpoolTier._(
    TfArgLiteral('GeneralPurpose'),
  );
  static const businessCritical = MssqlElasticpoolTier._(
    TfArgLiteral('BusinessCritical'),
  );
  static const hyperscale = MssqlElasticpoolTier._(TfArgLiteral('Hyperscale'));

  static const List<MssqlElasticpoolTier> values = [
    basic,
    standard,
    premium,
    generalPurpose,
    businessCritical,
    hyperscale,
  ];
}

/// Factory wrapper for `azurerm_mssql_elasticpool`.
///
/// Allows you to manage an Azure SQL Elastic Pool.
final class AzurermMssqlElasticpool extends Resource {
  AzurermMssqlElasticpool(
    super.localName, {
    MssqlElasticpoolEnclaveType? enclaveType,
    TfArg<num>? highAvailabilityReplicaCount,
    MssqlElasticpoolLicenseType? licenseType,
    required TfArg<String> location,
    MssqlElasticpoolMaintenanceConfigurationName? maintenanceConfigurationName,
    MssqlElasticpoolMaxSize? maxSize,
    required TfArg<String> name,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    required RefTo<AzurermMssqlServer> serverName,
    TfArg<Map<String, String>>? tags,
    TfArg<bool>? zoneRedundant,
    required MssqlElasticpoolPerDatabaseSettings perDatabaseSettings,
    required MssqlElasticpoolSku sku,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'enclave_type': ?enclaveType,
           'high_availability_replica_count': ?highAvailabilityReplicaCount,
           'license_type': ?licenseType,
           'location': location,
           'maintenance_configuration_name': ?maintenanceConfigurationName,
           ...?maxSize?.argMap,
           'name': name,
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'server_name': serverName.encodeAs('name'),
           'tags': ?tags,
           'zone_redundant': ?zoneRedundant,
           'per_database_settings': TfArg.literal(perDatabaseSettings.encode()),
           'sku': TfArg.literal(sku.encode()),
         },
       );

  static const String tfType = 'azurerm_mssql_elasticpool';

  @override
  Set<String> get sensitiveFields => _azurermMssqlElasticpoolSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermMssqlElasticpool>`.
  RefTo<AzurermMssqlElasticpool> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `enclave_type` attribute.
  TfRef<String> get enclaveType =>
      TfRef.attribute<String>(this, 'enclave_type');

  /// Reference to `high_availability_replica_count` attribute.
  TfRef<num> get highAvailabilityReplicaCount =>
      TfRef.attribute<num>(this, 'high_availability_replica_count');

  /// Reference to `license_type` attribute.
  TfRef<String> get licenseType =>
      TfRef.attribute<String>(this, 'license_type');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `maintenance_configuration_name` attribute.
  TfRef<String> get maintenanceConfigurationName =>
      TfRef.attribute<String>(this, 'maintenance_configuration_name');

  /// Reference to `max_size_bytes` attribute.
  TfRef<num> get maxSizeBytes => TfRef.attribute<num>(this, 'max_size_bytes');

  /// Reference to `max_size_gb` attribute.
  TfRef<num> get maxSizeGb => TfRef.attribute<num>(this, 'max_size_gb');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `server_name` attribute.
  TfRef<String> get serverName => TfRef.attribute<String>(this, 'server_name');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `zone_redundant` attribute.
  TfRef<bool> get zoneRedundant =>
      TfRef.attribute<bool>(this, 'zone_redundant');
}
