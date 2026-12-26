// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_outposts_outpost_instance_type`.
const Set<String> _awsOutpostsOutpostInstanceTypeSensitive = <String>{};

/// At most one of `instance_type`, `preferred_instance_types` on `data.aws_outposts_outpost_instance_type`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.instanceType(...)`.
sealed class DataOutpostsOutpostInstanceTypeSelection {
  const DataOutpostsOutpostInstanceTypeSelection();

  /// Sets `instance_type`.
  const factory DataOutpostsOutpostInstanceTypeSelection.instanceType(
    TfArg<String> instanceType,
  ) = DataOutpostsOutpostInstanceTypeSelectionInstanceType;

  /// Sets `preferred_instance_types`.
  const factory DataOutpostsOutpostInstanceTypeSelection.preferredInstanceTypes(
    TfArg<List<String>> preferredInstanceTypes,
  ) = DataOutpostsOutpostInstanceTypeSelectionPreferredInstanceTypes;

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

/// The [DataOutpostsOutpostInstanceTypeSelection.instanceType] choice: sets `instance_type`.
final class DataOutpostsOutpostInstanceTypeSelectionInstanceType
    extends DataOutpostsOutpostInstanceTypeSelection {
  const DataOutpostsOutpostInstanceTypeSelectionInstanceType(this.instanceType);

  final TfArg<String> instanceType;

  @internal
  @override
  String get blockKey => 'instance_type';

  @internal
  @override
  Map<String, Object?> encode() => {'instance_type': instanceType.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'instance_type': instanceType};
}

/// The [DataOutpostsOutpostInstanceTypeSelection.preferredInstanceTypes] choice: sets `preferred_instance_types`.
final class DataOutpostsOutpostInstanceTypeSelectionPreferredInstanceTypes
    extends DataOutpostsOutpostInstanceTypeSelection {
  const DataOutpostsOutpostInstanceTypeSelectionPreferredInstanceTypes(
    this.preferredInstanceTypes,
  );

  final TfArg<List<String>> preferredInstanceTypes;

  @internal
  @override
  String get blockKey => 'preferred_instance_types';

  @internal
  @override
  Map<String, Object?> encode() => {
    'preferred_instance_types': preferredInstanceTypes.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'preferred_instance_types': preferredInstanceTypes,
  };
}

/// Factory wrapper for `aws_outposts_outpost_instance_type`.
final class DataAwsOutpostsOutpostInstanceType extends Data {
  DataAwsOutpostsOutpostInstanceType(
    super.localName, {
    required TfArg<String> arn,
    DataOutpostsOutpostInstanceTypeSelection? selection,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'arn': arn, ...?selection?.argMap, 'region': ?region},
       );

  static const String tfType = 'aws_outposts_outpost_instance_type';

  @override
  Set<String> get sensitiveFields => _awsOutpostsOutpostInstanceTypeSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `instance_type` attribute.
  TfRef<String> get instanceType =>
      TfRef.attribute<String>(this, 'instance_type');

  /// Reference to `preferred_instance_types` attribute.
  TfRef<List<String>> get preferredInstanceTypes =>
      TfRef.attribute<List<String>>(this, 'preferred_instance_types');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
