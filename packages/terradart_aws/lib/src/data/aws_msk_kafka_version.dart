// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_msk_kafka_version`.
const Set<String> _awsMskKafkaVersionSensitive = <String>{};

/// Exactly one of `preferred_versions`, `version` on `data.aws_msk_kafka_version`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.preferredVersions(...)`.
sealed class DataMskKafkaVersionSelection {
  const DataMskKafkaVersionSelection();

  /// Sets `preferred_versions`.
  const factory DataMskKafkaVersionSelection.preferredVersions(
    TfArg<List<String>> preferredVersions,
  ) = DataMskKafkaVersionSelectionPreferredVersions;

  /// Sets `version`.
  const factory DataMskKafkaVersionSelection.version(TfArg<String> version) =
      DataMskKafkaVersionSelectionVersion;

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

/// The [DataMskKafkaVersionSelection.preferredVersions] choice: sets `preferred_versions`.
final class DataMskKafkaVersionSelectionPreferredVersions
    extends DataMskKafkaVersionSelection {
  const DataMskKafkaVersionSelectionPreferredVersions(this.preferredVersions);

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

/// The [DataMskKafkaVersionSelection.version] choice: sets `version`.
final class DataMskKafkaVersionSelectionVersion
    extends DataMskKafkaVersionSelection {
  const DataMskKafkaVersionSelectionVersion(this.version);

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

/// Factory wrapper for `aws_msk_kafka_version`.
final class DataAwsMskKafkaVersion extends Data {
  DataAwsMskKafkaVersion(
    super.localName, {
    required DataMskKafkaVersionSelection selection,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...selection.argMap, 'region': ?region},
       );

  static const String tfType = 'aws_msk_kafka_version';

  @override
  Set<String> get sensitiveFields => _awsMskKafkaVersionSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `preferred_versions` attribute.
  TfRef<List<String>> get preferredVersions =>
      TfRef.attribute<List<String>>(this, 'preferred_versions');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `version` attribute.
  TfRef<String> get version => TfRef.attribute<String>(this, 'version');
}
