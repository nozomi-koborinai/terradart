// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../iam/aws_iam_role.dart' show AwsIamRole;
import '../kendra/aws_kendra_index.dart' show AwsKendraIndex;
import '../kms/aws_kms_key.dart' show AwsKmsKey;
import '../neptunegraph/aws_neptunegraph_graph.dart' show AwsNeptunegraphGraph;
import '../opensearch/aws_opensearch_domain.dart' show AwsOpensearchDomain;
import '../opensearchserverless/aws_opensearchserverless_collection.dart'
    show AwsOpensearchserverlessCollection;
import '../rds/aws_rds_cluster.dart' show AwsRdsCluster;
import '../redshift/aws_redshift_cluster.dart' show AwsRedshiftCluster;
import '../redshiftserverless/aws_redshiftserverless_workgroup.dart'
    show AwsRedshiftserverlessWorkgroup;
import '../s3vectors/aws_s3vectors_index.dart' show AwsS3vectorsIndex;
import '../s3vectors/aws_s3vectors_vector_bucket.dart'
    show AwsS3vectorsVectorBucket;

/// Sensitive field paths for `aws_bedrockagent_knowledge_base`.
const Set<String> _awsBedrockagentKnowledgeBaseSensitive = <String>{};

/// Typed helper for the `knowledge_base_configuration` block of
/// `aws_bedrockagent_knowledge_base` (derived from provider schema).
@immutable
final class BedrockagentKnowledgeBaseConfiguration {
  const BedrockagentKnowledgeBaseConfiguration({
    required this.type,
    required this.knowledgeBaseConfiguration,
  });

  final BedrockagentKnowledgeBaseConfigurationType type;

  final BedrockagentKnowledgeBaseKnowledgeBaseConfiguration
  knowledgeBaseConfiguration;

  @internal
  Map<String, Object?> encode() => {
    'type': type.toTfJson(),
    ...knowledgeBaseConfiguration.encode(),
  };
}

/// Exactly one of `kendra_knowledge_base_configuration`, `managed_knowledge_base_configuration`, `sql_knowledge_base_configuration`, `vector_knowledge_base_configuration` on the `knowledge_base_configuration` block of `aws_bedrockagent_knowledge_base`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.kendraKnowledgeBaseConfiguration(...)`.
sealed class BedrockagentKnowledgeBaseKnowledgeBaseConfiguration {
  const BedrockagentKnowledgeBaseKnowledgeBaseConfiguration();

  /// Sets `kendra_knowledge_base_configuration`.
  const factory BedrockagentKnowledgeBaseKnowledgeBaseConfiguration.kendraKnowledgeBaseConfiguration(
    List<BedrockagentKnowledgeBaseKendraKnowledgeBaseConfiguration>
    kendraKnowledgeBaseConfiguration,
  ) = BedrockagentKnowledgeBaseKendraKnowledgeBaseConfigurationChoice;

  /// Sets `managed_knowledge_base_configuration`.
  const factory BedrockagentKnowledgeBaseKnowledgeBaseConfiguration.managedKnowledgeBaseConfiguration(
    List<BedrockagentKnowledgeBaseManagedKnowledgeBaseConfiguration>
    managedKnowledgeBaseConfiguration,
  ) = BedrockagentKnowledgeBaseManagedKnowledgeBaseConfigurationChoice;

  /// Sets `sql_knowledge_base_configuration`.
  const factory BedrockagentKnowledgeBaseKnowledgeBaseConfiguration.sqlKnowledgeBaseConfiguration(
    List<BedrockagentKnowledgeBaseSqlKnowledgeBaseConfiguration>
    sqlKnowledgeBaseConfiguration,
  ) = BedrockagentKnowledgeBaseSqlKnowledgeBaseConfigurationChoice;

  /// Sets `vector_knowledge_base_configuration`.
  const factory BedrockagentKnowledgeBaseKnowledgeBaseConfiguration.vectorKnowledgeBaseConfiguration(
    List<BedrockagentKnowledgeBaseVectorKnowledgeBaseConfiguration>
    vectorKnowledgeBaseConfiguration,
  ) = BedrockagentKnowledgeBaseVectorKnowledgeBaseConfigurationChoice;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [BedrockagentKnowledgeBaseKnowledgeBaseConfiguration.kendraKnowledgeBaseConfiguration] choice: sets `kendra_knowledge_base_configuration`.
final class BedrockagentKnowledgeBaseKendraKnowledgeBaseConfigurationChoice
    extends BedrockagentKnowledgeBaseKnowledgeBaseConfiguration {
  const BedrockagentKnowledgeBaseKendraKnowledgeBaseConfigurationChoice(
    this.kendraKnowledgeBaseConfiguration,
  );

  final List<BedrockagentKnowledgeBaseKendraKnowledgeBaseConfiguration>
  kendraKnowledgeBaseConfiguration;

  @internal
  @override
  String get blockKey => 'kendra_knowledge_base_configuration';

  @internal
  @override
  Map<String, Object?> encode() => {
    'kendra_knowledge_base_configuration': [
      for (final e in kendraKnowledgeBaseConfiguration) e.encode(),
    ],
  };
}

/// The [BedrockagentKnowledgeBaseKnowledgeBaseConfiguration.managedKnowledgeBaseConfiguration] choice: sets `managed_knowledge_base_configuration`.
final class BedrockagentKnowledgeBaseManagedKnowledgeBaseConfigurationChoice
    extends BedrockagentKnowledgeBaseKnowledgeBaseConfiguration {
  const BedrockagentKnowledgeBaseManagedKnowledgeBaseConfigurationChoice(
    this.managedKnowledgeBaseConfiguration,
  );

  final List<BedrockagentKnowledgeBaseManagedKnowledgeBaseConfiguration>
  managedKnowledgeBaseConfiguration;

  @internal
  @override
  String get blockKey => 'managed_knowledge_base_configuration';

  @internal
  @override
  Map<String, Object?> encode() => {
    'managed_knowledge_base_configuration': [
      for (final e in managedKnowledgeBaseConfiguration) e.encode(),
    ],
  };
}

/// The [BedrockagentKnowledgeBaseKnowledgeBaseConfiguration.sqlKnowledgeBaseConfiguration] choice: sets `sql_knowledge_base_configuration`.
final class BedrockagentKnowledgeBaseSqlKnowledgeBaseConfigurationChoice
    extends BedrockagentKnowledgeBaseKnowledgeBaseConfiguration {
  const BedrockagentKnowledgeBaseSqlKnowledgeBaseConfigurationChoice(
    this.sqlKnowledgeBaseConfiguration,
  );

  final List<BedrockagentKnowledgeBaseSqlKnowledgeBaseConfiguration>
  sqlKnowledgeBaseConfiguration;

  @internal
  @override
  String get blockKey => 'sql_knowledge_base_configuration';

  @internal
  @override
  Map<String, Object?> encode() => {
    'sql_knowledge_base_configuration': [
      for (final e in sqlKnowledgeBaseConfiguration) e.encode(),
    ],
  };
}

/// The [BedrockagentKnowledgeBaseKnowledgeBaseConfiguration.vectorKnowledgeBaseConfiguration] choice: sets `vector_knowledge_base_configuration`.
final class BedrockagentKnowledgeBaseVectorKnowledgeBaseConfigurationChoice
    extends BedrockagentKnowledgeBaseKnowledgeBaseConfiguration {
  const BedrockagentKnowledgeBaseVectorKnowledgeBaseConfigurationChoice(
    this.vectorKnowledgeBaseConfiguration,
  );

  final List<BedrockagentKnowledgeBaseVectorKnowledgeBaseConfiguration>
  vectorKnowledgeBaseConfiguration;

  @internal
  @override
  String get blockKey => 'vector_knowledge_base_configuration';

  @internal
  @override
  Map<String, Object?> encode() => {
    'vector_knowledge_base_configuration': [
      for (final e in vectorKnowledgeBaseConfiguration) e.encode(),
    ],
  };
}

/// `type` — derived from the provider schema description.
extension type const BedrockagentKnowledgeBaseConfigurationType._(
  TfArg<String> _
)
    implements TfArg<String> {
  BedrockagentKnowledgeBaseConfigurationType.variable(String name)
    : this._(TfArg.variable(name));
  BedrockagentKnowledgeBaseConfigurationType.expression(String template)
    : this._(TfArg.expression(template));
  const BedrockagentKnowledgeBaseConfigurationType.arg(TfArg<String> arg)
    : this._(arg);

  static const vector = BedrockagentKnowledgeBaseConfigurationType._(
    TfArgLiteral('VECTOR'),
  );
  static const kendra = BedrockagentKnowledgeBaseConfigurationType._(
    TfArgLiteral('KENDRA'),
  );
  static const sql = BedrockagentKnowledgeBaseConfigurationType._(
    TfArgLiteral('SQL'),
  );
  static const managed = BedrockagentKnowledgeBaseConfigurationType._(
    TfArgLiteral('MANAGED'),
  );

  static const List<BedrockagentKnowledgeBaseConfigurationType> values = [
    vector,
    kendra,
    sql,
    managed,
  ];
}

/// Typed helper for the `knowledge_base_configuration.kendra_knowledge_base_configuration` block of
/// `aws_bedrockagent_knowledge_base` (derived from provider schema).
@immutable
final class BedrockagentKnowledgeBaseKendraKnowledgeBaseConfiguration {
  const BedrockagentKnowledgeBaseKendraKnowledgeBaseConfiguration({
    required this.kendraIndexArn,
  });

  final RefTo<AwsKendraIndex> kendraIndexArn;

  @internal
  Map<String, Object?> encode() => {
    'kendra_index_arn': kendraIndexArn.encodeAs('arn').toTfJson(),
  };
}

/// Typed helper for the `knowledge_base_configuration.managed_knowledge_base_configuration` block of
/// `aws_bedrockagent_knowledge_base` (derived from provider schema).
@immutable
final class BedrockagentKnowledgeBaseManagedKnowledgeBaseConfiguration {
  const BedrockagentKnowledgeBaseManagedKnowledgeBaseConfiguration({
    this.embeddingModelArn,
    this.embeddingModelType,
    this.embeddingModelConfiguration,
    this.serverSideEncryptionConfiguration,
  });

  final TfArg<String>? embeddingModelArn;

  final BedrockagentKnowledgeBaseEmbeddingModelType? embeddingModelType;

  final List<BedrockagentKnowledgeBaseEmbeddingModelConfiguration>?
  embeddingModelConfiguration;

  final List<BedrockagentKnowledgeBaseServerSideEncryptionConfiguration>?
  serverSideEncryptionConfiguration;

  @internal
  Map<String, Object?> encode() => {
    'embedding_model_arn': ?embeddingModelArn?.toTfJson(),
    'embedding_model_type': ?embeddingModelType?.toTfJson(),
    if (embeddingModelConfiguration != null)
      'embedding_model_configuration': [
        for (final e in embeddingModelConfiguration!) e.encode(),
      ],
    if (serverSideEncryptionConfiguration != null)
      'server_side_encryption_configuration': [
        for (final e in serverSideEncryptionConfiguration!) e.encode(),
      ],
  };
}

/// `embedding_model_type` — derived from the provider schema description.
extension type const BedrockagentKnowledgeBaseEmbeddingModelType._(
  TfArg<String> _
)
    implements TfArg<String> {
  BedrockagentKnowledgeBaseEmbeddingModelType.variable(String name)
    : this._(TfArg.variable(name));
  BedrockagentKnowledgeBaseEmbeddingModelType.expression(String template)
    : this._(TfArg.expression(template));
  const BedrockagentKnowledgeBaseEmbeddingModelType.arg(TfArg<String> arg)
    : this._(arg);

  static const custom = BedrockagentKnowledgeBaseEmbeddingModelType._(
    TfArgLiteral('CUSTOM'),
  );
  static const managed = BedrockagentKnowledgeBaseEmbeddingModelType._(
    TfArgLiteral('MANAGED'),
  );

  static const List<BedrockagentKnowledgeBaseEmbeddingModelType> values = [
    custom,
    managed,
  ];
}

/// Typed helper for the `knowledge_base_configuration.managed_knowledge_base_configuration.embedding_model_configuration` block of
/// `aws_bedrockagent_knowledge_base` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class BedrockagentKnowledgeBaseEmbeddingModelConfiguration {
  const BedrockagentKnowledgeBaseEmbeddingModelConfiguration({
    this.bedrockEmbeddingModelConfiguration,
  });

  final List<BedrockagentKnowledgeBaseBedrockEmbeddingModelConfiguration>?
  bedrockEmbeddingModelConfiguration;

  @internal
  Map<String, Object?> encode() => {
    if (bedrockEmbeddingModelConfiguration != null)
      'bedrock_embedding_model_configuration': [
        for (final e in bedrockEmbeddingModelConfiguration!) e.encode(),
      ],
  };
}

/// Typed helper for the `knowledge_base_configuration.managed_knowledge_base_configuration.embedding_model_configuration.bedrock_embedding_model_configuration` block of
/// `aws_bedrockagent_knowledge_base` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class BedrockagentKnowledgeBaseBedrockEmbeddingModelConfiguration {
  const BedrockagentKnowledgeBaseBedrockEmbeddingModelConfiguration({
    this.dimensions,
    this.embeddingDataType,
    this.audio,
    this.video,
  });

  final TfArg<num>? dimensions;

  final BedrockagentKnowledgeBaseEmbeddingDataType? embeddingDataType;

  final List<BedrockagentKnowledgeBaseAudio>? audio;

  final List<BedrockagentKnowledgeBaseVideo>? video;

  @internal
  Map<String, Object?> encode() => {
    'dimensions': ?dimensions?.toTfJson(),
    'embedding_data_type': ?embeddingDataType?.toTfJson(),
    if (audio != null) 'audio': [for (final e in audio!) e.encode()],
    if (video != null) 'video': [for (final e in video!) e.encode()],
  };
}

/// `embedding_data_type` — derived from the provider schema description.
extension type const BedrockagentKnowledgeBaseEmbeddingDataType._(
  TfArg<String> _
)
    implements TfArg<String> {
  BedrockagentKnowledgeBaseEmbeddingDataType.variable(String name)
    : this._(TfArg.variable(name));
  BedrockagentKnowledgeBaseEmbeddingDataType.expression(String template)
    : this._(TfArg.expression(template));
  const BedrockagentKnowledgeBaseEmbeddingDataType.arg(TfArg<String> arg)
    : this._(arg);

  static const float32 = BedrockagentKnowledgeBaseEmbeddingDataType._(
    TfArgLiteral('FLOAT32'),
  );
  static const binary = BedrockagentKnowledgeBaseEmbeddingDataType._(
    TfArgLiteral('BINARY'),
  );

  static const List<BedrockagentKnowledgeBaseEmbeddingDataType> values = [
    float32,
    binary,
  ];
}

/// Typed helper for the `knowledge_base_configuration.managed_knowledge_base_configuration.embedding_model_configuration.bedrock_embedding_model_configuration.audio` block of
/// `aws_bedrockagent_knowledge_base` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class BedrockagentKnowledgeBaseAudio {
  const BedrockagentKnowledgeBaseAudio({this.segmentationConfiguration});

  final List<BedrockagentKnowledgeBaseSegmentationConfiguration>?
  segmentationConfiguration;

  @internal
  Map<String, Object?> encode() => {
    if (segmentationConfiguration != null)
      'segmentation_configuration': [
        for (final e in segmentationConfiguration!) e.encode(),
      ],
  };
}

/// Typed helper for the `knowledge_base_configuration.managed_knowledge_base_configuration.embedding_model_configuration.bedrock_embedding_model_configuration.audio.segmentation_configuration` block of
/// `aws_bedrockagent_knowledge_base` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class BedrockagentKnowledgeBaseSegmentationConfiguration {
  const BedrockagentKnowledgeBaseSegmentationConfiguration({
    required this.fixedLengthDuration,
  });

  final TfArg<num> fixedLengthDuration;

  @internal
  Map<String, Object?> encode() => {
    'fixed_length_duration': fixedLengthDuration.toTfJson(),
  };
}

/// Typed helper for the `knowledge_base_configuration.managed_knowledge_base_configuration.embedding_model_configuration.bedrock_embedding_model_configuration.video` block of
/// `aws_bedrockagent_knowledge_base` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class BedrockagentKnowledgeBaseVideo {
  const BedrockagentKnowledgeBaseVideo({this.segmentationConfiguration});

  final List<BedrockagentKnowledgeBaseSegmentationConfiguration>?
  segmentationConfiguration;

  @internal
  Map<String, Object?> encode() => {
    if (segmentationConfiguration != null)
      'segmentation_configuration': [
        for (final e in segmentationConfiguration!) e.encode(),
      ],
  };
}

/// Typed helper for the `knowledge_base_configuration.managed_knowledge_base_configuration.server_side_encryption_configuration` block of
/// `aws_bedrockagent_knowledge_base` (derived from provider schema).
@immutable
final class BedrockagentKnowledgeBaseServerSideEncryptionConfiguration {
  const BedrockagentKnowledgeBaseServerSideEncryptionConfiguration({
    this.kmsKeyArn,
  });

  final RefTo<AwsKmsKey>? kmsKeyArn;

  @internal
  Map<String, Object?> encode() => {
    'kms_key_arn': ?kmsKeyArn?.encodeAs('arn').toTfJson(),
  };
}

/// Typed helper for the `knowledge_base_configuration.sql_knowledge_base_configuration` block of
/// `aws_bedrockagent_knowledge_base` (derived from provider schema).
@immutable
final class BedrockagentKnowledgeBaseSqlKnowledgeBaseConfiguration {
  const BedrockagentKnowledgeBaseSqlKnowledgeBaseConfiguration({
    required this.type,
    this.redshiftConfiguration,
  });

  final BedrockagentKnowledgeBaseSqlKnowledgeBaseConfigurationType type;

  final List<BedrockagentKnowledgeBaseRedshiftConfiguration>?
  redshiftConfiguration;

  @internal
  Map<String, Object?> encode() => {
    'type': type.toTfJson(),
    if (redshiftConfiguration != null)
      'redshift_configuration': [
        for (final e in redshiftConfiguration!) e.encode(),
      ],
  };
}

/// `type` — derived from the provider schema description.
extension type const BedrockagentKnowledgeBaseSqlKnowledgeBaseConfigurationType._(
  TfArg<String> _
)
    implements TfArg<String> {
  BedrockagentKnowledgeBaseSqlKnowledgeBaseConfigurationType.variable(
    String name,
  ) : this._(TfArg.variable(name));
  BedrockagentKnowledgeBaseSqlKnowledgeBaseConfigurationType.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const BedrockagentKnowledgeBaseSqlKnowledgeBaseConfigurationType.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const redshift =
      BedrockagentKnowledgeBaseSqlKnowledgeBaseConfigurationType._(
        TfArgLiteral('REDSHIFT'),
      );

  static const List<BedrockagentKnowledgeBaseSqlKnowledgeBaseConfigurationType>
  values = [redshift];
}

/// Typed helper for the `knowledge_base_configuration.sql_knowledge_base_configuration.redshift_configuration` block of
/// `aws_bedrockagent_knowledge_base` (derived from provider schema).
@immutable
final class BedrockagentKnowledgeBaseRedshiftConfiguration {
  const BedrockagentKnowledgeBaseRedshiftConfiguration({
    this.queryEngineConfiguration,
    this.queryGenerationConfiguration,
    this.storageConfiguration,
  });

  final List<BedrockagentKnowledgeBaseQueryEngineConfiguration>?
  queryEngineConfiguration;

  final List<BedrockagentKnowledgeBaseQueryGenerationConfiguration>?
  queryGenerationConfiguration;

  final List<
    BedrockagentKnowledgeBaseRedshiftConfigurationStorageConfiguration
  >?
  storageConfiguration;

  @internal
  Map<String, Object?> encode() => {
    if (queryEngineConfiguration != null)
      'query_engine_configuration': [
        for (final e in queryEngineConfiguration!) e.encode(),
      ],
    if (queryGenerationConfiguration != null)
      'query_generation_configuration': [
        for (final e in queryGenerationConfiguration!) e.encode(),
      ],
    if (storageConfiguration != null)
      'storage_configuration': [
        for (final e in storageConfiguration!) e.encode(),
      ],
  };
}

/// Typed helper for the `knowledge_base_configuration.sql_knowledge_base_configuration.redshift_configuration.query_engine_configuration` block of
/// `aws_bedrockagent_knowledge_base` (derived from provider schema).
@immutable
final class BedrockagentKnowledgeBaseQueryEngineConfiguration {
  const BedrockagentKnowledgeBaseQueryEngineConfiguration({
    required this.type,
    required this.engine,
  });

  final BedrockagentKnowledgeBaseQueryEngineConfigurationType type;

  final BedrockagentKnowledgeBaseEngine engine;

  @internal
  Map<String, Object?> encode() => {
    'type': type.toTfJson(),
    ...engine.encode(),
  };
}

/// Exactly one of `provisioned_configuration`, `serverless_configuration` on the `knowledge_base_configuration.sql_knowledge_base_configuration.redshift_configuration.query_engine_configuration` block of `aws_bedrockagent_knowledge_base`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.provisionedConfiguration(...)`.
sealed class BedrockagentKnowledgeBaseEngine {
  const BedrockagentKnowledgeBaseEngine();

  /// Sets `provisioned_configuration`.
  const factory BedrockagentKnowledgeBaseEngine.provisionedConfiguration(
    List<BedrockagentKnowledgeBaseProvisionedConfiguration>
    provisionedConfiguration,
  ) = BedrockagentKnowledgeBaseEngineProvisionedConfiguration;

  /// Sets `serverless_configuration`.
  const factory BedrockagentKnowledgeBaseEngine.serverlessConfiguration(
    List<BedrockagentKnowledgeBaseServerlessConfiguration>
    serverlessConfiguration,
  ) = BedrockagentKnowledgeBaseEngineServerlessConfiguration;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [BedrockagentKnowledgeBaseEngine.provisionedConfiguration] choice: sets `provisioned_configuration`.
final class BedrockagentKnowledgeBaseEngineProvisionedConfiguration
    extends BedrockagentKnowledgeBaseEngine {
  const BedrockagentKnowledgeBaseEngineProvisionedConfiguration(
    this.provisionedConfiguration,
  );

  final List<BedrockagentKnowledgeBaseProvisionedConfiguration>
  provisionedConfiguration;

  @internal
  @override
  String get blockKey => 'provisioned_configuration';

  @internal
  @override
  Map<String, Object?> encode() => {
    'provisioned_configuration': [
      for (final e in provisionedConfiguration) e.encode(),
    ],
  };
}

/// The [BedrockagentKnowledgeBaseEngine.serverlessConfiguration] choice: sets `serverless_configuration`.
final class BedrockagentKnowledgeBaseEngineServerlessConfiguration
    extends BedrockagentKnowledgeBaseEngine {
  const BedrockagentKnowledgeBaseEngineServerlessConfiguration(
    this.serverlessConfiguration,
  );

  final List<BedrockagentKnowledgeBaseServerlessConfiguration>
  serverlessConfiguration;

  @internal
  @override
  String get blockKey => 'serverless_configuration';

  @internal
  @override
  Map<String, Object?> encode() => {
    'serverless_configuration': [
      for (final e in serverlessConfiguration) e.encode(),
    ],
  };
}

/// `type` — derived from the provider schema description.
extension type const BedrockagentKnowledgeBaseQueryEngineConfigurationType._(
  TfArg<String> _
)
    implements TfArg<String> {
  BedrockagentKnowledgeBaseQueryEngineConfigurationType.variable(String name)
    : this._(TfArg.variable(name));
  BedrockagentKnowledgeBaseQueryEngineConfigurationType.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const BedrockagentKnowledgeBaseQueryEngineConfigurationType.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const serverless =
      BedrockagentKnowledgeBaseQueryEngineConfigurationType._(
        TfArgLiteral('SERVERLESS'),
      );
  static const provisioned =
      BedrockagentKnowledgeBaseQueryEngineConfigurationType._(
        TfArgLiteral('PROVISIONED'),
      );

  static const List<BedrockagentKnowledgeBaseQueryEngineConfigurationType>
  values = [serverless, provisioned];
}

/// Typed helper for the `knowledge_base_configuration.sql_knowledge_base_configuration.redshift_configuration.query_engine_configuration.provisioned_configuration` block of
/// `aws_bedrockagent_knowledge_base` (derived from provider schema).
@immutable
final class BedrockagentKnowledgeBaseProvisionedConfiguration {
  const BedrockagentKnowledgeBaseProvisionedConfiguration({
    required this.clusterIdentifier,
    this.authConfiguration,
  });

  final RefTo<AwsRedshiftCluster> clusterIdentifier;

  final List<
    BedrockagentKnowledgeBaseProvisionedConfigurationAuthConfiguration
  >?
  authConfiguration;

  @internal
  Map<String, Object?> encode() => {
    'cluster_identifier': clusterIdentifier
        .encodeAs('cluster_identifier')
        .toTfJson(),
    if (authConfiguration != null)
      'auth_configuration': [for (final e in authConfiguration!) e.encode()],
  };
}

/// Typed helper for the `knowledge_base_configuration.sql_knowledge_base_configuration.redshift_configuration.query_engine_configuration.provisioned_configuration.auth_configuration` block of
/// `aws_bedrockagent_knowledge_base` (derived from provider schema).
@immutable
final class BedrockagentKnowledgeBaseProvisionedConfigurationAuthConfiguration {
  const BedrockagentKnowledgeBaseProvisionedConfigurationAuthConfiguration({
    this.databaseUser,
    required this.type,
    this.usernamePasswordSecretArn,
  });

  final TfArg<String>? databaseUser;

  final BedrockagentKnowledgeBaseProvisionedConfigurationType type;

  final TfArg<String>? usernamePasswordSecretArn;

  @internal
  Map<String, Object?> encode() => {
    'database_user': ?databaseUser?.toTfJson(),
    'type': type.toTfJson(),
    'username_password_secret_arn': ?usernamePasswordSecretArn?.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const BedrockagentKnowledgeBaseProvisionedConfigurationType._(
  TfArg<String> _
)
    implements TfArg<String> {
  BedrockagentKnowledgeBaseProvisionedConfigurationType.variable(String name)
    : this._(TfArg.variable(name));
  BedrockagentKnowledgeBaseProvisionedConfigurationType.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const BedrockagentKnowledgeBaseProvisionedConfigurationType.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const iam = BedrockagentKnowledgeBaseProvisionedConfigurationType._(
    TfArgLiteral('IAM'),
  );
  static const usernamePassword =
      BedrockagentKnowledgeBaseProvisionedConfigurationType._(
        TfArgLiteral('USERNAME_PASSWORD'),
      );
  static const username =
      BedrockagentKnowledgeBaseProvisionedConfigurationType._(
        TfArgLiteral('USERNAME'),
      );

  static const List<BedrockagentKnowledgeBaseProvisionedConfigurationType>
  values = [iam, usernamePassword, username];
}

/// Typed helper for the `knowledge_base_configuration.sql_knowledge_base_configuration.redshift_configuration.query_engine_configuration.serverless_configuration` block of
/// `aws_bedrockagent_knowledge_base` (derived from provider schema).
@immutable
final class BedrockagentKnowledgeBaseServerlessConfiguration {
  const BedrockagentKnowledgeBaseServerlessConfiguration({
    required this.workgroupArn,
    this.authConfiguration,
  });

  final RefTo<AwsRedshiftserverlessWorkgroup> workgroupArn;

  final List<BedrockagentKnowledgeBaseServerlessConfigurationAuthConfiguration>?
  authConfiguration;

  @internal
  Map<String, Object?> encode() => {
    'workgroup_arn': workgroupArn.encodeAs('arn').toTfJson(),
    if (authConfiguration != null)
      'auth_configuration': [for (final e in authConfiguration!) e.encode()],
  };
}

/// Typed helper for the `knowledge_base_configuration.sql_knowledge_base_configuration.redshift_configuration.query_engine_configuration.serverless_configuration.auth_configuration` block of
/// `aws_bedrockagent_knowledge_base` (derived from provider schema).
@immutable
final class BedrockagentKnowledgeBaseServerlessConfigurationAuthConfiguration {
  const BedrockagentKnowledgeBaseServerlessConfigurationAuthConfiguration({
    required this.type,
    this.usernamePasswordSecretArn,
  });

  final BedrockagentKnowledgeBaseServerlessConfigurationType type;

  final TfArg<String>? usernamePasswordSecretArn;

  @internal
  Map<String, Object?> encode() => {
    'type': type.toTfJson(),
    'username_password_secret_arn': ?usernamePasswordSecretArn?.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const BedrockagentKnowledgeBaseServerlessConfigurationType._(
  TfArg<String> _
)
    implements TfArg<String> {
  BedrockagentKnowledgeBaseServerlessConfigurationType.variable(String name)
    : this._(TfArg.variable(name));
  BedrockagentKnowledgeBaseServerlessConfigurationType.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const BedrockagentKnowledgeBaseServerlessConfigurationType.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const iam = BedrockagentKnowledgeBaseServerlessConfigurationType._(
    TfArgLiteral('IAM'),
  );
  static const usernamePassword =
      BedrockagentKnowledgeBaseServerlessConfigurationType._(
        TfArgLiteral('USERNAME_PASSWORD'),
      );

  static const List<BedrockagentKnowledgeBaseServerlessConfigurationType>
  values = [iam, usernamePassword];
}

/// Typed helper for the `knowledge_base_configuration.sql_knowledge_base_configuration.redshift_configuration.query_generation_configuration` block of
/// `aws_bedrockagent_knowledge_base` (derived from provider schema).
@immutable
final class BedrockagentKnowledgeBaseQueryGenerationConfiguration {
  const BedrockagentKnowledgeBaseQueryGenerationConfiguration({
    this.executionTimeoutSeconds,
    this.generationContext,
  });

  final TfArg<num>? executionTimeoutSeconds;

  final List<BedrockagentKnowledgeBaseGenerationContext>? generationContext;

  @internal
  Map<String, Object?> encode() => {
    'execution_timeout_seconds': ?executionTimeoutSeconds?.toTfJson(),
    if (generationContext != null)
      'generation_context': [for (final e in generationContext!) e.encode()],
  };
}

/// Typed helper for the `knowledge_base_configuration.sql_knowledge_base_configuration.redshift_configuration.query_generation_configuration.generation_context` block of
/// `aws_bedrockagent_knowledge_base` (derived from provider schema).
@immutable
final class BedrockagentKnowledgeBaseGenerationContext {
  const BedrockagentKnowledgeBaseGenerationContext({
    this.curatedQuery,
    this.table,
  });

  final List<BedrockagentKnowledgeBaseCuratedQuery>? curatedQuery;

  final List<BedrockagentKnowledgeBaseTable>? table;

  @internal
  Map<String, Object?> encode() => {
    if (curatedQuery != null)
      'curated_query': [for (final e in curatedQuery!) e.encode()],
    if (table != null) 'table': [for (final e in table!) e.encode()],
  };
}

/// Typed helper for the `knowledge_base_configuration.sql_knowledge_base_configuration.redshift_configuration.query_generation_configuration.generation_context.curated_query` block of
/// `aws_bedrockagent_knowledge_base` (derived from provider schema).
@immutable
final class BedrockagentKnowledgeBaseCuratedQuery {
  const BedrockagentKnowledgeBaseCuratedQuery({
    required this.naturalLanguage,
    required this.sql,
  });

  final TfArg<String> naturalLanguage;

  final TfArg<String> sql;

  @internal
  Map<String, Object?> encode() => {
    'natural_language': naturalLanguage.toTfJson(),
    'sql': sql.toTfJson(),
  };
}

/// Typed helper for the `knowledge_base_configuration.sql_knowledge_base_configuration.redshift_configuration.query_generation_configuration.generation_context.table` block of
/// `aws_bedrockagent_knowledge_base` (derived from provider schema).
@immutable
final class BedrockagentKnowledgeBaseTable {
  const BedrockagentKnowledgeBaseTable({
    this.description,
    this.inclusion,
    required this.name,
    this.column,
  });

  final TfArg<String>? description;

  final BedrockagentKnowledgeBaseInclusion? inclusion;

  final TfArg<String> name;

  final List<BedrockagentKnowledgeBaseColumn>? column;

  @internal
  Map<String, Object?> encode() => {
    'description': ?description?.toTfJson(),
    'inclusion': ?inclusion?.toTfJson(),
    'name': name.toTfJson(),
    if (column != null) 'column': [for (final e in column!) e.encode()],
  };
}

/// `inclusion` — derived from the provider schema description.
extension type const BedrockagentKnowledgeBaseInclusion._(TfArg<String> _)
    implements TfArg<String> {
  BedrockagentKnowledgeBaseInclusion.variable(String name)
    : this._(TfArg.variable(name));
  BedrockagentKnowledgeBaseInclusion.expression(String template)
    : this._(TfArg.expression(template));
  const BedrockagentKnowledgeBaseInclusion.arg(TfArg<String> arg) : this._(arg);

  static const include = BedrockagentKnowledgeBaseInclusion._(
    TfArgLiteral('INCLUDE'),
  );
  static const exclude = BedrockagentKnowledgeBaseInclusion._(
    TfArgLiteral('EXCLUDE'),
  );

  static const List<BedrockagentKnowledgeBaseInclusion> values = [
    include,
    exclude,
  ];
}

/// Typed helper for the `knowledge_base_configuration.sql_knowledge_base_configuration.redshift_configuration.query_generation_configuration.generation_context.table.column` block of
/// `aws_bedrockagent_knowledge_base` (derived from provider schema).
@immutable
final class BedrockagentKnowledgeBaseColumn {
  const BedrockagentKnowledgeBaseColumn({
    this.description,
    this.inclusion,
    this.name,
  });

  final TfArg<String>? description;

  final BedrockagentKnowledgeBaseInclusion? inclusion;

  final TfArg<String>? name;

  @internal
  Map<String, Object?> encode() => {
    'description': ?description?.toTfJson(),
    'inclusion': ?inclusion?.toTfJson(),
    'name': ?name?.toTfJson(),
  };
}

/// Typed helper for the `knowledge_base_configuration.sql_knowledge_base_configuration.redshift_configuration.storage_configuration` block of
/// `aws_bedrockagent_knowledge_base` (derived from provider schema).
@immutable
final class BedrockagentKnowledgeBaseRedshiftConfigurationStorageConfiguration {
  const BedrockagentKnowledgeBaseRedshiftConfigurationStorageConfiguration({
    required this.type,
    required this.storage,
  });

  final BedrockagentKnowledgeBaseRedshiftConfigurationType type;

  final BedrockagentKnowledgeBaseStorage storage;

  @internal
  Map<String, Object?> encode() => {
    'type': type.toTfJson(),
    ...storage.encode(),
  };
}

/// Exactly one of `aws_data_catalog_configuration`, `redshift_configuration` on the `knowledge_base_configuration.sql_knowledge_base_configuration.redshift_configuration.storage_configuration` block of `aws_bedrockagent_knowledge_base`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.awsDataCatalogConfiguration(...)`.
sealed class BedrockagentKnowledgeBaseStorage {
  const BedrockagentKnowledgeBaseStorage();

  /// Sets `aws_data_catalog_configuration`.
  const factory BedrockagentKnowledgeBaseStorage.awsDataCatalogConfiguration(
    List<BedrockagentKnowledgeBaseAwsDataCatalogConfiguration>
    awsDataCatalogConfiguration,
  ) = BedrockagentKnowledgeBaseStorageAwsDataCatalogConfiguration;

  /// Sets `redshift_configuration`.
  const factory BedrockagentKnowledgeBaseStorage.redshiftConfiguration(
    List<BedrockagentKnowledgeBaseStorageConfigurationRedshiftConfiguration>
    redshiftConfiguration,
  ) = BedrockagentKnowledgeBaseStorageRedshiftConfiguration;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [BedrockagentKnowledgeBaseStorage.awsDataCatalogConfiguration] choice: sets `aws_data_catalog_configuration`.
final class BedrockagentKnowledgeBaseStorageAwsDataCatalogConfiguration
    extends BedrockagentKnowledgeBaseStorage {
  const BedrockagentKnowledgeBaseStorageAwsDataCatalogConfiguration(
    this.awsDataCatalogConfiguration,
  );

  final List<BedrockagentKnowledgeBaseAwsDataCatalogConfiguration>
  awsDataCatalogConfiguration;

  @internal
  @override
  String get blockKey => 'aws_data_catalog_configuration';

  @internal
  @override
  Map<String, Object?> encode() => {
    'aws_data_catalog_configuration': [
      for (final e in awsDataCatalogConfiguration) e.encode(),
    ],
  };
}

/// The [BedrockagentKnowledgeBaseStorage.redshiftConfiguration] choice: sets `redshift_configuration`.
final class BedrockagentKnowledgeBaseStorageRedshiftConfiguration
    extends BedrockagentKnowledgeBaseStorage {
  const BedrockagentKnowledgeBaseStorageRedshiftConfiguration(
    this.redshiftConfiguration,
  );

  final List<BedrockagentKnowledgeBaseStorageConfigurationRedshiftConfiguration>
  redshiftConfiguration;

  @internal
  @override
  String get blockKey => 'redshift_configuration';

  @internal
  @override
  Map<String, Object?> encode() => {
    'redshift_configuration': [
      for (final e in redshiftConfiguration) e.encode(),
    ],
  };
}

/// `type` — derived from the provider schema description.
extension type const BedrockagentKnowledgeBaseRedshiftConfigurationType._(
  TfArg<String> _
)
    implements TfArg<String> {
  BedrockagentKnowledgeBaseRedshiftConfigurationType.variable(String name)
    : this._(TfArg.variable(name));
  BedrockagentKnowledgeBaseRedshiftConfigurationType.expression(String template)
    : this._(TfArg.expression(template));
  const BedrockagentKnowledgeBaseRedshiftConfigurationType.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const redshift = BedrockagentKnowledgeBaseRedshiftConfigurationType._(
    TfArgLiteral('REDSHIFT'),
  );
  static const awsDataCatalog =
      BedrockagentKnowledgeBaseRedshiftConfigurationType._(
        TfArgLiteral('AWS_DATA_CATALOG'),
      );

  static const List<BedrockagentKnowledgeBaseRedshiftConfigurationType> values =
      [redshift, awsDataCatalog];
}

/// Typed helper for the `knowledge_base_configuration.sql_knowledge_base_configuration.redshift_configuration.storage_configuration.aws_data_catalog_configuration` block of
/// `aws_bedrockagent_knowledge_base` (derived from provider schema).
@immutable
final class BedrockagentKnowledgeBaseAwsDataCatalogConfiguration {
  const BedrockagentKnowledgeBaseAwsDataCatalogConfiguration({
    required this.tableNames,
  });

  final TfArg<List<String>> tableNames;

  @internal
  Map<String, Object?> encode() => {'table_names': tableNames.toTfJson()};
}

/// Typed helper for the `knowledge_base_configuration.sql_knowledge_base_configuration.redshift_configuration.storage_configuration.redshift_configuration` block of
/// `aws_bedrockagent_knowledge_base` (derived from provider schema).
@immutable
final class BedrockagentKnowledgeBaseStorageConfigurationRedshiftConfiguration {
  const BedrockagentKnowledgeBaseStorageConfigurationRedshiftConfiguration({
    required this.databaseName,
  });

  final TfArg<String> databaseName;

  @internal
  Map<String, Object?> encode() => {'database_name': databaseName.toTfJson()};
}

/// Typed helper for the `knowledge_base_configuration.vector_knowledge_base_configuration` block of
/// `aws_bedrockagent_knowledge_base` (derived from provider schema).
@immutable
final class BedrockagentKnowledgeBaseVectorKnowledgeBaseConfiguration {
  const BedrockagentKnowledgeBaseVectorKnowledgeBaseConfiguration({
    required this.embeddingModelArn,
    this.embeddingModelConfiguration,
    this.supplementalDataStorageConfiguration,
  });

  final TfArg<String> embeddingModelArn;

  final List<BedrockagentKnowledgeBaseEmbeddingModelConfiguration>?
  embeddingModelConfiguration;

  final List<BedrockagentKnowledgeBaseSupplementalDataStorageConfiguration>?
  supplementalDataStorageConfiguration;

  @internal
  Map<String, Object?> encode() => {
    'embedding_model_arn': embeddingModelArn.toTfJson(),
    if (embeddingModelConfiguration != null)
      'embedding_model_configuration': [
        for (final e in embeddingModelConfiguration!) e.encode(),
      ],
    if (supplementalDataStorageConfiguration != null)
      'supplemental_data_storage_configuration': [
        for (final e in supplementalDataStorageConfiguration!) e.encode(),
      ],
  };
}

/// Typed helper for the `knowledge_base_configuration.vector_knowledge_base_configuration.supplemental_data_storage_configuration` block of
/// `aws_bedrockagent_knowledge_base` (derived from provider schema).
@immutable
final class BedrockagentKnowledgeBaseSupplementalDataStorageConfiguration {
  const BedrockagentKnowledgeBaseSupplementalDataStorageConfiguration({
    this.storageLocation,
  });

  final List<BedrockagentKnowledgeBaseStorageLocation>? storageLocation;

  @internal
  Map<String, Object?> encode() => {
    if (storageLocation != null)
      'storage_location': [for (final e in storageLocation!) e.encode()],
  };
}

/// Typed helper for the `knowledge_base_configuration.vector_knowledge_base_configuration.supplemental_data_storage_configuration.storage_location` block of
/// `aws_bedrockagent_knowledge_base` (derived from provider schema).
@immutable
final class BedrockagentKnowledgeBaseStorageLocation {
  const BedrockagentKnowledgeBaseStorageLocation({
    required this.type,
    this.s3Location,
  });

  final BedrockagentKnowledgeBaseStorageLocationType type;

  final List<BedrockagentKnowledgeBaseS3Location>? s3Location;

  @internal
  Map<String, Object?> encode() => {
    'type': type.toTfJson(),
    if (s3Location != null)
      's3_location': [for (final e in s3Location!) e.encode()],
  };
}

/// `type` — derived from the provider schema description.
extension type const BedrockagentKnowledgeBaseStorageLocationType._(
  TfArg<String> _
)
    implements TfArg<String> {
  BedrockagentKnowledgeBaseStorageLocationType.variable(String name)
    : this._(TfArg.variable(name));
  BedrockagentKnowledgeBaseStorageLocationType.expression(String template)
    : this._(TfArg.expression(template));
  const BedrockagentKnowledgeBaseStorageLocationType.arg(TfArg<String> arg)
    : this._(arg);

  static const s3 = BedrockagentKnowledgeBaseStorageLocationType._(
    TfArgLiteral('S3'),
  );

  static const List<BedrockagentKnowledgeBaseStorageLocationType> values = [s3];
}

/// Typed helper for the `knowledge_base_configuration.vector_knowledge_base_configuration.supplemental_data_storage_configuration.storage_location.s3_location` block of
/// `aws_bedrockagent_knowledge_base` (derived from provider schema).
@immutable
final class BedrockagentKnowledgeBaseS3Location {
  const BedrockagentKnowledgeBaseS3Location({required this.uri});

  final TfArg<String> uri;

  @internal
  Map<String, Object?> encode() => {'uri': uri.toTfJson()};
}

/// Typed helper for the `storage_configuration` block of
/// `aws_bedrockagent_knowledge_base` (derived from provider schema).
@immutable
final class BedrockagentKnowledgeBaseStorageConfiguration {
  const BedrockagentKnowledgeBaseStorageConfiguration({
    required this.type,
    required this.vectorStore,
  });

  final BedrockagentKnowledgeBaseStorageConfigurationType type;

  final BedrockagentKnowledgeBaseVectorStore vectorStore;

  @internal
  Map<String, Object?> encode() => {
    'type': type.toTfJson(),
    ...vectorStore.encode(),
  };
}

/// Exactly one of `mongo_db_atlas_configuration`, `neptune_analytics_configuration`, `opensearch_managed_cluster_configuration`, `opensearch_serverless_configuration`, `pinecone_configuration`, `rds_configuration`, `redis_enterprise_cloud_configuration`, `s3_vectors_configuration` on the `storage_configuration` block of `aws_bedrockagent_knowledge_base`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.mongoDbAtlasConfiguration(...)`.
sealed class BedrockagentKnowledgeBaseVectorStore {
  const BedrockagentKnowledgeBaseVectorStore();

  /// Sets `mongo_db_atlas_configuration`.
  const factory BedrockagentKnowledgeBaseVectorStore.mongoDbAtlasConfiguration(
    List<BedrockagentKnowledgeBaseMongoDbAtlasConfiguration>
    mongoDbAtlasConfiguration,
  ) = BedrockagentKnowledgeBaseVectorStoreMongoDbAtlasConfiguration;

  /// Sets `neptune_analytics_configuration`.
  const factory BedrockagentKnowledgeBaseVectorStore.neptuneAnalyticsConfiguration(
    List<BedrockagentKnowledgeBaseNeptuneAnalyticsConfiguration>
    neptuneAnalyticsConfiguration,
  ) = BedrockagentKnowledgeBaseVectorStoreNeptuneAnalyticsConfiguration;

  /// Sets `opensearch_managed_cluster_configuration`.
  const factory BedrockagentKnowledgeBaseVectorStore.opensearchManagedClusterConfiguration(
    List<BedrockagentKnowledgeBaseOpensearchManagedClusterConfiguration>
    opensearchManagedClusterConfiguration,
  ) = BedrockagentKnowledgeBaseVectorStoreOpensearchManagedClusterConfiguration;

  /// Sets `opensearch_serverless_configuration`.
  const factory BedrockagentKnowledgeBaseVectorStore.opensearchServerlessConfiguration(
    List<BedrockagentKnowledgeBaseOpensearchServerlessConfiguration>
    opensearchServerlessConfiguration,
  ) = BedrockagentKnowledgeBaseVectorStoreOpensearchServerlessConfiguration;

  /// Sets `pinecone_configuration`.
  const factory BedrockagentKnowledgeBaseVectorStore.pineconeConfiguration(
    List<BedrockagentKnowledgeBasePineconeConfiguration> pineconeConfiguration,
  ) = BedrockagentKnowledgeBaseVectorStorePineconeConfiguration;

  /// Sets `rds_configuration`.
  const factory BedrockagentKnowledgeBaseVectorStore.rdsConfiguration(
    List<BedrockagentKnowledgeBaseRdsConfiguration> rdsConfiguration,
  ) = BedrockagentKnowledgeBaseVectorStoreRdsConfiguration;

  /// Sets `redis_enterprise_cloud_configuration`.
  const factory BedrockagentKnowledgeBaseVectorStore.redisEnterpriseCloudConfiguration(
    List<BedrockagentKnowledgeBaseRedisEnterpriseCloudConfiguration>
    redisEnterpriseCloudConfiguration,
  ) = BedrockagentKnowledgeBaseVectorStoreRedisEnterpriseCloudConfiguration;

  /// Sets `s3_vectors_configuration`.
  const factory BedrockagentKnowledgeBaseVectorStore.s3VectorsConfiguration(
    List<BedrockagentKnowledgeBaseS3VectorsConfiguration>
    s3VectorsConfiguration,
  ) = BedrockagentKnowledgeBaseVectorStoreS3VectorsConfiguration;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [BedrockagentKnowledgeBaseVectorStore.mongoDbAtlasConfiguration] choice: sets `mongo_db_atlas_configuration`.
final class BedrockagentKnowledgeBaseVectorStoreMongoDbAtlasConfiguration
    extends BedrockagentKnowledgeBaseVectorStore {
  const BedrockagentKnowledgeBaseVectorStoreMongoDbAtlasConfiguration(
    this.mongoDbAtlasConfiguration,
  );

  final List<BedrockagentKnowledgeBaseMongoDbAtlasConfiguration>
  mongoDbAtlasConfiguration;

  @internal
  @override
  String get blockKey => 'mongo_db_atlas_configuration';

  @internal
  @override
  Map<String, Object?> encode() => {
    'mongo_db_atlas_configuration': [
      for (final e in mongoDbAtlasConfiguration) e.encode(),
    ],
  };
}

/// The [BedrockagentKnowledgeBaseVectorStore.neptuneAnalyticsConfiguration] choice: sets `neptune_analytics_configuration`.
final class BedrockagentKnowledgeBaseVectorStoreNeptuneAnalyticsConfiguration
    extends BedrockagentKnowledgeBaseVectorStore {
  const BedrockagentKnowledgeBaseVectorStoreNeptuneAnalyticsConfiguration(
    this.neptuneAnalyticsConfiguration,
  );

  final List<BedrockagentKnowledgeBaseNeptuneAnalyticsConfiguration>
  neptuneAnalyticsConfiguration;

  @internal
  @override
  String get blockKey => 'neptune_analytics_configuration';

  @internal
  @override
  Map<String, Object?> encode() => {
    'neptune_analytics_configuration': [
      for (final e in neptuneAnalyticsConfiguration) e.encode(),
    ],
  };
}

/// The [BedrockagentKnowledgeBaseVectorStore.opensearchManagedClusterConfiguration] choice: sets `opensearch_managed_cluster_configuration`.
final class BedrockagentKnowledgeBaseVectorStoreOpensearchManagedClusterConfiguration
    extends BedrockagentKnowledgeBaseVectorStore {
  const BedrockagentKnowledgeBaseVectorStoreOpensearchManagedClusterConfiguration(
    this.opensearchManagedClusterConfiguration,
  );

  final List<BedrockagentKnowledgeBaseOpensearchManagedClusterConfiguration>
  opensearchManagedClusterConfiguration;

  @internal
  @override
  String get blockKey => 'opensearch_managed_cluster_configuration';

  @internal
  @override
  Map<String, Object?> encode() => {
    'opensearch_managed_cluster_configuration': [
      for (final e in opensearchManagedClusterConfiguration) e.encode(),
    ],
  };
}

/// The [BedrockagentKnowledgeBaseVectorStore.opensearchServerlessConfiguration] choice: sets `opensearch_serverless_configuration`.
final class BedrockagentKnowledgeBaseVectorStoreOpensearchServerlessConfiguration
    extends BedrockagentKnowledgeBaseVectorStore {
  const BedrockagentKnowledgeBaseVectorStoreOpensearchServerlessConfiguration(
    this.opensearchServerlessConfiguration,
  );

  final List<BedrockagentKnowledgeBaseOpensearchServerlessConfiguration>
  opensearchServerlessConfiguration;

  @internal
  @override
  String get blockKey => 'opensearch_serverless_configuration';

  @internal
  @override
  Map<String, Object?> encode() => {
    'opensearch_serverless_configuration': [
      for (final e in opensearchServerlessConfiguration) e.encode(),
    ],
  };
}

/// The [BedrockagentKnowledgeBaseVectorStore.pineconeConfiguration] choice: sets `pinecone_configuration`.
final class BedrockagentKnowledgeBaseVectorStorePineconeConfiguration
    extends BedrockagentKnowledgeBaseVectorStore {
  const BedrockagentKnowledgeBaseVectorStorePineconeConfiguration(
    this.pineconeConfiguration,
  );

  final List<BedrockagentKnowledgeBasePineconeConfiguration>
  pineconeConfiguration;

  @internal
  @override
  String get blockKey => 'pinecone_configuration';

  @internal
  @override
  Map<String, Object?> encode() => {
    'pinecone_configuration': [
      for (final e in pineconeConfiguration) e.encode(),
    ],
  };
}

/// The [BedrockagentKnowledgeBaseVectorStore.rdsConfiguration] choice: sets `rds_configuration`.
final class BedrockagentKnowledgeBaseVectorStoreRdsConfiguration
    extends BedrockagentKnowledgeBaseVectorStore {
  const BedrockagentKnowledgeBaseVectorStoreRdsConfiguration(
    this.rdsConfiguration,
  );

  final List<BedrockagentKnowledgeBaseRdsConfiguration> rdsConfiguration;

  @internal
  @override
  String get blockKey => 'rds_configuration';

  @internal
  @override
  Map<String, Object?> encode() => {
    'rds_configuration': [for (final e in rdsConfiguration) e.encode()],
  };
}

/// The [BedrockagentKnowledgeBaseVectorStore.redisEnterpriseCloudConfiguration] choice: sets `redis_enterprise_cloud_configuration`.
final class BedrockagentKnowledgeBaseVectorStoreRedisEnterpriseCloudConfiguration
    extends BedrockagentKnowledgeBaseVectorStore {
  const BedrockagentKnowledgeBaseVectorStoreRedisEnterpriseCloudConfiguration(
    this.redisEnterpriseCloudConfiguration,
  );

  final List<BedrockagentKnowledgeBaseRedisEnterpriseCloudConfiguration>
  redisEnterpriseCloudConfiguration;

  @internal
  @override
  String get blockKey => 'redis_enterprise_cloud_configuration';

  @internal
  @override
  Map<String, Object?> encode() => {
    'redis_enterprise_cloud_configuration': [
      for (final e in redisEnterpriseCloudConfiguration) e.encode(),
    ],
  };
}

/// The [BedrockagentKnowledgeBaseVectorStore.s3VectorsConfiguration] choice: sets `s3_vectors_configuration`.
final class BedrockagentKnowledgeBaseVectorStoreS3VectorsConfiguration
    extends BedrockagentKnowledgeBaseVectorStore {
  const BedrockagentKnowledgeBaseVectorStoreS3VectorsConfiguration(
    this.s3VectorsConfiguration,
  );

  final List<BedrockagentKnowledgeBaseS3VectorsConfiguration>
  s3VectorsConfiguration;

  @internal
  @override
  String get blockKey => 's3_vectors_configuration';

  @internal
  @override
  Map<String, Object?> encode() => {
    's3_vectors_configuration': [
      for (final e in s3VectorsConfiguration) e.encode(),
    ],
  };
}

/// `type` — derived from the provider schema description.
extension type const BedrockagentKnowledgeBaseStorageConfigurationType._(
  TfArg<String> _
)
    implements TfArg<String> {
  BedrockagentKnowledgeBaseStorageConfigurationType.variable(String name)
    : this._(TfArg.variable(name));
  BedrockagentKnowledgeBaseStorageConfigurationType.expression(String template)
    : this._(TfArg.expression(template));
  const BedrockagentKnowledgeBaseStorageConfigurationType.arg(TfArg<String> arg)
    : this._(arg);

  static const opensearchServerless =
      BedrockagentKnowledgeBaseStorageConfigurationType._(
        TfArgLiteral('OPENSEARCH_SERVERLESS'),
      );
  static const pinecone = BedrockagentKnowledgeBaseStorageConfigurationType._(
    TfArgLiteral('PINECONE'),
  );
  static const redisEnterpriseCloud =
      BedrockagentKnowledgeBaseStorageConfigurationType._(
        TfArgLiteral('REDIS_ENTERPRISE_CLOUD'),
      );
  static const rds = BedrockagentKnowledgeBaseStorageConfigurationType._(
    TfArgLiteral('RDS'),
  );
  static const mongoDbAtlas =
      BedrockagentKnowledgeBaseStorageConfigurationType._(
        TfArgLiteral('MONGO_DB_ATLAS'),
      );
  static const neptuneAnalytics =
      BedrockagentKnowledgeBaseStorageConfigurationType._(
        TfArgLiteral('NEPTUNE_ANALYTICS'),
      );
  static const opensearchManagedCluster =
      BedrockagentKnowledgeBaseStorageConfigurationType._(
        TfArgLiteral('OPENSEARCH_MANAGED_CLUSTER'),
      );
  static const s3Vectors = BedrockagentKnowledgeBaseStorageConfigurationType._(
    TfArgLiteral('S3_VECTORS'),
  );

  static const List<BedrockagentKnowledgeBaseStorageConfigurationType> values =
      [
        opensearchServerless,
        pinecone,
        redisEnterpriseCloud,
        rds,
        mongoDbAtlas,
        neptuneAnalytics,
        opensearchManagedCluster,
        s3Vectors,
      ];
}

/// Typed helper for the `storage_configuration.mongo_db_atlas_configuration` block of
/// `aws_bedrockagent_knowledge_base` (derived from provider schema).
@immutable
final class BedrockagentKnowledgeBaseMongoDbAtlasConfiguration {
  const BedrockagentKnowledgeBaseMongoDbAtlasConfiguration({
    required this.collectionName,
    required this.credentialsSecretArn,
    required this.databaseName,
    required this.endpoint,
    this.endpointServiceName,
    this.textIndexName,
    required this.vectorIndexName,
    this.fieldMapping,
  });

  final TfArg<String> collectionName;

  final TfArg<String> credentialsSecretArn;

  final TfArg<String> databaseName;

  final TfArg<String> endpoint;

  final TfArg<String>? endpointServiceName;

  final TfArg<String>? textIndexName;

  final TfArg<String> vectorIndexName;

  final List<BedrockagentKnowledgeBaseMongoDbAtlasConfigurationFieldMapping>?
  fieldMapping;

  @internal
  Map<String, Object?> encode() => {
    'collection_name': collectionName.toTfJson(),
    'credentials_secret_arn': credentialsSecretArn.toTfJson(),
    'database_name': databaseName.toTfJson(),
    'endpoint': endpoint.toTfJson(),
    'endpoint_service_name': ?endpointServiceName?.toTfJson(),
    'text_index_name': ?textIndexName?.toTfJson(),
    'vector_index_name': vectorIndexName.toTfJson(),
    if (fieldMapping != null)
      'field_mapping': [for (final e in fieldMapping!) e.encode()],
  };
}

/// Typed helper for the `storage_configuration.mongo_db_atlas_configuration.field_mapping` block of
/// `aws_bedrockagent_knowledge_base` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class BedrockagentKnowledgeBaseMongoDbAtlasConfigurationFieldMapping {
  const BedrockagentKnowledgeBaseMongoDbAtlasConfigurationFieldMapping({
    required this.metadataField,
    required this.textField,
    required this.vectorField,
  });

  final TfArg<String> metadataField;

  final TfArg<String> textField;

  final TfArg<String> vectorField;

  @internal
  Map<String, Object?> encode() => {
    'metadata_field': metadataField.toTfJson(),
    'text_field': textField.toTfJson(),
    'vector_field': vectorField.toTfJson(),
  };
}

/// Typed helper for the `storage_configuration.neptune_analytics_configuration` block of
/// `aws_bedrockagent_knowledge_base` (derived from provider schema).
@immutable
final class BedrockagentKnowledgeBaseNeptuneAnalyticsConfiguration {
  const BedrockagentKnowledgeBaseNeptuneAnalyticsConfiguration({
    required this.graphArn,
    this.fieldMapping,
  });

  final RefTo<AwsNeptunegraphGraph> graphArn;

  final List<
    BedrockagentKnowledgeBaseNeptuneAnalyticsConfigurationFieldMapping
  >?
  fieldMapping;

  @internal
  Map<String, Object?> encode() => {
    'graph_arn': graphArn.encodeAs('arn').toTfJson(),
    if (fieldMapping != null)
      'field_mapping': [for (final e in fieldMapping!) e.encode()],
  };
}

/// Typed helper for the `storage_configuration.neptune_analytics_configuration.field_mapping` block of
/// `aws_bedrockagent_knowledge_base` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class BedrockagentKnowledgeBaseNeptuneAnalyticsConfigurationFieldMapping {
  const BedrockagentKnowledgeBaseNeptuneAnalyticsConfigurationFieldMapping({
    required this.metadataField,
    required this.textField,
  });

  final TfArg<String> metadataField;

  final TfArg<String> textField;

  @internal
  Map<String, Object?> encode() => {
    'metadata_field': metadataField.toTfJson(),
    'text_field': textField.toTfJson(),
  };
}

/// Typed helper for the `storage_configuration.opensearch_managed_cluster_configuration` block of
/// `aws_bedrockagent_knowledge_base` (derived from provider schema).
@immutable
final class BedrockagentKnowledgeBaseOpensearchManagedClusterConfiguration {
  const BedrockagentKnowledgeBaseOpensearchManagedClusterConfiguration({
    required this.domainArn,
    required this.domainEndpoint,
    required this.vectorIndexName,
    this.fieldMapping,
  });

  final RefTo<AwsOpensearchDomain> domainArn;

  final TfArg<String> domainEndpoint;

  final TfArg<String> vectorIndexName;

  final List<BedrockagentKnowledgeBaseMongoDbAtlasConfigurationFieldMapping>?
  fieldMapping;

  @internal
  Map<String, Object?> encode() => {
    'domain_arn': domainArn.encodeAs('arn').toTfJson(),
    'domain_endpoint': domainEndpoint.toTfJson(),
    'vector_index_name': vectorIndexName.toTfJson(),
    if (fieldMapping != null)
      'field_mapping': [for (final e in fieldMapping!) e.encode()],
  };
}

/// Typed helper for the `storage_configuration.opensearch_serverless_configuration` block of
/// `aws_bedrockagent_knowledge_base` (derived from provider schema).
@immutable
final class BedrockagentKnowledgeBaseOpensearchServerlessConfiguration {
  const BedrockagentKnowledgeBaseOpensearchServerlessConfiguration({
    required this.collectionArn,
    required this.vectorIndexName,
    this.fieldMapping,
  });

  final RefTo<AwsOpensearchserverlessCollection> collectionArn;

  final TfArg<String> vectorIndexName;

  final List<BedrockagentKnowledgeBaseMongoDbAtlasConfigurationFieldMapping>?
  fieldMapping;

  @internal
  Map<String, Object?> encode() => {
    'collection_arn': collectionArn.encodeAs('arn').toTfJson(),
    'vector_index_name': vectorIndexName.toTfJson(),
    if (fieldMapping != null)
      'field_mapping': [for (final e in fieldMapping!) e.encode()],
  };
}

/// Typed helper for the `storage_configuration.pinecone_configuration` block of
/// `aws_bedrockagent_knowledge_base` (derived from provider schema).
@immutable
final class BedrockagentKnowledgeBasePineconeConfiguration {
  const BedrockagentKnowledgeBasePineconeConfiguration({
    required this.connectionString,
    required this.credentialsSecretArn,
    this.namespace,
    this.fieldMapping,
  });

  final TfArg<String> connectionString;

  final TfArg<String> credentialsSecretArn;

  final TfArg<String>? namespace;

  final List<
    BedrockagentKnowledgeBaseNeptuneAnalyticsConfigurationFieldMapping
  >?
  fieldMapping;

  @internal
  Map<String, Object?> encode() => {
    'connection_string': connectionString.toTfJson(),
    'credentials_secret_arn': credentialsSecretArn.toTfJson(),
    'namespace': ?namespace?.toTfJson(),
    if (fieldMapping != null)
      'field_mapping': [for (final e in fieldMapping!) e.encode()],
  };
}

/// Typed helper for the `storage_configuration.rds_configuration` block of
/// `aws_bedrockagent_knowledge_base` (derived from provider schema).
@immutable
final class BedrockagentKnowledgeBaseRdsConfiguration {
  const BedrockagentKnowledgeBaseRdsConfiguration({
    required this.credentialsSecretArn,
    required this.databaseName,
    required this.resourceArn,
    required this.tableName,
    this.fieldMapping,
  });

  final TfArg<String> credentialsSecretArn;

  final RefTo<AwsRdsCluster> databaseName;

  final RefTo<AwsRdsCluster> resourceArn;

  final TfArg<String> tableName;

  final List<BedrockagentKnowledgeBaseRdsConfigurationFieldMapping>?
  fieldMapping;

  @internal
  Map<String, Object?> encode() => {
    'credentials_secret_arn': credentialsSecretArn.toTfJson(),
    'database_name': databaseName.encodeAs('database_name').toTfJson(),
    'resource_arn': resourceArn.encodeAs('arn').toTfJson(),
    'table_name': tableName.toTfJson(),
    if (fieldMapping != null)
      'field_mapping': [for (final e in fieldMapping!) e.encode()],
  };
}

/// Typed helper for the `storage_configuration.rds_configuration.field_mapping` block of
/// `aws_bedrockagent_knowledge_base` (derived from provider schema).
@immutable
final class BedrockagentKnowledgeBaseRdsConfigurationFieldMapping {
  const BedrockagentKnowledgeBaseRdsConfigurationFieldMapping({
    this.customMetadataField,
    required this.metadataField,
    required this.primaryKeyField,
    required this.textField,
    required this.vectorField,
  });

  final TfArg<String>? customMetadataField;

  final TfArg<String> metadataField;

  final TfArg<String> primaryKeyField;

  final TfArg<String> textField;

  final TfArg<String> vectorField;

  @internal
  Map<String, Object?> encode() => {
    'custom_metadata_field': ?customMetadataField?.toTfJson(),
    'metadata_field': metadataField.toTfJson(),
    'primary_key_field': primaryKeyField.toTfJson(),
    'text_field': textField.toTfJson(),
    'vector_field': vectorField.toTfJson(),
  };
}

/// Typed helper for the `storage_configuration.redis_enterprise_cloud_configuration` block of
/// `aws_bedrockagent_knowledge_base` (derived from provider schema).
@immutable
final class BedrockagentKnowledgeBaseRedisEnterpriseCloudConfiguration {
  const BedrockagentKnowledgeBaseRedisEnterpriseCloudConfiguration({
    required this.credentialsSecretArn,
    required this.endpoint,
    required this.vectorIndexName,
    this.fieldMapping,
  });

  final TfArg<String> credentialsSecretArn;

  final TfArg<String> endpoint;

  final TfArg<String> vectorIndexName;

  final List<
    BedrockagentKnowledgeBaseRedisEnterpriseCloudConfigurationFieldMapping
  >?
  fieldMapping;

  @internal
  Map<String, Object?> encode() => {
    'credentials_secret_arn': credentialsSecretArn.toTfJson(),
    'endpoint': endpoint.toTfJson(),
    'vector_index_name': vectorIndexName.toTfJson(),
    if (fieldMapping != null)
      'field_mapping': [for (final e in fieldMapping!) e.encode()],
  };
}

/// Typed helper for the `storage_configuration.redis_enterprise_cloud_configuration.field_mapping` block of
/// `aws_bedrockagent_knowledge_base` (derived from provider schema).
@immutable
final class BedrockagentKnowledgeBaseRedisEnterpriseCloudConfigurationFieldMapping {
  const BedrockagentKnowledgeBaseRedisEnterpriseCloudConfigurationFieldMapping({
    this.metadataField,
    this.textField,
    this.vectorField,
  });

  final TfArg<String>? metadataField;

  final TfArg<String>? textField;

  final TfArg<String>? vectorField;

  @internal
  Map<String, Object?> encode() => {
    'metadata_field': ?metadataField?.toTfJson(),
    'text_field': ?textField?.toTfJson(),
    'vector_field': ?vectorField?.toTfJson(),
  };
}

/// Typed helper for the `storage_configuration.s3_vectors_configuration` block of
/// `aws_bedrockagent_knowledge_base` (derived from provider schema).
@immutable
final class BedrockagentKnowledgeBaseS3VectorsConfiguration {
  const BedrockagentKnowledgeBaseS3VectorsConfiguration({
    this.indexArn,
    this.indexName,
    this.vectorBucketArn,
  });

  final RefTo<AwsS3vectorsIndex>? indexArn;

  final RefTo<AwsS3vectorsIndex>? indexName;

  final RefTo<AwsS3vectorsVectorBucket>? vectorBucketArn;

  @internal
  Map<String, Object?> encode() => {
    'index_arn': ?indexArn?.encodeAs('index_arn').toTfJson(),
    'index_name': ?indexName?.encodeAs('index_name').toTfJson(),
    'vector_bucket_arn': ?vectorBucketArn
        ?.encodeAs('vector_bucket_arn')
        .toTfJson(),
  };
}

/// Factory wrapper for `aws_bedrockagent_knowledge_base`.
final class AwsBedrockagentKnowledgeBase extends Resource {
  AwsBedrockagentKnowledgeBase(
    super.localName, {
    TfArg<String>? description,
    required TfArg<String> name,
    TfArg<String>? region,
    required RefTo<AwsIamRole> roleArn,
    TfArg<Map<String, String>>? tags,
    List<BedrockagentKnowledgeBaseConfiguration>? knowledgeBaseConfiguration,
    List<BedrockagentKnowledgeBaseStorageConfiguration>? storageConfiguration,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'description': ?description,
           'name': name,
           'region': ?region,
           'role_arn': roleArn.encodeAs('arn'),
           'tags': ?tags,
           if (knowledgeBaseConfiguration != null)
             'knowledge_base_configuration': TfArg.literal([
               for (final e in knowledgeBaseConfiguration) e.encode(),
             ]),
           if (storageConfiguration != null)
             'storage_configuration': TfArg.literal([
               for (final e in storageConfiguration) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_bedrockagent_knowledge_base';

  @override
  Set<String> get sensitiveFields => _awsBedrockagentKnowledgeBaseSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsBedrockagentKnowledgeBase>`.
  RefTo<AwsBedrockagentKnowledgeBase> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `failure_reasons` attribute.
  TfRef<List<String>> get failureReasons =>
      TfRef.attribute<List<String>>(this, 'failure_reasons');

  /// Reference to `tags_all` attribute.
  TfRef<Map<String, String>> get tagsAll =>
      TfRef.attribute<Map<String, String>>(this, 'tags_all');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `role_arn` attribute.
  TfRef<String> get roleArn => TfRef.attribute<String>(this, 'role_arn');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
