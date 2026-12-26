// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../pipeline/cloudflare_pipeline.dart' show CloudflarePipeline;
import '../pipeline/cloudflare_pipeline_sink.dart';

/// Sensitive field paths for `cloudflare_pipeline_sink`.
const Set<String> _cloudflarePipelineSinkSensitive = <String>{};

/// Exactly one of `sink_id`, `filter` on `data.cloudflare_pipeline_sink`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.sinkId(...)`.
sealed class DataPipelineSinkLookup {
  const DataPipelineSinkLookup();

  /// Sets `sink_id`.
  const factory DataPipelineSinkLookup.sinkId(TfArg<String> sinkId) =
      DataPipelineSinkLookupSinkId;

  /// Sets `filter`.
  const factory DataPipelineSinkLookup.filter(DataPipelineSinkFilter filter) =
      DataPipelineSinkLookupFilter;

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

/// The [DataPipelineSinkLookup.sinkId] choice: sets `sink_id`.
final class DataPipelineSinkLookupSinkId extends DataPipelineSinkLookup {
  const DataPipelineSinkLookupSinkId(this.sinkId);

  final TfArg<String> sinkId;

  @internal
  @override
  String get blockKey => 'sink_id';

  @internal
  @override
  Map<String, Object?> encode() => {'sink_id': sinkId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'sink_id': sinkId};
}

/// The [DataPipelineSinkLookup.filter] choice: sets `filter`.
final class DataPipelineSinkLookupFilter extends DataPipelineSinkLookup {
  const DataPipelineSinkLookupFilter(this.filter);

  final DataPipelineSinkFilter filter;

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
/// `cloudflare_pipeline_sink` (derived from provider schema).
@immutable
final class DataPipelineSinkFilter {
  const DataPipelineSinkFilter({
    this.direction,
    this.name,
    this.orderBy,
    this.pipelineId,
  });

  final DataPipelineSinkDirection? direction;

  final TfArg<String>? name;

  final DataPipelineSinkOrderBy? orderBy;

  final RefTo<CloudflarePipeline>? pipelineId;

  @internal
  Map<String, Object?> encode() => {
    'direction': ?direction?.toTfJson(),
    'name': ?name?.toTfJson(),
    'order_by': ?orderBy?.toTfJson(),
    'pipeline_id': ?pipelineId?.encodeAs('id').toTfJson(),
  };
}

/// `direction` — derived from the provider schema description.
extension type const DataPipelineSinkDirection._(TfArg<String> _)
    implements TfArg<String> {
  DataPipelineSinkDirection.variable(String name)
    : this._(TfArg.variable(name));
  DataPipelineSinkDirection.expression(String template)
    : this._(TfArg.expression(template));
  const DataPipelineSinkDirection.arg(TfArg<String> arg) : this._(arg);

  static const asc = DataPipelineSinkDirection._(TfArgLiteral('asc'));
  static const desc = DataPipelineSinkDirection._(TfArgLiteral('desc'));

  static const List<DataPipelineSinkDirection> values = [asc, desc];
}

/// `order_by` — derived from the provider schema description.
extension type const DataPipelineSinkOrderBy._(TfArg<String> _)
    implements TfArg<String> {
  DataPipelineSinkOrderBy.variable(String name) : this._(TfArg.variable(name));
  DataPipelineSinkOrderBy.expression(String template)
    : this._(TfArg.expression(template));
  const DataPipelineSinkOrderBy.arg(TfArg<String> arg) : this._(arg);

  static const name = DataPipelineSinkOrderBy._(TfArgLiteral('name'));
  static const createdAt = DataPipelineSinkOrderBy._(
    TfArgLiteral('created_at'),
  );

  static const List<DataPipelineSinkOrderBy> values = [name, createdAt];
}

/// Factory wrapper for `cloudflare_pipeline_sink`.
///
/// Accepted Permissions
///
/// - `Pipelines Read` - `Pipelines Write`
final class DataCloudflarePipelineSink extends Data {
  DataCloudflarePipelineSink(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    required DataPipelineSinkLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': ?accountId?.encodeAs('id'), ...lookup.argMap},
       );

  static const String tfType = 'cloudflare_pipeline_sink';

  @override
  Set<String> get sensitiveFields => _cloudflarePipelineSinkSensitive;

  /// A reference to the `cloudflare_pipeline_sink` this data source reads, for
  /// arguments typed `RefTo<CloudflarePipelineSink>`.
  RefTo<CloudflarePipelineSink> get ref => refAs<CloudflarePipelineSink>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `latest` attribute.
  TfRef<num> get latest => TfRef.attribute<num>(this, 'latest');

  /// Reference to `modified_at` attribute.
  TfRef<String> get modifiedAt => TfRef.attribute<String>(this, 'modified_at');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');

  /// Reference to `version` attribute.
  TfRef<num> get version => TfRef.attribute<num>(this, 'version');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `sink_id` attribute.
  TfRef<String> get sinkId => TfRef.attribute<String>(this, 'sink_id');
}
