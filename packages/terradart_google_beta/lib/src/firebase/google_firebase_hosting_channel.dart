// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../firebase/google_firebase_hosting_site.dart'
    show GoogleFirebaseHostingSite;

/// Sensitive field paths for `google_firebase_hosting_channel`.
const Set<String> _googleFirebaseHostingChannelSensitive = <String>{};

/// At most one of `expire_time`, `ttl` on `google_firebase_hosting_channel`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.expireTime(...)`.
sealed class FirebaseHostingChannelExpiration {
  const FirebaseHostingChannelExpiration();

  /// Sets `expire_time`.
  const factory FirebaseHostingChannelExpiration.expireTime(
    TfArg<String> expireTime,
  ) = FirebaseHostingChannelExpirationExpireTime;

  /// Sets `ttl`.
  const factory FirebaseHostingChannelExpiration.ttl(TfArg<String> ttl) =
      FirebaseHostingChannelExpirationTtl;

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

/// The [FirebaseHostingChannelExpiration.expireTime] choice: sets `expire_time`.
final class FirebaseHostingChannelExpirationExpireTime
    extends FirebaseHostingChannelExpiration {
  const FirebaseHostingChannelExpirationExpireTime(this.expireTime);

  final TfArg<String> expireTime;

  @internal
  @override
  String get blockKey => 'expire_time';

  @internal
  @override
  Map<String, Object?> encode() => {'expire_time': expireTime.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'expire_time': expireTime};
}

/// The [FirebaseHostingChannelExpiration.ttl] choice: sets `ttl`.
final class FirebaseHostingChannelExpirationTtl
    extends FirebaseHostingChannelExpiration {
  const FirebaseHostingChannelExpirationTtl(this.ttl);

  final TfArg<String> ttl;

  @internal
  @override
  String get blockKey => 'ttl';

  @internal
  @override
  Map<String, Object?> encode() => {'ttl': ttl.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'ttl': ttl};
}

/// Factory wrapper for `google_firebase_hosting_channel`.
///
/// A `Channel` represents a stream of releases for a site. All sites have a
/// default `live` channel that serves content to the Firebase-provided
/// subdomains and any connected custom domains.
final class GoogleFirebaseHostingChannel extends Resource {
  GoogleFirebaseHostingChannel(
    super.localName, {
    required TfArg<String> channelId,
    TfArg<String>? deletionPolicy,
    FirebaseHostingChannelExpiration? expiration,
    TfArg<Map<String, String>>? labels,
    TfArg<num>? retainedReleaseCount,
    required RefTo<GoogleFirebaseHostingSite> siteId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'channel_id': channelId,
           'deletion_policy': ?deletionPolicy,
           ...?expiration?.argMap,
           'labels': ?labels,
           'retained_release_count': ?retainedReleaseCount,
           'site_id': siteId.encodeAs('site_id'),
         },
       );

  static const String tfType = 'google_firebase_hosting_channel';

  @override
  Set<String> get sensitiveFields => _googleFirebaseHostingChannelSensitive;

  @override
  String get defaultProvider => 'google-beta';

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleFirebaseHostingChannel>`.
  RefTo<GoogleFirebaseHostingChannel> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `channel_id` attribute.
  TfRef<String> get channelId => TfRef.attribute<String>(this, 'channel_id');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `expire_time` attribute.
  TfRef<String> get expireTime => TfRef.attribute<String>(this, 'expire_time');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `retained_release_count` attribute.
  TfRef<num> get retainedReleaseCount =>
      TfRef.attribute<num>(this, 'retained_release_count');

  /// Reference to `site_id` attribute.
  TfRef<String> get siteId => TfRef.attribute<String>(this, 'site_id');

  /// Reference to `ttl` attribute.
  TfRef<String> get ttl => TfRef.attribute<String>(this, 'ttl');
}
