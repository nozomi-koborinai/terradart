// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../workers/cloudflare_workers_script.dart';

/// Sensitive field paths for `cloudflare_workers_script`.
const Set<String> _cloudflareWorkersScriptSensitive = <String>{};

/// Exactly one of `script_name`, `filter` on `data.cloudflare_workers_script`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.scriptName(...)`.
sealed class DataWorkersScriptLookup {
  const DataWorkersScriptLookup();

  /// Sets `script_name`.
  const factory DataWorkersScriptLookup.scriptName(TfArg<String> scriptName) =
      DataWorkersScriptLookupScriptName;

  /// Sets `filter`.
  const factory DataWorkersScriptLookup.filter(DataWorkersScriptFilter filter) =
      DataWorkersScriptLookupFilter;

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

/// The [DataWorkersScriptLookup.scriptName] choice: sets `script_name`.
final class DataWorkersScriptLookupScriptName extends DataWorkersScriptLookup {
  const DataWorkersScriptLookupScriptName(this.scriptName);

  final TfArg<String> scriptName;

  @internal
  @override
  String get blockKey => 'script_name';

  @internal
  @override
  Map<String, Object?> encode() => {'script_name': scriptName.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'script_name': scriptName};
}

/// The [DataWorkersScriptLookup.filter] choice: sets `filter`.
final class DataWorkersScriptLookupFilter extends DataWorkersScriptLookup {
  const DataWorkersScriptLookupFilter(this.filter);

  final DataWorkersScriptFilter filter;

  @internal
  @override
  String get blockKey => 'filter';

  @internal
  @override
  Map<String, Object?> encode() => {'filter': filter.encode()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'filter': TfArg.literal(filter.encode()),
  };
}

/// Typed helper for the `filter` block of
/// `cloudflare_workers_script` (derived from provider schema).
@immutable
final class DataWorkersScriptFilter {
  const DataWorkersScriptFilter({this.tags});

  final TfArg<String>? tags;

  @internal
  Map<String, Object?> encode() => {'tags': ?tags?.toTfJson()};
}

/// Factory wrapper for `cloudflare_workers_script`.
///
/// Accepted Permissions
///
/// - `Individual Workers Admin` - `Individual Workers Content Read-Only` -
/// `Individual Workers Editor` - `Individual Workers Metadata Read-Only` -
/// `Workers Admin` - `Workers Content Read-Only` - `Workers Editor` - `Workers
/// Metadata Read-Only` - `Workers Scripts Read` - `Workers Scripts Write` -
/// `Workers Tail Read`
final class DataCloudflareWorkersScript extends Data {
  DataCloudflareWorkersScript(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    required DataWorkersScriptLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': ?accountId?.encodeAs('id'), ...lookup.argMap},
       );

  static const String tfType = 'cloudflare_workers_script';

  @override
  Set<String> get sensitiveFields => _cloudflareWorkersScriptSensitive;

  /// A reference to the `cloudflare_workers_script` this data source reads, for
  /// arguments typed `RefTo<CloudflareWorkersScript>`.
  RefTo<CloudflareWorkersScript> get ref => refAs<CloudflareWorkersScript>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `script` attribute.
  TfRef<String> get script => TfRef.attribute<String>(this, 'script');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `script_name` attribute.
  TfRef<String> get scriptName => TfRef.attribute<String>(this, 'script_name');
}
