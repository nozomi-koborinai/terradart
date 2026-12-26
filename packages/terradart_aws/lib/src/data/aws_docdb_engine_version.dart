// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_docdb_engine_version`.
const Set<String> _awsDocdbEngineVersionSensitive = <String>{};

/// At most one of `preferred_versions`, `version` on `data.aws_docdb_engine_version`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.preferredVersions(...)`.
sealed class DataDocdbEngineVersionSelection {
  const DataDocdbEngineVersionSelection();

  /// Sets `preferred_versions`.
  const factory DataDocdbEngineVersionSelection.preferredVersions(
    TfArg<List<String>> preferredVersions,
  ) = DataDocdbEngineVersionSelectionPreferredVersions;

  /// Sets `version`.
  const factory DataDocdbEngineVersionSelection.version(TfArg<String> version) =
      DataDocdbEngineVersionSelectionVersion;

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

/// The [DataDocdbEngineVersionSelection.preferredVersions] choice: sets `preferred_versions`.
final class DataDocdbEngineVersionSelectionPreferredVersions
    extends DataDocdbEngineVersionSelection {
  const DataDocdbEngineVersionSelectionPreferredVersions(
    this.preferredVersions,
  );

  final TfArg<List<String>> preferredVersions;

  @internal
  @override
  String get blockKey => 'preferred_versions';

  @internal
  @override
  Map<String, Object?> encode() => {
    'preferred_versions': preferredVersions.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'preferred_versions': preferredVersions,
  };
}

/// The [DataDocdbEngineVersionSelection.version] choice: sets `version`.
final class DataDocdbEngineVersionSelectionVersion
    extends DataDocdbEngineVersionSelection {
  const DataDocdbEngineVersionSelectionVersion(this.version);

  final TfArg<String> version;

  @internal
  @override
  String get blockKey => 'version';

  @internal
  @override
  Map<String, Object?> encode() => {'version': version.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'version': version};
}

/// Factory wrapper for `aws_docdb_engine_version`.
final class DataAwsDocdbEngineVersion extends Data {
  DataAwsDocdbEngineVersion(
    super.localName, {
    TfArg<String>? engine,
    TfArg<String>? parameterGroupFamily,
    DataDocdbEngineVersionSelection? selection,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'engine': ?engine,
           'parameter_group_family': ?parameterGroupFamily,
           ...?selection?.argMap,
           'region': ?region,
         },
       );

  static const String tfType = 'aws_docdb_engine_version';

  @override
  Set<String> get sensitiveFields => _awsDocdbEngineVersionSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `engine_description` attribute.
  TfRef<String> get engineDescription =>
      TfRef.attribute<String>(this, 'engine_description');

  /// Reference to `exportable_log_types` attribute.
  TfRef<List<String>> get exportableLogTypes =>
      TfRef.attribute<List<String>>(this, 'exportable_log_types');

  /// Reference to `supports_log_exports_to_cloudwatch` attribute.
  TfRef<bool> get supportsLogExportsToCloudwatch =>
      TfRef.attribute<bool>(this, 'supports_log_exports_to_cloudwatch');

  /// Reference to `valid_upgrade_targets` attribute.
  TfRef<List<String>> get validUpgradeTargets =>
      TfRef.attribute<List<String>>(this, 'valid_upgrade_targets');

  /// Reference to `version_description` attribute.
  TfRef<String> get versionDescription =>
      TfRef.attribute<String>(this, 'version_description');

  /// Reference to `engine` attribute.
  TfRef<String> get engine => TfRef.attribute<String>(this, 'engine');

  /// Reference to `parameter_group_family` attribute.
  TfRef<String> get parameterGroupFamily =>
      TfRef.attribute<String>(this, 'parameter_group_family');

  /// Reference to `preferred_versions` attribute.
  TfRef<List<String>> get preferredVersions =>
      TfRef.attribute<List<String>>(this, 'preferred_versions');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `version` attribute.
  TfRef<String> get version => TfRef.attribute<String>(this, 'version');
}
