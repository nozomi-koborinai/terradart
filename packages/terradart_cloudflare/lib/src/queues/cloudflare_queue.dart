// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;

/// Sensitive field paths for `cloudflare_queue`.
const Set<String> _cloudflareQueueSensitive = <String>{};

/// Queue enum for `jurisdiction`.
extension type const QueueJurisdiction._(TfArg<String> _)
    implements TfArg<String> {
  QueueJurisdiction.variable(String name) : this._(TfArg.variable(name));
  QueueJurisdiction.expression(String template)
    : this._(TfArg.expression(template));
  const QueueJurisdiction.arg(TfArg<String> arg) : this._(arg);

  static const eu = QueueJurisdiction._(TfArgLiteral('eu'));
  static const us = QueueJurisdiction._(TfArgLiteral('us'));
  static const fedramp = QueueJurisdiction._(TfArgLiteral('fedramp'));

  static const List<QueueJurisdiction> values = [eu, us, fedramp];
}

/// Typed helper for the `settings` block of
/// `cloudflare_queue` (derived from provider schema).
@immutable
final class QueueSettings {
  const QueueSettings({
    this.deliveryDelay,
    this.deliveryPaused,
    this.messageRetentionPeriod,
  });

  final TfArg<num>? deliveryDelay;

  final TfArg<bool>? deliveryPaused;

  final TfArg<num>? messageRetentionPeriod;

  @internal
  Map<String, Object?> encode() => {
    'delivery_delay': ?deliveryDelay?.toTfJson(),
    'delivery_paused': ?deliveryPaused?.toTfJson(),
    'message_retention_period': ?messageRetentionPeriod?.toTfJson(),
  };
}

/// Factory wrapper for `cloudflare_queue`.
///
/// Accepted Permissions
///
/// - `Queues Metadata Read` - `Queues Read` - `Queues Write` - `Workers Admin`
/// - `Workers Content Read-Only` - `Workers Editor` - `Workers Metadata
/// Read-Only` - `Workers Scripts Read` - `Workers Scripts Write`
final class CloudflareQueue extends Resource {
  static const String tfType = 'cloudflare_queue';

  CloudflareQueue(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    QueueJurisdiction? jurisdiction,
    required TfArg<String> queueName,
    QueueSettings? settings,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'jurisdiction': ?jurisdiction,
           'queue_name': queueName,
           if (settings != null) 'settings': TfArg.literal(settings.encode()),
         },
       );

  @override
  Set<String> get sensitiveFields => _cloudflareQueueSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareQueue>`.
  RefTo<CloudflareQueue> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `consumers_total_count` attribute.
  TfRef<num> get consumersTotalCount =>
      TfRef.attribute<num>(this, 'consumers_total_count');

  /// Reference to `created_on` attribute.
  TfRef<String> get createdOn => TfRef.attribute<String>(this, 'created_on');

  /// Reference to `modified_on` attribute.
  TfRef<String> get modifiedOn => TfRef.attribute<String>(this, 'modified_on');

  /// Reference to `producers_total_count` attribute.
  TfRef<num> get producersTotalCount =>
      TfRef.attribute<num>(this, 'producers_total_count');

  /// Reference to `queue_id` attribute.
  TfRef<String> get queueId => TfRef.attribute<String>(this, 'queue_id');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `jurisdiction` attribute.
  TfRef<String> get jurisdiction =>
      TfRef.attribute<String>(this, 'jurisdiction');

  /// Reference to `queue_name` attribute.
  TfRef<String> get queueName => TfRef.attribute<String>(this, 'queue_name');
}
