// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../email/cloudflare_email_security_impersonation_registry.dart';

/// Sensitive field paths for `cloudflare_email_security_impersonation_registry`.
const Set<String> _cloudflareEmailSecurityImpersonationRegistrySensitive =
    <String>{};

/// Exactly one of `impersonation_registry_id`, `filter` on `data.cloudflare_email_security_impersonation_registry`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.impersonationRegistryId(...)`.
sealed class DataEmailSecurityImpersonationRegistryLookup {
  const DataEmailSecurityImpersonationRegistryLookup();

  /// Sets `impersonation_registry_id`.
  const factory DataEmailSecurityImpersonationRegistryLookup.impersonationRegistryId(
    TfArg<String> impersonationRegistryId,
  ) = DataEmailSecurityImpersonationRegistryLookupImpersonationRegistryId;

  /// Sets `filter`.
  const factory DataEmailSecurityImpersonationRegistryLookup.filter(
    DataEmailSecurityImpersonationRegistryFilter filter,
  ) = DataEmailSecurityImpersonationRegistryLookupFilter;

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

/// The [DataEmailSecurityImpersonationRegistryLookup.impersonationRegistryId] choice: sets `impersonation_registry_id`.
final class DataEmailSecurityImpersonationRegistryLookupImpersonationRegistryId
    extends DataEmailSecurityImpersonationRegistryLookup {
  const DataEmailSecurityImpersonationRegistryLookupImpersonationRegistryId(
    this.impersonationRegistryId,
  );

  final TfArg<String> impersonationRegistryId;

  @internal
  @override
  String get blockKey => 'impersonation_registry_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'impersonation_registry_id': impersonationRegistryId.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'impersonation_registry_id': impersonationRegistryId,
  };
}

/// The [DataEmailSecurityImpersonationRegistryLookup.filter] choice: sets `filter`.
final class DataEmailSecurityImpersonationRegistryLookupFilter
    extends DataEmailSecurityImpersonationRegistryLookup {
  const DataEmailSecurityImpersonationRegistryLookupFilter(this.filter);

  final DataEmailSecurityImpersonationRegistryFilter filter;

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
/// `cloudflare_email_security_impersonation_registry` (derived from provider schema).
@immutable
final class DataEmailSecurityImpersonationRegistryFilter {
  const DataEmailSecurityImpersonationRegistryFilter({
    this.direction,
    this.order,
    this.provenance,
    this.search,
  });

  final DataEmailSecurityImpersonationRegistryDirection? direction;

  final DataEmailSecurityImpersonationRegistryOrder? order;

  final DataEmailSecurityImpersonationRegistryFilterProvenance? provenance;

  final TfArg<String>? search;

  @internal
  Map<String, Object?> encode() => {
    'direction': ?direction?.toTfJson(),
    'order': ?order?.toTfJson(),
    'provenance': ?provenance?.toTfJson(),
    'search': ?search?.toTfJson(),
  };
}

/// `direction` — derived from the provider schema description.
extension type const DataEmailSecurityImpersonationRegistryDirection._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataEmailSecurityImpersonationRegistryDirection.variable(String name)
    : this._(TfArg.variable(name));
  DataEmailSecurityImpersonationRegistryDirection.expression(String template)
    : this._(TfArg.expression(template));
  const DataEmailSecurityImpersonationRegistryDirection.arg(TfArg<String> arg)
    : this._(arg);

  static const asc = DataEmailSecurityImpersonationRegistryDirection._(
    TfArgLiteral('asc'),
  );
  static const desc = DataEmailSecurityImpersonationRegistryDirection._(
    TfArgLiteral('desc'),
  );

  static const List<DataEmailSecurityImpersonationRegistryDirection> values = [
    asc,
    desc,
  ];
}

/// `order` — derived from the provider schema description.
extension type const DataEmailSecurityImpersonationRegistryOrder._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataEmailSecurityImpersonationRegistryOrder.variable(String name)
    : this._(TfArg.variable(name));
  DataEmailSecurityImpersonationRegistryOrder.expression(String template)
    : this._(TfArg.expression(template));
  const DataEmailSecurityImpersonationRegistryOrder.arg(TfArg<String> arg)
    : this._(arg);

  static const name = DataEmailSecurityImpersonationRegistryOrder._(
    TfArgLiteral('name'),
  );
  static const email = DataEmailSecurityImpersonationRegistryOrder._(
    TfArgLiteral('email'),
  );
  static const createdAt = DataEmailSecurityImpersonationRegistryOrder._(
    TfArgLiteral('created_at'),
  );

  static const List<DataEmailSecurityImpersonationRegistryOrder> values = [
    name,
    email,
    createdAt,
  ];
}

/// `provenance` — derived from the provider schema description.
extension type const DataEmailSecurityImpersonationRegistryFilterProvenance._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataEmailSecurityImpersonationRegistryFilterProvenance.variable(String name)
    : this._(TfArg.variable(name));
  DataEmailSecurityImpersonationRegistryFilterProvenance.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const DataEmailSecurityImpersonationRegistryFilterProvenance.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const a1sInternal =
      DataEmailSecurityImpersonationRegistryFilterProvenance._(
        TfArgLiteral('A1S_INTERNAL'),
      );
  static const snoopyCasbOffice365 =
      DataEmailSecurityImpersonationRegistryFilterProvenance._(
        TfArgLiteral('SNOOPY-CASB_OFFICE_365'),
      );
  static const snoopyOffice365 =
      DataEmailSecurityImpersonationRegistryFilterProvenance._(
        TfArgLiteral('SNOOPY-OFFICE_365'),
      );
  static const snoopyGoogleDirectory =
      DataEmailSecurityImpersonationRegistryFilterProvenance._(
        TfArgLiteral('SNOOPY-GOOGLE_DIRECTORY'),
      );

  static const List<DataEmailSecurityImpersonationRegistryFilterProvenance>
  values = [
    a1sInternal,
    snoopyCasbOffice365,
    snoopyOffice365,
    snoopyGoogleDirectory,
  ];
}

/// Factory wrapper for `cloudflare_email_security_impersonation_registry`.
///
/// Accepted Permissions
///
/// - `Cloud Email Security: Read` - `Cloud Email Security: Write`
final class DataCloudflareEmailSecurityImpersonationRegistry extends Data {
  DataCloudflareEmailSecurityImpersonationRegistry(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    required DataEmailSecurityImpersonationRegistryLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': ?accountId?.encodeAs('id'), ...lookup.argMap},
       );

  static const String tfType =
      'cloudflare_email_security_impersonation_registry';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareEmailSecurityImpersonationRegistrySensitive;

  /// A reference to the `cloudflare_email_security_impersonation_registry` this data source reads, for
  /// arguments typed `RefTo<CloudflareEmailSecurityImpersonationRegistry>`.
  RefTo<CloudflareEmailSecurityImpersonationRegistry> get ref =>
      refAs<CloudflareEmailSecurityImpersonationRegistry>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `comments` attribute.
  TfRef<String> get comments => TfRef.attribute<String>(this, 'comments');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `directory_id` attribute.
  TfRef<num> get directoryId => TfRef.attribute<num>(this, 'directory_id');

  /// Reference to `directory_node_id` attribute.
  TfRef<num> get directoryNodeId =>
      TfRef.attribute<num>(this, 'directory_node_id');

  /// Reference to `email` attribute.
  TfRef<String> get email => TfRef.attribute<String>(this, 'email');

  /// Reference to `external_directory_node_id` attribute.
  TfRef<String> get externalDirectoryNodeId =>
      TfRef.attribute<String>(this, 'external_directory_node_id');

  /// Reference to `is_email_regex` attribute.
  TfRef<bool> get isEmailRegex => TfRef.attribute<bool>(this, 'is_email_regex');

  /// Reference to `last_modified` attribute.
  TfRef<String> get lastModified =>
      TfRef.attribute<String>(this, 'last_modified');

  /// Reference to `modified_at` attribute.
  TfRef<String> get modifiedAt => TfRef.attribute<String>(this, 'modified_at');

  /// Reference to `provenance` attribute.
  TfRef<String> get provenance => TfRef.attribute<String>(this, 'provenance');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `impersonation_registry_id` attribute.
  TfRef<String> get impersonationRegistryId =>
      TfRef.attribute<String>(this, 'impersonation_registry_id');
}
