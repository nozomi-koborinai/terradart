// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_custom_pages`.
const Set<String> _cloudflareCustomPagesSensitive = <String>{};

/// Custom Pages enum for `identifier`.
extension type const CustomPagesIdentifier._(TfArg<String> _)
    implements TfArg<String> {
  CustomPagesIdentifier.variable(String name) : this._(TfArg.variable(name));
  CustomPagesIdentifier.expression(String template)
    : this._(TfArg.expression(template));
  const CustomPagesIdentifier.arg(TfArg<String> arg) : this._(arg);

  static const v1000Errors = CustomPagesIdentifier._(
    TfArgLiteral('1000_errors'),
  );
  static const v500Errors = CustomPagesIdentifier._(TfArgLiteral('500_errors'));
  static const basicChallenge = CustomPagesIdentifier._(
    TfArgLiteral('basic_challenge'),
  );
  static const countryChallenge = CustomPagesIdentifier._(
    TfArgLiteral('country_challenge'),
  );
  static const ipBlock = CustomPagesIdentifier._(TfArgLiteral('ip_block'));
  static const managedChallenge = CustomPagesIdentifier._(
    TfArgLiteral('managed_challenge'),
  );
  static const ratelimitBlock = CustomPagesIdentifier._(
    TfArgLiteral('ratelimit_block'),
  );
  static const underAttack = CustomPagesIdentifier._(
    TfArgLiteral('under_attack'),
  );
  static const wafBlock = CustomPagesIdentifier._(TfArgLiteral('waf_block'));
  static const wafChallenge = CustomPagesIdentifier._(
    TfArgLiteral('waf_challenge'),
  );

  static const List<CustomPagesIdentifier> values = [
    v1000Errors,
    v500Errors,
    basicChallenge,
    countryChallenge,
    ipBlock,
    managedChallenge,
    ratelimitBlock,
    underAttack,
    wafBlock,
    wafChallenge,
  ];
}

/// Custom Pages enum for `state`.
extension type const CustomPagesState._(TfArg<String> _)
    implements TfArg<String> {
  CustomPagesState.variable(String name) : this._(TfArg.variable(name));
  CustomPagesState.expression(String template)
    : this._(TfArg.expression(template));
  const CustomPagesState.arg(TfArg<String> arg) : this._(arg);

  static const defaultCase = CustomPagesState._(TfArgLiteral('default'));
  static const customized = CustomPagesState._(TfArgLiteral('customized'));

  static const List<CustomPagesState> values = [defaultCase, customized];
}

/// Exactly one of `account_id`, `zone_id` on `cloudflare_custom_pages`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.accountId(...)`.
sealed class CustomPagesScope {
  const CustomPagesScope();

  /// Sets `account_id`.
  const factory CustomPagesScope.accountId(RefTo<CloudflareAccount> accountId) =
      CustomPagesScopeAccountId;

  /// Sets `zone_id`.
  const factory CustomPagesScope.zoneId(RefTo<CloudflareZone> zoneId) =
      CustomPagesScopeZoneId;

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

/// The [CustomPagesScope.accountId] choice: sets `account_id`.
final class CustomPagesScopeAccountId extends CustomPagesScope {
  const CustomPagesScopeAccountId(this.accountId);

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

/// The [CustomPagesScope.zoneId] choice: sets `zone_id`.
final class CustomPagesScopeZoneId extends CustomPagesScope {
  const CustomPagesScopeZoneId(this.zoneId);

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

/// Factory wrapper for `cloudflare_custom_pages`.
///
/// Accepted Permissions
///
/// - `Account Custom Pages Read` - `Account Custom Pages Write` - `Account
/// Settings Read` - `Account Settings Write` - `Zero Trust: PII Read`
final class CloudflareCustomPages extends Resource {
  CloudflareCustomPages(
    super.localName, {
    required CustomPagesScope scope,
    required CustomPagesIdentifier identifier,
    required CustomPagesState state,
    TfArg<String>? url,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...scope.argMap,
           'identifier': identifier,
           'state': state,
           'url': ?url,
         },
       );

  static const String tfType = 'cloudflare_custom_pages';

  @override
  Set<String> get sensitiveFields => _cloudflareCustomPagesSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareCustomPages>`.
  RefTo<CloudflareCustomPages> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_on` attribute.
  TfRef<String> get createdOn => TfRef.attribute<String>(this, 'created_on');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `modified_on` attribute.
  TfRef<String> get modifiedOn => TfRef.attribute<String>(this, 'modified_on');

  /// Reference to `preview_target` attribute.
  TfRef<String> get previewTarget =>
      TfRef.attribute<String>(this, 'preview_target');

  /// Reference to `required_tokens` attribute.
  TfRef<List<String>> get requiredTokens =>
      TfRef.attribute<List<String>>(this, 'required_tokens');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `identifier` attribute.
  TfRef<String> get identifier => TfRef.attribute<String>(this, 'identifier');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `url` attribute.
  TfRef<String> get url => TfRef.attribute<String>(this, 'url');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
