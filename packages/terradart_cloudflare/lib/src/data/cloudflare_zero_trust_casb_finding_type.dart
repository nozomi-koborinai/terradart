// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_casb_finding_type.dart';

/// Sensitive field paths for `cloudflare_zero_trust_casb_finding_type`.
const Set<String> _cloudflareZeroTrustCasbFindingTypeSensitive = <String>{};

/// Exactly one of `finding_type_id`, `filter` on `data.cloudflare_zero_trust_casb_finding_type`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.findingTypeId(...)`.
sealed class DataZeroTrustCasbFindingTypeLookup {
  const DataZeroTrustCasbFindingTypeLookup();

  /// Sets `finding_type_id`.
  const factory DataZeroTrustCasbFindingTypeLookup.findingTypeId(
    TfArg<String> findingTypeId,
  ) = DataZeroTrustCasbFindingTypeLookupFindingTypeId;

  /// Sets `filter`.
  const factory DataZeroTrustCasbFindingTypeLookup.filter(
    DataZeroTrustCasbFindingTypeFilter filter,
  ) = DataZeroTrustCasbFindingTypeLookupFilter;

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

/// The [DataZeroTrustCasbFindingTypeLookup.findingTypeId] choice: sets `finding_type_id`.
final class DataZeroTrustCasbFindingTypeLookupFindingTypeId
    extends DataZeroTrustCasbFindingTypeLookup {
  const DataZeroTrustCasbFindingTypeLookupFindingTypeId(this.findingTypeId);

  final TfArg<String> findingTypeId;

  @internal
  @override
  String get blockKey => 'finding_type_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'finding_type_id': findingTypeId.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'finding_type_id': findingTypeId};
}

/// The [DataZeroTrustCasbFindingTypeLookup.filter] choice: sets `filter`.
final class DataZeroTrustCasbFindingTypeLookupFilter
    extends DataZeroTrustCasbFindingTypeLookup {
  const DataZeroTrustCasbFindingTypeLookupFilter(this.filter);

  final DataZeroTrustCasbFindingTypeFilter filter;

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
/// `cloudflare_zero_trust_casb_finding_type` (derived from provider schema).
@immutable
final class DataZeroTrustCasbFindingTypeFilter {
  const DataZeroTrustCasbFindingTypeFilter({
    this.direction,
    this.maxUpdatedAt,
    this.minUpdatedAt,
    this.order,
    this.origins,
    this.quarantined,
    this.search,
    this.severities,
    this.types,
    this.vendors,
  });

  final DataZeroTrustCasbFindingTypeDirection? direction;

  final TfArg<String>? maxUpdatedAt;

  final TfArg<String>? minUpdatedAt;

  final DataZeroTrustCasbFindingTypeOrder? order;

  final List<DataZeroTrustCasbFindingTypeOrigins>? origins;

  final TfArg<bool>? quarantined;

  final TfArg<String>? search;

  final List<DataZeroTrustCasbFindingTypeSeverities>? severities;

  final List<DataZeroTrustCasbFindingTypeTypes>? types;

  final List<DataZeroTrustCasbFindingTypeVendors>? vendors;

  @internal
  Map<String, Object?> encode() => {
    'direction': ?direction?.toTfJson(),
    'max_updated_at': ?maxUpdatedAt?.toTfJson(),
    'min_updated_at': ?minUpdatedAt?.toTfJson(),
    'order': ?order?.toTfJson(),
    'origins': ?origins?.toTfJson(),
    'quarantined': ?quarantined?.toTfJson(),
    'search': ?search?.toTfJson(),
    'severities': ?severities?.toTfJson(),
    'types': ?types?.toTfJson(),
    'vendors': ?vendors?.toTfJson(),
  };
}

/// `direction` — derived from the provider schema description.
extension type const DataZeroTrustCasbFindingTypeDirection._(TfArg<String> _)
    implements TfArg<String> {
  DataZeroTrustCasbFindingTypeDirection.variable(String name)
    : this._(TfArg.variable(name));
  DataZeroTrustCasbFindingTypeDirection.expression(String template)
    : this._(TfArg.expression(template));
  const DataZeroTrustCasbFindingTypeDirection.arg(TfArg<String> arg)
    : this._(arg);

  static const asc = DataZeroTrustCasbFindingTypeDirection._(
    TfArgLiteral('asc'),
  );
  static const desc = DataZeroTrustCasbFindingTypeDirection._(
    TfArgLiteral('desc'),
  );

  static const List<DataZeroTrustCasbFindingTypeDirection> values = [asc, desc];
}

/// `order` — derived from the provider schema description.
extension type const DataZeroTrustCasbFindingTypeOrder._(TfArg<String> _)
    implements TfArg<String> {
  DataZeroTrustCasbFindingTypeOrder.variable(String name)
    : this._(TfArg.variable(name));
  DataZeroTrustCasbFindingTypeOrder.expression(String template)
    : this._(TfArg.expression(template));
  const DataZeroTrustCasbFindingTypeOrder.arg(TfArg<String> arg) : this._(arg);

  static const created = DataZeroTrustCasbFindingTypeOrder._(
    TfArgLiteral('created'),
  );
  static const updated = DataZeroTrustCasbFindingTypeOrder._(
    TfArgLiteral('updated'),
  );
  static const matchCount = DataZeroTrustCasbFindingTypeOrder._(
    TfArgLiteral('match_count'),
  );
  static const name = DataZeroTrustCasbFindingTypeOrder._(TfArgLiteral('name'));
  static const vendor = DataZeroTrustCasbFindingTypeOrder._(
    TfArgLiteral('vendor'),
  );
  static const type = DataZeroTrustCasbFindingTypeOrder._(TfArgLiteral('type'));
  static const origin = DataZeroTrustCasbFindingTypeOrder._(
    TfArgLiteral('origin'),
  );
  static const severity = DataZeroTrustCasbFindingTypeOrder._(
    TfArgLiteral('severity'),
  );

  static const List<DataZeroTrustCasbFindingTypeOrder> values = [
    created,
    updated,
    matchCount,
    name,
    vendor,
    type,
    origin,
    severity,
  ];
}

/// `origins` — derived from the provider schema description.
extension type const DataZeroTrustCasbFindingTypeOrigins._(TfArg<String> _)
    implements TfArg<String> {
  DataZeroTrustCasbFindingTypeOrigins.variable(String name)
    : this._(TfArg.variable(name));
  DataZeroTrustCasbFindingTypeOrigins.expression(String template)
    : this._(TfArg.expression(template));
  const DataZeroTrustCasbFindingTypeOrigins.arg(TfArg<String> arg)
    : this._(arg);
  DataZeroTrustCasbFindingTypeOrigins.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const custom = DataZeroTrustCasbFindingTypeOrigins._(
    TfArgLiteral('custom'),
  );
  static const system = DataZeroTrustCasbFindingTypeOrigins._(
    TfArgLiteral('system'),
  );

  static const List<DataZeroTrustCasbFindingTypeOrigins> values = [
    custom,
    system,
  ];
}

/// `severities` — derived from the provider schema description.
extension type const DataZeroTrustCasbFindingTypeSeverities._(TfArg<String> _)
    implements TfArg<String> {
  DataZeroTrustCasbFindingTypeSeverities.variable(String name)
    : this._(TfArg.variable(name));
  DataZeroTrustCasbFindingTypeSeverities.expression(String template)
    : this._(TfArg.expression(template));
  const DataZeroTrustCasbFindingTypeSeverities.arg(TfArg<String> arg)
    : this._(arg);
  DataZeroTrustCasbFindingTypeSeverities.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const critical = DataZeroTrustCasbFindingTypeSeverities._(
    TfArgLiteral('critical'),
  );
  static const high = DataZeroTrustCasbFindingTypeSeverities._(
    TfArgLiteral('high'),
  );
  static const medium = DataZeroTrustCasbFindingTypeSeverities._(
    TfArgLiteral('medium'),
  );
  static const low = DataZeroTrustCasbFindingTypeSeverities._(
    TfArgLiteral('low'),
  );

  static const List<DataZeroTrustCasbFindingTypeSeverities> values = [
    critical,
    high,
    medium,
    low,
  ];
}

/// `types` — derived from the provider schema description.
extension type const DataZeroTrustCasbFindingTypeTypes._(TfArg<String> _)
    implements TfArg<String> {
  DataZeroTrustCasbFindingTypeTypes.variable(String name)
    : this._(TfArg.variable(name));
  DataZeroTrustCasbFindingTypeTypes.expression(String template)
    : this._(TfArg.expression(template));
  const DataZeroTrustCasbFindingTypeTypes.arg(TfArg<String> arg) : this._(arg);
  DataZeroTrustCasbFindingTypeTypes.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const content = DataZeroTrustCasbFindingTypeTypes._(
    TfArgLiteral('Content'),
  );
  static const posture = DataZeroTrustCasbFindingTypeTypes._(
    TfArgLiteral('Posture'),
  );

  static const List<DataZeroTrustCasbFindingTypeTypes> values = [
    content,
    posture,
  ];
}

/// `vendors` — derived from the provider schema description.
extension type const DataZeroTrustCasbFindingTypeVendors._(TfArg<String> _)
    implements TfArg<String> {
  DataZeroTrustCasbFindingTypeVendors.variable(String name)
    : this._(TfArg.variable(name));
  DataZeroTrustCasbFindingTypeVendors.expression(String template)
    : this._(TfArg.expression(template));
  const DataZeroTrustCasbFindingTypeVendors.arg(TfArg<String> arg)
    : this._(arg);
  DataZeroTrustCasbFindingTypeVendors.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const anthropic = DataZeroTrustCasbFindingTypeVendors._(
    TfArgLiteral('ANTHROPIC'),
  );
  static const aws = DataZeroTrustCasbFindingTypeVendors._(TfArgLiteral('AWS'));
  static const bitbucket = DataZeroTrustCasbFindingTypeVendors._(
    TfArgLiteral('BITBUCKET'),
  );
  static const box = DataZeroTrustCasbFindingTypeVendors._(TfArgLiteral('BOX'));
  static const confluence = DataZeroTrustCasbFindingTypeVendors._(
    TfArgLiteral('CONFLUENCE'),
  );
  static const dropbox = DataZeroTrustCasbFindingTypeVendors._(
    TfArgLiteral('DROPBOX'),
  );
  static const github = DataZeroTrustCasbFindingTypeVendors._(
    TfArgLiteral('GITHUB'),
  );
  static const googleCloudPlatform = DataZeroTrustCasbFindingTypeVendors._(
    TfArgLiteral('GOOGLE_CLOUD_PLATFORM'),
  );
  static const googleWorkspace = DataZeroTrustCasbFindingTypeVendors._(
    TfArgLiteral('GOOGLE_WORKSPACE'),
  );
  static const jira = DataZeroTrustCasbFindingTypeVendors._(
    TfArgLiteral('JIRA'),
  );
  static const microsoft = DataZeroTrustCasbFindingTypeVendors._(
    TfArgLiteral('MICROSOFT'),
  );
  static const openai = DataZeroTrustCasbFindingTypeVendors._(
    TfArgLiteral('OPENAI'),
  );
  static const salesforce = DataZeroTrustCasbFindingTypeVendors._(
    TfArgLiteral('SALESFORCE'),
  );
  static const servicenow = DataZeroTrustCasbFindingTypeVendors._(
    TfArgLiteral('SERVICENOW'),
  );
  static const slack = DataZeroTrustCasbFindingTypeVendors._(
    TfArgLiteral('SLACK'),
  );
  static const zoom = DataZeroTrustCasbFindingTypeVendors._(
    TfArgLiteral('ZOOM'),
  );

  static const List<DataZeroTrustCasbFindingTypeVendors> values = [
    anthropic,
    aws,
    bitbucket,
    box,
    confluence,
    dropbox,
    github,
    googleCloudPlatform,
    googleWorkspace,
    jira,
    microsoft,
    openai,
    salesforce,
    servicenow,
    slack,
    zoom,
  ];
}

/// Factory wrapper for `cloudflare_zero_trust_casb_finding_type`.
///
/// Accepted Permissions
///
/// - `CASB Read` - `CASB Write` - `Zero Trust Read` - `Zero Trust Write`
final class DataCloudflareZeroTrustCasbFindingType extends Data {
  DataCloudflareZeroTrustCasbFindingType(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required DataZeroTrustCasbFindingTypeLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': accountId.encodeAs('id'), ...lookup.argMap},
       );

  static const String tfType = 'cloudflare_zero_trust_casb_finding_type';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustCasbFindingTypeSensitive;

  /// A reference to the `cloudflare_zero_trust_casb_finding_type` this data source reads, for
  /// arguments typed `RefTo<CloudflareZeroTrustCasbFindingType>`.
  RefTo<CloudflareZeroTrustCasbFindingType> get ref =>
      refAs<CloudflareZeroTrustCasbFindingType>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `applies_to_all_integrations` attribute.
  TfRef<bool> get appliesToAllIntegrations =>
      TfRef.attribute<bool>(this, 'applies_to_all_integrations');

  /// Reference to `asset_class` attribute.
  TfRef<String> get assetClass => TfRef.attribute<String>(this, 'asset_class');

  /// Reference to `asset_vendor` attribute.
  TfRef<String> get assetVendor =>
      TfRef.attribute<String>(this, 'asset_vendor');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `expression` attribute.
  TfRef<String> get expression => TfRef.attribute<String>(this, 'expression');

  /// Reference to `integration_ids` attribute.
  TfRef<List<String>> get integrationIds =>
      TfRef.attribute<List<String>>(this, 'integration_ids');

  /// Reference to `match_count` attribute.
  TfRef<num> get matchCount => TfRef.attribute<num>(this, 'match_count');

  /// Reference to `origin` attribute.
  TfRef<String> get origin => TfRef.attribute<String>(this, 'origin');

  /// Reference to `quarantined` attribute.
  TfRef<bool> get quarantined => TfRef.attribute<bool>(this, 'quarantined');

  /// Reference to `severity` attribute.
  TfRef<String> get severity => TfRef.attribute<String>(this, 'severity');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `vendor` attribute.
  TfRef<String> get vendor => TfRef.attribute<String>(this, 'vendor');

  /// Reference to `version` attribute.
  TfRef<num> get version => TfRef.attribute<num>(this, 'version');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `finding_type_id` attribute.
  TfRef<String> get findingTypeId =>
      TfRef.attribute<String>(this, 'finding_type_id');
}
