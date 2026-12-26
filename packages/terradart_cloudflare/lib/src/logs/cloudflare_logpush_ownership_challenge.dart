// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_logpush_ownership_challenge`.
const Set<String> _cloudflareLogpushOwnershipChallengeSensitive = <String>{
  'destination_conf',
};

/// Exactly one of `account_id`, `zone_id` on `cloudflare_logpush_ownership_challenge`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.accountId(...)`.
sealed class LogpushOwnershipChallengeScope {
  const LogpushOwnershipChallengeScope();

  /// Sets `account_id`.
  const factory LogpushOwnershipChallengeScope.accountId(
    RefTo<CloudflareAccount> accountId,
  ) = LogpushOwnershipChallengeScopeAccountId;

  /// Sets `zone_id`.
  const factory LogpushOwnershipChallengeScope.zoneId(
    RefTo<CloudflareZone> zoneId,
  ) = LogpushOwnershipChallengeScopeZoneId;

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

/// The [LogpushOwnershipChallengeScope.accountId] choice: sets `account_id`.
final class LogpushOwnershipChallengeScopeAccountId
    extends LogpushOwnershipChallengeScope {
  const LogpushOwnershipChallengeScopeAccountId(this.accountId);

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

/// The [LogpushOwnershipChallengeScope.zoneId] choice: sets `zone_id`.
final class LogpushOwnershipChallengeScopeZoneId
    extends LogpushOwnershipChallengeScope {
  const LogpushOwnershipChallengeScopeZoneId(this.zoneId);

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

/// Factory wrapper for `cloudflare_logpush_ownership_challenge`.
///
/// Accepted Permissions
///
/// - `Logs Write`
final class CloudflareLogpushOwnershipChallenge extends Resource {
  CloudflareLogpushOwnershipChallenge(
    super.localName, {
    required LogpushOwnershipChallengeScope scope,
    required Sensitive<String> destinationConf,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...scope.argMap, 'destination_conf': destinationConf},
       );

  static const String tfType = 'cloudflare_logpush_ownership_challenge';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareLogpushOwnershipChallengeSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareLogpushOwnershipChallenge>`.
  RefTo<CloudflareLogpushOwnershipChallenge> get ref => RefTo.of(this);

  /// Reference to `filename` attribute.
  TfRef<String> get filename => TfRef.attribute<String>(this, 'filename');

  /// Reference to `message` attribute.
  TfRef<String> get message => TfRef.attribute<String>(this, 'message');

  /// Reference to `valid` attribute.
  TfRef<bool> get valid => TfRef.attribute<bool>(this, 'valid');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `destination_conf` attribute.
  TfRef<String> get destinationConf =>
      TfRef.attribute<String>(this, 'destination_conf');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
