// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;

/// Sensitive field paths for `cloudflare_zero_trust_casb_finding_types`.
const Set<String> _cloudflareZeroTrustCasbFindingTypesSensitive = <String>{};

/// Data Zero Trust Casb Finding Types enum for `direction`.
extension type const DataZeroTrustCasbFindingTypesDirection._(TfArg<String> _)
    implements TfArg<String> {
  DataZeroTrustCasbFindingTypesDirection.variable(String name)
    : this._(TfArg.variable(name));
  DataZeroTrustCasbFindingTypesDirection.expression(String template)
    : this._(TfArg.expression(template));
  const DataZeroTrustCasbFindingTypesDirection.arg(TfArg<String> arg)
    : this._(arg);

  static const asc = DataZeroTrustCasbFindingTypesDirection._(
    TfArgLiteral('asc'),
  );
  static const desc = DataZeroTrustCasbFindingTypesDirection._(
    TfArgLiteral('desc'),
  );

  static const List<DataZeroTrustCasbFindingTypesDirection> values = [
    asc,
    desc,
  ];
}

/// Data Zero Trust Casb Finding Types enum for `order`.
extension type const DataZeroTrustCasbFindingTypesOrder._(TfArg<String> _)
    implements TfArg<String> {
  DataZeroTrustCasbFindingTypesOrder.variable(String name)
    : this._(TfArg.variable(name));
  DataZeroTrustCasbFindingTypesOrder.expression(String template)
    : this._(TfArg.expression(template));
  const DataZeroTrustCasbFindingTypesOrder.arg(TfArg<String> arg) : this._(arg);

  static const created = DataZeroTrustCasbFindingTypesOrder._(
    TfArgLiteral('created'),
  );
  static const updated = DataZeroTrustCasbFindingTypesOrder._(
    TfArgLiteral('updated'),
  );
  static const matchCount = DataZeroTrustCasbFindingTypesOrder._(
    TfArgLiteral('match_count'),
  );
  static const name = DataZeroTrustCasbFindingTypesOrder._(
    TfArgLiteral('name'),
  );
  static const vendor = DataZeroTrustCasbFindingTypesOrder._(
    TfArgLiteral('vendor'),
  );
  static const type = DataZeroTrustCasbFindingTypesOrder._(
    TfArgLiteral('type'),
  );
  static const origin = DataZeroTrustCasbFindingTypesOrder._(
    TfArgLiteral('origin'),
  );
  static const severity = DataZeroTrustCasbFindingTypesOrder._(
    TfArgLiteral('severity'),
  );

  static const List<DataZeroTrustCasbFindingTypesOrder> values = [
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

/// Data Zero Trust Casb Finding Types enum for `origins`.
extension type const DataZeroTrustCasbFindingTypesOrigins._(TfArg<String> _)
    implements TfArg<String> {
  DataZeroTrustCasbFindingTypesOrigins.variable(String name)
    : this._(TfArg.variable(name));
  DataZeroTrustCasbFindingTypesOrigins.expression(String template)
    : this._(TfArg.expression(template));
  const DataZeroTrustCasbFindingTypesOrigins.arg(TfArg<String> arg)
    : this._(arg);
  DataZeroTrustCasbFindingTypesOrigins.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const custom = DataZeroTrustCasbFindingTypesOrigins._(
    TfArgLiteral('custom'),
  );
  static const system = DataZeroTrustCasbFindingTypesOrigins._(
    TfArgLiteral('system'),
  );

  static const List<DataZeroTrustCasbFindingTypesOrigins> values = [
    custom,
    system,
  ];
}

/// Data Zero Trust Casb Finding Types enum for `severities`.
extension type const DataZeroTrustCasbFindingTypesSeverities._(TfArg<String> _)
    implements TfArg<String> {
  DataZeroTrustCasbFindingTypesSeverities.variable(String name)
    : this._(TfArg.variable(name));
  DataZeroTrustCasbFindingTypesSeverities.expression(String template)
    : this._(TfArg.expression(template));
  const DataZeroTrustCasbFindingTypesSeverities.arg(TfArg<String> arg)
    : this._(arg);
  DataZeroTrustCasbFindingTypesSeverities.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const critical = DataZeroTrustCasbFindingTypesSeverities._(
    TfArgLiteral('critical'),
  );
  static const high = DataZeroTrustCasbFindingTypesSeverities._(
    TfArgLiteral('high'),
  );
  static const medium = DataZeroTrustCasbFindingTypesSeverities._(
    TfArgLiteral('medium'),
  );
  static const low = DataZeroTrustCasbFindingTypesSeverities._(
    TfArgLiteral('low'),
  );

  static const List<DataZeroTrustCasbFindingTypesSeverities> values = [
    critical,
    high,
    medium,
    low,
  ];
}

/// Data Zero Trust Casb Finding enum for `types`.
extension type const DataZeroTrustCasbFindingTypes._(TfArg<String> _)
    implements TfArg<String> {
  DataZeroTrustCasbFindingTypes.variable(String name)
    : this._(TfArg.variable(name));
  DataZeroTrustCasbFindingTypes.expression(String template)
    : this._(TfArg.expression(template));
  const DataZeroTrustCasbFindingTypes.arg(TfArg<String> arg) : this._(arg);
  DataZeroTrustCasbFindingTypes.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const content = DataZeroTrustCasbFindingTypes._(
    TfArgLiteral('Content'),
  );
  static const posture = DataZeroTrustCasbFindingTypes._(
    TfArgLiteral('Posture'),
  );

  static const List<DataZeroTrustCasbFindingTypes> values = [content, posture];
}

/// Data Zero Trust Casb Finding Types enum for `vendors`.
extension type const DataZeroTrustCasbFindingTypesVendors._(TfArg<String> _)
    implements TfArg<String> {
  DataZeroTrustCasbFindingTypesVendors.variable(String name)
    : this._(TfArg.variable(name));
  DataZeroTrustCasbFindingTypesVendors.expression(String template)
    : this._(TfArg.expression(template));
  const DataZeroTrustCasbFindingTypesVendors.arg(TfArg<String> arg)
    : this._(arg);
  DataZeroTrustCasbFindingTypesVendors.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const anthropic = DataZeroTrustCasbFindingTypesVendors._(
    TfArgLiteral('ANTHROPIC'),
  );
  static const aws = DataZeroTrustCasbFindingTypesVendors._(
    TfArgLiteral('AWS'),
  );
  static const bitbucket = DataZeroTrustCasbFindingTypesVendors._(
    TfArgLiteral('BITBUCKET'),
  );
  static const box = DataZeroTrustCasbFindingTypesVendors._(
    TfArgLiteral('BOX'),
  );
  static const confluence = DataZeroTrustCasbFindingTypesVendors._(
    TfArgLiteral('CONFLUENCE'),
  );
  static const dropbox = DataZeroTrustCasbFindingTypesVendors._(
    TfArgLiteral('DROPBOX'),
  );
  static const github = DataZeroTrustCasbFindingTypesVendors._(
    TfArgLiteral('GITHUB'),
  );
  static const googleCloudPlatform = DataZeroTrustCasbFindingTypesVendors._(
    TfArgLiteral('GOOGLE_CLOUD_PLATFORM'),
  );
  static const googleWorkspace = DataZeroTrustCasbFindingTypesVendors._(
    TfArgLiteral('GOOGLE_WORKSPACE'),
  );
  static const jira = DataZeroTrustCasbFindingTypesVendors._(
    TfArgLiteral('JIRA'),
  );
  static const microsoft = DataZeroTrustCasbFindingTypesVendors._(
    TfArgLiteral('MICROSOFT'),
  );
  static const openai = DataZeroTrustCasbFindingTypesVendors._(
    TfArgLiteral('OPENAI'),
  );
  static const salesforce = DataZeroTrustCasbFindingTypesVendors._(
    TfArgLiteral('SALESFORCE'),
  );
  static const servicenow = DataZeroTrustCasbFindingTypesVendors._(
    TfArgLiteral('SERVICENOW'),
  );
  static const slack = DataZeroTrustCasbFindingTypesVendors._(
    TfArgLiteral('SLACK'),
  );
  static const zoom = DataZeroTrustCasbFindingTypesVendors._(
    TfArgLiteral('ZOOM'),
  );

  static const List<DataZeroTrustCasbFindingTypesVendors> values = [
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

/// Factory wrapper for `cloudflare_zero_trust_casb_finding_types`.
///
/// Accepted Permissions
///
/// - `CASB Read` - `CASB Write` - `Zero Trust Read` - `Zero Trust Write`
final class DataCloudflareZeroTrustCasbFindingTypes extends Data {
  DataCloudflareZeroTrustCasbFindingTypes(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    DataZeroTrustCasbFindingTypesDirection? direction,
    TfArg<num>? maxItems,
    TfArg<String>? maxUpdatedAt,
    TfArg<String>? minUpdatedAt,
    DataZeroTrustCasbFindingTypesOrder? order,
    List<DataZeroTrustCasbFindingTypesOrigins>? origins,
    TfArg<bool>? quarantined,
    TfArg<String>? search,
    List<DataZeroTrustCasbFindingTypesSeverities>? severities,
    List<DataZeroTrustCasbFindingTypes>? types,
    List<DataZeroTrustCasbFindingTypesVendors>? vendors,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'direction': ?direction,
           'max_items': ?maxItems,
           'max_updated_at': ?maxUpdatedAt,
           'min_updated_at': ?minUpdatedAt,
           'order': ?order,
           'origins': ?origins?.encode(),
           'quarantined': ?quarantined,
           'search': ?search,
           'severities': ?severities?.encode(),
           'types': ?types?.encode(),
           'vendors': ?vendors?.encode(),
         },
       );

  static const String tfType = 'cloudflare_zero_trust_casb_finding_types';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustCasbFindingTypesSensitive;

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `direction` attribute.
  TfRef<String> get direction => TfRef.attribute<String>(this, 'direction');

  /// Reference to `max_items` attribute.
  TfRef<num> get maxItems => TfRef.attribute<num>(this, 'max_items');

  /// Reference to `max_updated_at` attribute.
  TfRef<String> get maxUpdatedAt =>
      TfRef.attribute<String>(this, 'max_updated_at');

  /// Reference to `min_updated_at` attribute.
  TfRef<String> get minUpdatedAt =>
      TfRef.attribute<String>(this, 'min_updated_at');

  /// Reference to `order` attribute.
  TfRef<String> get order => TfRef.attribute<String>(this, 'order');

  /// Reference to `origins` attribute.
  TfRef<List<String>> get origins =>
      TfRef.attribute<List<String>>(this, 'origins');

  /// Reference to `quarantined` attribute.
  TfRef<bool> get quarantined => TfRef.attribute<bool>(this, 'quarantined');

  /// Reference to `search` attribute.
  TfRef<String> get search => TfRef.attribute<String>(this, 'search');

  /// Reference to `severities` attribute.
  TfRef<List<String>> get severities =>
      TfRef.attribute<List<String>>(this, 'severities');

  /// Reference to `types` attribute.
  TfRef<List<String>> get types => TfRef.attribute<List<String>>(this, 'types');

  /// Reference to `vendors` attribute.
  TfRef<List<String>> get vendors =>
      TfRef.attribute<List<String>>(this, 'vendors');
}
