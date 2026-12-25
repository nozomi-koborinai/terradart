// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';
import 'package:terradart_google/terradart_google.dart'
    show GoogleBigqueryAnalyticsHubDataExchange;

/// Sensitive field paths for `google_bigquery_analytics_hub_data_exchange_subscription`.
const Set<String> _googleBigqueryAnalyticsHubDataExchangeSubscriptionSensitive =
    <String>{};

/// Bigquery Analytics Hub Data Exchange Subscription Refresh enum for `refresh_policy`.
extension type const BigqueryAnalyticsHubDataExchangeSubscriptionRefreshPolicy._(
  TfArg<String> _
)
    implements TfArg<String> {
  BigqueryAnalyticsHubDataExchangeSubscriptionRefreshPolicy.variable(
    String name,
  ) : this._(TfArg.variable(name));
  BigqueryAnalyticsHubDataExchangeSubscriptionRefreshPolicy.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const BigqueryAnalyticsHubDataExchangeSubscriptionRefreshPolicy.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const onRead =
      BigqueryAnalyticsHubDataExchangeSubscriptionRefreshPolicy._(
        TfArgLiteral('ON_READ'),
      );
  static const onStale =
      BigqueryAnalyticsHubDataExchangeSubscriptionRefreshPolicy._(
        TfArgLiteral('ON_STALE'),
      );
  static const never =
      BigqueryAnalyticsHubDataExchangeSubscriptionRefreshPolicy._(
        TfArgLiteral('NEVER'),
      );

  static const List<BigqueryAnalyticsHubDataExchangeSubscriptionRefreshPolicy>
  values = [onRead, onStale, never];
}

/// Typed helper for the `destination_dataset` block of
/// `google_bigquery_analytics_hub_data_exchange_subscription` (derived from provider schema).
@immutable
final class BigqueryAnalyticsHubDataExchangeSubscriptionDestinationDataset {
  const BigqueryAnalyticsHubDataExchangeSubscriptionDestinationDataset({
    this.description,
    this.friendlyName,
    this.labels,
    required this.location,
    required this.datasetReference,
  });

  final TfArg<String>? description;

  final TfArg<String>? friendlyName;

  final TfArg<Map<String, String>>? labels;

  final TfArg<String> location;

  final BigqueryAnalyticsHubDataExchangeSubscriptionDatasetReference
  datasetReference;

  @internal
  Map<String, Object?> encode() => {
    'description': ?description?.toTfJson(),
    'friendly_name': ?friendlyName?.toTfJson(),
    'labels': ?labels?.toTfJson(),
    'location': location.toTfJson(),
    'dataset_reference': datasetReference.encode(),
  };
}

/// Typed helper for the `destination_dataset.dataset_reference` block of
/// `google_bigquery_analytics_hub_data_exchange_subscription` (derived from provider schema).
@immutable
final class BigqueryAnalyticsHubDataExchangeSubscriptionDatasetReference {
  const BigqueryAnalyticsHubDataExchangeSubscriptionDatasetReference({
    required this.datasetId,
    required this.projectId,
  });

  final TfArg<String> datasetId;

  final TfArg<String> projectId;

  @internal
  Map<String, Object?> encode() => {
    'dataset_id': datasetId.toTfJson(),
    'project_id': projectId.toTfJson(),
  };
}

/// Factory wrapper for `google_bigquery_analytics_hub_data_exchange_subscription`.
///
/// A Bigquery Analytics Hub Data Exchange subscription
final class GoogleBigqueryAnalyticsHubDataExchangeSubscription
    extends Resource {
  GoogleBigqueryAnalyticsHubDataExchangeSubscription(
    super.localName, {
    required RefTo<GoogleBigqueryAnalyticsHubDataExchange> dataExchangeId,
    required TfArg<String> dataExchangeLocation,
    required TfArg<String> dataExchangeProject,
    TfArg<String>? deletionPolicy,
    required TfArg<String> location,
    TfArg<String>? project,
    BigqueryAnalyticsHubDataExchangeSubscriptionRefreshPolicy? refreshPolicy,
    TfArg<String>? subscriberContact,
    required TfArg<String> subscriptionId,
    BigqueryAnalyticsHubDataExchangeSubscriptionDestinationDataset?
    destinationDataset,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'data_exchange_id': dataExchangeId.encodeAs('data_exchange_id'),
           'data_exchange_location': dataExchangeLocation,
           'data_exchange_project': dataExchangeProject,
           'deletion_policy': ?deletionPolicy,
           'location': location,
           'project': ?project,
           'refresh_policy': ?refreshPolicy,
           'subscriber_contact': ?subscriberContact,
           'subscription_id': subscriptionId,
           if (destinationDataset != null)
             'destination_dataset': TfArg.literal(destinationDataset.encode()),
         },
       );

  static const String tfType =
      'google_bigquery_analytics_hub_data_exchange_subscription';

  @override
  Set<String> get sensitiveFields =>
      _googleBigqueryAnalyticsHubDataExchangeSubscriptionSensitive;

  @override
  String get defaultProvider => 'google-beta';

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleBigqueryAnalyticsHubDataExchangeSubscription>`.
  RefTo<GoogleBigqueryAnalyticsHubDataExchangeSubscription> get ref =>
      RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `creation_time` attribute.
  TfRef<String> get creationTime =>
      TfRef.attribute<String>(this, 'creation_time');

  /// Reference to `data_exchange` attribute.
  TfRef<String> get dataExchange =>
      TfRef.attribute<String>(this, 'data_exchange');

  /// Reference to `last_modify_time` attribute.
  TfRef<String> get lastModifyTime =>
      TfRef.attribute<String>(this, 'last_modify_time');

  /// Reference to `linked_dataset_map` attribute.
  TfRef<List<Map<String, Object?>>> get linkedDatasetMap =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'linked_dataset_map');

  /// Reference to `linked_resources` attribute.
  TfRef<List<Map<String, Object?>>> get linkedResources =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'linked_resources');

  /// Reference to `log_linked_dataset_query_user_email` attribute.
  TfRef<bool> get logLinkedDatasetQueryUserEmail =>
      TfRef.attribute<bool>(this, 'log_linked_dataset_query_user_email');

  /// Reference to `organization_display_name` attribute.
  TfRef<String> get organizationDisplayName =>
      TfRef.attribute<String>(this, 'organization_display_name');

  /// Reference to `organization_id` attribute.
  TfRef<String> get organizationId =>
      TfRef.attribute<String>(this, 'organization_id');

  /// Reference to `resource_type` attribute.
  TfRef<String> get resourceType =>
      TfRef.attribute<String>(this, 'resource_type');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `data_exchange_id` attribute.
  TfRef<String> get dataExchangeId =>
      TfRef.attribute<String>(this, 'data_exchange_id');

  /// Reference to `data_exchange_location` attribute.
  TfRef<String> get dataExchangeLocation =>
      TfRef.attribute<String>(this, 'data_exchange_location');

  /// Reference to `data_exchange_project` attribute.
  TfRef<String> get dataExchangeProject =>
      TfRef.attribute<String>(this, 'data_exchange_project');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `refresh_policy` attribute.
  TfRef<String> get refreshPolicy =>
      TfRef.attribute<String>(this, 'refresh_policy');

  /// Reference to `subscriber_contact` attribute.
  TfRef<String> get subscriberContact =>
      TfRef.attribute<String>(this, 'subscriber_contact');

  /// Reference to `subscription_id` attribute.
  TfRef<String> get subscriptionId =>
      TfRef.attribute<String>(this, 'subscription_id');
}
