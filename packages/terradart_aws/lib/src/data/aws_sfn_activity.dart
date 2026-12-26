// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../sfn/aws_sfn_activity.dart';

/// Sensitive field paths for `aws_sfn_activity`.
const Set<String> _awsSfnActivitySensitive = <String>{};

/// Exactly one of `arn`, `name` on `data.aws_sfn_activity`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.arn(...)`.
sealed class DataSfnActivityLookup {
  const DataSfnActivityLookup();

  /// Sets `arn`.
  const factory DataSfnActivityLookup.arn(TfArg<String> arn) =
      DataSfnActivityLookupArn;

  /// Sets `name`.
  const factory DataSfnActivityLookup.name(TfArg<String> name) =
      DataSfnActivityLookupName;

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

/// The [DataSfnActivityLookup.arn] choice: sets `arn`.
final class DataSfnActivityLookupArn extends DataSfnActivityLookup {
  const DataSfnActivityLookupArn(this.arn);

  final TfArg<String> arn;

  @internal
  @override
  String get blockKey => 'arn';

  @internal
  @override
  Map<String, Object?> encode() => {'arn': arn.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'arn': arn};
}

/// The [DataSfnActivityLookup.name] choice: sets `name`.
final class DataSfnActivityLookupName extends DataSfnActivityLookup {
  const DataSfnActivityLookupName(this.name);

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

/// Factory wrapper for `aws_sfn_activity`.
final class DataAwsSfnActivity extends Data {
  DataAwsSfnActivity(
    super.localName, {
    required DataSfnActivityLookup lookup,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...lookup.argMap, 'region': ?region},
       );

  static const String tfType = 'aws_sfn_activity';

  @override
  Set<String> get sensitiveFields => _awsSfnActivitySensitive;

  /// A reference to the `aws_sfn_activity` this data source reads, for
  /// arguments typed `RefTo<AwsSfnActivity>`.
  RefTo<AwsSfnActivity> get ref => refAs<AwsSfnActivity>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `creation_date` attribute.
  TfRef<String> get creationDate =>
      TfRef.attribute<String>(this, 'creation_date');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
