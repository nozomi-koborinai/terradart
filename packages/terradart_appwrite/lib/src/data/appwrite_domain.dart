// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../domain/appwrite_domain.dart';

/// Sensitive field paths for `appwrite_domain`.
const Set<String> _appwriteDomainSensitive = <String>{};

/// Exactly one of `id`, `domain` on `data.appwrite_domain`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.id(...)`.
sealed class DataDomainLookup {
  const DataDomainLookup();

  /// Sets `id`.
  const factory DataDomainLookup.id(TfArg<String> id) = DataDomainLookupId;

  /// Sets `domain`.
  const factory DataDomainLookup.domain(TfArg<String> domain) =
      DataDomainLookupDomain;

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

/// The [DataDomainLookup.id] choice: sets `id`.
final class DataDomainLookupId extends DataDomainLookup {
  const DataDomainLookupId(this.id);

  final TfArg<String> id;

  @internal
  @override
  String get blockKey => 'id';

  @internal
  @override
  Map<String, Object?> encode() => {'id': id.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'id': id};
}

/// The [DataDomainLookup.domain] choice: sets `domain`.
final class DataDomainLookupDomain extends DataDomainLookup {
  const DataDomainLookupDomain(this.domain);

  final TfArg<String> domain;

  @internal
  @override
  String get blockKey => 'domain';

  @internal
  @override
  Map<String, Object?> encode() => {'domain': domain.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'domain': domain};
}

/// Factory wrapper for `appwrite_domain`.
///
/// Fetches a domain in an Appwrite organization by ID or by name. Use it to
/// manage the DNS records of a domain that Terraform does not own, such as one
/// bought through the Console.
final class DataAppwriteDomain extends Data {
  DataAppwriteDomain(
    super.localName, {
    required DataDomainLookup lookup,
    TfArg<String>? organizationId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...lookup.argMap, 'organization_id': ?organizationId},
       );

  static const String tfType = 'appwrite_domain';

  @override
  Set<String> get sensitiveFields => _appwriteDomainSensitive;

  /// A reference to the `appwrite_domain` this data source reads, for
  /// arguments typed `RefTo<AppwriteDomain>`.
  RefTo<AppwriteDomain> get ref => refAs<AppwriteDomain>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `appwrite_nameservers` attribute.
  TfRef<List<String>> get appwriteNameservers =>
      TfRef.attribute<List<String>>(this, 'appwrite_nameservers');

  /// Reference to `auto_renewal` attribute.
  TfRef<bool> get autoRenewal => TfRef.attribute<bool>(this, 'auto_renewal');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `expires_at` attribute.
  TfRef<String> get expiresAt => TfRef.attribute<String>(this, 'expires_at');

  /// Reference to `nameservers_verified` attribute.
  TfRef<bool> get nameserversVerified =>
      TfRef.attribute<bool>(this, 'nameservers_verified');

  /// Reference to `registrar` attribute.
  TfRef<String> get registrar => TfRef.attribute<String>(this, 'registrar');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `domain` attribute.
  TfRef<String> get domain => TfRef.attribute<String>(this, 'domain');

  /// Reference to `organization_id` attribute.
  TfRef<String> get organizationId =>
      TfRef.attribute<String>(this, 'organization_id');
}
