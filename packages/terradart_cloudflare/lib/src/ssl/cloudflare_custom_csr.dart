// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_custom_csr`.
const Set<String> _cloudflareCustomCsrSensitive = <String>{};

/// Custom Csr Key enum for `key_type`.
extension type const CustomCsrKeyType._(TfArg<String> _)
    implements TfArg<String> {
  CustomCsrKeyType.variable(String name) : this._(TfArg.variable(name));
  CustomCsrKeyType.expression(String template)
    : this._(TfArg.expression(template));
  const CustomCsrKeyType.arg(TfArg<String> arg) : this._(arg);

  static const rsa2048 = CustomCsrKeyType._(TfArgLiteral('rsa2048'));
  static const p256v1 = CustomCsrKeyType._(TfArgLiteral('p256v1'));

  static const List<CustomCsrKeyType> values = [rsa2048, p256v1];
}

/// Exactly one of `account_id`, `zone_id` on `cloudflare_custom_csr`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.accountId(...)`.
sealed class CustomCsrScope {
  const CustomCsrScope();

  /// Sets `account_id`.
  const factory CustomCsrScope.accountId(RefTo<CloudflareAccount> accountId) =
      CustomCsrScopeAccountId;

  /// Sets `zone_id`.
  const factory CustomCsrScope.zoneId(RefTo<CloudflareZone> zoneId) =
      CustomCsrScopeZoneId;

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

/// The [CustomCsrScope.accountId] choice: sets `account_id`.
final class CustomCsrScopeAccountId extends CustomCsrScope {
  const CustomCsrScopeAccountId(this.accountId);

  final RefTo<CloudflareAccount> accountId;

  @internal
  @override
  String get blockKey => 'account_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'account_id': accountId.encodeAs('id').toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'account_id': accountId.encodeAs('id'),
  };
}

/// The [CustomCsrScope.zoneId] choice: sets `zone_id`.
final class CustomCsrScopeZoneId extends CustomCsrScope {
  const CustomCsrScopeZoneId(this.zoneId);

  final RefTo<CloudflareZone> zoneId;

  @internal
  @override
  String get blockKey => 'zone_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'zone_id': zoneId.encodeAs('id').toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'zone_id': zoneId.encodeAs('id')};
}

/// Factory wrapper for `cloudflare_custom_csr`.
///
/// Accepted Permissions
///
/// - `Account: SSL and Certificates Read` - `Account: SSL and Certificates
/// Write`
final class CloudflareCustomCsr extends Resource {
  CloudflareCustomCsr(
    super.localName, {
    required CustomCsrScope scope,
    required TfArg<String> commonName,
    required TfArg<String> country,
    TfArg<String>? description,
    CustomCsrKeyType? keyType,
    required TfArg<String> locality,
    TfArg<String>? name,
    required TfArg<String> organization,
    TfArg<String>? organizationalUnit,
    required TfArg<List<String>> sans,
    required TfArg<String> state,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...scope.argMap,
           'common_name': commonName,
           'country': country,
           'description': ?description,
           'key_type': ?keyType,
           'locality': locality,
           'name': ?name,
           'organization': organization,
           'organizational_unit': ?organizationalUnit,
           'sans': sans,
           'state': state,
         },
       );

  static const String tfType = 'cloudflare_custom_csr';

  @override
  Set<String> get sensitiveFields => _cloudflareCustomCsrSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareCustomCsr>`.
  RefTo<CloudflareCustomCsr> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `account_tag` attribute.
  TfRef<String> get accountTag => TfRef.attribute<String>(this, 'account_tag');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `csr` attribute.
  TfRef<String> get csr => TfRef.attribute<String>(this, 'csr');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `common_name` attribute.
  TfRef<String> get commonName => TfRef.attribute<String>(this, 'common_name');

  /// Reference to `country` attribute.
  TfRef<String> get country => TfRef.attribute<String>(this, 'country');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `key_type` attribute.
  TfRef<String> get keyType => TfRef.attribute<String>(this, 'key_type');

  /// Reference to `locality` attribute.
  TfRef<String> get locality => TfRef.attribute<String>(this, 'locality');

  /// Reference to `organization` attribute.
  TfRef<String> get organization =>
      TfRef.attribute<String>(this, 'organization');

  /// Reference to `organizational_unit` attribute.
  TfRef<String> get organizationalUnit =>
      TfRef.attribute<String>(this, 'organizational_unit');

  /// Reference to `sans` attribute.
  TfRef<List<String>> get sans => TfRef.attribute<List<String>>(this, 'sans');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
