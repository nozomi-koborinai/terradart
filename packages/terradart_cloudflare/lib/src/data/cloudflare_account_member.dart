// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../account/cloudflare_account_member.dart';

/// Sensitive field paths for `cloudflare_account_member`.
const Set<String> _cloudflareAccountMemberSensitive = <String>{};

/// Exactly one of `member_id`, `filter` on `data.cloudflare_account_member`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.memberId(...)`.
sealed class DataAccountMemberLookup {
  const DataAccountMemberLookup();

  /// Sets `member_id`.
  const factory DataAccountMemberLookup.memberId(TfArg<String> memberId) =
      DataAccountMemberLookupMemberId;

  /// Sets `filter`.
  const factory DataAccountMemberLookup.filter(DataAccountMemberFilter filter) =
      DataAccountMemberLookupFilter;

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

/// The [DataAccountMemberLookup.memberId] choice: sets `member_id`.
final class DataAccountMemberLookupMemberId extends DataAccountMemberLookup {
  const DataAccountMemberLookupMemberId(this.memberId);

  final TfArg<String> memberId;

  @internal
  @override
  String get blockKey => 'member_id';

  @internal
  @override
  Map<String, Object?> encode() => {'member_id': memberId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'member_id': memberId};
}

/// The [DataAccountMemberLookup.filter] choice: sets `filter`.
final class DataAccountMemberLookupFilter extends DataAccountMemberLookup {
  const DataAccountMemberLookupFilter(this.filter);

  final DataAccountMemberFilter filter;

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
/// `cloudflare_account_member` (derived from provider schema).
@immutable
final class DataAccountMemberFilter {
  const DataAccountMemberFilter({this.direction, this.order, this.status});

  final DataAccountMemberDirection? direction;

  final DataAccountMemberOrder? order;

  final DataAccountMemberFilterStatus? status;

  @internal
  Map<String, Object?> encode() => {
    'direction': ?direction?.toTfJson(),
    'order': ?order?.toTfJson(),
    'status': ?status?.toTfJson(),
  };
}

/// `direction` — derived from the provider schema description.
extension type const DataAccountMemberDirection._(TfArg<String> _)
    implements TfArg<String> {
  DataAccountMemberDirection.variable(String name)
    : this._(TfArg.variable(name));
  DataAccountMemberDirection.expression(String template)
    : this._(TfArg.expression(template));
  const DataAccountMemberDirection.arg(TfArg<String> arg) : this._(arg);

  static const asc = DataAccountMemberDirection._(TfArgLiteral('asc'));
  static const desc = DataAccountMemberDirection._(TfArgLiteral('desc'));

  static const List<DataAccountMemberDirection> values = [asc, desc];
}

/// `order` — derived from the provider schema description.
extension type const DataAccountMemberOrder._(TfArg<String> _)
    implements TfArg<String> {
  DataAccountMemberOrder.variable(String name) : this._(TfArg.variable(name));
  DataAccountMemberOrder.expression(String template)
    : this._(TfArg.expression(template));
  const DataAccountMemberOrder.arg(TfArg<String> arg) : this._(arg);

  static const userFirstName = DataAccountMemberOrder._(
    TfArgLiteral('user.first_name'),
  );
  static const userLastName = DataAccountMemberOrder._(
    TfArgLiteral('user.last_name'),
  );
  static const userEmail = DataAccountMemberOrder._(TfArgLiteral('user.email'));
  static const status = DataAccountMemberOrder._(TfArgLiteral('status'));

  static const List<DataAccountMemberOrder> values = [
    userFirstName,
    userLastName,
    userEmail,
    status,
  ];
}

/// `status` — derived from the provider schema description.
extension type const DataAccountMemberFilterStatus._(TfArg<String> _)
    implements TfArg<String> {
  DataAccountMemberFilterStatus.variable(String name)
    : this._(TfArg.variable(name));
  DataAccountMemberFilterStatus.expression(String template)
    : this._(TfArg.expression(template));
  const DataAccountMemberFilterStatus.arg(TfArg<String> arg) : this._(arg);

  static const accepted = DataAccountMemberFilterStatus._(
    TfArgLiteral('accepted'),
  );
  static const pending = DataAccountMemberFilterStatus._(
    TfArgLiteral('pending'),
  );
  static const rejected = DataAccountMemberFilterStatus._(
    TfArgLiteral('rejected'),
  );

  static const List<DataAccountMemberFilterStatus> values = [
    accepted,
    pending,
    rejected,
  ];
}

/// Factory wrapper for `cloudflare_account_member`.
///
/// Accepted Permissions
///
/// - `Account Settings Read` - `Account Settings Write` - `SCIM Provisioning`
final class DataCloudflareAccountMember extends Data {
  DataCloudflareAccountMember(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    required DataAccountMemberLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': ?accountId?.encodeAs('id'), ...lookup.argMap},
       );

  static const String tfType = 'cloudflare_account_member';

  @override
  Set<String> get sensitiveFields => _cloudflareAccountMemberSensitive;

  /// A reference to the `cloudflare_account_member` this data source reads, for
  /// arguments typed `RefTo<CloudflareAccountMember>`.
  RefTo<CloudflareAccountMember> get ref => refAs<CloudflareAccountMember>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `email` attribute.
  TfRef<String> get email => TfRef.attribute<String>(this, 'email');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `member_id` attribute.
  TfRef<String> get memberId => TfRef.attribute<String>(this, 'member_id');
}
