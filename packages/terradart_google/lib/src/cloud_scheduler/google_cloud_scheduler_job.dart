// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../iam/google_service_account.dart' show GoogleServiceAccount;
import '../pubsub/google_pubsub_topic.dart' show GooglePubsubTopic;

/// Sensitive field paths for `google_cloud_scheduler_job`.
const Set<String> _googleCloudSchedulerJobSensitive = <String>{};

/// Exactly one of `pubsub_target`, `http_target`, `app_engine_http_target` on `google_cloud_scheduler_job`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.pubsubTarget(...)`.
sealed class CloudSchedulerJobTarget {
  const CloudSchedulerJobTarget();

  /// Sets `pubsub_target`.
  const factory CloudSchedulerJobTarget.pubsubTarget(
    CloudSchedulerJobPubsubTarget pubsubTarget,
  ) = CloudSchedulerJobPubsubTargetChoice;

  /// Sets `http_target`.
  const factory CloudSchedulerJobTarget.httpTarget(
    CloudSchedulerJobHttpTarget httpTarget,
  ) = CloudSchedulerJobHttpTargetChoice;

  /// Sets `app_engine_http_target`.
  const factory CloudSchedulerJobTarget.appEngineHttpTarget(
    CloudSchedulerJobAppEngineHttpTarget appEngineHttpTarget,
  ) = CloudSchedulerJobAppEngineHttpTargetChoice;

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

/// The [CloudSchedulerJobTarget.pubsubTarget] choice: sets `pubsub_target`.
final class CloudSchedulerJobPubsubTargetChoice
    extends CloudSchedulerJobTarget {
  const CloudSchedulerJobPubsubTargetChoice(this.pubsubTarget);

  final CloudSchedulerJobPubsubTarget pubsubTarget;

  @internal
  @override
  String get blockKey => 'pubsub_target';

  @internal
  @override
  Map<String, Object?> encode() => {'pubsub_target': pubsubTarget.encode()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'pubsub_target': TfArg.literal(pubsubTarget.encode()),
  };
}

/// The [CloudSchedulerJobTarget.httpTarget] choice: sets `http_target`.
final class CloudSchedulerJobHttpTargetChoice extends CloudSchedulerJobTarget {
  const CloudSchedulerJobHttpTargetChoice(this.httpTarget);

  final CloudSchedulerJobHttpTarget httpTarget;

  @internal
  @override
  String get blockKey => 'http_target';

  @internal
  @override
  Map<String, Object?> encode() => {'http_target': httpTarget.encode()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'http_target': TfArg.literal(httpTarget.encode()),
  };
}

/// The [CloudSchedulerJobTarget.appEngineHttpTarget] choice: sets `app_engine_http_target`.
final class CloudSchedulerJobAppEngineHttpTargetChoice
    extends CloudSchedulerJobTarget {
  const CloudSchedulerJobAppEngineHttpTargetChoice(this.appEngineHttpTarget);

  final CloudSchedulerJobAppEngineHttpTarget appEngineHttpTarget;

  @internal
  @override
  String get blockKey => 'app_engine_http_target';

  @internal
  @override
  Map<String, Object?> encode() => {
    'app_engine_http_target': appEngineHttpTarget.encode(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'app_engine_http_target': TfArg.literal(appEngineHttpTarget.encode()),
  };
}

/// Typed helper for the `app_engine_http_target` block of
/// `google_cloud_scheduler_job` (derived from provider schema).
@immutable
final class CloudSchedulerJobAppEngineHttpTarget {
  const CloudSchedulerJobAppEngineHttpTarget({
    this.body,
    this.headers,
    this.httpMethod,
    required this.relativeUri,
    this.appEngineRouting,
  });

  final TfArg<String>? body;

  final TfArg<Map<String, String>>? headers;

  final CloudSchedulerJobHttpMethod? httpMethod;

  final TfArg<String> relativeUri;

  final CloudSchedulerJobAppEngineRouting? appEngineRouting;

  @internal
  Map<String, Object?> encode() => {
    'body': ?body?.toTfJson(),
    'headers': ?headers?.toTfJson(),
    'http_method': ?httpMethod?.toTfJson(),
    'relative_uri': relativeUri.toTfJson(),
    'app_engine_routing': ?appEngineRouting?.encode(),
  };
}

/// `http_method` — derived from the provider schema description.
extension type const CloudSchedulerJobHttpMethod._(TfArg<String> _)
    implements TfArg<String> {
  CloudSchedulerJobHttpMethod.variable(String name)
    : this._(TfArg.variable(name));
  CloudSchedulerJobHttpMethod.expression(String template)
    : this._(TfArg.expression(template));
  const CloudSchedulerJobHttpMethod.arg(TfArg<String> arg) : this._(arg);

  static const post = CloudSchedulerJobHttpMethod._(TfArgLiteral('POST'));
  static const get = CloudSchedulerJobHttpMethod._(TfArgLiteral('GET'));
  static const head = CloudSchedulerJobHttpMethod._(TfArgLiteral('HEAD'));
  static const put = CloudSchedulerJobHttpMethod._(TfArgLiteral('PUT'));
  static const delete = CloudSchedulerJobHttpMethod._(TfArgLiteral('DELETE'));
  static const patch = CloudSchedulerJobHttpMethod._(TfArgLiteral('PATCH'));
  static const options = CloudSchedulerJobHttpMethod._(TfArgLiteral('OPTIONS'));

  static const List<CloudSchedulerJobHttpMethod> values = [
    post,
    get,
    head,
    put,
    delete,
    patch,
    options,
  ];
}

/// Typed helper for the `app_engine_http_target.app_engine_routing` block of
/// `google_cloud_scheduler_job` (derived from provider schema).
@immutable
final class CloudSchedulerJobAppEngineRouting {
  const CloudSchedulerJobAppEngineRouting({
    this.instance,
    this.service,
    this.version,
  });

  final TfArg<String>? instance;

  final TfArg<String>? service;

  final TfArg<String>? version;

  @internal
  Map<String, Object?> encode() => {
    'instance': ?instance?.toTfJson(),
    'service': ?service?.toTfJson(),
    'version': ?version?.toTfJson(),
  };
}

/// Typed helper for the `http_target` block of
/// `google_cloud_scheduler_job` (derived from provider schema).
@immutable
final class CloudSchedulerJobHttpTarget {
  const CloudSchedulerJobHttpTarget({
    this.body,
    this.headers,
    this.httpMethod,
    required this.uri,
    this.oauthToken,
    this.oidcToken,
  });

  final TfArg<String>? body;

  final TfArg<Map<String, String>>? headers;

  final CloudSchedulerJobHttpMethod? httpMethod;

  final TfArg<String> uri;

  final CloudSchedulerJobOauthToken? oauthToken;

  final CloudSchedulerJobOidcToken? oidcToken;

  @internal
  Map<String, Object?> encode() => {
    'body': ?body?.toTfJson(),
    'headers': ?headers?.toTfJson(),
    'http_method': ?httpMethod?.toTfJson(),
    'uri': uri.toTfJson(),
    'oauth_token': ?oauthToken?.encode(),
    'oidc_token': ?oidcToken?.encode(),
  };
}

/// Typed helper for the `http_target.oauth_token` block of
/// `google_cloud_scheduler_job` (derived from provider schema).
@immutable
final class CloudSchedulerJobOauthToken {
  const CloudSchedulerJobOauthToken({
    this.scope,
    required this.serviceAccountEmail,
  });

  final TfArg<String>? scope;

  final RefTo<GoogleServiceAccount> serviceAccountEmail;

  @internal
  Map<String, Object?> encode() => {
    'scope': ?scope?.toTfJson(),
    'service_account_email': serviceAccountEmail.encodeAs('email').toTfJson(),
  };
}

/// Typed helper for the `http_target.oidc_token` block of
/// `google_cloud_scheduler_job` (derived from provider schema).
@immutable
final class CloudSchedulerJobOidcToken {
  const CloudSchedulerJobOidcToken({
    this.audience,
    required this.serviceAccountEmail,
  });

  final TfArg<String>? audience;

  final RefTo<GoogleServiceAccount> serviceAccountEmail;

  @internal
  Map<String, Object?> encode() => {
    'audience': ?audience?.toTfJson(),
    'service_account_email': serviceAccountEmail.encodeAs('email').toTfJson(),
  };
}

/// Typed helper for the `pubsub_target` block of
/// `google_cloud_scheduler_job` (derived from provider schema).
@immutable
final class CloudSchedulerJobPubsubTarget {
  const CloudSchedulerJobPubsubTarget({
    this.attributes,
    this.data,
    required this.topicName,
  });

  final TfArg<Map<String, String>>? attributes;

  final TfArg<String>? data;

  final RefTo<GooglePubsubTopic> topicName;

  @internal
  Map<String, Object?> encode() => {
    'attributes': ?attributes?.toTfJson(),
    'data': ?data?.toTfJson(),
    'topic_name': topicName.encodeAs('id').toTfJson(),
  };
}

/// Typed helper for the `retry_config` block of
/// `google_cloud_scheduler_job` (derived from provider schema).
@immutable
final class CloudSchedulerJobRetryConfig {
  const CloudSchedulerJobRetryConfig({
    this.maxBackoffDuration,
    this.maxDoublings,
    this.maxRetryDuration,
    this.minBackoffDuration,
    this.retryCount,
  });

  final TfArg<String>? maxBackoffDuration;

  final TfArg<num>? maxDoublings;

  final TfArg<String>? maxRetryDuration;

  final TfArg<String>? minBackoffDuration;

  final TfArg<num>? retryCount;

  @internal
  Map<String, Object?> encode() => {
    'max_backoff_duration': ?maxBackoffDuration?.toTfJson(),
    'max_doublings': ?maxDoublings?.toTfJson(),
    'max_retry_duration': ?maxRetryDuration?.toTfJson(),
    'min_backoff_duration': ?minBackoffDuration?.toTfJson(),
    'retry_count': ?retryCount?.toTfJson(),
  };
}

/// Factory wrapper for `google_cloud_scheduler_job`.
///
/// A scheduled job that can publish a PubSub message or an HTTP request every X
/// interval of time, using a crontab format string.
///
/// `region` is treated as Required for ergonomic clarity in v0.0.x, even
/// though the underlying provider attribute is technically Optional (it
/// falls back to the provider default). This avoids subtle issues where a
/// stack pinned to one region quietly schedules jobs in another.
///
/// Choose exactly one [CloudSchedulerJobTarget]:
/// - `.pubsubTarget(...)` — its `topicName` takes the topic itself and
///   emits `topic.id`, the full `projects/.../topics/...` path.
/// - `.httpTarget(...)` — generic HTTP webhook.
/// - `.appEngineHttpTarget(...)` — App Engine routing.
///
/// Example:
/// ```dart
/// final orders = GooglePubsubTopic(
///   'orders',
///   name: .literal('orders'),
/// );
/// final job = GoogleCloudSchedulerJob(
///   'nightly',
///   name: .literal('nightly'),
///   region: .literal('us-central1'),
///   schedule: .literal('0 0 * * *'),
///   target: .pubsubTarget(
///     .new(topicName: .of(orders)),
///   ),
/// );
/// ```
final class GoogleCloudSchedulerJob extends Resource {
  GoogleCloudSchedulerJob(
    super.localName, {
    required TfArg<String> name,
    required TfArg<String> region,
    required CloudSchedulerJobTarget target,
    TfArg<String>? description,
    TfArg<String>? schedule,
    TfArg<String>? timeZone,
    TfArg<bool>? paused,
    TfArg<String>? attemptDeadline,
    CloudSchedulerJobRetryConfig? retryConfig,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'region': region,
           'description': ?description,
           'schedule': ?schedule,
           'time_zone': ?timeZone,
           'paused': ?paused,
           'attempt_deadline': ?attemptDeadline,
           if (retryConfig != null)
             'retry_config': TfArg.literal(retryConfig.encode()),
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
           ...target.argMap,
         },
       );

  static const String tfType = 'google_cloud_scheduler_job';

  @override
  Set<String> get sensitiveFields => _googleCloudSchedulerJobSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleCloudSchedulerJob>`.
  RefTo<GoogleCloudSchedulerJob> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `attempt_deadline` attribute.
  TfRef<String> get attemptDeadline =>
      TfRef.attribute<String>(this, 'attempt_deadline');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `paused` attribute.
  TfRef<bool> get paused => TfRef.attribute<bool>(this, 'paused');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `schedule` attribute.
  TfRef<String> get schedule => TfRef.attribute<String>(this, 'schedule');

  /// Reference to `time_zone` attribute.
  TfRef<String> get timeZone => TfRef.attribute<String>(this, 'time_zone');
}
