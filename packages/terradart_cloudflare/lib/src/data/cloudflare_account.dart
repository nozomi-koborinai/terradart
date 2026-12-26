// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart';

/// Sensitive field paths for `cloudflare_account`.
const Set<String> _cloudflareAccountSensitive = <String>{};

/// Exactly one of `account_id`, `filter` on `data.cloudflare_account`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.accountId(...)`.
sealed class DataAccountLookup {
  const DataAccountLookup();

  /// Sets `account_id`.
  const factory DataAccountLookup.accountId(TfArg<String> accountId) =
      DataAccountLookupAccountId;

  /// Sets `filter`.
  const factory DataAccountLookup.filter(DataAccountFilter filter) =
      DataAccountLookupFilter;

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

/// The [DataAccountLookup.accountId] choice: sets `account_id`.
final class DataAccountLookupAccountId extends DataAccountLookup {
  const DataAccountLookupAccountId(this.accountId);

  final TfArg<String> accountId;

  @internal
  @override
  String get blockKey => 'account_id';

  @internal
  @override
  Map<String, Object?> encode() => {'account_id': accountId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'account_id': accountId};
}

/// The [DataAccountLookup.filter] choice: sets `filter`.
final class DataAccountLookupFilter extends DataAccountLookup {
  const DataAccountLookupFilter(this.filter);

  final DataAccountFilter filter;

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
/// `cloudflare_account` (derived from provider schema).
@immutable
final class DataAccountFilter {
  const DataAccountFilter({this.direction, this.name});

  final DataAccountDirection? direction;

  final TfArg<String>? name;

  @internal
  Map<String, Object?> encode() => {
    'direction': ?direction?.toTfJson(),
    'name': ?name?.toTfJson(),
  };
}

/// `direction` — derived from the provider schema description.
extension type const DataAccountDirection._(TfArg<String> _)
    implements TfArg<String> {
  DataAccountDirection.variable(String name) : this._(TfArg.variable(name));
  DataAccountDirection.expression(String template)
    : this._(TfArg.expression(template));
  const DataAccountDirection.arg(TfArg<String> arg) : this._(arg);

  static const asc = DataAccountDirection._(TfArgLiteral('asc'));
  static const desc = DataAccountDirection._(TfArgLiteral('desc'));

  static const List<DataAccountDirection> values = [asc, desc];
}

/// Factory wrapper for `cloudflare_account`.
///
/// Accepted Permissions
///
/// - `AI Search Index Engine` - `Account Abuse Protection PII Read` - `Account
/// Firewall Access Rules Read` - `Account Firewall Access Rules Write` -
/// `Account Security Center Insights Read` - `Account Security Center Insights
/// Write` - `Account Security Insights Partner Integrations Read` - `Account
/// Security Insights Partner Integrations Write` - `Account Settings Read` -
/// `Account Settings Write` - `Auto Rag Write Run Engine` - `Billing Read` -
/// `Billing Write` - `DDoS Botnet Feed Read` - `DDoS Botnet Feed Write` - `DDoS
/// Protection Read` - `DDoS Protection Write` - `DNS Firewall Read` - `DNS
/// Firewall Write` - `DNS View Read` - `DNS View Write` - `Load Balancers
/// Account Read` - `Load Balancers Account Write` - `Load Balancing: Monitors
/// and Pools Read` - `Load Balancing: Monitors and Pools Write` -
/// `Observability Read` - `Observability Write` - `SCIM Provisioning` - `Trust
/// and Safety Read` - `Trust and Safety Write` - `Workers Admin` - `Workers
/// Content Read-Only` - `Workers Editor` - `Workers KV Storage Read` - `Workers
/// KV Storage Write` - `Workers Metadata Read-Only` - `Workers R2 Storage
/// Metadata Read` - `Workers R2 Storage Read` - `Workers R2 Storage Write` -
/// `Workers Scripts Read` - `Workers Scripts Write` - `Workers Tail Read` -
/// `Zero Trust: PII Read`
final class DataCloudflareAccount extends Data {
  DataCloudflareAccount(
    super.localName, {
    required DataAccountLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {...lookup.argMap});

  static const String tfType = 'cloudflare_account';

  @override
  Set<String> get sensitiveFields => _cloudflareAccountSensitive;

  /// A reference to the `cloudflare_account` this data source reads, for
  /// arguments typed `RefTo<CloudflareAccount>`.
  RefTo<CloudflareAccount> get ref => refAs<CloudflareAccount>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_on` attribute.
  TfRef<String> get createdOn => TfRef.attribute<String>(this, 'created_on');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');
}
