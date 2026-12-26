// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_cws_basic_auth_credential.dart';
import '../zero_trust/cloudflare_zero_trust_cws_deployment.dart'
    show CloudflareZeroTrustCwsDeployment;

/// Sensitive field paths for `cloudflare_zero_trust_cws_basic_auth_credential`.
const Set<String> _cloudflareZeroTrustCwsBasicAuthCredentialSensitive =
    <String>{};

/// Exactly one of `credential_id`, `filter` on `data.cloudflare_zero_trust_cws_basic_auth_credential`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.credentialId(...)`.
sealed class DataZeroTrustCwsBasicAuthCredentialLookup {
  const DataZeroTrustCwsBasicAuthCredentialLookup();

  /// Sets `credential_id`.
  const factory DataZeroTrustCwsBasicAuthCredentialLookup.credentialId(
    TfArg<String> credentialId,
  ) = DataZeroTrustCwsBasicAuthCredentialLookupCredentialId;

  /// Sets `filter`.
  const factory DataZeroTrustCwsBasicAuthCredentialLookup.filter(
    DataZeroTrustCwsBasicAuthCredentialFilter filter,
  ) = DataZeroTrustCwsBasicAuthCredentialLookupFilter;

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

/// The [DataZeroTrustCwsBasicAuthCredentialLookup.credentialId] choice: sets `credential_id`.
final class DataZeroTrustCwsBasicAuthCredentialLookupCredentialId
    extends DataZeroTrustCwsBasicAuthCredentialLookup {
  const DataZeroTrustCwsBasicAuthCredentialLookupCredentialId(
    this.credentialId,
  );

  final TfArg<String> credentialId;

  @internal
  @override
  String get blockKey => 'credential_id';

  @internal
  @override
  Map<String, Object?> encode() => {'credential_id': credentialId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'credential_id': credentialId};
}

/// The [DataZeroTrustCwsBasicAuthCredentialLookup.filter] choice: sets `filter`.
final class DataZeroTrustCwsBasicAuthCredentialLookupFilter
    extends DataZeroTrustCwsBasicAuthCredentialLookup {
  const DataZeroTrustCwsBasicAuthCredentialLookupFilter(this.filter);

  final DataZeroTrustCwsBasicAuthCredentialFilter filter;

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
/// `cloudflare_zero_trust_cws_basic_auth_credential` (derived from provider schema).
@immutable
final class DataZeroTrustCwsBasicAuthCredentialFilter {
  const DataZeroTrustCwsBasicAuthCredentialFilter({
    this.deploymentId,
    this.direction,
    this.order,
    this.username,
  });

  final RefTo<CloudflareZeroTrustCwsDeployment>? deploymentId;

  final DataZeroTrustCwsBasicAuthCredentialDirection? direction;

  final DataZeroTrustCwsBasicAuthCredentialOrder? order;

  final TfArg<String>? username;

  @internal
  Map<String, Object?> encode() => {
    'deployment_id': ?deploymentId?.encodeAs('id').toTfJson(),
    'direction': ?direction?.toTfJson(),
    'order': ?order?.toTfJson(),
    'username': ?username?.toTfJson(),
  };
}

/// `direction` — derived from the provider schema description.
extension type const DataZeroTrustCwsBasicAuthCredentialDirection._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataZeroTrustCwsBasicAuthCredentialDirection.variable(String name)
    : this._(TfArg.variable(name));
  DataZeroTrustCwsBasicAuthCredentialDirection.expression(String template)
    : this._(TfArg.expression(template));
  const DataZeroTrustCwsBasicAuthCredentialDirection.arg(TfArg<String> arg)
    : this._(arg);

  static const asc = DataZeroTrustCwsBasicAuthCredentialDirection._(
    TfArgLiteral('asc'),
  );
  static const desc = DataZeroTrustCwsBasicAuthCredentialDirection._(
    TfArgLiteral('desc'),
  );

  static const List<DataZeroTrustCwsBasicAuthCredentialDirection> values = [
    asc,
    desc,
  ];
}

/// `order` — derived from the provider schema description.
extension type const DataZeroTrustCwsBasicAuthCredentialOrder._(TfArg<String> _)
    implements TfArg<String> {
  DataZeroTrustCwsBasicAuthCredentialOrder.variable(String name)
    : this._(TfArg.variable(name));
  DataZeroTrustCwsBasicAuthCredentialOrder.expression(String template)
    : this._(TfArg.expression(template));
  const DataZeroTrustCwsBasicAuthCredentialOrder.arg(TfArg<String> arg)
    : this._(arg);

  static const username = DataZeroTrustCwsBasicAuthCredentialOrder._(
    TfArgLiteral('username'),
  );
  static const createdAt = DataZeroTrustCwsBasicAuthCredentialOrder._(
    TfArgLiteral('created_at'),
  );
  static const updatedAt = DataZeroTrustCwsBasicAuthCredentialOrder._(
    TfArgLiteral('updated_at'),
  );

  static const List<DataZeroTrustCwsBasicAuthCredentialOrder> values = [
    username,
    createdAt,
    updatedAt,
  ];
}

/// Factory wrapper for `cloudflare_zero_trust_cws_basic_auth_credential`.
final class DataCloudflareZeroTrustCwsBasicAuthCredential extends Data {
  DataCloudflareZeroTrustCwsBasicAuthCredential(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required DataZeroTrustCwsBasicAuthCredentialLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': accountId.encodeAs('id'), ...lookup.argMap},
       );

  static const String tfType =
      'cloudflare_zero_trust_cws_basic_auth_credential';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustCwsBasicAuthCredentialSensitive;

  /// A reference to the `cloudflare_zero_trust_cws_basic_auth_credential` this data source reads, for
  /// arguments typed `RefTo<CloudflareZeroTrustCwsBasicAuthCredential>`.
  RefTo<CloudflareZeroTrustCwsBasicAuthCredential> get ref =>
      refAs<CloudflareZeroTrustCwsBasicAuthCredential>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `username` attribute.
  TfRef<String> get username => TfRef.attribute<String>(this, 'username');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `credential_id` attribute.
  TfRef<String> get credentialId =>
      TfRef.attribute<String>(this, 'credential_id');
}
