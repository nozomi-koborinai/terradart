import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:terradart_codegen/src/codegen/universal_invariants/sealed_class_extractor.dart';
import 'package:terradart_google/agent.dart';
import 'package:terradart_google/app.dart';
import 'package:terradart_google/bigquery.dart';
import 'package:terradart_google/bigtable.dart';
import 'package:terradart_google/dataproc.dart';
import 'package:terradart_google/spanner.dart';
import 'package:terradart_google/compute.dart';
import 'package:terradart_google/data_catalog.dart';
import 'package:terradart_google/firestore.dart';
import 'package:terradart_google/network.dart';
import 'package:terradart_google/secret_manager.dart';
import 'package:terradart_google/storage.dart';
import 'package:terradart_google/vertex_ai.dart';
import 'package:test/test.dart';

final Map<String, Object? Function()> _syntheticInstances = {
  'AgentRegistryServiceAgentSpec': () => const AgentRegistryServiceAgentSpec(
    type: AgentRegistryServiceAgentSpecType.noSpec,
  ).encode(),
  'AgentRegistryServiceMcpServerSpec': () =>
      const AgentRegistryServiceMcpServerSpec(
        type: AgentRegistryServiceMcpServerSpecType.noSpec,
      ).encode(),
  'AgentRegistryServiceEndpointSpec': () =>
      const AgentRegistryServiceEndpointSpec(
        AgentRegistryServiceEndpointSpecType.noSpec,
      ).encode(),
  'NetworkServicesAgentGatewayGoogleManaged': () =>
      const NetworkServicesAgentGatewayGoogleManaged(
        NetworkServicesAgentGatewayGoogleManagedGovernedAccessPath
            .agentToAnywhere,
      ).encode(),
  'NetworkServicesAgentGatewaySelfManaged': () =>
      const NetworkServicesAgentGatewaySelfManaged(
        TfArg.literal(
          '//networkservices.googleapis.com/projects/p/locations/global/gateways/g',
        ),
      ).encode(),
  'BigqueryDatasetAccessUserByEmail': () =>
      const BigqueryDatasetAccessUserByEmail(
        userByEmail: TfArg.literal('user@example.com'),
      ).encode(),
  'BigqueryDatasetAccessGroupByEmail': () =>
      const BigqueryDatasetAccessGroupByEmail(
        groupByEmail: TfArg.literal('group@example.com'),
      ).encode(),
  'BigqueryDatasetAccessSpecialGroup': () =>
      const BigqueryDatasetAccessSpecialGroup(
        specialGroup: .projectReaders,
      ).encode(),
  'BigqueryDatasetAccessDomain': () => const BigqueryDatasetAccessDomain(
    domain: TfArg.literal('example.com'),
  ).encode(),
  'BigqueryDatasetAccessIamMember': () => const BigqueryDatasetAccessIamMember(
    iamMember: TfArg.literal('allUsers'),
  ).encode(),
  'BigqueryDatasetAccessView': () => BigqueryDatasetAccessView(
    view: BigqueryDatasetView(
      projectId: const TfArg.literal('p'),
      datasetId: RefTo.literal('d'),
      tableId: const TfArg.literal('t'),
    ),
  ).encode(),
  'BigqueryDatasetAccessDataset': () => BigqueryDatasetAccessDataset(
    dataset: BigqueryDatasetAccessChild(
      dataset: BigqueryDatasetReference(
        projectId: const TfArg.literal('p'),
        datasetId: RefTo.literal('d'),
      ),
      targetTypes: const .literal([.views]),
    ),
  ).encode(),
  'BigqueryDatasetAccessRoutine': () => BigqueryDatasetAccessRoutine(
    routine: BigqueryDatasetRoutineRef(
      projectId: const TfArg.literal('p'),
      datasetId: RefTo.literal('d'),
      routineId: const TfArg.literal('r'),
    ),
  ).encode(),
  'BigtableGcPolicyMaxAge': () =>
      const BigtableGcPolicyMaxAge(days: TfArg.literal(7)).encode(),
  'BigtableGcPolicyMaxVersion': () =>
      const BigtableGcPolicyMaxVersion(TfArg.literal(1)).encode(),
  'ComputeSecurityPolicyRulesMatchConfigChoice': () =>
      const ComputeSecurityPolicyRulesMatchConfigChoice(
        versionedExpr: .srcIpsV1,
        config: ComputeSecurityPolicyRulesMatchConfig(
          srcIpRanges: .literal(['*']),
        ),
      ).toArgMap(),
  'ComputeSecurityPolicyRulesMatchExprChoice': () =>
      const ComputeSecurityPolicyRulesMatchExprChoice(
        ComputeSecurityPolicyRulesMatchExpr(expression: TfArg.literal('true')),
      ).toArgMap(),
  'ComputeRegionSecurityPolicyRulesMatchConfigChoice': () =>
      const ComputeRegionSecurityPolicyRulesMatchConfigChoice(
        versionedExpr: .srcIpsV1,
        config: ComputeRegionSecurityPolicyRulesMatchConfig(
          srcIpRanges: .literal(['*']),
        ),
      ).toArgMap(),
  'ComputeRegionSecurityPolicyRulesMatchExprChoice': () =>
      const ComputeRegionSecurityPolicyRulesMatchExprChoice(
        ComputeRegionSecurityPolicyRulesMatchExpr(
          expression: TfArg.literal('true'),
        ),
      ).toArgMap(),
  'AppEngineFlexibleAppVersionAutomaticScalingMode': () =>
      const AppEngineFlexibleAppVersionAutomaticScalingMode(
        TfArg.literal(1),
      ).encode(),
  'AppEngineFlexibleAppVersionManualScalingMode': () =>
      const AppEngineFlexibleAppVersionManualScalingMode(
        TfArg.literal(1),
      ).encode(),
  'StorageInsightsDatasetConfigSourceProjects': () =>
      const StorageInsightsDatasetConfigSourceProjects(
        TfArg.literal(['123456789012']),
      ).encode(),
  'StorageInsightsDatasetConfigSourceFolders': () =>
      const StorageInsightsDatasetConfigSourceFolders(
        TfArg.literal(['987654321']),
      ).encode(),
  'StorageInsightsDatasetConfigOrganizationScope': () =>
      const StorageInsightsDatasetConfigOrganizationScope().encode(),
  'StorageInsightsReportConfigCsvFormat': () =>
      const StorageInsightsReportConfigCsvFormat().encode(),
  'StorageInsightsReportConfigParquetFormat': () =>
      const StorageInsightsReportConfigParquetFormat().encode(),
  'ComputeHealthCheckHttpHealthCheckConfig': () =>
      const ComputeHealthCheckHttpHealthCheckConfig(
        port: TfArg.literal(80),
      ).encode(),
  'ComputeHealthCheckHttpsHealthCheckConfig': () =>
      const ComputeHealthCheckHttpsHealthCheckConfig(
        port: TfArg.literal(443),
      ).encode(),
  'ComputeHealthCheckHttp2HealthCheckConfig': () =>
      const ComputeHealthCheckHttp2HealthCheckConfig(
        port: TfArg.literal(443),
      ).encode(),
  'ComputeHealthCheckTcpHealthCheckConfig': () =>
      const ComputeHealthCheckTcpHealthCheckConfig(
        port: TfArg.literal(443),
      ).encode(),
  'ComputeHealthCheckSslHealthCheckConfig': () =>
      const ComputeHealthCheckSslHealthCheckConfig(
        port: TfArg.literal(443),
      ).encode(),
  'ComputeHealthCheckGrpcHealthCheckConfig': () =>
      const ComputeHealthCheckGrpcHealthCheckConfig(
        port: TfArg.literal(50051),
      ).encode(),
  'ComputeHealthCheckGrpcTlsHealthCheckConfig': () =>
      const ComputeHealthCheckGrpcTlsHealthCheckConfig(
        port: TfArg.literal(50052),
      ).encode(),
  'ComputeRegionHealthCheckHttpHealthCheckConfig': () =>
      const ComputeRegionHealthCheckHttpHealthCheckConfig(
        port: TfArg.literal(80),
      ).encode(),
  'ComputeRegionHealthCheckHttpsHealthCheckConfig': () =>
      const ComputeRegionHealthCheckHttpsHealthCheckConfig(
        port: TfArg.literal(443),
      ).encode(),
  'ComputeRegionHealthCheckHttp2HealthCheckConfig': () =>
      const ComputeRegionHealthCheckHttp2HealthCheckConfig(
        port: TfArg.literal(443),
      ).encode(),
  'ComputeRegionHealthCheckTcpHealthCheckConfig': () =>
      const ComputeRegionHealthCheckTcpHealthCheckConfig(
        port: TfArg.literal(443),
      ).encode(),
  'ComputeRegionHealthCheckSslHealthCheckConfig': () =>
      const ComputeRegionHealthCheckSslHealthCheckConfig(
        port: TfArg.literal(443),
      ).encode(),
  'ComputeRegionHealthCheckGrpcHealthCheckConfig': () =>
      const ComputeRegionHealthCheckGrpcHealthCheckConfig(
        port: TfArg.literal(50051),
      ).encode(),
  'ComputeRegionHealthCheckGrpcTlsHealthCheckConfig': () =>
      const ComputeRegionHealthCheckGrpcTlsHealthCheckConfig(
        port: TfArg.literal(50052),
      ).encode(),
  'ComputeRouteGatewayNextHop': () => const ComputeRouteGatewayNextHop(
    TfArg.literal('default-internet-gateway'),
  ).encode(),
  'ComputeRouteIpNextHop': () =>
      const ComputeRouteIpNextHop(TfArg.literal('10.0.0.1')).encode(),
  'ComputeRouteInstanceNextHop': () =>
      ComputeRouteInstanceNextHop(.literal('mock-instance')).encode(),
  'ComputeRouteIlbNextHop': () => const ComputeRouteIlbNextHop(
    TfArg.literal('projects/p/regions/r/forwardingRules/fr'),
  ).encode(),
  'ComputeRouteVpnTunnelNextHop': () => ComputeRouteVpnTunnelNextHop(
    .literal('projects/p/regions/r/vpnTunnels/t'),
  ).encode(),
  'ComputeSnapshotDiskSource': () => ComputeSnapshotDiskSource(
    .literal('projects/p/zones/z/disks/d'),
  ).encode(),
  'ComputeSnapshotInstantSource': () => ComputeSnapshotInstantSource(
    .literal('projects/p/zones/z/instantSnapshots/s'),
  ).encode(),
  'ComputeImageSourceDisk': () =>
      ComputeImageSourceDisk(.literal('projects/p/zones/z/disks/d')).encode(),
  'ComputeImageSourceImage': () => const ComputeImageSourceImage(
    TfArg.literal('projects/p/global/images/i'),
  ).encode(),
  'ComputeImageSourceSnapshot': () => ComputeImageSourceSnapshot(
    .literal('projects/p/global/snapshots/s'),
  ).encode(),
  'ComputeImageSourceRawDisk': () => const ComputeImageSourceRawDisk(
    ComputeImageRawDisk(source: TfArg.literal('gs://b/disk.tar.gz')),
  ).encode(),
  'BigqueryConnectionCloudSql': () => BigqueryConnectionCloudSql(
    instanceId: const TfArg.literal('p:us:inst'),
    database: const TfArg.literal('db'),
    type: BigqueryConnectionCloudSqlType.postgres,
    credential: BigqueryConnectionCloudSqlCredential(
      username: const TfArg.literal('user'),
      password: .password(.variable('secret')),
    ),
  ).encode(),
  'BigqueryConnectionCloudSpanner': () => const BigqueryConnectionCloudSpanner(
    database: TfArg.literal('db'),
  ).encode(),
  'BigqueryConnectionAws': () => const BigqueryConnectionAws(
    BigqueryConnectionAwsAccessRole(
      iamRoleId: TfArg.literal('arn:aws:iam::123:role/bq'),
    ),
  ).encode(),
  'BigqueryConnectionAzure': () => const BigqueryConnectionAzure(
    customerTenantId: TfArg.literal('tenant'),
  ).encode(),
  'BigqueryConnectionCloudResource': () =>
      const BigqueryConnectionCloudResource().encode(),
  'BigqueryConnectionSpark': () => const BigqueryConnectionSpark().encode(),
  'BigqueryConnectionCloudSqlPasswordChoice': () =>
      BigqueryConnectionCloudSqlPasswordChoice(.variable('secret')).encode(),
  'BigqueryConnectionCloudSqlPasswordWo': () =>
      const BigqueryConnectionCloudSqlPasswordWo(
        TfArg.literal('secret'),
      ).encode(),
  'BigqueryConnectionConfiguration': () =>
      const BigqueryConnectionConfiguration(
        connectorId: TfArg.literal('google-cloudsql-postgres'),
        asset: BigqueryConnectionConfigurationAsset(
          database: TfArg.literal('db'),
        ),
      ).encode(),
  'BigqueryConnectionSalesforceDataCloud': () =>
      const BigqueryConnectionSalesforceDataCloud(
        instanceUri: TfArg.literal('https://example.my.salesforce.com'),
        tenantId: TfArg.literal('tenant'),
        crossCloudCacheOptions:
            BigqueryConnectionSalesforceDataCloudCrossCloudCacheOptions(),
      ).encode(),
  'DataprocBatchPysparkWorkload': () => const DataprocBatchPysparkWorkload(
    mainPythonFileUri: TfArg.literal('gs://mock-bucket/main.py'),
  ).encode(),
  'DataprocBatchSparkWorkload': () => const DataprocBatchSparkWorkload(
    mainClass: TfArg.literal('com.example.Main'),
  ).encode(),
  'DataprocBatchSparkSqlWorkload': () => const DataprocBatchSparkSqlWorkload(
    queryFileUri: TfArg.literal('gs://mock-bucket/query.sql'),
  ).encode(),
  'DataprocBatchSparkRWorkload': () => const DataprocBatchSparkRWorkload(
    mainRFileUri: TfArg.literal('gs://mock-bucket/main.R'),
  ).encode(),
  'SpannerBackupScheduleFullBackupSpec': () =>
      const SpannerBackupScheduleFullBackupSpec().encode(),
  'SpannerBackupScheduleIncrementalBackupSpec': () =>
      const SpannerBackupScheduleIncrementalBackupSpec().encode(),
  'SecretManagerSecretVersionWriteOnlyPayload': () =>
      const SecretManagerSecretVersionWriteOnlyPayload(
        secretDataWo: TfArg.literal('mock-secret'),
        secretDataWoVersion: TfArg.literal('1'),
      ).encode(),
  'SecretManagerSecretVersionPlaintextPayload': () =>
      SecretManagerSecretVersionPlaintextPayload(
        .variable('mock_secret'),
      ).encode(),
  'FirestoreBackupScheduleDailyRecurrence': () =>
      const FirestoreBackupScheduleDailyRecurrence().encode(),
  'FirestoreBackupScheduleWeeklyRecurrence': () =>
      const FirestoreBackupScheduleWeeklyRecurrence().encode(),
  'FirestoreIndexFieldOrder': () =>
      const FirestoreIndexFieldOrder(FirestoreIndexOrder.ascending).encode(),
  'FirestoreIndexFieldArrayConfig': () =>
      const FirestoreIndexFieldArrayConfig().encode(),
  'FirestoreIndexFieldSearchConfig': () =>
      const FirestoreIndexFieldSearchConfig().encode(),
  'FirestoreIndexFieldVectorConfig': () =>
      const FirestoreIndexFieldVectorConfig(TfArgLiteral<int>(768)).encode(),
  'StorageBucketObjectBodySource': () => const StorageBucketObjectBodySource(
    TfArg.literal('./mock/path.bin'),
  ).encode(),
  'StorageBucketObjectBodyContent': () =>
      StorageBucketObjectBodyContent(.variable('mock_inline_payload')).encode(),
  'DataCatalogEntryFileset': () => const DataCatalogEntryFileset().encode(),
  'DataCatalogEntryCustomType': () => const DataCatalogEntryCustomType(
    TfArg.literal('my_custom_type'),
  ).encode(),
  'DataCatalogTagTemplatePrimitiveFieldType': () =>
      const DataCatalogTagTemplatePrimitiveFieldType(
        DataCatalogTagTemplatePrimitiveType.string,
      ).encode(),
  'DataCatalogTagTemplateEnumFieldType': () =>
      const DataCatalogTagTemplateEnumFieldType([
        DataCatalogTagTemplateEnumAllowedValue(
          displayName: TfArg.literal('EMAIL'),
        ),
      ]).encode(),
  'DataCatalogTagStringValue': () => const DataCatalogTagStringValue(
    TfArg.literal('terradart-smoke'),
  ).encode(),
  'DataCatalogTagBoolValue': () =>
      const DataCatalogTagBoolValue(TfArg.literal(true)).encode(),
  'DataCatalogTagDoubleValue': () =>
      const DataCatalogTagDoubleValue(TfArg.literal(1.0)).encode(),
  'DataCatalogTagTimestampValue': () => const DataCatalogTagTimestampValue(
    TfArg.literal('2026-01-01T00:00:00Z'),
  ).encode(),
  'DataCatalogTagEnumValue': () =>
      const DataCatalogTagEnumValue(TfArg.literal('EMAIL')).encode(),
  'NetworkConnectivityPolicyBasedRouteNextHopIlbIp': () =>
      const NetworkConnectivityPolicyBasedRouteNextHopIlbIp(
        TfArg.literal('10.0.0.10'),
      ).encode(),
  'NetworkConnectivityPolicyBasedRouteNextHopOtherRoutesChoice': () =>
      const NetworkConnectivityPolicyBasedRouteNextHopOtherRoutesChoice(
        NetworkConnectivityPolicyBasedRouteNextHopOtherRoutes.defaultRouting,
      ).encode(),
  'NetworkSecurityMirroringEndpointGroupDirectDeploymentLink': () =>
      const NetworkSecurityMirroringEndpointGroupDirectDeploymentLink(
        TfArg.literal(
          'projects/p/locations/global/mirroringDeploymentGroups/dg',
        ),
      ).encode(),
  'NetworkSecurityMirroringEndpointGroupBrokerDeploymentLink': () =>
      const NetworkSecurityMirroringEndpointGroupBrokerDeploymentLink(
        TfArg.literal([
          'projects/p/locations/global/mirroringDeploymentGroups/dg1',
          'projects/p/locations/global/mirroringDeploymentGroups/dg2',
        ]),
      ).encode(),
  'VertexAiFeatureOnlineStoreBigtable': () =>
      const VertexAiFeatureOnlineStoreBigtable(
        autoScaling: VertexAiFeatureOnlineStoreBigtableAutoScaling(
          minNodeCount: TfArg.literal(1),
          maxNodeCount: TfArg.literal(3),
        ),
      ).encode(),
  'VertexAiFeatureOnlineStoreOptimized': () =>
      const VertexAiFeatureOnlineStoreOptimized().encode(),
  'VertexAiEndpointWithModelGardenDeploymentPublisherModel': () =>
      const VertexAiEndpointWithModelGardenDeploymentPublisherModel(
        TfArg.literal('publishers/google/models/gemma-2-2b-it@001'),
      ).encode(),
  'VertexAiEndpointWithModelGardenDeploymentHuggingFaceModel': () =>
      const VertexAiEndpointWithModelGardenDeploymentHuggingFaceModel(
        TfArg.literal('google/gemma-2-2b-it'),
      ).encode(),
};

void main() {
  group('Gate 6: encode round-trip structural', () {
    final yamlDir = Directory(
      p.join(
        '..',
        'terradart_codegen',
        'lib',
        'src',
        'codegen',
        'wrapper_overrides',
        'yaml',
      ),
    );
    final yamlFiles =
        yamlDir
            .listSync()
            .whereType<File>()
            .where((f) => f.path.endsWith('.yaml'))
            .toList()
          ..sort((a, b) => a.path.compareTo(b.path));

    for (final yamlFile in yamlFiles) {
      final yamlSource = yamlFile.readAsStringSync();
      if (!yamlSource.contains('sealed class')) continue;

      final preludeStart = yamlSource.indexOf('prelude:');
      if (preludeStart < 0) continue;
      final preludeText = yamlSource.substring(preludeStart);
      final sealedClasses = const SealedClassExtractor().extract(preludeText);

      for (final sealed in sealedClasses) {
        for (final member in sealed.members) {
          test('${sealed.name}.${member.name}: encode() round-trips '
              'with required keys present', () {
            final thunk = _syntheticInstances[member.name];
            expect(
              thunk,
              isNotNull,
              reason:
                  'Gate 6 lookup table missing entry for ${member.name}. '
                  'Add a constructor thunk to _syntheticInstances in '
                  'encode_round_trip_test.dart. See Plan 5.D PR 2 Task 10.',
            );

            final raw = thunk!();

            if (raw is Map) {
              final hasRequired = member.params.any((p) => p.required);
              if (hasRequired) {
                expect(
                  raw,
                  isNotEmpty,
                  reason: 'encoded Map must not be empty',
                );
              }
            } else if (raw is List) {
              expect(
                raw,
                isNotEmpty,
                reason: 'encoded List<Map> must not be empty',
              );
            }

            late Map<String, Object?> result;
            if (raw is Map<String, Object?>) {
              result = raw;
            } else if (raw is List &&
                raw.length == 1 &&
                raw.first is Map<String, Object?>) {
              result = raw.first as Map<String, Object?>;
            } else {
              fail(
                'encode()/toArgMap() must return Map<String, Object?> '
                'or single-element List<Map<String, Object?>>. '
                'Got: ${raw.runtimeType}',
              );
            }

            final allKeys = _collectAllKeys(result);
            for (final param in member.params.where((p) => p.required)) {
              final schemaKey = _camelToSnake(param.name);
              expect(
                allKeys,
                contains(schemaKey),
                reason:
                    'required attr "$schemaKey" '
                    '(camel: ${param.name}) must appear as a key somewhere '
                    'in the encoded payload (top-level or nested under a '
                    'discriminator block). Top-level keys observed: '
                    '${result.keys.toList()}; all keys recursively: '
                    '${allKeys.toList()}.',
              );
            }
            final tfArgLeaks = _findTfArgLeaks(result);
            expect(
              tfArgLeaks,
              isEmpty,
              reason:
                  'encoded values must be TfArg-unwrapped '
                  '(.toTfJson() should have been called). Found raw '
                  'TfArg instances at: $tfArgLeaks',
            );
          });
        }
      }
    }
  });
}

String _camelToSnake(String camel) {
  final buf = StringBuffer();
  for (var i = 0; i < camel.length; i++) {
    final ch = camel[i];
    if (i > 0 && ch == ch.toUpperCase() && ch != ch.toLowerCase()) {
      buf.write('_');
      buf.write(ch.toLowerCase());
    } else {
      buf.write(ch);
    }
  }
  return buf.toString();
}

Set<String> _collectAllKeys(Object? root) {
  final keys = <String>{};
  void walk(Object? node) {
    if (node is Map) {
      for (final entry in node.entries) {
        if (entry.key is String) keys.add(entry.key as String);
        walk(entry.value);
      }
    } else if (node is List) {
      for (final item in node) {
        walk(item);
      }
    }
  }

  walk(root);
  return keys;
}

List<String> _findTfArgLeaks(Object? root) {
  final leaks = <String>[];
  void walk(Object? node, String path) {
    if (node is TfArg) {
      leaks.add('$path (runtimeType=${node.runtimeType})');
      return;
    }
    if (node is Map) {
      for (final entry in node.entries) {
        walk(entry.value, '$path.${entry.key}');
      }
    } else if (node is List) {
      for (var i = 0; i < node.length; i++) {
        walk(node[i], '$path[$i]');
      }
    }
  }

  walk(root, r'$');
  return leaks;
}
