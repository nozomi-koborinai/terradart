// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_synthetics_runtime_version`.
const Set<String> _awsSyntheticsRuntimeVersionSensitive = <String>{};

/// Exactly one of `latest`, `version` on `data.aws_synthetics_runtime_version`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.latest(...)`.
sealed class DataSyntheticsRuntimeVersionSelection {
  const DataSyntheticsRuntimeVersionSelection();

  /// Sets `latest`.
  const factory DataSyntheticsRuntimeVersionSelection.latest(
    TfArg<bool> latest,
  ) = DataSyntheticsRuntimeVersionSelectionLatest;

  /// Sets `version`.
  const factory DataSyntheticsRuntimeVersionSelection.version(
    TfArg<String> version,
  ) = DataSyntheticsRuntimeVersionSelectionVersion;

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

/// The [DataSyntheticsRuntimeVersionSelection.latest] choice: sets `latest`.
final class DataSyntheticsRuntimeVersionSelectionLatest
    extends DataSyntheticsRuntimeVersionSelection {
  const DataSyntheticsRuntimeVersionSelectionLatest(this.latest);

  final TfArg<bool> latest;

  @internal
  @override
  String get blockKey => 'latest';

  @internal
  @override
  Map<String, Object?> encode() => {'latest': latest.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'latest': latest};
}

/// The [DataSyntheticsRuntimeVersionSelection.version] choice: sets `version`.
final class DataSyntheticsRuntimeVersionSelectionVersion
    extends DataSyntheticsRuntimeVersionSelection {
  const DataSyntheticsRuntimeVersionSelectionVersion(this.version);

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

/// Factory wrapper for `aws_synthetics_runtime_version`.
final class DataAwsSyntheticsRuntimeVersion extends Data {
  DataAwsSyntheticsRuntimeVersion(
    super.localName, {
    required DataSyntheticsRuntimeVersionSelection selection,
    required TfArg<String> prefix,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...selection.argMap, 'prefix': prefix, 'region': ?region},
       );

  static const String tfType = 'aws_synthetics_runtime_version';

  @override
  Set<String> get sensitiveFields => _awsSyntheticsRuntimeVersionSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `deprecation_date` attribute.
  TfRef<String> get deprecationDate =>
      TfRef.attribute<String>(this, 'deprecation_date');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `release_date` attribute.
  TfRef<String> get releaseDate =>
      TfRef.attribute<String>(this, 'release_date');

  /// Reference to `version_name` attribute.
  TfRef<String> get versionName =>
      TfRef.attribute<String>(this, 'version_name');

  /// Reference to `latest` attribute.
  TfRef<bool> get latest => TfRef.attribute<bool>(this, 'latest');

  /// Reference to `prefix` attribute.
  TfRef<String> get prefix => TfRef.attribute<String>(this, 'prefix');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `version` attribute.
  TfRef<String> get version => TfRef.attribute<String>(this, 'version');
}
