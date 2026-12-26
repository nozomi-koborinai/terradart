// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../queues/cloudflare_queue.dart' show CloudflareQueue;
import '../r2/cloudflare_r2_bucket.dart' show CloudflareR2Bucket;

/// Sensitive field paths for `cloudflare_r2_bucket_event_notification`.
const Set<String> _cloudflareR2BucketEventNotificationSensitive = <String>{};

/// R2 Bucket Event Notification enum for `jurisdiction`.
extension type const R2BucketEventNotificationJurisdiction._(TfArg<String> _)
    implements TfArg<String> {
  R2BucketEventNotificationJurisdiction.variable(String name)
    : this._(TfArg.variable(name));
  R2BucketEventNotificationJurisdiction.expression(String template)
    : this._(TfArg.expression(template));
  const R2BucketEventNotificationJurisdiction.arg(TfArg<String> arg)
    : this._(arg);

  static const defaultCase = R2BucketEventNotificationJurisdiction._(
    TfArgLiteral('default'),
  );
  static const eu = R2BucketEventNotificationJurisdiction._(TfArgLiteral('eu'));
  static const fedramp = R2BucketEventNotificationJurisdiction._(
    TfArgLiteral('fedramp'),
  );

  static const List<R2BucketEventNotificationJurisdiction> values = [
    defaultCase,
    eu,
    fedramp,
  ];
}

/// Typed helper for the `rules` block of
/// `cloudflare_r2_bucket_event_notification` (derived from provider schema).
@immutable
final class R2BucketEventNotificationRules {
  const R2BucketEventNotificationRules({
    required this.actions,
    this.description,
    this.prefix,
    this.suffix,
  });

  final List<R2BucketEventNotificationActions> actions;

  final TfArg<String>? description;

  final TfArg<String>? prefix;

  final TfArg<String>? suffix;

  @internal
  Map<String, Object?> encode() => {
    'actions': actions.toTfJson(),
    'description': ?description?.toTfJson(),
    'prefix': ?prefix?.toTfJson(),
    'suffix': ?suffix?.toTfJson(),
  };
}

/// `actions` — derived from the provider schema description.
extension type const R2BucketEventNotificationActions._(TfArg<String> _)
    implements TfArg<String> {
  R2BucketEventNotificationActions.variable(String name)
    : this._(TfArg.variable(name));
  R2BucketEventNotificationActions.expression(String template)
    : this._(TfArg.expression(template));
  const R2BucketEventNotificationActions.arg(TfArg<String> arg) : this._(arg);
  R2BucketEventNotificationActions.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const putObject = R2BucketEventNotificationActions._(
    TfArgLiteral('PutObject'),
  );
  static const copyObject = R2BucketEventNotificationActions._(
    TfArgLiteral('CopyObject'),
  );
  static const deleteObject = R2BucketEventNotificationActions._(
    TfArgLiteral('DeleteObject'),
  );
  static const completeMultipartUpload = R2BucketEventNotificationActions._(
    TfArgLiteral('CompleteMultipartUpload'),
  );
  static const lifecycleDeletion = R2BucketEventNotificationActions._(
    TfArgLiteral('LifecycleDeletion'),
  );

  static const List<R2BucketEventNotificationActions> values = [
    putObject,
    copyObject,
    deleteObject,
    completeMultipartUpload,
    lifecycleDeletion,
  ];
}

/// Factory wrapper for `cloudflare_r2_bucket_event_notification`.
///
/// Accepted Permissions
///
/// - `AI Search Index Engine` - `Auto Rag Write Run Engine` - `Workers R2
/// Storage Metadata Read` - `Workers R2 Storage Read` - `Workers R2 Storage
/// Write`
final class CloudflareR2BucketEventNotification extends Resource {
  CloudflareR2BucketEventNotification(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required RefTo<CloudflareR2Bucket> bucketName,
    R2BucketEventNotificationJurisdiction? jurisdiction,
    required RefTo<CloudflareQueue> queueId,
    required List<R2BucketEventNotificationRules> rules,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'bucket_name': bucketName.encodeAs('name'),
           'jurisdiction': ?jurisdiction,
           'queue_id': queueId.encodeAs('id'),
           'rules': TfArg.literal([for (final e in rules) e.encode()]),
         },
       );

  static const String tfType = 'cloudflare_r2_bucket_event_notification';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareR2BucketEventNotificationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareR2BucketEventNotification>`.
  RefTo<CloudflareR2BucketEventNotification> get ref => RefTo.of(this);

  /// Reference to `queue_name` attribute.
  TfRef<String> get queueName => TfRef.attribute<String>(this, 'queue_name');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `bucket_name` attribute.
  TfRef<String> get bucketName => TfRef.attribute<String>(this, 'bucket_name');

  /// Reference to `jurisdiction` attribute.
  TfRef<String> get jurisdiction =>
      TfRef.attribute<String>(this, 'jurisdiction');

  /// Reference to `queue_id` attribute.
  TfRef<String> get queueId => TfRef.attribute<String>(this, 'queue_id');
}
