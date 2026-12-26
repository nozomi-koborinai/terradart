// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../prometheus/aws_prometheus_workspace.dart'
    show AwsPrometheusWorkspace;

/// Sensitive field paths for `aws_prometheus_anomaly_detector`.
const Set<String> _awsPrometheusAnomalyDetectorSensitive = <String>{};

/// Typed helper for the `configuration` block of
/// `aws_prometheus_anomaly_detector` (derived from provider schema).
@immutable
final class PrometheusAnomalyDetectorConfiguration {
  const PrometheusAnomalyDetectorConfiguration({this.randomCutForest});

  final List<PrometheusAnomalyDetectorRandomCutForest>? randomCutForest;

  @internal
  Map<String, Object?> encode() => {
    if (randomCutForest != null)
      'random_cut_forest': [for (final e in randomCutForest!) e.encode()],
  };
}

/// Typed helper for the `configuration.random_cut_forest` block of
/// `aws_prometheus_anomaly_detector` (derived from provider schema).
@immutable
final class PrometheusAnomalyDetectorRandomCutForest {
  const PrometheusAnomalyDetectorRandomCutForest({
    required this.query,
    this.sampleSize,
    this.shingleSize,
    this.ignoreNearExpectedFromAbove,
    this.ignoreNearExpectedFromBelow,
  });

  final TfArg<String> query;

  final TfArg<num>? sampleSize;

  final TfArg<num>? shingleSize;

  final List<PrometheusAnomalyDetectorIgnoreNearExpectedFromAbove>?
  ignoreNearExpectedFromAbove;

  final List<PrometheusAnomalyDetectorIgnoreNearExpectedFromBelow>?
  ignoreNearExpectedFromBelow;

  @internal
  Map<String, Object?> encode() => {
    'query': query.toTfJson(),
    'sample_size': ?sampleSize?.toTfJson(),
    'shingle_size': ?shingleSize?.toTfJson(),
    if (ignoreNearExpectedFromAbove != null)
      'ignore_near_expected_from_above': [
        for (final e in ignoreNearExpectedFromAbove!) e.encode(),
      ],
    if (ignoreNearExpectedFromBelow != null)
      'ignore_near_expected_from_below': [
        for (final e in ignoreNearExpectedFromBelow!) e.encode(),
      ],
  };
}

/// Exactly one of `amount`, `ratio` on the `configuration.random_cut_forest.ignore_near_expected_from_above` block of `aws_prometheus_anomaly_detector`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.amount(...)`.
sealed class PrometheusAnomalyDetectorIgnoreNearExpectedFromAbove {
  const PrometheusAnomalyDetectorIgnoreNearExpectedFromAbove();

  /// Sets `amount`.
  const factory PrometheusAnomalyDetectorIgnoreNearExpectedFromAbove.amount(
    TfArg<num> amount,
  ) = PrometheusAnomalyDetectorIgnoreNearExpectedFromAboveAmount;

  /// Sets `ratio`.
  const factory PrometheusAnomalyDetectorIgnoreNearExpectedFromAbove.ratio(
    TfArg<num> ratio,
  ) = PrometheusAnomalyDetectorIgnoreNearExpectedFromAboveRatio;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [PrometheusAnomalyDetectorIgnoreNearExpectedFromAbove.amount] choice: sets `amount`.
final class PrometheusAnomalyDetectorIgnoreNearExpectedFromAboveAmount
    extends PrometheusAnomalyDetectorIgnoreNearExpectedFromAbove {
  const PrometheusAnomalyDetectorIgnoreNearExpectedFromAboveAmount(this.amount);

  final TfArg<num> amount;

  @internal
  @override
  String get blockKey => 'amount';

  @internal
  @override
  Map<String, Object?> encode() => {'amount': amount.toTfJson()};
}

/// The [PrometheusAnomalyDetectorIgnoreNearExpectedFromAbove.ratio] choice: sets `ratio`.
final class PrometheusAnomalyDetectorIgnoreNearExpectedFromAboveRatio
    extends PrometheusAnomalyDetectorIgnoreNearExpectedFromAbove {
  const PrometheusAnomalyDetectorIgnoreNearExpectedFromAboveRatio(this.ratio);

  final TfArg<num> ratio;

  @internal
  @override
  String get blockKey => 'ratio';

  @internal
  @override
  Map<String, Object?> encode() => {'ratio': ratio.toTfJson()};
}

/// Exactly one of `amount`, `ratio` on the `configuration.random_cut_forest.ignore_near_expected_from_below` block of `aws_prometheus_anomaly_detector`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.amount(...)`.
sealed class PrometheusAnomalyDetectorIgnoreNearExpectedFromBelow {
  const PrometheusAnomalyDetectorIgnoreNearExpectedFromBelow();

  /// Sets `amount`.
  const factory PrometheusAnomalyDetectorIgnoreNearExpectedFromBelow.amount(
    TfArg<num> amount,
  ) = PrometheusAnomalyDetectorIgnoreNearExpectedFromBelowAmount;

  /// Sets `ratio`.
  const factory PrometheusAnomalyDetectorIgnoreNearExpectedFromBelow.ratio(
    TfArg<num> ratio,
  ) = PrometheusAnomalyDetectorIgnoreNearExpectedFromBelowRatio;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [PrometheusAnomalyDetectorIgnoreNearExpectedFromBelow.amount] choice: sets `amount`.
final class PrometheusAnomalyDetectorIgnoreNearExpectedFromBelowAmount
    extends PrometheusAnomalyDetectorIgnoreNearExpectedFromBelow {
  const PrometheusAnomalyDetectorIgnoreNearExpectedFromBelowAmount(this.amount);

  final TfArg<num> amount;

  @internal
  @override
  String get blockKey => 'amount';

  @internal
  @override
  Map<String, Object?> encode() => {'amount': amount.toTfJson()};
}

/// The [PrometheusAnomalyDetectorIgnoreNearExpectedFromBelow.ratio] choice: sets `ratio`.
final class PrometheusAnomalyDetectorIgnoreNearExpectedFromBelowRatio
    extends PrometheusAnomalyDetectorIgnoreNearExpectedFromBelow {
  const PrometheusAnomalyDetectorIgnoreNearExpectedFromBelowRatio(this.ratio);

  final TfArg<num> ratio;

  @internal
  @override
  String get blockKey => 'ratio';

  @internal
  @override
  Map<String, Object?> encode() => {'ratio': ratio.toTfJson()};
}

/// Exactly one of `mark_as_anomaly`, `skip` on the `missing_data_action` block of `aws_prometheus_anomaly_detector`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.markAsAnomaly(...)`.
sealed class PrometheusAnomalyDetectorMissingDataAction {
  const PrometheusAnomalyDetectorMissingDataAction();

  /// Sets `mark_as_anomaly`.
  const factory PrometheusAnomalyDetectorMissingDataAction.markAsAnomaly(
    TfArg<bool> markAsAnomaly,
  ) = PrometheusAnomalyDetectorMissingDataActionMarkAsAnomaly;

  /// Sets `skip`.
  const factory PrometheusAnomalyDetectorMissingDataAction.skip(
    TfArg<bool> skip,
  ) = PrometheusAnomalyDetectorMissingDataActionSkip;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [PrometheusAnomalyDetectorMissingDataAction.markAsAnomaly] choice: sets `mark_as_anomaly`.
final class PrometheusAnomalyDetectorMissingDataActionMarkAsAnomaly
    extends PrometheusAnomalyDetectorMissingDataAction {
  const PrometheusAnomalyDetectorMissingDataActionMarkAsAnomaly(
    this.markAsAnomaly,
  );

  final TfArg<bool> markAsAnomaly;

  @internal
  @override
  String get blockKey => 'mark_as_anomaly';

  @internal
  @override
  Map<String, Object?> encode() => {
    'mark_as_anomaly': markAsAnomaly.toTfJson(),
  };
}

/// The [PrometheusAnomalyDetectorMissingDataAction.skip] choice: sets `skip`.
final class PrometheusAnomalyDetectorMissingDataActionSkip
    extends PrometheusAnomalyDetectorMissingDataAction {
  const PrometheusAnomalyDetectorMissingDataActionSkip(this.skip);

  final TfArg<bool> skip;

  @internal
  @override
  String get blockKey => 'skip';

  @internal
  @override
  Map<String, Object?> encode() => {'skip': skip.toTfJson()};
}

/// Factory wrapper for `aws_prometheus_anomaly_detector`.
final class AwsPrometheusAnomalyDetector extends Resource {
  AwsPrometheusAnomalyDetector(
    super.localName, {
    required TfArg<String> alias,
    TfArg<num>? evaluationIntervalInSeconds,
    TfArg<Map<String, String>>? labels,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    required RefTo<AwsPrometheusWorkspace> workspaceId,
    List<PrometheusAnomalyDetectorConfiguration>? configuration,
    List<PrometheusAnomalyDetectorMissingDataAction>? missingDataAction,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'alias': alias,
           'evaluation_interval_in_seconds': ?evaluationIntervalInSeconds,
           'labels': ?labels,
           'region': ?region,
           'tags': ?tags,
           'workspace_id': workspaceId.encodeAs('id'),
           if (configuration != null)
             'configuration': TfArg.literal([
               for (final e in configuration) e.encode(),
             ]),
           if (missingDataAction != null)
             'missing_data_action': TfArg.literal([
               for (final e in missingDataAction) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_prometheus_anomaly_detector';

  @override
  Set<String> get sensitiveFields => _awsPrometheusAnomalyDetectorSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsPrometheusAnomalyDetector>`.
  RefTo<AwsPrometheusAnomalyDetector> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `tags_all` attribute.
  TfRef<Map<String, String>> get tagsAll =>
      TfRef.attribute<Map<String, String>>(this, 'tags_all');

  /// Reference to `alias` attribute.
  TfRef<String> get alias => TfRef.attribute<String>(this, 'alias');

  /// Reference to `evaluation_interval_in_seconds` attribute.
  TfRef<num> get evaluationIntervalInSeconds =>
      TfRef.attribute<num>(this, 'evaluation_interval_in_seconds');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `workspace_id` attribute.
  TfRef<String> get workspaceId =>
      TfRef.attribute<String>(this, 'workspace_id');
}
