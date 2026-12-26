// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_region`.
const Set<String> _awsRegionSensitive = <String>{};

/// At most one of `name`, `region` on `data.aws_region`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.name(...)`.
sealed class DataRegionLookup {
  const DataRegionLookup();

  /// Sets `name`.
  const factory DataRegionLookup.name(TfArg<String> name) =
      DataRegionLookupName;

  /// Sets `region`.
  const factory DataRegionLookup.region(TfArg<String> region) =
      DataRegionLookupRegion;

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

/// The [DataRegionLookup.name] choice: sets `name`.
final class DataRegionLookupName extends DataRegionLookup {
  const DataRegionLookupName(this.name);

  final TfArg<String> name;

  @internal
  @override
  String get blockKey => 'name';

  @internal
  @override
  Map<String, Object?> encode() => {'name': name.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'name': name};
}

/// The [DataRegionLookup.region] choice: sets `region`.
final class DataRegionLookupRegion extends DataRegionLookup {
  const DataRegionLookupRegion(this.region);

  final TfArg<String> region;

  @internal
  @override
  String get blockKey => 'region';

  @internal
  @override
  Map<String, Object?> encode() => {'region': region.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'region': region};
}

/// Factory wrapper for `aws_region`.
final class DataAwsRegion extends Data {
  DataAwsRegion(
    super.localName, {
    TfArg<String>? endpoint,
    DataRegionLookup? lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'endpoint': ?endpoint, ...?lookup?.argMap},
       );

  static const String tfType = 'aws_region';

  @override
  Set<String> get sensitiveFields => _awsRegionSensitive;

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `endpoint` attribute.
  TfRef<String> get endpoint => TfRef.attribute<String>(this, 'endpoint');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
