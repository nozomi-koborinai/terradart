// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_docdb_orderable_db_instance`.
const Set<String> _awsDocdbOrderableDbInstanceSensitive = <String>{};

/// At most one of `instance_class`, `preferred_instance_classes` on `data.aws_docdb_orderable_db_instance`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.instanceClass(...)`.
sealed class DataDocdbOrderableDbInstanceSelection {
  const DataDocdbOrderableDbInstanceSelection();

  /// Sets `instance_class`.
  const factory DataDocdbOrderableDbInstanceSelection.instanceClass(
    TfArg<String> instanceClass,
  ) = DataDocdbOrderableDbInstanceSelectionInstanceClass;

  /// Sets `preferred_instance_classes`.
  const factory DataDocdbOrderableDbInstanceSelection.preferredInstanceClasses(
    TfArg<List<String>> preferredInstanceClasses,
  ) = DataDocdbOrderableDbInstanceSelectionPreferredInstanceClasses;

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

/// The [DataDocdbOrderableDbInstanceSelection.instanceClass] choice: sets `instance_class`.
final class DataDocdbOrderableDbInstanceSelectionInstanceClass
    extends DataDocdbOrderableDbInstanceSelection {
  const DataDocdbOrderableDbInstanceSelectionInstanceClass(this.instanceClass);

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

/// The [DataDocdbOrderableDbInstanceSelection.preferredInstanceClasses] choice: sets `preferred_instance_classes`.
final class DataDocdbOrderableDbInstanceSelectionPreferredInstanceClasses
    extends DataDocdbOrderableDbInstanceSelection {
  const DataDocdbOrderableDbInstanceSelectionPreferredInstanceClasses(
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

/// Factory wrapper for `aws_docdb_orderable_db_instance`.
final class DataAwsDocdbOrderableDbInstance extends Data {
  DataAwsDocdbOrderableDbInstance(
    super.localName, {
    TfArg<String>? engine,
    TfArg<String>? engineVersion,
    DataDocdbOrderableDbInstanceSelection? selection,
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

  static const String tfType = 'aws_docdb_orderable_db_instance';

  @override
  Set<String> get sensitiveFields => _awsDocdbOrderableDbInstanceSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `availability_zones` attribute.
  TfRef<List<String>> get availabilityZones =>
      TfRef.attribute<List<String>>(this, 'availability_zones');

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
