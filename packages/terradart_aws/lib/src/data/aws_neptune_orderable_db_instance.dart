// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_neptune_orderable_db_instance`.
const Set<String> _awsNeptuneOrderableDbInstanceSensitive = <String>{};

/// At most one of `instance_class`, `preferred_instance_classes` on `data.aws_neptune_orderable_db_instance`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.instanceClass(...)`.
sealed class DataNeptuneOrderableDbInstanceSelection {
  const DataNeptuneOrderableDbInstanceSelection();

  /// Sets `instance_class`.
  const factory DataNeptuneOrderableDbInstanceSelection.instanceClass(
    TfArg<String> instanceClass,
  ) = DataNeptuneOrderableDbInstanceSelectionInstanceClass;

  /// Sets `preferred_instance_classes`.
  const factory DataNeptuneOrderableDbInstanceSelection.preferredInstanceClasses(
    TfArg<List<String>> preferredInstanceClasses,
  ) = DataNeptuneOrderableDbInstanceSelectionPreferredInstanceClasses;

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

/// The [DataNeptuneOrderableDbInstanceSelection.instanceClass] choice: sets `instance_class`.
final class DataNeptuneOrderableDbInstanceSelectionInstanceClass
    extends DataNeptuneOrderableDbInstanceSelection {
  const DataNeptuneOrderableDbInstanceSelectionInstanceClass(
    this.instanceClass,
  );

  final TfArg<String> instanceClass;

  @internal
  @override
  String get blockKey => 'instance_class';

  @internal
  @override
  Map<String, Object?> encode() => {'instance_class': instanceClass.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'instance_class': instanceClass};
}

/// The [DataNeptuneOrderableDbInstanceSelection.preferredInstanceClasses] choice: sets `preferred_instance_classes`.
final class DataNeptuneOrderableDbInstanceSelectionPreferredInstanceClasses
    extends DataNeptuneOrderableDbInstanceSelection {
  const DataNeptuneOrderableDbInstanceSelectionPreferredInstanceClasses(
    this.preferredInstanceClasses,
  );

  final TfArg<List<String>> preferredInstanceClasses;

  @internal
  @override
  String get blockKey => 'preferred_instance_classes';

  @internal
  @override
  Map<String, Object?> encode() => {
    'preferred_instance_classes': preferredInstanceClasses.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'preferred_instance_classes': preferredInstanceClasses,
  };
}

/// Factory wrapper for `aws_neptune_orderable_db_instance`.
final class DataAwsNeptuneOrderableDbInstance extends Data {
  DataAwsNeptuneOrderableDbInstance(
    super.localName, {
    TfArg<String>? engine,
    TfArg<String>? engineVersion,
    DataNeptuneOrderableDbInstanceSelection? selection,
    TfArg<String>? licenseModel,
    TfArg<String>? region,
    TfArg<bool>? vpc,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'engine': ?engine,
           'engine_version': ?engineVersion,
           ...?selection?.argMap,
           'license_model': ?licenseModel,
           'region': ?region,
           'vpc': ?vpc,
         },
       );

  static const String tfType = 'aws_neptune_orderable_db_instance';

  @override
  Set<String> get sensitiveFields => _awsNeptuneOrderableDbInstanceSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `availability_zones` attribute.
  TfRef<List<String>> get availabilityZones =>
      TfRef.attribute<List<String>>(this, 'availability_zones');

  /// Reference to `max_iops_per_db_instance` attribute.
  TfRef<num> get maxIopsPerDbInstance =>
      TfRef.attribute<num>(this, 'max_iops_per_db_instance');

  /// Reference to `max_iops_per_gib` attribute.
  TfRef<num> get maxIopsPerGib =>
      TfRef.attribute<num>(this, 'max_iops_per_gib');

  /// Reference to `max_storage_size` attribute.
  TfRef<num> get maxStorageSize =>
      TfRef.attribute<num>(this, 'max_storage_size');

  /// Reference to `min_iops_per_db_instance` attribute.
  TfRef<num> get minIopsPerDbInstance =>
      TfRef.attribute<num>(this, 'min_iops_per_db_instance');

  /// Reference to `min_iops_per_gib` attribute.
  TfRef<num> get minIopsPerGib =>
      TfRef.attribute<num>(this, 'min_iops_per_gib');

  /// Reference to `min_storage_size` attribute.
  TfRef<num> get minStorageSize =>
      TfRef.attribute<num>(this, 'min_storage_size');

  /// Reference to `multi_az_capable` attribute.
  TfRef<bool> get multiAzCapable =>
      TfRef.attribute<bool>(this, 'multi_az_capable');

  /// Reference to `read_replica_capable` attribute.
  TfRef<bool> get readReplicaCapable =>
      TfRef.attribute<bool>(this, 'read_replica_capable');

  /// Reference to `storage_type` attribute.
  TfRef<String> get storageType =>
      TfRef.attribute<String>(this, 'storage_type');

  /// Reference to `supports_enhanced_monitoring` attribute.
  TfRef<bool> get supportsEnhancedMonitoring =>
      TfRef.attribute<bool>(this, 'supports_enhanced_monitoring');

  /// Reference to `supports_iam_database_authentication` attribute.
  TfRef<bool> get supportsIamDatabaseAuthentication =>
      TfRef.attribute<bool>(this, 'supports_iam_database_authentication');

  /// Reference to `supports_iops` attribute.
  TfRef<bool> get supportsIops => TfRef.attribute<bool>(this, 'supports_iops');

  /// Reference to `supports_performance_insights` attribute.
  TfRef<bool> get supportsPerformanceInsights =>
      TfRef.attribute<bool>(this, 'supports_performance_insights');

  /// Reference to `supports_storage_encryption` attribute.
  TfRef<bool> get supportsStorageEncryption =>
      TfRef.attribute<bool>(this, 'supports_storage_encryption');

  /// Reference to `engine` attribute.
  TfRef<String> get engine => TfRef.attribute<String>(this, 'engine');

  /// Reference to `engine_version` attribute.
  TfRef<String> get engineVersion =>
      TfRef.attribute<String>(this, 'engine_version');

  /// Reference to `instance_class` attribute.
  TfRef<String> get instanceClass =>
      TfRef.attribute<String>(this, 'instance_class');

  /// Reference to `license_model` attribute.
  TfRef<String> get licenseModel =>
      TfRef.attribute<String>(this, 'license_model');

  /// Reference to `preferred_instance_classes` attribute.
  TfRef<List<String>> get preferredInstanceClasses =>
      TfRef.attribute<List<String>>(this, 'preferred_instance_classes');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `vpc` attribute.
  TfRef<bool> get vpc => TfRef.attribute<bool>(this, 'vpc');
}
