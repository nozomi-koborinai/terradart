// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_organization.dart';

/// Sensitive field paths for `cloudflare_organization`.
const Set<String> _cloudflareOrganizationSensitive = <String>{};

/// Exactly one of `organization_id`, `filter` on `data.cloudflare_organization`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.organizationId(...)`.
sealed class DataOrganizationLookup {
  const DataOrganizationLookup();

  /// Sets `organization_id`.
  const factory DataOrganizationLookup.organizationId(
    TfArg<String> organizationId,
  ) = DataOrganizationLookupOrganizationId;

  /// Sets `filter`.
  const factory DataOrganizationLookup.filter(DataOrganizationFilter filter) =
      DataOrganizationLookupFilter;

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

/// The [DataOrganizationLookup.organizationId] choice: sets `organization_id`.
final class DataOrganizationLookupOrganizationId
    extends DataOrganizationLookup {
  const DataOrganizationLookupOrganizationId(this.organizationId);

  final TfArg<String> organizationId;

  @internal
  @override
  String get blockKey => 'organization_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'organization_id': organizationId.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'organization_id': organizationId};
}

/// The [DataOrganizationLookup.filter] choice: sets `filter`.
final class DataOrganizationLookupFilter extends DataOrganizationLookup {
  const DataOrganizationLookupFilter(this.filter);

  final DataOrganizationFilter filter;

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
/// `cloudflare_organization` (derived from provider schema).
@immutable
final class DataOrganizationFilter {
  const DataOrganizationFilter({
    this.direction,
    this.id,
    this.orderBy,
    this.pageSize,
    this.pageToken,
    this.containing,
    this.member,
    this.name,
    this.parent,
  });

  final DataOrganizationDirection? direction;

  final TfArg<List<String>>? id;

  final DataOrganizationOrderBy? orderBy;

  final TfArg<num>? pageSize;

  final TfArg<String>? pageToken;

  final DataOrganizationContaining? containing;

  final DataOrganizationMember? member;

  final DataOrganizationFilterName? name;

  final DataOrganizationParent? parent;

  @internal
  Map<String, Object?> encode() => {
    'direction': ?direction?.toTfJson(),
    'id': ?id?.toTfJson(),
    'order_by': ?orderBy?.toTfJson(),
    'page_size': ?pageSize?.toTfJson(),
    'page_token': ?pageToken?.toTfJson(),
    'containing': ?containing?.encode(),
    'member': ?member?.encode(),
    'name': ?name?.encode(),
    'parent': ?parent?.encode(),
  };
}

/// `direction` — derived from the provider schema description.
extension type const DataOrganizationDirection._(TfArg<String> _)
    implements TfArg<String> {
  DataOrganizationDirection.variable(String name)
    : this._(TfArg.variable(name));
  DataOrganizationDirection.expression(String template)
    : this._(TfArg.expression(template));
  const DataOrganizationDirection.arg(TfArg<String> arg) : this._(arg);

  static const asc = DataOrganizationDirection._(TfArgLiteral('asc'));
  static const desc = DataOrganizationDirection._(TfArgLiteral('desc'));

  static const List<DataOrganizationDirection> values = [asc, desc];
}

/// `order_by` — derived from the provider schema description.
extension type const DataOrganizationOrderBy._(TfArg<String> _)
    implements TfArg<String> {
  DataOrganizationOrderBy.variable(String name) : this._(TfArg.variable(name));
  DataOrganizationOrderBy.expression(String template)
    : this._(TfArg.expression(template));
  const DataOrganizationOrderBy.arg(TfArg<String> arg) : this._(arg);

  static const name = DataOrganizationOrderBy._(TfArgLiteral('name'));

  static const List<DataOrganizationOrderBy> values = [name];
}

/// Typed helper for the `filter.containing` block of
/// `cloudflare_organization` (derived from provider schema).
@immutable
final class DataOrganizationContaining {
  const DataOrganizationContaining({
    this.account,
    this.organization,
    this.user,
  });

  final TfArg<String>? account;

  final TfArg<String>? organization;

  final TfArg<String>? user;

  @internal
  Map<String, Object?> encode() => {
    'account': ?account?.toTfJson(),
    'organization': ?organization?.toTfJson(),
    'user': ?user?.toTfJson(),
  };
}

/// Typed helper for the `filter.member` block of
/// `cloudflare_organization` (derived from provider schema).
@immutable
final class DataOrganizationMember {
  const DataOrganizationMember({this.email});

  final TfArg<String>? email;

  @internal
  Map<String, Object?> encode() => {'email': ?email?.toTfJson()};
}

/// Typed helper for the `filter.name` block of
/// `cloudflare_organization` (derived from provider schema).
@immutable
final class DataOrganizationFilterName {
  const DataOrganizationFilterName({
    this.contains,
    this.endsWith,
    this.startsWith,
  });

  final TfArg<String>? contains;

  final TfArg<String>? endsWith;

  final TfArg<String>? startsWith;

  @internal
  Map<String, Object?> encode() => {
    'contains': ?contains?.toTfJson(),
    'ends_with': ?endsWith?.toTfJson(),
    'starts_with': ?startsWith?.toTfJson(),
  };
}

/// Typed helper for the `filter.parent` block of
/// `cloudflare_organization` (derived from provider schema).
@immutable
final class DataOrganizationParent {
  const DataOrganizationParent({this.id});

  final TfArg<String>? id;

  @internal
  Map<String, Object?> encode() => {'id': ?id?.toTfJson()};
}

/// Factory wrapper for `cloudflare_organization`.
///
/// Accepted Permissions
///
/// - `User Details Read` - `User Details Write`
///
/// User API tokens can list and create Organizations, but reading, updating, or
/// deleting an Organization requires a Global API key and your registered email
/// address. The `cloudflare_organization` Terraform resource therefore requires
/// a Global API key for its full lifecycle.
///
/// See [Organizations authentication
/// limitations](https://developers.cloudflare.com/fundamentals/organizations/limitations/#api-authentication)
/// for credential compatibility by operation. Each endpoint’s **Security**
/// section lists its supported authentication methods, with **Accepted
/// Permissions** where applicable.
final class DataCloudflareOrganization extends Data {
  DataCloudflareOrganization(
    super.localName, {
    required DataOrganizationLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {...lookup.argMap});

  static const String tfType = 'cloudflare_organization';

  @override
  Set<String> get sensitiveFields => _cloudflareOrganizationSensitive;

  /// A reference to the `cloudflare_organization` this data source reads, for
  /// arguments typed `RefTo<CloudflareOrganization>`.
  RefTo<CloudflareOrganization> get ref => refAs<CloudflareOrganization>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `organization_id` attribute.
  TfRef<String> get organizationId =>
      TfRef.attribute<String>(this, 'organization_id');
}
