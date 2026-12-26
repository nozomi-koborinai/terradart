// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../workers/cloudflare_worker.dart';

/// Sensitive field paths for `cloudflare_worker`.
const Set<String> _cloudflareWorkerSensitive = <String>{};

/// Exactly one of `worker_id`, `filter` on `data.cloudflare_worker`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.workerId(...)`.
sealed class DataWorkerLookup {
  const DataWorkerLookup();

  /// Sets `worker_id`.
  const factory DataWorkerLookup.workerId(TfArg<String> workerId) =
      DataWorkerLookupWorkerId;

  /// Sets `filter`.
  const factory DataWorkerLookup.filter(DataWorkerFilter filter) =
      DataWorkerLookupFilter;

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

/// The [DataWorkerLookup.workerId] choice: sets `worker_id`.
final class DataWorkerLookupWorkerId extends DataWorkerLookup {
  const DataWorkerLookupWorkerId(this.workerId);

  final TfArg<String> workerId;

  @internal
  @override
  String get blockKey => 'worker_id';

  @internal
  @override
  Map<String, Object?> encode() => {'worker_id': workerId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'worker_id': workerId};
}

/// The [DataWorkerLookup.filter] choice: sets `filter`.
final class DataWorkerLookupFilter extends DataWorkerLookup {
  const DataWorkerLookupFilter(this.filter);

  final DataWorkerFilter filter;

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
/// `cloudflare_worker` (derived from provider schema).
@immutable
final class DataWorkerFilter {
  const DataWorkerFilter({this.order, this.orderBy});

  final DataWorkerOrder? order;

  final DataWorkerOrderBy? orderBy;

  @internal
  Map<String, Object?> encode() => {
    'order': ?order?.toTfJson(),
    'order_by': ?orderBy?.toTfJson(),
  };
}

/// `order` — derived from the provider schema description.
extension type const DataWorkerOrder._(TfArg<String> _)
    implements TfArg<String> {
  DataWorkerOrder.variable(String name) : this._(TfArg.variable(name));
  DataWorkerOrder.expression(String template)
    : this._(TfArg.expression(template));
  const DataWorkerOrder.arg(TfArg<String> arg) : this._(arg);

  static const asc = DataWorkerOrder._(TfArgLiteral('asc'));
  static const desc = DataWorkerOrder._(TfArgLiteral('desc'));

  static const List<DataWorkerOrder> values = [asc, desc];
}

/// `order_by` — derived from the provider schema description.
extension type const DataWorkerOrderBy._(TfArg<String> _)
    implements TfArg<String> {
  DataWorkerOrderBy.variable(String name) : this._(TfArg.variable(name));
  DataWorkerOrderBy.expression(String template)
    : this._(TfArg.expression(template));
  const DataWorkerOrderBy.arg(TfArg<String> arg) : this._(arg);

  static const deployedOn = DataWorkerOrderBy._(TfArgLiteral('deployed_on'));
  static const updatedOn = DataWorkerOrderBy._(TfArgLiteral('updated_on'));
  static const createdOn = DataWorkerOrderBy._(TfArgLiteral('created_on'));
  static const name = DataWorkerOrderBy._(TfArgLiteral('name'));

  static const List<DataWorkerOrderBy> values = [
    deployedOn,
    updatedOn,
    createdOn,
    name,
  ];
}

/// Factory wrapper for `cloudflare_worker`.
///
/// Accepted Permissions
///
/// - `Individual Workers Admin` - `Individual Workers Content Read-Only` -
/// `Individual Workers Editor` - `Individual Workers Metadata Read-Only` -
/// `Workers Admin` - `Workers Content Read-Only` - `Workers Editor` - `Workers
/// Metadata Read-Only` - `Workers Scripts Read` - `Workers Scripts Write` -
/// `Workers Tail Read`
final class DataCloudflareWorker extends Data {
  DataCloudflareWorker(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    required DataWorkerLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': ?accountId?.encodeAs('id'), ...lookup.argMap},
       );

  static const String tfType = 'cloudflare_worker';

  @override
  Set<String> get sensitiveFields => _cloudflareWorkerSensitive;

  /// A reference to the `cloudflare_worker` this data source reads, for
  /// arguments typed `RefTo<CloudflareWorker>`.
  RefTo<CloudflareWorker> get ref => refAs<CloudflareWorker>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_on` attribute.
  TfRef<String> get createdOn => TfRef.attribute<String>(this, 'created_on');

  /// Reference to `deployed_on` attribute.
  TfRef<String> get deployedOn => TfRef.attribute<String>(this, 'deployed_on');

  /// Reference to `immutable_id` attribute.
  TfRef<String> get immutableId =>
      TfRef.attribute<String>(this, 'immutable_id');

  /// Reference to `logpush` attribute.
  TfRef<bool> get logpush => TfRef.attribute<bool>(this, 'logpush');

  /// Reference to `tags` attribute.
  TfRef<List<String>> get tags => TfRef.attribute<List<String>>(this, 'tags');

  /// Reference to `updated_on` attribute.
  TfRef<String> get updatedOn => TfRef.attribute<String>(this, 'updated_on');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `worker_id` attribute.
  TfRef<String> get workerId => TfRef.attribute<String>(this, 'worker_id');
}
