// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../appconfig/aws_appconfig_application.dart';

/// Sensitive field paths for `aws_appconfig_application`.
const Set<String> _awsAppconfigApplicationSensitive = <String>{};

/// Exactly one of `id`, `name` on `data.aws_appconfig_application`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.id(...)`.
sealed class DataAppconfigApplicationLookup {
  const DataAppconfigApplicationLookup();

  /// Sets `id`.
  const factory DataAppconfigApplicationLookup.id(TfArg<String> id) =
      DataAppconfigApplicationLookupId;

  /// Sets `name`.
  const factory DataAppconfigApplicationLookup.name(TfArg<String> name) =
      DataAppconfigApplicationLookupName;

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

/// The [DataAppconfigApplicationLookup.id] choice: sets `id`.
final class DataAppconfigApplicationLookupId
    extends DataAppconfigApplicationLookup {
  const DataAppconfigApplicationLookupId(this.id);

  final TfArg<String> id;

  @internal
  @override
  String get blockKey => 'id';

  @internal
  @override
  Map<String, Object?> encode() => {'id': id.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'id': id};
}

/// The [DataAppconfigApplicationLookup.name] choice: sets `name`.
final class DataAppconfigApplicationLookupName
    extends DataAppconfigApplicationLookup {
  const DataAppconfigApplicationLookupName(this.name);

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

/// Factory wrapper for `aws_appconfig_application`.
final class DataAwsAppconfigApplication extends Data {
  DataAwsAppconfigApplication(
    super.localName, {
    required DataAppconfigApplicationLookup lookup,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...lookup.argMap, 'region': ?region},
       );

  static const String tfType = 'aws_appconfig_application';

  @override
  Set<String> get sensitiveFields => _awsAppconfigApplicationSensitive;

  /// A reference to the `aws_appconfig_application` this data source reads, for
  /// arguments typed `RefTo<AwsAppconfigApplication>`.
  RefTo<AwsAppconfigApplication> get ref => refAs<AwsAppconfigApplication>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
