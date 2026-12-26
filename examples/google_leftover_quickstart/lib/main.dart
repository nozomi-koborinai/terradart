// GENERATED — dart tool/coverage_stack.dart --lane google
// ignore_for_file: unused_element

/// Coverage stack for leftover Google Cloud factories at the current pin.
/// Dummy constructor values; synth + terraform validate only.
/// Never apply.
library;

import 'package:terradart_google/terradart_google.dart';

final class GoogleLeftoverStack extends Stack {
  GoogleLeftoverStack()
    : super(
        providers: [
          const GoogleProvider(
            project: 'terradart-leftover',
            region: 'us-central1',
          ),
        ],
      ) {
    const leftover = 'leftover';
    const location = 'us-central1';

    add(
      GoogleAgentIdentityAuthProviderIamBinding(
        'agent_identity_auth_provider_iam_binding',
        authProvider: .literal(leftover),
        members: .literal([.user('leftover@example.com')]),
        role: .literal(leftover),
      ),
    );

    add(
      GoogleAgentIdentityAuthProviderIamMember(
        'agent_identity_auth_provider_iam_member',
        authProvider: .literal(leftover),
        member: .user('leftover@example.com'),
        role: .literal(leftover),
      ),
    );

    add(
      GoogleAgentIdentityAuthProviderIamPolicy(
        'agent_identity_auth_provider_iam_policy',
        authProvider: .literal(leftover),
        policyData: .literal('{"bindings":[]}'),
      ),
    );

    add(
      GoogleApihubAddon(
        'apihub_addon',
        addonId: .literal(leftover),
        location: .literal(location),
        config: .gatewayPluginAddonConfig(
          .new(
            gatewayPluginConfigs: [.new(pluginInstance: .literal(leftover))],
          ),
        ),
      ),
    );

    add(
      GoogleBackupDrAutoProtectionPolicy(
        'backup_dr_auto_protection_policy',
        autoProtectionPolicyId: .literal(leftover),
        location: .literal(location),
        backupPlanDetails: [
          BackupDrAutoProtectionPolicyBackupPlanDetails(
            backupPlan: .literal(leftover),
            resourceType: .literal(leftover),
          ),
        ],
        criteria: BackupDrAutoProtectionPolicyCriteria(
          matchingConditions: [
            .new(
              labelCondition: .new(
                key: .literal(leftover),
                values: .literal([leftover]),
              ),
            ),
          ],
        ),
      ),
    );

    add(
      GoogleBackupDrAutoProtectionPolicyBinding(
        'backup_dr_auto_protection_policy_binding',
        autoProtectionPolicyBindingId: .literal(leftover),
        autoProtectionPolicyId: .literal(leftover),
        location: .literal(location),
        scope: .literal(leftover),
      ),
    );

    add(
      GoogleBigtableMemoryLayer(
        'bigtable_memory_layer',
        cluster: .literal(leftover),
        instance: .literal(leftover),
      ),
    );

    add(
      GoogleCloudIdentityInboundOidcSsoProfile(
        'cloud_identity_inbound_oidc_sso_profile',
        idpConfig: CloudIdentityInboundOidcSsoProfileIdpConfig(
          issuerUri: .literal(leftover),
        ),
      ),
    );

    add(
      GoogleCloudIdentityInboundSamlSsoProfile(
        'cloud_identity_inbound_saml_sso_profile',
        idpConfig: CloudIdentityInboundSamlSsoProfileIdpConfig(
          entityId: .literal(leftover),
          singleSignOnServiceUri: .literal(leftover),
        ),
      ),
    );

    add(
      GoogleCloudIdentityPolicy(
        'cloud_identity_policy',
        customer: .literal(leftover),
        policyQuery: CloudIdentityPolicyQuery(orgUnit: .literal(leftover)),
        setting: CloudIdentityPolicySetting(
          type: .literal(leftover),
          valueJson: .literal(leftover),
        ),
      ),
    );

    add(
      GoogleCloudRunV2Instance(
        'cloud_run_v2_instance',
        location: .literal(location),
        name: .literal(leftover),
        containers: [CloudRunV2InstanceContainers(image: .literal(leftover))],
      ),
    );

    add(
      GoogleCloudRunV2InstanceIamBinding(
        'cloud_run_v2_instance_iam_binding',
        members: .literal([.user('leftover@example.com')]),
        instance: .literal(leftover),
        role: .literal(leftover),
      ),
    );

    add(
      GoogleCloudRunV2InstanceIamMember(
        'cloud_run_v2_instance_iam_member',
        member: .user('leftover@example.com'),
        instance: .literal(leftover),
        role: .literal(leftover),
      ),
    );

    add(
      GoogleCloudRunV2InstanceIamPolicy(
        'cloud_run_v2_instance_iam_policy',
        instance: .literal(leftover),
        policyData: .literal('{"bindings":[]}'),
      ),
    );

    add(
      GoogleDataLineageOpenLineageJob(
        'data_lineage_open_lineage_job',
        name: .literal(leftover),
        namespace: .literal(leftover),
      ),
    );

    add(
      GoogleDataflowConfigStoreSetting(
        'dataflow_config_store_setting',
        configStoreSettingId: .literal(leftover),
        location: .literal(location),
        parent: .literal(leftover),
        value: .stringValue(.literal(leftover)),
      ),
    );

    add(
      GoogleDataflowFlexTemplateJob(
        'dataflow_flex_template_job',
        containerSpecGcsPath: .literal(leftover),
        name: .literal(leftover),
      ),
    );

    add(GoogleDataformConfig('dataform_config', region: .literal(location)));

    add(
      GoogleDataformRepositoryReleaseConfig(
        'dataform_repository_release_config',
        gitCommitish: .literal(leftover),
        name: .literal(leftover),
      ),
    );

    add(
      GoogleDataformRepositoryWorkflowConfig(
        'dataform_repository_workflow_config',
        name: .literal(leftover),
        releaseConfig: .literal(leftover),
      ),
    );

    add(
      GoogleDesignCenterApplication(
        'design_center_application',
        applicationId: .literal(leftover),
        location: .literal(location),
        space: .literal(leftover),
        scope: DesignCenterApplicationScope(type: .regional),
        source: DesignCenterApplicationSource(
          applicationTemplateRevision: .literal(leftover),
        ),
      ),
    );

    add(
      GoogleDesignCenterSpace(
        'design_center_space',
        location: .literal(location),
        spaceId: .literal(leftover),
      ),
    );

    add(
      GoogleDesignCenterSpaceIamBinding(
        'design_center_space_iam_binding',
        members: .literal([.user('leftover@example.com')]),
        role: .literal(leftover),
        space: .literal(leftover),
      ),
    );

    add(
      GoogleDesignCenterSpaceIamMember(
        'design_center_space_iam_member',
        member: .user('leftover@example.com'),
        role: .literal(leftover),
        space: .literal(leftover),
      ),
    );

    add(
      GoogleDesignCenterSpaceIamPolicy(
        'design_center_space_iam_policy',
        policyData: .literal('{"bindings":[]}'),
        space: .literal(leftover),
      ),
    );

    add(
      GoogleDialogflowCompanionAgent(
        'dialogflow_companion_agent',
        companionAgentId: .literal(leftover),
        location: .literal(location),
      ),
    );

    add(
      GoogleDialogflowTool(
        'dialogflow_tool',
        location: .literal(location),
        toolKey: .literal(leftover),
        specification: .openApiSpec(.new(textSchema: .literal(leftover))),
      ),
    );

    add(
      GoogleDiscoveryEngineProjectProvision(
        'discovery_engine_project_provision',
      ),
    );

    add(
      GoogleDnsOutboundEndpoint(
        'dns_outbound_endpoint',
        location: .literal(location),
        name: .literal(leftover),
        network: .literal(leftover),
        subnetwork: .literal(leftover),
      ),
    );

    add(
      GoogleDocumentAiSchemaVersion(
        'document_ai_schema_version',
        displayName: .literal(leftover),
        location: .literal(location),
        schemaId: .literal(leftover),
        schema: DocumentAiSchemaVersionSchema(description: .literal(leftover)),
      ),
    );

    add(
      GoogleGeminiDataAnalyticsDataAgent(
        'gemini_data_analytics_data_agent',
        dataAgentId: .literal(leftover),
        location: .literal(location),
      ),
    );

    add(
      GoogleGeminiDataAnalyticsDataAgentIamBinding(
        'gemini_data_analytics_data_agent_iam_binding',
        dataAgent: .literal(leftover),
        members: .literal([.user('leftover@example.com')]),
        role: .literal(leftover),
      ),
    );

    add(
      GoogleGeminiDataAnalyticsDataAgentIamMember(
        'gemini_data_analytics_data_agent_iam_member',
        dataAgent: .literal(leftover),
        member: .user('leftover@example.com'),
        role: .literal(leftover),
      ),
    );

    add(
      GoogleGeminiDataAnalyticsDataAgentIamPolicy(
        'gemini_data_analytics_data_agent_iam_policy',
        dataAgent: .literal(leftover),
        policyData: .literal('{"bindings":[]}'),
      ),
    );

    add(
      GoogleManagedKafkaAclBinding(
        'managed_kafka_acl_binding',
        aclId: .literal(leftover),
        cluster: .literal(leftover),
        location: .literal(location),
        operation: .all,
        principal: .literal(leftover),
      ),
    );

    add(
      GoogleNetworkServicesServiceLbPolicies(
        'network_services_service_lb_policies',
        location: .literal(location),
        name: .literal(leftover),
      ),
    );

    add(
      GoogleOracleDatabaseOdbDnsZone(
        'oracle_database_odb_dns_zone',
        domain: .literal(leftover),
        location: .literal(location),
        odbDnsZoneId: .literal(leftover),
        odbnetwork: .literal(leftover),
      ),
    );

    add(
      GoogleRedisClusterTokenAuthUser(
        'redis_cluster_token_auth_user',
        cluster: .literal(leftover),
        userId: .literal(leftover),
      ),
    );

    add(
      GoogleResourceManagerBoundary(
        'resource_manager_boundary',
        boundaryId: .literal(leftover),
        parent: .literal(leftover),
      ),
    );

    add(
      GoogleResourceManagerBoundaryConfig(
        'resource_manager_boundary_config',
        parent: .literal(leftover),
        tagKey: .literal(leftover),
      ),
    );

    add(
      GoogleResourceManagerCapabilityConfig(
        'resource_manager_capability_config',
        capabilityConfigId: .literal(leftover),
        parent: .literal('projects/123456789012'),
        types: .literal([.appManagement]),
      ),
    );

    add(
      GoogleSaasRuntimeRelease(
        'saas_runtime_release',
        location: .literal(location),
        releaseId: .literal(leftover),
        unitKind: .literal(leftover),
      ),
    );

    add(
      GoogleSaasRuntimeRolloutKind(
        'saas_runtime_rollout_kind',
        location: .literal(location),
        rolloutKindId: .literal(leftover),
        unitKind: .literal(leftover),
      ),
    );

    add(
      GoogleSaasRuntimeSaas(
        'saas_runtime_saas',
        location: .literal(location),
        saasId: .literal(leftover),
      ),
    );

    add(
      GoogleSaasRuntimeTenant(
        'saas_runtime_tenant',
        location: .literal(location),
        saas: .literal(leftover),
        tenantId: .literal(leftover),
      ),
    );

    add(
      GoogleSaasRuntimeUnit(
        'saas_runtime_unit',
        location: .literal(location),
        unitId: .literal(leftover),
      ),
    );

    add(
      GoogleSaasRuntimeUnitKind(
        'saas_runtime_unit_kind',
        location: .literal(location),
        saas: .literal(leftover),
        unitKindId: .literal(leftover),
      ),
    );

    add(
      GoogleSaasRuntimeUnitOperation(
        'saas_runtime_unit_operation',
        location: .literal(location),
        unit: .literal(leftover),
        unitOperationId: .literal(leftover),
      ),
    );

    add(
      GoogleSecretManagerRegionalSecretManagedRotation(
        'secret_manager_regional_secret_managed_rotation',
        location: .literal(location),
        secretId: .literal(leftover),
        cloudSqlSingleUserCredentials:
            SecretManagerRegionalSecretManagedRotationCloudSqlSingleUserCredentials(
              instanceId: .literal(leftover),
              username: .literal(leftover),
            ),
      ),
    );

    add(
      GoogleVertexAiCustomJob(
        'vertex_ai_custom_job',
        displayName: .literal(leftover),
        region: .literal(location),
        jobSpec: VertexAiCustomJobSpec(
          workerPoolSpecs: [.new(replicaCount: .literal(200))],
        ),
      ),
    );

    add(
      GoogleVertexAiEvaluationItem(
        'vertex_ai_evaluation_item',
        displayName: .literal(leftover),
        evaluationItemType: .request,
        source: .evaluationRequest(
          .new(candidateResponses: [.new(candidate: .literal(leftover))]),
        ),
        region: .literal(location),
      ),
    );

    add(
      GoogleVertexAiOnlineEvaluator(
        'vertex_ai_online_evaluator',
        agentResource: .literal(leftover),
        cloudObservability: VertexAiOnlineEvaluatorCloudObservability(
          openTelemetry: .new(semconvVersion: .literal(leftover)),
        ),
        config: VertexAiOnlineEvaluatorConfig(
          maxEvaluatedSamplesPerRun: .literal(leftover),
        ),
        metricSources: [
          VertexAiOnlineEvaluatorMetricSources(metric: .literal('{}')),
        ],
      ),
    );

    add(GoogleVertexAiPipelineJob('vertex_ai_pipeline_job'));

    add(
      GoogleVertexAiRagFile(
        'vertex_ai_rag_file',
        ragCorpus: .literal(leftover),
        region: .literal(location),
        source: .gcsSource(.new(uris: .literal([leftover]))),
      ),
    );

    add(
      GoogleVertexAiSemanticGovernancePolicy(
        'vertex_ai_semantic_governance_policy',
        agent: .literal(leftover),
        naturalLanguageConstraint: .literal(leftover),
        semanticGovernancePolicyId: .literal(leftover),
      ),
    );

    add(
      GoogleVertexAiTrainingPipeline(
        'vertex_ai_training_pipeline',
        displayName: .literal(leftover),
        modelId: .literal(leftover),
        trainingTaskDefinition: .literal(leftover),
        trainingTaskInputs: .literal('{}'),
      ),
    );
  }
}
