// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../share/cloudflare_share.dart' show CloudflareShare;
import '../share/cloudflare_share_resource.dart';

/// Sensitive field paths for `cloudflare_share_resource`.
const Set<String> _cloudflareShareResourceSensitive = <String>{};

/// Exactly one of `share_resource_id`, `filter` on `data.cloudflare_share_resource`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.shareResourceId(...)`.
sealed class DataShareResourceLookup {
  const DataShareResourceLookup();

  /// Sets `share_resource_id`.
  const factory DataShareResourceLookup.shareResourceId(
    TfArg<String> shareResourceId,
  ) = DataShareResourceLookupShareResourceId;

  /// Sets `filter`.
  const factory DataShareResourceLookup.filter(DataShareResourceFilter filter) =
      DataShareResourceLookupFilter;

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

/// The [DataShareResourceLookup.shareResourceId] choice: sets `share_resource_id`.
final class DataShareResourceLookupShareResourceId
    extends DataShareResourceLookup {
  const DataShareResourceLookupShareResourceId(this.shareResourceId);

  final TfArg<String> shareResourceId;

  @internal
  @override
  String get blockKey => 'share_resource_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'share_resource_id': shareResourceId.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'share_resource_id': shareResourceId,
  };
}

/// The [DataShareResourceLookup.filter] choice: sets `filter`.
final class DataShareResourceLookupFilter extends DataShareResourceLookup {
  const DataShareResourceLookupFilter(this.filter);

  final DataShareResourceFilter filter;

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
/// `cloudflare_share_resource` (derived from provider schema).
@immutable
final class DataShareResourceFilter {
  const DataShareResourceFilter({this.resourceType, this.status});

  final DataShareResourceFilterResourceType? resourceType;

  final DataShareResourceFilterStatus? status;

  @internal
  Map<String, Object?> encode() => {
    'resource_type': ?resourceType?.toTfJson(),
    'status': ?status?.toTfJson(),
  };
}

/// `resource_type` — derived from the provider schema description.
extension type const DataShareResourceFilterResourceType._(TfArg<String> _)
    implements TfArg<String> {
  DataShareResourceFilterResourceType.variable(String name)
    : this._(TfArg.variable(name));
  DataShareResourceFilterResourceType.expression(String template)
    : this._(TfArg.expression(template));
  const DataShareResourceFilterResourceType.arg(TfArg<String> arg)
    : this._(arg);

  static const customRuleset = DataShareResourceFilterResourceType._(
    TfArgLiteral('custom-ruleset'),
  );
  static const gatewayPolicy = DataShareResourceFilterResourceType._(
    TfArgLiteral('gateway-policy'),
  );
  static const gatewayDestinationIp = DataShareResourceFilterResourceType._(
    TfArgLiteral('gateway-destination-ip'),
  );
  static const gatewayBlockPageSettings = DataShareResourceFilterResourceType._(
    TfArgLiteral('gateway-block-page-settings'),
  );
  static const gatewayExtendedEmailMatching =
      DataShareResourceFilterResourceType._(
        TfArgLiteral('gateway-extended-email-matching'),
      );
  static const idpFederationGrant = DataShareResourceFilterResourceType._(
    TfArgLiteral('idp-federation-grant'),
  );
  static const trustGrant = DataShareResourceFilterResourceType._(
    TfArgLiteral('trust-grant'),
  );

  static const List<DataShareResourceFilterResourceType> values = [
    customRuleset,
    gatewayPolicy,
    gatewayDestinationIp,
    gatewayBlockPageSettings,
    gatewayExtendedEmailMatching,
    idpFederationGrant,
    trustGrant,
  ];
}

/// `status` — derived from the provider schema description.
extension type const DataShareResourceFilterStatus._(TfArg<String> _)
    implements TfArg<String> {
  DataShareResourceFilterStatus.variable(String name)
    : this._(TfArg.variable(name));
  DataShareResourceFilterStatus.expression(String template)
    : this._(TfArg.expression(template));
  const DataShareResourceFilterStatus.arg(TfArg<String> arg) : this._(arg);

  static const active = DataShareResourceFilterStatus._(TfArgLiteral('active'));
  static const deleting = DataShareResourceFilterStatus._(
    TfArgLiteral('deleting'),
  );
  static const deleted = DataShareResourceFilterStatus._(
    TfArgLiteral('deleted'),
  );

  static const List<DataShareResourceFilterStatus> values = [
    active,
    deleting,
    deleted,
  ];
}

/// Factory wrapper for `cloudflare_share_resource`.
final class DataCloudflareShareResource extends Data {
  DataCloudflareShareResource(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required RefTo<CloudflareShare> shareId,
    required DataShareResourceLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'share_id': shareId.encodeAs('id'),
           ...lookup.argMap,
         },
       );

  static const String tfType = 'cloudflare_share_resource';

  @override
  Set<String> get sensitiveFields => _cloudflareShareResourceSensitive;

  /// A reference to the `cloudflare_share_resource` this data source reads, for
  /// arguments typed `RefTo<CloudflareShareResource>`.
  RefTo<CloudflareShareResource> get ref => refAs<CloudflareShareResource>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created` attribute.
  TfRef<String> get created => TfRef.attribute<String>(this, 'created');

  /// Reference to `meta` attribute.
  TfRef<String> get meta => TfRef.attribute<String>(this, 'meta');

  /// Reference to `modified` attribute.
  TfRef<String> get modified => TfRef.attribute<String>(this, 'modified');

  /// Reference to `resource_account_id` attribute.
  TfRef<String> get resourceAccountId =>
      TfRef.attribute<String>(this, 'resource_account_id');

  /// Reference to `resource_id` attribute.
  TfRef<String> get resourceId => TfRef.attribute<String>(this, 'resource_id');

  /// Reference to `resource_type` attribute.
  TfRef<String> get resourceType =>
      TfRef.attribute<String>(this, 'resource_type');

  /// Reference to `resource_version` attribute.
  TfRef<num> get resourceVersion =>
      TfRef.attribute<num>(this, 'resource_version');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `share_id` attribute.
  TfRef<String> get shareId => TfRef.attribute<String>(this, 'share_id');

  /// Reference to `share_resource_id` attribute.
  TfRef<String> get shareResourceId =>
      TfRef.attribute<String>(this, 'share_resource_id');
}
