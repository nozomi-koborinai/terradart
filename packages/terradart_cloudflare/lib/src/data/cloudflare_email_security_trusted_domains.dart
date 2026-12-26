// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../email/cloudflare_email_security_trusted_domains.dart';

/// Sensitive field paths for `cloudflare_email_security_trusted_domains`.
const Set<String> _cloudflareEmailSecurityTrustedDomainsSensitive = <String>{};

/// Exactly one of `trusted_domain_id`, `filter` on `data.cloudflare_email_security_trusted_domains`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.trustedDomainId(...)`.
sealed class DataEmailSecurityTrustedDomainsLookup {
  const DataEmailSecurityTrustedDomainsLookup();

  /// Sets `trusted_domain_id`.
  const factory DataEmailSecurityTrustedDomainsLookup.trustedDomainId(
    TfArg<String> trustedDomainId,
  ) = DataEmailSecurityTrustedDomainsLookupTrustedDomainId;

  /// Sets `filter`.
  const factory DataEmailSecurityTrustedDomainsLookup.filter(
    DataEmailSecurityTrustedDomainsFilter filter,
  ) = DataEmailSecurityTrustedDomainsLookupFilter;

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

/// The [DataEmailSecurityTrustedDomainsLookup.trustedDomainId] choice: sets `trusted_domain_id`.
final class DataEmailSecurityTrustedDomainsLookupTrustedDomainId
    extends DataEmailSecurityTrustedDomainsLookup {
  const DataEmailSecurityTrustedDomainsLookupTrustedDomainId(
    this.trustedDomainId,
  );

  final TfArg<String> trustedDomainId;

  @internal
  @override
  String get blockKey => 'trusted_domain_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'trusted_domain_id': trustedDomainId.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'trusted_domain_id': trustedDomainId,
  };
}

/// The [DataEmailSecurityTrustedDomainsLookup.filter] choice: sets `filter`.
final class DataEmailSecurityTrustedDomainsLookupFilter
    extends DataEmailSecurityTrustedDomainsLookup {
  const DataEmailSecurityTrustedDomainsLookupFilter(this.filter);

  final DataEmailSecurityTrustedDomainsFilter filter;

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
/// `cloudflare_email_security_trusted_domains` (derived from provider schema).
@immutable
final class DataEmailSecurityTrustedDomainsFilter {
  const DataEmailSecurityTrustedDomainsFilter({
    this.direction,
    this.isRecent,
    this.isSimilarity,
    this.order,
    this.pattern,
    this.search,
  });

  final DataEmailSecurityTrustedDomainsDirection? direction;

  final TfArg<bool>? isRecent;

  final TfArg<bool>? isSimilarity;

  final DataEmailSecurityTrustedDomainsOrder? order;

  final TfArg<String>? pattern;

  final TfArg<String>? search;

  @internal
  Map<String, Object?> encode() => {
    'direction': ?direction?.toTfJson(),
    'is_recent': ?isRecent?.toTfJson(),
    'is_similarity': ?isSimilarity?.toTfJson(),
    'order': ?order?.toTfJson(),
    'pattern': ?pattern?.toTfJson(),
    'search': ?search?.toTfJson(),
  };
}

/// `direction` — derived from the provider schema description.
extension type const DataEmailSecurityTrustedDomainsDirection._(TfArg<String> _)
    implements TfArg<String> {
  DataEmailSecurityTrustedDomainsDirection.variable(String name)
    : this._(TfArg.variable(name));
  DataEmailSecurityTrustedDomainsDirection.expression(String template)
    : this._(TfArg.expression(template));
  const DataEmailSecurityTrustedDomainsDirection.arg(TfArg<String> arg)
    : this._(arg);

  static const asc = DataEmailSecurityTrustedDomainsDirection._(
    TfArgLiteral('asc'),
  );
  static const desc = DataEmailSecurityTrustedDomainsDirection._(
    TfArgLiteral('desc'),
  );

  static const List<DataEmailSecurityTrustedDomainsDirection> values = [
    asc,
    desc,
  ];
}

/// `order` — derived from the provider schema description.
extension type const DataEmailSecurityTrustedDomainsOrder._(TfArg<String> _)
    implements TfArg<String> {
  DataEmailSecurityTrustedDomainsOrder.variable(String name)
    : this._(TfArg.variable(name));
  DataEmailSecurityTrustedDomainsOrder.expression(String template)
    : this._(TfArg.expression(template));
  const DataEmailSecurityTrustedDomainsOrder.arg(TfArg<String> arg)
    : this._(arg);

  static const pattern = DataEmailSecurityTrustedDomainsOrder._(
    TfArgLiteral('pattern'),
  );
  static const createdAt = DataEmailSecurityTrustedDomainsOrder._(
    TfArgLiteral('created_at'),
  );

  static const List<DataEmailSecurityTrustedDomainsOrder> values = [
    pattern,
    createdAt,
  ];
}

/// Factory wrapper for `cloudflare_email_security_trusted_domains`.
///
/// Accepted Permissions
///
/// - `Cloud Email Security: Read` - `Cloud Email Security: Write`
final class DataCloudflareEmailSecurityTrustedDomains extends Data {
  DataCloudflareEmailSecurityTrustedDomains(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    required DataEmailSecurityTrustedDomainsLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': ?accountId?.encodeAs('id'), ...lookup.argMap},
       );

  static const String tfType = 'cloudflare_email_security_trusted_domains';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareEmailSecurityTrustedDomainsSensitive;

  /// A reference to the `cloudflare_email_security_trusted_domains` this data source reads, for
  /// arguments typed `RefTo<CloudflareEmailSecurityTrustedDomains>`.
  RefTo<CloudflareEmailSecurityTrustedDomains> get ref =>
      refAs<CloudflareEmailSecurityTrustedDomains>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `comments` attribute.
  TfRef<String> get comments => TfRef.attribute<String>(this, 'comments');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `is_recent` attribute.
  TfRef<bool> get isRecent => TfRef.attribute<bool>(this, 'is_recent');

  /// Reference to `is_regex` attribute.
  TfRef<bool> get isRegex => TfRef.attribute<bool>(this, 'is_regex');

  /// Reference to `is_similarity` attribute.
  TfRef<bool> get isSimilarity => TfRef.attribute<bool>(this, 'is_similarity');

  /// Reference to `last_modified` attribute.
  TfRef<String> get lastModified =>
      TfRef.attribute<String>(this, 'last_modified');

  /// Reference to `modified_at` attribute.
  TfRef<String> get modifiedAt => TfRef.attribute<String>(this, 'modified_at');

  /// Reference to `pattern` attribute.
  TfRef<String> get pattern => TfRef.attribute<String>(this, 'pattern');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `trusted_domain_id` attribute.
  TfRef<String> get trustedDomainId =>
      TfRef.attribute<String>(this, 'trusted_domain_id');
}
