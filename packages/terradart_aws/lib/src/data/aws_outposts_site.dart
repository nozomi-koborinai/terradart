// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_outposts_site`.
const Set<String> _awsOutpostsSiteSensitive = <String>{};

/// Exactly one of `id`, `name` on `data.aws_outposts_site`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.id(...)`.
sealed class DataOutpostsSiteLookup {
  const DataOutpostsSiteLookup();

  /// Sets `id`.
  const factory DataOutpostsSiteLookup.id(TfArg<String> id) =
      DataOutpostsSiteLookupId;

  /// Sets `name`.
  const factory DataOutpostsSiteLookup.name(TfArg<String> name) =
      DataOutpostsSiteLookupName;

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

/// The [DataOutpostsSiteLookup.id] choice: sets `id`.
final class DataOutpostsSiteLookupId extends DataOutpostsSiteLookup {
  const DataOutpostsSiteLookupId(this.id);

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

/// The [DataOutpostsSiteLookup.name] choice: sets `name`.
final class DataOutpostsSiteLookupName extends DataOutpostsSiteLookup {
  const DataOutpostsSiteLookupName(this.name);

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

/// Factory wrapper for `aws_outposts_site`.
final class DataAwsOutpostsSite extends Data {
  DataAwsOutpostsSite(
    super.localName, {
    required DataOutpostsSiteLookup lookup,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...lookup.argMap, 'region': ?region},
       );

  static const String tfType = 'aws_outposts_site';

  @override
  Set<String> get sensitiveFields => _awsOutpostsSiteSensitive;

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
