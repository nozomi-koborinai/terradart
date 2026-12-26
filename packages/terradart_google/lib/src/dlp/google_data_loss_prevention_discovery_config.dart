// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../bigquery/google_bigquery_dataset.dart' show GoogleBigqueryDataset;
import '../bigquery/google_bigquery_table.dart' show GoogleBigqueryTable;
import '../pubsub/google_pubsub_topic.dart' show GooglePubsubTopic;
import '../sql/google_sql_database_instance.dart'
    show GoogleSqlDatabaseInstance;
import '../storage/google_storage_bucket.dart' show GoogleStorageBucket;

/// Sensitive field paths for `google_data_loss_prevention_discovery_config`.
const Set<String> _googleDataLossPreventionDiscoveryConfigSensitive =
    <String>{};

/// Data Loss Prevention Discovery Config enum for `status`.
extension type const DataLossPreventionDiscoveryConfigStatus._(TfArg<String> _)
    implements TfArg<String> {
  DataLossPreventionDiscoveryConfigStatus.variable(String name)
    : this._(TfArg.variable(name));
  DataLossPreventionDiscoveryConfigStatus.expression(String template)
    : this._(TfArg.expression(template));
  const DataLossPreventionDiscoveryConfigStatus.arg(TfArg<String> arg)
    : this._(arg);

  static const running = DataLossPreventionDiscoveryConfigStatus._(
    TfArgLiteral('RUNNING'),
  );
  static const paused = DataLossPreventionDiscoveryConfigStatus._(
    TfArgLiteral('PAUSED'),
  );

  static const List<DataLossPreventionDiscoveryConfigStatus> values = [
    running,
    paused,
  ];
}

/// Typed helper for the `actions` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigActions {
  const DataLossPreventionDiscoveryConfigActions({
    this.exportData,
    this.pubSubNotification,
    this.publishToChronicle,
    this.publishToDataplexCatalog,
    this.publishToScc,
    this.tagResources,
  });

  final DataLossPreventionDiscoveryConfigExportData? exportData;

  final DataLossPreventionDiscoveryConfigPubSubNotification? pubSubNotification;

  final DataLossPreventionDiscoveryConfigPublishToChronicle? publishToChronicle;

  final DataLossPreventionDiscoveryConfigPublishToDataplexCatalog?
  publishToDataplexCatalog;

  final DataLossPreventionDiscoveryConfigPublishToScc? publishToScc;

  final DataLossPreventionDiscoveryConfigTagResources? tagResources;

  @internal
  Map<String, Object?> encode() => {
    'export_data': ?exportData?.encode(),
    'pub_sub_notification': ?pubSubNotification?.encode(),
    'publish_to_chronicle': ?publishToChronicle?.encode(),
    'publish_to_dataplex_catalog': ?publishToDataplexCatalog?.encode(),
    'publish_to_scc': ?publishToScc?.encode(),
    'tag_resources': ?tagResources?.encode(),
  };
}

/// Typed helper for the `actions.export_data` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigExportData {
  const DataLossPreventionDiscoveryConfigExportData({
    this.profileTable,
    this.sampleFindingsTable,
  });

  final DataLossPreventionDiscoveryConfigProfileTable? profileTable;

  final DataLossPreventionDiscoveryConfigSampleFindingsTable?
  sampleFindingsTable;

  @internal
  Map<String, Object?> encode() => {
    'profile_table': ?profileTable?.encode(),
    'sample_findings_table': ?sampleFindingsTable?.encode(),
  };
}

/// Typed helper for the `actions.export_data.profile_table` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigProfileTable {
  const DataLossPreventionDiscoveryConfigProfileTable({
    this.datasetId,
    this.projectId,
    this.tableId,
  });

  final RefTo<GoogleBigqueryDataset>? datasetId;

  final TfArg<String>? projectId;

  final TfArg<String>? tableId;

  @internal
  Map<String, Object?> encode() => {
    'dataset_id': ?datasetId?.encodeAs('dataset_id').toTfJson(),
    'project_id': ?projectId?.toTfJson(),
    'table_id': ?tableId?.toTfJson(),
  };
}

/// Typed helper for the `actions.export_data.sample_findings_table` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigSampleFindingsTable {
  const DataLossPreventionDiscoveryConfigSampleFindingsTable({
    this.datasetId,
    this.projectId,
    this.tableId,
  });

  final RefTo<GoogleBigqueryDataset>? datasetId;

  final TfArg<String>? projectId;

  final TfArg<String>? tableId;

  @internal
  Map<String, Object?> encode() => {
    'dataset_id': ?datasetId?.encodeAs('dataset_id').toTfJson(),
    'project_id': ?projectId?.toTfJson(),
    'table_id': ?tableId?.toTfJson(),
  };
}

/// Typed helper for the `actions.pub_sub_notification` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigPubSubNotification {
  const DataLossPreventionDiscoveryConfigPubSubNotification({
    this.detailOfMessage,
    this.event,
    this.topic,
    this.pubsubCondition,
  });

  final DataLossPreventionDiscoveryConfigDetailOfMessage? detailOfMessage;

  final DataLossPreventionDiscoveryConfigEvent? event;

  final RefTo<GooglePubsubTopic>? topic;

  final DataLossPreventionDiscoveryConfigPubsubCondition? pubsubCondition;

  @internal
  Map<String, Object?> encode() => {
    'detail_of_message': ?detailOfMessage?.toTfJson(),
    'event': ?event?.toTfJson(),
    'topic': ?topic?.encodeAs('id').toTfJson(),
    'pubsub_condition': ?pubsubCondition?.encode(),
  };
}

/// `detail_of_message` — derived from the provider schema description.
extension type const DataLossPreventionDiscoveryConfigDetailOfMessage._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataLossPreventionDiscoveryConfigDetailOfMessage.variable(String name)
    : this._(TfArg.variable(name));
  DataLossPreventionDiscoveryConfigDetailOfMessage.expression(String template)
    : this._(TfArg.expression(template));
  const DataLossPreventionDiscoveryConfigDetailOfMessage.arg(TfArg<String> arg)
    : this._(arg);

  static const tableProfile =
      DataLossPreventionDiscoveryConfigDetailOfMessage._(
        TfArgLiteral('TABLE_PROFILE'),
      );
  static const resourceName =
      DataLossPreventionDiscoveryConfigDetailOfMessage._(
        TfArgLiteral('RESOURCE_NAME'),
      );
  static const fileStoreProfile =
      DataLossPreventionDiscoveryConfigDetailOfMessage._(
        TfArgLiteral('FILE_STORE_PROFILE'),
      );

  static const List<DataLossPreventionDiscoveryConfigDetailOfMessage> values = [
    tableProfile,
    resourceName,
    fileStoreProfile,
  ];
}

/// `event` — derived from the provider schema description.
extension type const DataLossPreventionDiscoveryConfigEvent._(TfArg<String> _)
    implements TfArg<String> {
  DataLossPreventionDiscoveryConfigEvent.variable(String name)
    : this._(TfArg.variable(name));
  DataLossPreventionDiscoveryConfigEvent.expression(String template)
    : this._(TfArg.expression(template));
  const DataLossPreventionDiscoveryConfigEvent.arg(TfArg<String> arg)
    : this._(arg);

  static const newProfile = DataLossPreventionDiscoveryConfigEvent._(
    TfArgLiteral('NEW_PROFILE'),
  );
  static const changedProfile = DataLossPreventionDiscoveryConfigEvent._(
    TfArgLiteral('CHANGED_PROFILE'),
  );
  static const scoreIncreased = DataLossPreventionDiscoveryConfigEvent._(
    TfArgLiteral('SCORE_INCREASED'),
  );
  static const errorChanged = DataLossPreventionDiscoveryConfigEvent._(
    TfArgLiteral('ERROR_CHANGED'),
  );

  static const List<DataLossPreventionDiscoveryConfigEvent> values = [
    newProfile,
    changedProfile,
    scoreIncreased,
    errorChanged,
  ];
}

/// Typed helper for the `actions.pub_sub_notification.pubsub_condition` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigPubsubCondition {
  const DataLossPreventionDiscoveryConfigPubsubCondition({this.expressions});

  final DataLossPreventionDiscoveryConfigExpressions? expressions;

  @internal
  Map<String, Object?> encode() => {'expressions': ?expressions?.encode()};
}

/// Typed helper for the `actions.pub_sub_notification.pubsub_condition.expressions` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigExpressions {
  const DataLossPreventionDiscoveryConfigExpressions({
    this.logicalOperator,
    this.conditions,
  });

  final DataLossPreventionDiscoveryConfigLogicalOperator? logicalOperator;

  final List<DataLossPreventionDiscoveryConfigExpressionsConditions>?
  conditions;

  @internal
  Map<String, Object?> encode() => {
    'logical_operator': ?logicalOperator?.toTfJson(),
    if (conditions != null)
      'conditions': [for (final e in conditions!) e.encode()],
  };
}

/// `logical_operator` — derived from the provider schema description.
extension type const DataLossPreventionDiscoveryConfigLogicalOperator._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataLossPreventionDiscoveryConfigLogicalOperator.variable(String name)
    : this._(TfArg.variable(name));
  DataLossPreventionDiscoveryConfigLogicalOperator.expression(String template)
    : this._(TfArg.expression(template));
  const DataLossPreventionDiscoveryConfigLogicalOperator.arg(TfArg<String> arg)
    : this._(arg);

  static const or = DataLossPreventionDiscoveryConfigLogicalOperator._(
    TfArgLiteral('OR'),
  );
  static const and = DataLossPreventionDiscoveryConfigLogicalOperator._(
    TfArgLiteral('AND'),
  );

  static const List<DataLossPreventionDiscoveryConfigLogicalOperator> values = [
    or,
    and,
  ];
}

/// Typed helper for the `actions.pub_sub_notification.pubsub_condition.expressions.conditions` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigExpressionsConditions {
  const DataLossPreventionDiscoveryConfigExpressionsConditions({
    this.minimumRiskScore,
    this.minimumSensitivityScore,
  });

  final DataLossPreventionDiscoveryConfigMinimumRiskScore? minimumRiskScore;

  final DataLossPreventionDiscoveryConfigMinimumSensitivityScore?
  minimumSensitivityScore;

  @internal
  Map<String, Object?> encode() => {
    'minimum_risk_score': ?minimumRiskScore?.toTfJson(),
    'minimum_sensitivity_score': ?minimumSensitivityScore?.toTfJson(),
  };
}

/// `minimum_risk_score` — derived from the provider schema description.
extension type const DataLossPreventionDiscoveryConfigMinimumRiskScore._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataLossPreventionDiscoveryConfigMinimumRiskScore.variable(String name)
    : this._(TfArg.variable(name));
  DataLossPreventionDiscoveryConfigMinimumRiskScore.expression(String template)
    : this._(TfArg.expression(template));
  const DataLossPreventionDiscoveryConfigMinimumRiskScore.arg(TfArg<String> arg)
    : this._(arg);

  static const high = DataLossPreventionDiscoveryConfigMinimumRiskScore._(
    TfArgLiteral('HIGH'),
  );
  static const mediumOrHigh =
      DataLossPreventionDiscoveryConfigMinimumRiskScore._(
        TfArgLiteral('MEDIUM_OR_HIGH'),
      );

  static const List<DataLossPreventionDiscoveryConfigMinimumRiskScore> values =
      [high, mediumOrHigh];
}

/// `minimum_sensitivity_score` — derived from the provider schema description.
extension type const DataLossPreventionDiscoveryConfigMinimumSensitivityScore._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataLossPreventionDiscoveryConfigMinimumSensitivityScore.variable(String name)
    : this._(TfArg.variable(name));
  DataLossPreventionDiscoveryConfigMinimumSensitivityScore.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const DataLossPreventionDiscoveryConfigMinimumSensitivityScore.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const high =
      DataLossPreventionDiscoveryConfigMinimumSensitivityScore._(
        TfArgLiteral('HIGH'),
      );
  static const mediumOrHigh =
      DataLossPreventionDiscoveryConfigMinimumSensitivityScore._(
        TfArgLiteral('MEDIUM_OR_HIGH'),
      );

  static const List<DataLossPreventionDiscoveryConfigMinimumSensitivityScore>
  values = [high, mediumOrHigh];
}

/// Typed helper for the `actions.publish_to_chronicle` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigPublishToChronicle {
  const DataLossPreventionDiscoveryConfigPublishToChronicle();

  @internal
  Map<String, Object?> encode() => {};
}

/// Typed helper for the `actions.publish_to_dataplex_catalog` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigPublishToDataplexCatalog {
  const DataLossPreventionDiscoveryConfigPublishToDataplexCatalog();

  @internal
  Map<String, Object?> encode() => {};
}

/// Typed helper for the `actions.publish_to_scc` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigPublishToScc {
  const DataLossPreventionDiscoveryConfigPublishToScc();

  @internal
  Map<String, Object?> encode() => {};
}

/// Typed helper for the `actions.tag_resources` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigTagResources {
  const DataLossPreventionDiscoveryConfigTagResources({
    this.lowerDataRiskToLow,
    this.profileGenerationsToTag,
    this.tagConditions,
  });

  final TfArg<bool>? lowerDataRiskToLow;

  final List<DataLossPreventionDiscoveryConfigProfileGenerationsToTag>?
  profileGenerationsToTag;

  final List<DataLossPreventionDiscoveryConfigTagConditions>? tagConditions;

  @internal
  Map<String, Object?> encode() => {
    'lower_data_risk_to_low': ?lowerDataRiskToLow?.toTfJson(),
    'profile_generations_to_tag': ?profileGenerationsToTag?.toTfJson(),
    if (tagConditions != null)
      'tag_conditions': [for (final e in tagConditions!) e.encode()],
  };
}

/// `profile_generations_to_tag` — derived from the provider schema description.
extension type const DataLossPreventionDiscoveryConfigProfileGenerationsToTag._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataLossPreventionDiscoveryConfigProfileGenerationsToTag.variable(String name)
    : this._(TfArg.variable(name));
  DataLossPreventionDiscoveryConfigProfileGenerationsToTag.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const DataLossPreventionDiscoveryConfigProfileGenerationsToTag.arg(
    TfArg<String> arg,
  ) : this._(arg);
  DataLossPreventionDiscoveryConfigProfileGenerationsToTag.allOf(
    TfArg<List<String>> whole,
  ) : this._(TfArgAll(whole));

  static const profileGenerationNew =
      DataLossPreventionDiscoveryConfigProfileGenerationsToTag._(
        TfArgLiteral('PROFILE_GENERATION_NEW'),
      );
  static const profileGenerationUpdate =
      DataLossPreventionDiscoveryConfigProfileGenerationsToTag._(
        TfArgLiteral('PROFILE_GENERATION_UPDATE'),
      );

  static const List<DataLossPreventionDiscoveryConfigProfileGenerationsToTag>
  values = [profileGenerationNew, profileGenerationUpdate];
}

/// Typed helper for the `actions.tag_resources.tag_conditions` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigTagConditions {
  const DataLossPreventionDiscoveryConfigTagConditions({
    this.sensitivityScore,
    this.tag,
  });

  final DataLossPreventionDiscoveryConfigSensitivityScore? sensitivityScore;

  final DataLossPreventionDiscoveryConfigTag? tag;

  @internal
  Map<String, Object?> encode() => {
    'sensitivity_score': ?sensitivityScore?.encode(),
    'tag': ?tag?.encode(),
  };
}

/// Typed helper for the `actions.tag_resources.tag_conditions.sensitivity_score` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigSensitivityScore {
  const DataLossPreventionDiscoveryConfigSensitivityScore({
    required this.score,
  });

  final DataLossPreventionDiscoveryConfigScore score;

  @internal
  Map<String, Object?> encode() => {'score': score.toTfJson()};
}

/// `score` — derived from the provider schema description.
extension type const DataLossPreventionDiscoveryConfigScore._(TfArg<String> _)
    implements TfArg<String> {
  DataLossPreventionDiscoveryConfigScore.variable(String name)
    : this._(TfArg.variable(name));
  DataLossPreventionDiscoveryConfigScore.expression(String template)
    : this._(TfArg.expression(template));
  const DataLossPreventionDiscoveryConfigScore.arg(TfArg<String> arg)
    : this._(arg);

  static const sensitivityLow = DataLossPreventionDiscoveryConfigScore._(
    TfArgLiteral('SENSITIVITY_LOW'),
  );
  static const sensitivityModerate = DataLossPreventionDiscoveryConfigScore._(
    TfArgLiteral('SENSITIVITY_MODERATE'),
  );
  static const sensitivityHigh = DataLossPreventionDiscoveryConfigScore._(
    TfArgLiteral('SENSITIVITY_HIGH'),
  );
  static const sensitivityUnknown = DataLossPreventionDiscoveryConfigScore._(
    TfArgLiteral('SENSITIVITY_UNKNOWN'),
  );

  static const List<DataLossPreventionDiscoveryConfigScore> values = [
    sensitivityLow,
    sensitivityModerate,
    sensitivityHigh,
    sensitivityUnknown,
  ];
}

/// Typed helper for the `actions.tag_resources.tag_conditions.tag` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigTag {
  const DataLossPreventionDiscoveryConfigTag({this.namespacedValue});

  final TfArg<String>? namespacedValue;

  @internal
  Map<String, Object?> encode() => {
    'namespaced_value': ?namespacedValue?.toTfJson(),
  };
}

/// Typed helper for the `org_config` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigOrgConfig {
  const DataLossPreventionDiscoveryConfigOrgConfig({
    this.projectId,
    this.location,
  });

  final TfArg<String>? projectId;

  final DataLossPreventionDiscoveryConfigOrgConfigLocation? location;

  @internal
  Map<String, Object?> encode() => {
    'project_id': ?projectId?.toTfJson(),
    'location': ?location?.encode(),
  };
}

/// Typed helper for the `org_config.location` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigOrgConfigLocation {
  const DataLossPreventionDiscoveryConfigOrgConfigLocation({
    this.folderId,
    this.organizationId,
  });

  final TfArg<String>? folderId;

  final TfArg<String>? organizationId;

  @internal
  Map<String, Object?> encode() => {
    'folder_id': ?folderId?.toTfJson(),
    'organization_id': ?organizationId?.toTfJson(),
  };
}

/// Typed helper for the `other_cloud_starting_location` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigOtherCloudStartingLocation {
  const DataLossPreventionDiscoveryConfigOtherCloudStartingLocation({
    this.awsLocation,
  });

  final DataLossPreventionDiscoveryConfigAwsLocation? awsLocation;

  @internal
  Map<String, Object?> encode() => {'aws_location': ?awsLocation?.encode()};
}

/// Typed helper for the `other_cloud_starting_location.aws_location` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigAwsLocation {
  const DataLossPreventionDiscoveryConfigAwsLocation({
    this.accountId,
    this.allAssetInventoryAssets,
  });

  final TfArg<String>? accountId;

  final TfArg<bool>? allAssetInventoryAssets;

  @internal
  Map<String, Object?> encode() => {
    'account_id': ?accountId?.toTfJson(),
    'all_asset_inventory_assets': ?allAssetInventoryAssets?.toTfJson(),
  };
}

/// Typed helper for the `targets` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigTargets {
  const DataLossPreventionDiscoveryConfigTargets({
    this.bigQueryTarget,
    this.cloudSqlTarget,
    this.cloudStorageTarget,
    this.otherCloudTarget,
    this.secretsTarget,
  });

  final DataLossPreventionDiscoveryConfigBigQueryTarget? bigQueryTarget;

  final DataLossPreventionDiscoveryConfigCloudSqlTarget? cloudSqlTarget;

  final DataLossPreventionDiscoveryConfigCloudStorageTarget? cloudStorageTarget;

  final DataLossPreventionDiscoveryConfigOtherCloudTarget? otherCloudTarget;

  final DataLossPreventionDiscoveryConfigSecretsTarget? secretsTarget;

  @internal
  Map<String, Object?> encode() => {
    'big_query_target': ?bigQueryTarget?.encode(),
    'cloud_sql_target': ?cloudSqlTarget?.encode(),
    'cloud_storage_target': ?cloudStorageTarget?.encode(),
    'other_cloud_target': ?otherCloudTarget?.encode(),
    'secrets_target': ?secretsTarget?.encode(),
  };
}

/// Typed helper for the `targets.big_query_target` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigBigQueryTarget {
  const DataLossPreventionDiscoveryConfigBigQueryTarget({
    this.cadence,
    this.conditions,
    this.disabled,
    this.filter,
  });

  final DataLossPreventionDiscoveryConfigCadence? cadence;

  final DataLossPreventionDiscoveryConfigBigQueryTargetConditions? conditions;

  final DataLossPreventionDiscoveryConfigDisabled? disabled;

  final DataLossPreventionDiscoveryConfigBigQueryTargetFilter? filter;

  @internal
  Map<String, Object?> encode() => {
    'cadence': ?cadence?.encode(),
    'conditions': ?conditions?.encode(),
    'disabled': ?disabled?.encode(),
    'filter': ?filter?.encode(),
  };
}

/// Typed helper for the `targets.big_query_target.cadence` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigCadence {
  const DataLossPreventionDiscoveryConfigCadence({
    this.refreshFrequency,
    this.inspectTemplateModifiedCadence,
    this.schemaModifiedCadence,
    this.tableModifiedCadence,
  });

  final DataLossPreventionDiscoveryConfigRefreshFrequency? refreshFrequency;

  final DataLossPreventionDiscoveryConfigCadenceInspectTemplateModifiedCadence?
  inspectTemplateModifiedCadence;

  final DataLossPreventionDiscoveryConfigCadenceSchemaModifiedCadence?
  schemaModifiedCadence;

  final DataLossPreventionDiscoveryConfigTableModifiedCadence?
  tableModifiedCadence;

  @internal
  Map<String, Object?> encode() => {
    'refresh_frequency': ?refreshFrequency?.toTfJson(),
    'inspect_template_modified_cadence': ?inspectTemplateModifiedCadence
        ?.encode(),
    'schema_modified_cadence': ?schemaModifiedCadence?.encode(),
    'table_modified_cadence': ?tableModifiedCadence?.encode(),
  };
}

/// `refresh_frequency` — derived from the provider schema description.
extension type const DataLossPreventionDiscoveryConfigRefreshFrequency._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataLossPreventionDiscoveryConfigRefreshFrequency.variable(String name)
    : this._(TfArg.variable(name));
  DataLossPreventionDiscoveryConfigRefreshFrequency.expression(String template)
    : this._(TfArg.expression(template));
  const DataLossPreventionDiscoveryConfigRefreshFrequency.arg(TfArg<String> arg)
    : this._(arg);

  static const updateFrequencyNever =
      DataLossPreventionDiscoveryConfigRefreshFrequency._(
        TfArgLiteral('UPDATE_FREQUENCY_NEVER'),
      );
  static const updateFrequencyDaily =
      DataLossPreventionDiscoveryConfigRefreshFrequency._(
        TfArgLiteral('UPDATE_FREQUENCY_DAILY'),
      );
  static const updateFrequencyMonthly =
      DataLossPreventionDiscoveryConfigRefreshFrequency._(
        TfArgLiteral('UPDATE_FREQUENCY_MONTHLY'),
      );

  static const List<DataLossPreventionDiscoveryConfigRefreshFrequency> values =
      [updateFrequencyNever, updateFrequencyDaily, updateFrequencyMonthly];
}

/// Typed helper for the `targets.big_query_target.cadence.inspect_template_modified_cadence` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class DataLossPreventionDiscoveryConfigCadenceInspectTemplateModifiedCadence {
  const DataLossPreventionDiscoveryConfigCadenceInspectTemplateModifiedCadence({
    this.frequency,
  });

  final DataLossPreventionDiscoveryConfigFrequency? frequency;

  @internal
  Map<String, Object?> encode() => {'frequency': ?frequency?.toTfJson()};
}

/// `frequency` — derived from the provider schema description.
extension type const DataLossPreventionDiscoveryConfigFrequency._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataLossPreventionDiscoveryConfigFrequency.variable(String name)
    : this._(TfArg.variable(name));
  DataLossPreventionDiscoveryConfigFrequency.expression(String template)
    : this._(TfArg.expression(template));
  const DataLossPreventionDiscoveryConfigFrequency.arg(TfArg<String> arg)
    : this._(arg);

  static const updateFrequencyNever =
      DataLossPreventionDiscoveryConfigFrequency._(
        TfArgLiteral('UPDATE_FREQUENCY_NEVER'),
      );
  static const updateFrequencyDaily =
      DataLossPreventionDiscoveryConfigFrequency._(
        TfArgLiteral('UPDATE_FREQUENCY_DAILY'),
      );
  static const updateFrequencyMonthly =
      DataLossPreventionDiscoveryConfigFrequency._(
        TfArgLiteral('UPDATE_FREQUENCY_MONTHLY'),
      );

  static const List<DataLossPreventionDiscoveryConfigFrequency> values = [
    updateFrequencyNever,
    updateFrequencyDaily,
    updateFrequencyMonthly,
  ];
}

/// Typed helper for the `targets.big_query_target.cadence.schema_modified_cadence` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigCadenceSchemaModifiedCadence {
  const DataLossPreventionDiscoveryConfigCadenceSchemaModifiedCadence({
    this.frequency,
    this.types,
  });

  final DataLossPreventionDiscoveryConfigFrequency? frequency;

  final List<DataLossPreventionDiscoveryConfigCadenceTypes>? types;

  @internal
  Map<String, Object?> encode() => {
    'frequency': ?frequency?.toTfJson(),
    'types': ?types?.toTfJson(),
  };
}

/// `types` — derived from the provider schema description.
extension type const DataLossPreventionDiscoveryConfigCadenceTypes._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataLossPreventionDiscoveryConfigCadenceTypes.variable(String name)
    : this._(TfArg.variable(name));
  DataLossPreventionDiscoveryConfigCadenceTypes.expression(String template)
    : this._(TfArg.expression(template));
  const DataLossPreventionDiscoveryConfigCadenceTypes.arg(TfArg<String> arg)
    : this._(arg);
  DataLossPreventionDiscoveryConfigCadenceTypes.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const schemaNewColumns =
      DataLossPreventionDiscoveryConfigCadenceTypes._(
        TfArgLiteral('SCHEMA_NEW_COLUMNS'),
      );
  static const schemaRemovedColumns =
      DataLossPreventionDiscoveryConfigCadenceTypes._(
        TfArgLiteral('SCHEMA_REMOVED_COLUMNS'),
      );

  static const List<DataLossPreventionDiscoveryConfigCadenceTypes> values = [
    schemaNewColumns,
    schemaRemovedColumns,
  ];
}

/// Typed helper for the `targets.big_query_target.cadence.table_modified_cadence` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigTableModifiedCadence {
  const DataLossPreventionDiscoveryConfigTableModifiedCadence({
    this.frequency,
    this.types,
  });

  final DataLossPreventionDiscoveryConfigFrequency? frequency;

  final List<DataLossPreventionDiscoveryConfigTableModifiedCadenceTypes>? types;

  @internal
  Map<String, Object?> encode() => {
    'frequency': ?frequency?.toTfJson(),
    'types': ?types?.toTfJson(),
  };
}

/// `types` — derived from the provider schema description.
extension type const DataLossPreventionDiscoveryConfigTableModifiedCadenceTypes._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataLossPreventionDiscoveryConfigTableModifiedCadenceTypes.variable(
    String name,
  ) : this._(TfArg.variable(name));
  DataLossPreventionDiscoveryConfigTableModifiedCadenceTypes.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const DataLossPreventionDiscoveryConfigTableModifiedCadenceTypes.arg(
    TfArg<String> arg,
  ) : this._(arg);
  DataLossPreventionDiscoveryConfigTableModifiedCadenceTypes.allOf(
    TfArg<List<String>> whole,
  ) : this._(TfArgAll(whole));

  static const tableModifiedTimestamp =
      DataLossPreventionDiscoveryConfigTableModifiedCadenceTypes._(
        TfArgLiteral('TABLE_MODIFIED_TIMESTAMP'),
      );

  static const List<DataLossPreventionDiscoveryConfigTableModifiedCadenceTypes>
  values = [tableModifiedTimestamp];
}

/// Typed helper for the `targets.big_query_target.conditions` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigBigQueryTargetConditions {
  const DataLossPreventionDiscoveryConfigBigQueryTargetConditions({
    this.createdAfter,
    this.typeCollection,
    this.orConditions,
    this.types,
  });

  final TfArg<String>? createdAfter;

  final DataLossPreventionDiscoveryConfigTypeCollection? typeCollection;

  final DataLossPreventionDiscoveryConfigOrConditions? orConditions;

  final DataLossPreventionDiscoveryConfigBigQueryTargetTypes? types;

  @internal
  Map<String, Object?> encode() => {
    'created_after': ?createdAfter?.toTfJson(),
    'type_collection': ?typeCollection?.toTfJson(),
    'or_conditions': ?orConditions?.encode(),
    'types': ?types?.encode(),
  };
}

/// `type_collection` — derived from the provider schema description.
extension type const DataLossPreventionDiscoveryConfigTypeCollection._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataLossPreventionDiscoveryConfigTypeCollection.variable(String name)
    : this._(TfArg.variable(name));
  DataLossPreventionDiscoveryConfigTypeCollection.expression(String template)
    : this._(TfArg.expression(template));
  const DataLossPreventionDiscoveryConfigTypeCollection.arg(TfArg<String> arg)
    : this._(arg);

  static const bigQueryCollectionAllTypes =
      DataLossPreventionDiscoveryConfigTypeCollection._(
        TfArgLiteral('BIG_QUERY_COLLECTION_ALL_TYPES'),
      );
  static const bigQueryCollectionOnlySupportedTypes =
      DataLossPreventionDiscoveryConfigTypeCollection._(
        TfArgLiteral('BIG_QUERY_COLLECTION_ONLY_SUPPORTED_TYPES'),
      );

  static const List<DataLossPreventionDiscoveryConfigTypeCollection> values = [
    bigQueryCollectionAllTypes,
    bigQueryCollectionOnlySupportedTypes,
  ];
}

/// Typed helper for the `targets.big_query_target.conditions.or_conditions` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigOrConditions {
  const DataLossPreventionDiscoveryConfigOrConditions({
    this.minAge,
    this.minRowCount,
  });

  final TfArg<String>? minAge;

  final TfArg<num>? minRowCount;

  @internal
  Map<String, Object?> encode() => {
    'min_age': ?minAge?.toTfJson(),
    'min_row_count': ?minRowCount?.toTfJson(),
  };
}

/// Typed helper for the `targets.big_query_target.conditions.types` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigBigQueryTargetTypes {
  const DataLossPreventionDiscoveryConfigBigQueryTargetTypes({this.types});

  final List<DataLossPreventionDiscoveryConfigTypesTypes>? types;

  @internal
  Map<String, Object?> encode() => {'types': ?types?.toTfJson()};
}

/// `types` — derived from the provider schema description.
extension type const DataLossPreventionDiscoveryConfigTypesTypes._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataLossPreventionDiscoveryConfigTypesTypes.variable(String name)
    : this._(TfArg.variable(name));
  DataLossPreventionDiscoveryConfigTypesTypes.expression(String template)
    : this._(TfArg.expression(template));
  const DataLossPreventionDiscoveryConfigTypesTypes.arg(TfArg<String> arg)
    : this._(arg);
  DataLossPreventionDiscoveryConfigTypesTypes.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const bigQueryTableTypeTable =
      DataLossPreventionDiscoveryConfigTypesTypes._(
        TfArgLiteral('BIG_QUERY_TABLE_TYPE_TABLE'),
      );
  static const bigQueryTableTypeExternalBigLake =
      DataLossPreventionDiscoveryConfigTypesTypes._(
        TfArgLiteral('BIG_QUERY_TABLE_TYPE_EXTERNAL_BIG_LAKE'),
      );

  static const List<DataLossPreventionDiscoveryConfigTypesTypes> values = [
    bigQueryTableTypeTable,
    bigQueryTableTypeExternalBigLake,
  ];
}

/// Typed helper for the `targets.big_query_target.disabled` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class DataLossPreventionDiscoveryConfigDisabled {
  const DataLossPreventionDiscoveryConfigDisabled();

  @internal
  Map<String, Object?> encode() => {};
}

/// Typed helper for the `targets.big_query_target.filter` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigBigQueryTargetFilter {
  const DataLossPreventionDiscoveryConfigBigQueryTargetFilter({
    this.otherTables,
    this.tableReference,
    this.tables,
  });

  final DataLossPreventionDiscoveryConfigOtherTables? otherTables;

  final DataLossPreventionDiscoveryConfigTableReference? tableReference;

  final DataLossPreventionDiscoveryConfigTables? tables;

  @internal
  Map<String, Object?> encode() => {
    'other_tables': ?otherTables?.encode(),
    'table_reference': ?tableReference?.encode(),
    'tables': ?tables?.encode(),
  };
}

/// Typed helper for the `targets.big_query_target.filter.other_tables` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigOtherTables {
  const DataLossPreventionDiscoveryConfigOtherTables();

  @internal
  Map<String, Object?> encode() => {};
}

/// Typed helper for the `targets.big_query_target.filter.table_reference` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigTableReference {
  const DataLossPreventionDiscoveryConfigTableReference({
    required this.datasetId,
    this.projectId,
    required this.tableId,
  });

  final RefTo<GoogleBigqueryDataset> datasetId;

  final TfArg<String>? projectId;

  final RefTo<GoogleBigqueryTable> tableId;

  @internal
  Map<String, Object?> encode() => {
    'dataset_id': datasetId.encodeAs('dataset_id').toTfJson(),
    'project_id': ?projectId?.toTfJson(),
    'table_id': tableId.encodeAs('table_id').toTfJson(),
  };
}

/// Typed helper for the `targets.big_query_target.filter.tables` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigTables {
  const DataLossPreventionDiscoveryConfigTables({this.includeRegexes});

  final DataLossPreventionDiscoveryConfigTablesIncludeRegexes? includeRegexes;

  @internal
  Map<String, Object?> encode() => {
    'include_regexes': ?includeRegexes?.encode(),
  };
}

/// Typed helper for the `targets.big_query_target.filter.tables.include_regexes` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigTablesIncludeRegexes {
  const DataLossPreventionDiscoveryConfigTablesIncludeRegexes({this.patterns});

  final List<DataLossPreventionDiscoveryConfigTablesPatterns>? patterns;

  @internal
  Map<String, Object?> encode() => {
    if (patterns != null) 'patterns': [for (final e in patterns!) e.encode()],
  };
}

/// Typed helper for the `targets.big_query_target.filter.tables.include_regexes.patterns` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigTablesPatterns {
  const DataLossPreventionDiscoveryConfigTablesPatterns({
    this.datasetIdRegex,
    this.projectIdRegex,
    this.tableIdRegex,
  });

  final TfArg<String>? datasetIdRegex;

  final TfArg<String>? projectIdRegex;

  final TfArg<String>? tableIdRegex;

  @internal
  Map<String, Object?> encode() => {
    'dataset_id_regex': ?datasetIdRegex?.toTfJson(),
    'project_id_regex': ?projectIdRegex?.toTfJson(),
    'table_id_regex': ?tableIdRegex?.toTfJson(),
  };
}

/// Typed helper for the `targets.cloud_sql_target` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigCloudSqlTarget {
  const DataLossPreventionDiscoveryConfigCloudSqlTarget({
    this.conditions,
    this.disabled,
    required this.filter,
    this.generationCadence,
  });

  final DataLossPreventionDiscoveryConfigCloudSqlTargetConditions? conditions;

  final DataLossPreventionDiscoveryConfigDisabled? disabled;

  final DataLossPreventionDiscoveryConfigCloudSqlTargetFilter filter;

  final DataLossPreventionDiscoveryConfigCloudSqlTargetGenerationCadence?
  generationCadence;

  @internal
  Map<String, Object?> encode() => {
    'conditions': ?conditions?.encode(),
    'disabled': ?disabled?.encode(),
    'filter': filter.encode(),
    'generation_cadence': ?generationCadence?.encode(),
  };
}

/// Typed helper for the `targets.cloud_sql_target.conditions` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigCloudSqlTargetConditions {
  const DataLossPreventionDiscoveryConfigCloudSqlTargetConditions({
    this.databaseEngines,
    this.types,
  });

  final List<DataLossPreventionDiscoveryConfigDatabaseEngines>? databaseEngines;

  final List<DataLossPreventionDiscoveryConfigCloudSqlTargetTypes>? types;

  @internal
  Map<String, Object?> encode() => {
    'database_engines': ?databaseEngines?.toTfJson(),
    'types': ?types?.toTfJson(),
  };
}

/// `database_engines` — derived from the provider schema description.
extension type const DataLossPreventionDiscoveryConfigDatabaseEngines._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataLossPreventionDiscoveryConfigDatabaseEngines.variable(String name)
    : this._(TfArg.variable(name));
  DataLossPreventionDiscoveryConfigDatabaseEngines.expression(String template)
    : this._(TfArg.expression(template));
  const DataLossPreventionDiscoveryConfigDatabaseEngines.arg(TfArg<String> arg)
    : this._(arg);
  DataLossPreventionDiscoveryConfigDatabaseEngines.allOf(
    TfArg<List<String>> whole,
  ) : this._(TfArgAll(whole));

  static const allSupportedDatabaseEngines =
      DataLossPreventionDiscoveryConfigDatabaseEngines._(
        TfArgLiteral('ALL_SUPPORTED_DATABASE_ENGINES'),
      );
  static const mysql = DataLossPreventionDiscoveryConfigDatabaseEngines._(
    TfArgLiteral('MYSQL'),
  );
  static const postgres = DataLossPreventionDiscoveryConfigDatabaseEngines._(
    TfArgLiteral('POSTGRES'),
  );

  static const List<DataLossPreventionDiscoveryConfigDatabaseEngines> values = [
    allSupportedDatabaseEngines,
    mysql,
    postgres,
  ];
}

/// `types` — derived from the provider schema description.
extension type const DataLossPreventionDiscoveryConfigCloudSqlTargetTypes._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataLossPreventionDiscoveryConfigCloudSqlTargetTypes.variable(String name)
    : this._(TfArg.variable(name));
  DataLossPreventionDiscoveryConfigCloudSqlTargetTypes.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const DataLossPreventionDiscoveryConfigCloudSqlTargetTypes.arg(
    TfArg<String> arg,
  ) : this._(arg);
  DataLossPreventionDiscoveryConfigCloudSqlTargetTypes.allOf(
    TfArg<List<String>> whole,
  ) : this._(TfArgAll(whole));

  static const databaseResourceTypeAllSupportedTypes =
      DataLossPreventionDiscoveryConfigCloudSqlTargetTypes._(
        TfArgLiteral('DATABASE_RESOURCE_TYPE_ALL_SUPPORTED_TYPES'),
      );
  static const databaseResourceTypeTable =
      DataLossPreventionDiscoveryConfigCloudSqlTargetTypes._(
        TfArgLiteral('DATABASE_RESOURCE_TYPE_TABLE'),
      );

  static const List<DataLossPreventionDiscoveryConfigCloudSqlTargetTypes>
  values = [databaseResourceTypeAllSupportedTypes, databaseResourceTypeTable];
}

/// Typed helper for the `targets.cloud_sql_target.filter` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigCloudSqlTargetFilter {
  const DataLossPreventionDiscoveryConfigCloudSqlTargetFilter({
    this.collection,
    this.databaseResourceReference,
    this.others,
  });

  final DataLossPreventionDiscoveryConfigCloudSqlTargetCollection? collection;

  final DataLossPreventionDiscoveryConfigDatabaseResourceReference?
  databaseResourceReference;

  final DataLossPreventionDiscoveryConfigOthers? others;

  @internal
  Map<String, Object?> encode() => {
    'collection': ?collection?.encode(),
    'database_resource_reference': ?databaseResourceReference?.encode(),
    'others': ?others?.encode(),
  };
}

/// Typed helper for the `targets.cloud_sql_target.filter.collection` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigCloudSqlTargetCollection {
  const DataLossPreventionDiscoveryConfigCloudSqlTargetCollection({
    this.includeRegexes,
  });

  final DataLossPreventionDiscoveryConfigCloudSqlTargetIncludeRegexes?
  includeRegexes;

  @internal
  Map<String, Object?> encode() => {
    'include_regexes': ?includeRegexes?.encode(),
  };
}

/// Typed helper for the `targets.cloud_sql_target.filter.collection.include_regexes` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigCloudSqlTargetIncludeRegexes {
  const DataLossPreventionDiscoveryConfigCloudSqlTargetIncludeRegexes({
    this.patterns,
  });

  final List<DataLossPreventionDiscoveryConfigCloudSqlTargetPatterns>? patterns;

  @internal
  Map<String, Object?> encode() => {
    if (patterns != null) 'patterns': [for (final e in patterns!) e.encode()],
  };
}

/// Typed helper for the `targets.cloud_sql_target.filter.collection.include_regexes.patterns` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigCloudSqlTargetPatterns {
  const DataLossPreventionDiscoveryConfigCloudSqlTargetPatterns({
    this.databaseRegex,
    this.databaseResourceNameRegex,
    this.instanceRegex,
    this.projectIdRegex,
  });

  final TfArg<String>? databaseRegex;

  final TfArg<String>? databaseResourceNameRegex;

  final TfArg<String>? instanceRegex;

  final TfArg<String>? projectIdRegex;

  @internal
  Map<String, Object?> encode() => {
    'database_regex': ?databaseRegex?.toTfJson(),
    'database_resource_name_regex': ?databaseResourceNameRegex?.toTfJson(),
    'instance_regex': ?instanceRegex?.toTfJson(),
    'project_id_regex': ?projectIdRegex?.toTfJson(),
  };
}

/// Typed helper for the `targets.cloud_sql_target.filter.database_resource_reference` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigDatabaseResourceReference {
  const DataLossPreventionDiscoveryConfigDatabaseResourceReference({
    required this.database,
    required this.databaseResource,
    required this.instance,
    required this.projectId,
  });

  final TfArg<String> database;

  final TfArg<String> databaseResource;

  final RefTo<GoogleSqlDatabaseInstance> instance;

  final TfArg<String> projectId;

  @internal
  Map<String, Object?> encode() => {
    'database': database.toTfJson(),
    'database_resource': databaseResource.toTfJson(),
    'instance': instance.encodeAs('name').toTfJson(),
    'project_id': projectId.toTfJson(),
  };
}

/// Typed helper for the `targets.cloud_sql_target.filter.others` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class DataLossPreventionDiscoveryConfigOthers {
  const DataLossPreventionDiscoveryConfigOthers();

  @internal
  Map<String, Object?> encode() => {};
}

/// Typed helper for the `targets.cloud_sql_target.generation_cadence` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigCloudSqlTargetGenerationCadence {
  const DataLossPreventionDiscoveryConfigCloudSqlTargetGenerationCadence({
    this.refreshFrequency,
    this.inspectTemplateModifiedCadence,
    this.schemaModifiedCadence,
  });

  final DataLossPreventionDiscoveryConfigRefreshFrequency? refreshFrequency;

  final DataLossPreventionDiscoveryConfigGenerationCadenceInspectTemplateModifiedCadence?
  inspectTemplateModifiedCadence;

  final DataLossPreventionDiscoveryConfigGenerationCadenceSchemaModifiedCadence?
  schemaModifiedCadence;

  @internal
  Map<String, Object?> encode() => {
    'refresh_frequency': ?refreshFrequency?.toTfJson(),
    'inspect_template_modified_cadence': ?inspectTemplateModifiedCadence
        ?.encode(),
    'schema_modified_cadence': ?schemaModifiedCadence?.encode(),
  };
}

/// Typed helper for the `targets.cloud_sql_target.generation_cadence.inspect_template_modified_cadence` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigGenerationCadenceInspectTemplateModifiedCadence {
  const DataLossPreventionDiscoveryConfigGenerationCadenceInspectTemplateModifiedCadence({
    required this.frequency,
  });

  final DataLossPreventionDiscoveryConfigFrequency frequency;

  @internal
  Map<String, Object?> encode() => {'frequency': frequency.toTfJson()};
}

/// Typed helper for the `targets.cloud_sql_target.generation_cadence.schema_modified_cadence` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigGenerationCadenceSchemaModifiedCadence {
  const DataLossPreventionDiscoveryConfigGenerationCadenceSchemaModifiedCadence({
    this.frequency,
    this.types,
  });

  final DataLossPreventionDiscoveryConfigFrequency? frequency;

  final List<DataLossPreventionDiscoveryConfigGenerationCadenceTypes>? types;

  @internal
  Map<String, Object?> encode() => {
    'frequency': ?frequency?.toTfJson(),
    'types': ?types?.toTfJson(),
  };
}

/// `types` — derived from the provider schema description.
extension type const DataLossPreventionDiscoveryConfigGenerationCadenceTypes._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataLossPreventionDiscoveryConfigGenerationCadenceTypes.variable(String name)
    : this._(TfArg.variable(name));
  DataLossPreventionDiscoveryConfigGenerationCadenceTypes.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const DataLossPreventionDiscoveryConfigGenerationCadenceTypes.arg(
    TfArg<String> arg,
  ) : this._(arg);
  DataLossPreventionDiscoveryConfigGenerationCadenceTypes.allOf(
    TfArg<List<String>> whole,
  ) : this._(TfArgAll(whole));

  static const newColumns =
      DataLossPreventionDiscoveryConfigGenerationCadenceTypes._(
        TfArgLiteral('NEW_COLUMNS'),
      );
  static const removedColumns =
      DataLossPreventionDiscoveryConfigGenerationCadenceTypes._(
        TfArgLiteral('REMOVED_COLUMNS'),
      );

  static const List<DataLossPreventionDiscoveryConfigGenerationCadenceTypes>
  values = [newColumns, removedColumns];
}

/// Typed helper for the `targets.cloud_storage_target` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigCloudStorageTarget {
  const DataLossPreventionDiscoveryConfigCloudStorageTarget({
    this.conditions,
    this.disabled,
    required this.filter,
    this.generationCadence,
  });

  final DataLossPreventionDiscoveryConfigCloudStorageTargetConditions?
  conditions;

  final DataLossPreventionDiscoveryConfigDisabled? disabled;

  final DataLossPreventionDiscoveryConfigCloudStorageTargetFilter filter;

  final DataLossPreventionDiscoveryConfigCloudStorageTargetGenerationCadence?
  generationCadence;

  @internal
  Map<String, Object?> encode() => {
    'conditions': ?conditions?.encode(),
    'disabled': ?disabled?.encode(),
    'filter': filter.encode(),
    'generation_cadence': ?generationCadence?.encode(),
  };
}

/// Typed helper for the `targets.cloud_storage_target.conditions` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigCloudStorageTargetConditions {
  const DataLossPreventionDiscoveryConfigCloudStorageTargetConditions({
    this.createdAfter,
    this.minAge,
    this.cloudStorageConditions,
  });

  final TfArg<String>? createdAfter;

  final TfArg<String>? minAge;

  final DataLossPreventionDiscoveryConfigCloudStorageConditions?
  cloudStorageConditions;

  @internal
  Map<String, Object?> encode() => {
    'created_after': ?createdAfter?.toTfJson(),
    'min_age': ?minAge?.toTfJson(),
    'cloud_storage_conditions': ?cloudStorageConditions?.encode(),
  };
}

/// Typed helper for the `targets.cloud_storage_target.conditions.cloud_storage_conditions` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigCloudStorageConditions {
  const DataLossPreventionDiscoveryConfigCloudStorageConditions({
    this.includedBucketAttributes,
    this.includedObjectAttributes,
  });

  final List<DataLossPreventionDiscoveryConfigIncludedBucketAttributes>?
  includedBucketAttributes;

  final List<DataLossPreventionDiscoveryConfigIncludedObjectAttributes>?
  includedObjectAttributes;

  @internal
  Map<String, Object?> encode() => {
    'included_bucket_attributes': ?includedBucketAttributes?.toTfJson(),
    'included_object_attributes': ?includedObjectAttributes?.toTfJson(),
  };
}

/// `included_bucket_attributes` — derived from the provider schema description.
extension type const DataLossPreventionDiscoveryConfigIncludedBucketAttributes._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataLossPreventionDiscoveryConfigIncludedBucketAttributes.variable(
    String name,
  ) : this._(TfArg.variable(name));
  DataLossPreventionDiscoveryConfigIncludedBucketAttributes.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const DataLossPreventionDiscoveryConfigIncludedBucketAttributes.arg(
    TfArg<String> arg,
  ) : this._(arg);
  DataLossPreventionDiscoveryConfigIncludedBucketAttributes.allOf(
    TfArg<List<String>> whole,
  ) : this._(TfArgAll(whole));

  static const allSupportedBuckets =
      DataLossPreventionDiscoveryConfigIncludedBucketAttributes._(
        TfArgLiteral('ALL_SUPPORTED_BUCKETS'),
      );
  static const autoclassDisabled =
      DataLossPreventionDiscoveryConfigIncludedBucketAttributes._(
        TfArgLiteral('AUTOCLASS_DISABLED'),
      );
  static const autoclassEnabled =
      DataLossPreventionDiscoveryConfigIncludedBucketAttributes._(
        TfArgLiteral('AUTOCLASS_ENABLED'),
      );

  static const List<DataLossPreventionDiscoveryConfigIncludedBucketAttributes>
  values = [allSupportedBuckets, autoclassDisabled, autoclassEnabled];
}

/// `included_object_attributes` — derived from the provider schema description.
extension type const DataLossPreventionDiscoveryConfigIncludedObjectAttributes._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataLossPreventionDiscoveryConfigIncludedObjectAttributes.variable(
    String name,
  ) : this._(TfArg.variable(name));
  DataLossPreventionDiscoveryConfigIncludedObjectAttributes.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const DataLossPreventionDiscoveryConfigIncludedObjectAttributes.arg(
    TfArg<String> arg,
  ) : this._(arg);
  DataLossPreventionDiscoveryConfigIncludedObjectAttributes.allOf(
    TfArg<List<String>> whole,
  ) : this._(TfArgAll(whole));

  static const allSupportedObjects =
      DataLossPreventionDiscoveryConfigIncludedObjectAttributes._(
        TfArgLiteral('ALL_SUPPORTED_OBJECTS'),
      );
  static const standard =
      DataLossPreventionDiscoveryConfigIncludedObjectAttributes._(
        TfArgLiteral('STANDARD'),
      );
  static const nearline =
      DataLossPreventionDiscoveryConfigIncludedObjectAttributes._(
        TfArgLiteral('NEARLINE'),
      );
  static const coldline =
      DataLossPreventionDiscoveryConfigIncludedObjectAttributes._(
        TfArgLiteral('COLDLINE'),
      );
  static const archive =
      DataLossPreventionDiscoveryConfigIncludedObjectAttributes._(
        TfArgLiteral('ARCHIVE'),
      );
  static const regional =
      DataLossPreventionDiscoveryConfigIncludedObjectAttributes._(
        TfArgLiteral('REGIONAL'),
      );
  static const multiRegional =
      DataLossPreventionDiscoveryConfigIncludedObjectAttributes._(
        TfArgLiteral('MULTI_REGIONAL'),
      );
  static const durableReducedAvailability =
      DataLossPreventionDiscoveryConfigIncludedObjectAttributes._(
        TfArgLiteral('DURABLE_REDUCED_AVAILABILITY'),
      );

  static const List<DataLossPreventionDiscoveryConfigIncludedObjectAttributes>
  values = [
    allSupportedObjects,
    standard,
    nearline,
    coldline,
    archive,
    regional,
    multiRegional,
    durableReducedAvailability,
  ];
}

/// Typed helper for the `targets.cloud_storage_target.filter` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigCloudStorageTargetFilter {
  const DataLossPreventionDiscoveryConfigCloudStorageTargetFilter({
    this.cloudStorageResourceReference,
    this.collection,
    this.others,
  });

  final DataLossPreventionDiscoveryConfigCloudStorageResourceReference?
  cloudStorageResourceReference;

  final DataLossPreventionDiscoveryConfigCloudStorageTargetCollection?
  collection;

  final DataLossPreventionDiscoveryConfigOthers? others;

  @internal
  Map<String, Object?> encode() => {
    'cloud_storage_resource_reference': ?cloudStorageResourceReference
        ?.encode(),
    'collection': ?collection?.encode(),
    'others': ?others?.encode(),
  };
}

/// Typed helper for the `targets.cloud_storage_target.filter.cloud_storage_resource_reference` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigCloudStorageResourceReference {
  const DataLossPreventionDiscoveryConfigCloudStorageResourceReference({
    this.bucketName,
    this.projectId,
  });

  final RefTo<GoogleStorageBucket>? bucketName;

  final TfArg<String>? projectId;

  @internal
  Map<String, Object?> encode() => {
    'bucket_name': ?bucketName?.encodeAs('name').toTfJson(),
    'project_id': ?projectId?.toTfJson(),
  };
}

/// Typed helper for the `targets.cloud_storage_target.filter.collection` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigCloudStorageTargetCollection {
  const DataLossPreventionDiscoveryConfigCloudStorageTargetCollection({
    this.includeRegexes,
    this.includeTags,
  });

  final DataLossPreventionDiscoveryConfigCloudStorageTargetIncludeRegexes?
  includeRegexes;

  final DataLossPreventionDiscoveryConfigIncludeTags? includeTags;

  @internal
  Map<String, Object?> encode() => {
    'include_regexes': ?includeRegexes?.encode(),
    'include_tags': ?includeTags?.encode(),
  };
}

/// Typed helper for the `targets.cloud_storage_target.filter.collection.include_regexes` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigCloudStorageTargetIncludeRegexes {
  const DataLossPreventionDiscoveryConfigCloudStorageTargetIncludeRegexes({
    this.patterns,
  });

  final List<DataLossPreventionDiscoveryConfigCloudStorageTargetPatterns>?
  patterns;

  @internal
  Map<String, Object?> encode() => {
    if (patterns != null) 'patterns': [for (final e in patterns!) e.encode()],
  };
}

/// Typed helper for the `targets.cloud_storage_target.filter.collection.include_regexes.patterns` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigCloudStorageTargetPatterns {
  const DataLossPreventionDiscoveryConfigCloudStorageTargetPatterns({
    this.cloudStorageRegex,
  });

  final DataLossPreventionDiscoveryConfigCloudStorageRegex? cloudStorageRegex;

  @internal
  Map<String, Object?> encode() => {
    'cloud_storage_regex': ?cloudStorageRegex?.encode(),
  };
}

/// Typed helper for the `targets.cloud_storage_target.filter.collection.include_regexes.patterns.cloud_storage_regex` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigCloudStorageRegex {
  const DataLossPreventionDiscoveryConfigCloudStorageRegex({
    this.bucketNameRegex,
    this.projectIdRegex,
  });

  final TfArg<String>? bucketNameRegex;

  final TfArg<String>? projectIdRegex;

  @internal
  Map<String, Object?> encode() => {
    'bucket_name_regex': ?bucketNameRegex?.toTfJson(),
    'project_id_regex': ?projectIdRegex?.toTfJson(),
  };
}

/// Typed helper for the `targets.cloud_storage_target.filter.collection.include_tags` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigIncludeTags {
  const DataLossPreventionDiscoveryConfigIncludeTags({this.tagFilters});

  final List<DataLossPreventionDiscoveryConfigTagFilters>? tagFilters;

  @internal
  Map<String, Object?> encode() => {
    if (tagFilters != null)
      'tag_filters': [for (final e in tagFilters!) e.encode()],
  };
}

/// Typed helper for the `targets.cloud_storage_target.filter.collection.include_tags.tag_filters` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigTagFilters {
  const DataLossPreventionDiscoveryConfigTagFilters({
    this.namespacedTagKey,
    this.namespacedTagValue,
  });

  final TfArg<String>? namespacedTagKey;

  final TfArg<String>? namespacedTagValue;

  @internal
  Map<String, Object?> encode() => {
    'namespaced_tag_key': ?namespacedTagKey?.toTfJson(),
    'namespaced_tag_value': ?namespacedTagValue?.toTfJson(),
  };
}

/// Typed helper for the `targets.cloud_storage_target.generation_cadence` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class DataLossPreventionDiscoveryConfigCloudStorageTargetGenerationCadence {
  const DataLossPreventionDiscoveryConfigCloudStorageTargetGenerationCadence({
    this.refreshFrequency,
    this.inspectTemplateModifiedCadence,
  });

  final DataLossPreventionDiscoveryConfigRefreshFrequency? refreshFrequency;

  final DataLossPreventionDiscoveryConfigCadenceInspectTemplateModifiedCadence?
  inspectTemplateModifiedCadence;

  @internal
  Map<String, Object?> encode() => {
    'refresh_frequency': ?refreshFrequency?.toTfJson(),
    'inspect_template_modified_cadence': ?inspectTemplateModifiedCadence
        ?.encode(),
  };
}

/// Typed helper for the `targets.other_cloud_target` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigOtherCloudTarget {
  const DataLossPreventionDiscoveryConfigOtherCloudTarget({
    this.conditions,
    this.dataSourceType,
    this.disabled,
    required this.filter,
    this.generationCadence,
  });

  final DataLossPreventionDiscoveryConfigOtherCloudTargetConditions? conditions;

  final DataLossPreventionDiscoveryConfigDataSourceType? dataSourceType;

  final DataLossPreventionDiscoveryConfigDisabled? disabled;

  final DataLossPreventionDiscoveryConfigOtherCloudTargetFilter filter;

  final DataLossPreventionDiscoveryConfigCloudStorageTargetGenerationCadence?
  generationCadence;

  @internal
  Map<String, Object?> encode() => {
    'conditions': ?conditions?.encode(),
    'data_source_type': ?dataSourceType?.encode(),
    'disabled': ?disabled?.encode(),
    'filter': filter.encode(),
    'generation_cadence': ?generationCadence?.encode(),
  };
}

/// Typed helper for the `targets.other_cloud_target.conditions` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigOtherCloudTargetConditions {
  const DataLossPreventionDiscoveryConfigOtherCloudTargetConditions({
    this.minAge,
    this.amazonS3BucketConditions,
  });

  final TfArg<String>? minAge;

  final DataLossPreventionDiscoveryConfigAmazonS3BucketConditions?
  amazonS3BucketConditions;

  @internal
  Map<String, Object?> encode() => {
    'min_age': ?minAge?.toTfJson(),
    'amazon_s3_bucket_conditions': ?amazonS3BucketConditions?.encode(),
  };
}

/// Typed helper for the `targets.other_cloud_target.conditions.amazon_s3_bucket_conditions` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigAmazonS3BucketConditions {
  const DataLossPreventionDiscoveryConfigAmazonS3BucketConditions({
    this.bucketTypes,
    this.objectStorageClasses,
  });

  final List<DataLossPreventionDiscoveryConfigBucketTypes>? bucketTypes;

  final List<DataLossPreventionDiscoveryConfigObjectStorageClasses>?
  objectStorageClasses;

  @internal
  Map<String, Object?> encode() => {
    'bucket_types': ?bucketTypes?.toTfJson(),
    'object_storage_classes': ?objectStorageClasses?.toTfJson(),
  };
}

/// `bucket_types` — derived from the provider schema description.
extension type const DataLossPreventionDiscoveryConfigBucketTypes._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataLossPreventionDiscoveryConfigBucketTypes.variable(String name)
    : this._(TfArg.variable(name));
  DataLossPreventionDiscoveryConfigBucketTypes.expression(String template)
    : this._(TfArg.expression(template));
  const DataLossPreventionDiscoveryConfigBucketTypes.arg(TfArg<String> arg)
    : this._(arg);
  DataLossPreventionDiscoveryConfigBucketTypes.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const typeAllSupported =
      DataLossPreventionDiscoveryConfigBucketTypes._(
        TfArgLiteral('TYPE_ALL_SUPPORTED'),
      );
  static const typeGeneralPurpose =
      DataLossPreventionDiscoveryConfigBucketTypes._(
        TfArgLiteral('TYPE_GENERAL_PURPOSE'),
      );

  static const List<DataLossPreventionDiscoveryConfigBucketTypes> values = [
    typeAllSupported,
    typeGeneralPurpose,
  ];
}

/// `object_storage_classes` — derived from the provider schema description.
extension type const DataLossPreventionDiscoveryConfigObjectStorageClasses._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataLossPreventionDiscoveryConfigObjectStorageClasses.variable(String name)
    : this._(TfArg.variable(name));
  DataLossPreventionDiscoveryConfigObjectStorageClasses.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const DataLossPreventionDiscoveryConfigObjectStorageClasses.arg(
    TfArg<String> arg,
  ) : this._(arg);
  DataLossPreventionDiscoveryConfigObjectStorageClasses.allOf(
    TfArg<List<String>> whole,
  ) : this._(TfArgAll(whole));

  static const allSupportedClasses =
      DataLossPreventionDiscoveryConfigObjectStorageClasses._(
        TfArgLiteral('ALL_SUPPORTED_CLASSES'),
      );
  static const standard =
      DataLossPreventionDiscoveryConfigObjectStorageClasses._(
        TfArgLiteral('STANDARD'),
      );
  static const standardInfrequentAccess =
      DataLossPreventionDiscoveryConfigObjectStorageClasses._(
        TfArgLiteral('STANDARD_INFREQUENT_ACCESS'),
      );
  static const glacierInstantRetrieval =
      DataLossPreventionDiscoveryConfigObjectStorageClasses._(
        TfArgLiteral('GLACIER_INSTANT_RETRIEVAL'),
      );
  static const intelligentTiering =
      DataLossPreventionDiscoveryConfigObjectStorageClasses._(
        TfArgLiteral('INTELLIGENT_TIERING'),
      );

  static const List<DataLossPreventionDiscoveryConfigObjectStorageClasses>
  values = [
    allSupportedClasses,
    standard,
    standardInfrequentAccess,
    glacierInstantRetrieval,
    intelligentTiering,
  ];
}

/// Typed helper for the `targets.other_cloud_target.data_source_type` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigDataSourceType {
  const DataLossPreventionDiscoveryConfigDataSourceType({this.dataSource});

  final TfArg<String>? dataSource;

  @internal
  Map<String, Object?> encode() => {'data_source': ?dataSource?.toTfJson()};
}

/// Typed helper for the `targets.other_cloud_target.filter` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigOtherCloudTargetFilter {
  const DataLossPreventionDiscoveryConfigOtherCloudTargetFilter({
    this.collection,
    this.others,
    this.singleResource,
  });

  final DataLossPreventionDiscoveryConfigOtherCloudTargetCollection? collection;

  final DataLossPreventionDiscoveryConfigOthers? others;

  final DataLossPreventionDiscoveryConfigSingleResource? singleResource;

  @internal
  Map<String, Object?> encode() => {
    'collection': ?collection?.encode(),
    'others': ?others?.encode(),
    'single_resource': ?singleResource?.encode(),
  };
}

/// Typed helper for the `targets.other_cloud_target.filter.collection` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigOtherCloudTargetCollection {
  const DataLossPreventionDiscoveryConfigOtherCloudTargetCollection({
    this.includeRegexes,
  });

  final DataLossPreventionDiscoveryConfigOtherCloudTargetIncludeRegexes?
  includeRegexes;

  @internal
  Map<String, Object?> encode() => {
    'include_regexes': ?includeRegexes?.encode(),
  };
}

/// Typed helper for the `targets.other_cloud_target.filter.collection.include_regexes` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigOtherCloudTargetIncludeRegexes {
  const DataLossPreventionDiscoveryConfigOtherCloudTargetIncludeRegexes({
    this.patterns,
  });

  final List<DataLossPreventionDiscoveryConfigOtherCloudTargetPatterns>?
  patterns;

  @internal
  Map<String, Object?> encode() => {
    if (patterns != null) 'patterns': [for (final e in patterns!) e.encode()],
  };
}

/// Typed helper for the `targets.other_cloud_target.filter.collection.include_regexes.patterns` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigOtherCloudTargetPatterns {
  const DataLossPreventionDiscoveryConfigOtherCloudTargetPatterns({
    this.amazonS3BucketRegex,
  });

  final DataLossPreventionDiscoveryConfigAmazonS3BucketRegex?
  amazonS3BucketRegex;

  @internal
  Map<String, Object?> encode() => {
    'amazon_s3_bucket_regex': ?amazonS3BucketRegex?.encode(),
  };
}

/// Typed helper for the `targets.other_cloud_target.filter.collection.include_regexes.patterns.amazon_s3_bucket_regex` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigAmazonS3BucketRegex {
  const DataLossPreventionDiscoveryConfigAmazonS3BucketRegex({
    this.bucketNameRegex,
    this.awsAccountRegex,
  });

  final TfArg<String>? bucketNameRegex;

  final DataLossPreventionDiscoveryConfigAwsAccountRegex? awsAccountRegex;

  @internal
  Map<String, Object?> encode() => {
    'bucket_name_regex': ?bucketNameRegex?.toTfJson(),
    'aws_account_regex': ?awsAccountRegex?.encode(),
  };
}

/// Typed helper for the `targets.other_cloud_target.filter.collection.include_regexes.patterns.amazon_s3_bucket_regex.aws_account_regex` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigAwsAccountRegex {
  const DataLossPreventionDiscoveryConfigAwsAccountRegex({this.accountIdRegex});

  final TfArg<String>? accountIdRegex;

  @internal
  Map<String, Object?> encode() => {
    'account_id_regex': ?accountIdRegex?.toTfJson(),
  };
}

/// Typed helper for the `targets.other_cloud_target.filter.single_resource` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigSingleResource {
  const DataLossPreventionDiscoveryConfigSingleResource({this.amazonS3Bucket});

  final DataLossPreventionDiscoveryConfigAmazonS3Bucket? amazonS3Bucket;

  @internal
  Map<String, Object?> encode() => {
    'amazon_s3_bucket': ?amazonS3Bucket?.encode(),
  };
}

/// Typed helper for the `targets.other_cloud_target.filter.single_resource.amazon_s3_bucket` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigAmazonS3Bucket {
  const DataLossPreventionDiscoveryConfigAmazonS3Bucket({
    this.bucketName,
    this.awsAccount,
  });

  final TfArg<String>? bucketName;

  final DataLossPreventionDiscoveryConfigAwsAccount? awsAccount;

  @internal
  Map<String, Object?> encode() => {
    'bucket_name': ?bucketName?.toTfJson(),
    'aws_account': ?awsAccount?.encode(),
  };
}

/// Typed helper for the `targets.other_cloud_target.filter.single_resource.amazon_s3_bucket.aws_account` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigAwsAccount {
  const DataLossPreventionDiscoveryConfigAwsAccount({this.accountId});

  final TfArg<String>? accountId;

  @internal
  Map<String, Object?> encode() => {'account_id': ?accountId?.toTfJson()};
}

/// Typed helper for the `targets.secrets_target` block of
/// `google_data_loss_prevention_discovery_config` (derived from provider schema).
@immutable
final class DataLossPreventionDiscoveryConfigSecretsTarget {
  const DataLossPreventionDiscoveryConfigSecretsTarget();

  @internal
  Map<String, Object?> encode() => {};
}

/// Factory wrapper for `google_data_loss_prevention_discovery_config`.
///
/// Configuration for discovery to scan resources for profile generation. Only
/// one discovery configuration may exist per organization, folder, or project.
///
/// Leftover factory on the apply-excluded path
/// (synth + `terraform validate` only).
///
/// Needs an organization / folder / billing account /
/// external artifact that standalone terradart-validate
/// cannot supply. Do not apply.
final class GoogleDataLossPreventionDiscoveryConfig extends Resource {
  GoogleDataLossPreventionDiscoveryConfig(
    super.localName, {
    TfArg<String>? deletionPolicy,
    TfArg<String>? displayName,
    TfArg<List<String>>? inspectTemplates,
    required TfArg<String> location,
    required TfArg<String> parent,
    DataLossPreventionDiscoveryConfigStatus? status,
    List<DataLossPreventionDiscoveryConfigActions>? actions,
    DataLossPreventionDiscoveryConfigOrgConfig? orgConfig,
    DataLossPreventionDiscoveryConfigOtherCloudStartingLocation?
    otherCloudStartingLocation,
    List<DataLossPreventionDiscoveryConfigTargets>? targets,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'deletion_policy': ?deletionPolicy,
           'display_name': ?displayName,
           'inspect_templates': ?inspectTemplates,
           'location': location,
           'parent': parent,
           'status': ?status,
           if (actions != null)
             'actions': TfArg.literal([for (final e in actions) e.encode()]),
           if (orgConfig != null)
             'org_config': TfArg.literal(orgConfig.encode()),
           if (otherCloudStartingLocation != null)
             'other_cloud_starting_location': TfArg.literal(
               otherCloudStartingLocation.encode(),
             ),
           if (targets != null)
             'targets': TfArg.literal([for (final e in targets) e.encode()]),
         },
       );

  static const String tfType = 'google_data_loss_prevention_discovery_config';

  @override
  Set<String> get sensitiveFields =>
      _googleDataLossPreventionDiscoveryConfigSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleDataLossPreventionDiscoveryConfig>`.
  RefTo<GoogleDataLossPreventionDiscoveryConfig> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `errors` attribute.
  TfRef<List<Map<String, Object?>>> get errors =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'errors');

  /// Reference to `last_run_time` attribute.
  TfRef<String> get lastRunTime =>
      TfRef.attribute<String>(this, 'last_run_time');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `display_name` attribute.
  TfRef<String> get displayName =>
      TfRef.attribute<String>(this, 'display_name');

  /// Reference to `inspect_templates` attribute.
  TfRef<List<String>> get inspectTemplates =>
      TfRef.attribute<List<String>>(this, 'inspect_templates');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `parent` attribute.
  TfRef<String> get parent => TfRef.attribute<String>(this, 'parent');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');
}
