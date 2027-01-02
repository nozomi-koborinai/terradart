// GENERATED FILE - DO NOT EDIT
// Regenerate with `terradart wrap --migrate-manifest <this file>` (lanes: tool/providers.yaml).
// The imported decoder library describes the payload format.
import '../migrate_manifest_decoder.dart';

/// The migration manifest of `terradart_google_beta`: one [MigrateEntry] per curated factory.
final MigrateManifest googleBetaMigrateManifest = lazyMigrateManifest(r'''
migrate-manifest 1 terradart_google_beta
resource google_active_directory_peering GoogleActiveDirectoryPeering active_directory
  reference authorized_network GoogleComputeNetwork id required
  scalar deletion_policy String
  reference domain_resource GoogleActiveDirectoryDomain name required
  scalar labels Map<String, String>
  scalar peering_id String required
  scalar project String
  scalar status String
  scalar status_message String
  get name
  get id
  get effective_labels Map<String, String>
  get terraform_labels Map<String, String>
  get authorized_network
  get deletion_policy
  get domain_resource
  get labels Map<String, String>
  get peering_id
  get project
  get status
  get status_message
resource google_api_gateway_api GoogleApiGatewayApi api_gateway
  scalar api_id String required
  scalar deletion_policy String
  scalar display_name String
  scalar labels Map<String, String>
  scalar managed_service String
  scalar project String
  get name
  get id
  get create_time
  get effective_labels Map<String, String>
  get terraform_labels Map<String, String>
  get api_id
  get deletion_policy
  get display_name
  get labels Map<String, String>
  get managed_service
  get project
resource google_api_gateway_api_config GoogleApiGatewayApiConfig api_gateway
  reference api GoogleApiGatewayApi api_id required
  scalar api_config_id String
  scalar api_config_id_prefix String
  scalar deletion_policy String
  scalar display_name String
  scalar labels Map<String, String>
  scalar project String
  helper gateway_config ApiGatewayApiConfigGatewayConfig
  sealed =spec required merged
    openapi_documents ApiGatewayApiConfigSpecOpenapiDocuments
    grpc_services ApiGatewayApiConfigSpecGrpcServices
  helper managed_service_configs ApiGatewayApiConfigManagedServiceConfigs repeated
  get name
  get id
  get effective_labels Map<String, String>
  get service_config_id
  get terraform_labels Map<String, String>
  get api
  get api_config_id
  get api_config_id_prefix
  get deletion_policy
  get display_name
  get labels Map<String, String>
  get project
resource google_api_gateway_api_config_iam_binding GoogleApiGatewayApiConfigIamBinding api_gateway
  scalar api String defaultsFrom=apiConfig
  reference api_config GoogleApiGatewayApiConfig name required
  principal members IamPrincipal required repeated bare
  scalar project String defaultsFrom=apiConfig
  scalar role String required
  helper condition ApiGatewayApiConfigIamBindingCondition
  get id
  get etag
  get api
  get api_config
  get members List<String>
  get project
  get role
resource google_api_gateway_api_config_iam_member GoogleApiGatewayApiConfigIamMember api_gateway
  scalar api String defaultsFrom=apiConfig
  reference api_config GoogleApiGatewayApiConfig name required
  principal member IamPrincipal required
  scalar project String defaultsFrom=apiConfig
  scalar role String required
  helper condition ApiGatewayApiConfigIamMemberCondition
  get id
  get etag
  get api
  get api_config
  get member
  get project
  get role
resource google_api_gateway_api_config_iam_policy GoogleApiGatewayApiConfigIamPolicy api_gateway
  scalar api String defaultsFrom=apiConfig
  reference api_config GoogleApiGatewayApiConfig name required
  scalar policy_data String required
  scalar project String defaultsFrom=apiConfig
  get id
  get etag
  get api
  get api_config
  get policy_data
  get project
resource google_api_gateway_api_iam_binding GoogleApiGatewayApiIamBinding api_gateway
  reference api GoogleApiGatewayApi name required
  principal members IamPrincipal required repeated bare
  scalar project String defaultsFrom=api
  scalar role String required
  helper condition ApiGatewayApiIamBindingCondition
  get id
  get etag
  get api
  get members List<String>
  get project
  get role
resource google_api_gateway_api_iam_member GoogleApiGatewayApiIamMember api_gateway
  reference api GoogleApiGatewayApi name required
  principal member IamPrincipal required
  scalar project String defaultsFrom=api
  scalar role String required
  helper condition ApiGatewayApiIamMemberCondition
  get id
  get etag
  get api
  get member
  get project
  get role
resource google_api_gateway_api_iam_policy GoogleApiGatewayApiIamPolicy api_gateway
  reference api GoogleApiGatewayApi name required
  scalar policy_data String required
  scalar project String defaultsFrom=api
  get id
  get etag
  get api
  get policy_data
  get project
resource google_api_gateway_gateway GoogleApiGatewayGateway api_gateway
  reference api_config GoogleApiGatewayApiConfig id required
  scalar deletion_policy String
  scalar display_name String
  scalar gateway_id String required
  scalar labels Map<String, String>
  scalar project String
  scalar region String
  get name
  get id
  get default_hostname
  get effective_labels Map<String, String>
  get terraform_labels Map<String, String>
  get api_config
  get deletion_policy
  get display_name
  get gateway_id
  get labels Map<String, String>
  get project
  get region
resource google_api_gateway_gateway_iam_binding GoogleApiGatewayGatewayIamBinding api_gateway
  reference gateway GoogleApiGatewayGateway name required
  principal members IamPrincipal required repeated bare
  scalar project String defaultsFrom=gateway
  scalar region String defaultsFrom=gateway
  scalar role String required
  helper condition ApiGatewayGatewayIamBindingCondition
  get id
  get etag
  get gateway
  get members List<String>
  get project
  get region
  get role
resource google_api_gateway_gateway_iam_member GoogleApiGatewayGatewayIamMember api_gateway
  reference gateway GoogleApiGatewayGateway name required
  principal member IamPrincipal required
  scalar project String defaultsFrom=gateway
  scalar region String defaultsFrom=gateway
  scalar role String required
  helper condition ApiGatewayGatewayIamMemberCondition
  get id
  get etag
  get gateway
  get member
  get project
  get region
  get role
resource google_api_gateway_gateway_iam_policy GoogleApiGatewayGatewayIamPolicy api_gateway
  reference gateway GoogleApiGatewayGateway name required
  scalar policy_data String required
  scalar project String defaultsFrom=gateway
  scalar region String defaultsFrom=gateway
  get id
  get etag
  get gateway
  get policy_data
  get project
  get region
resource google_artifact_registry_vpcsc_config GoogleArtifactRegistryVpcscConfig artifact_registry
  scalar location String
  scalar project String
  enumValue vpcsc_policy ArtifactRegistryVpcscConfigVpcscPolicy
  get name
  get id
  get location
  get project
  get vpcsc_policy
resource google_bigquery_analytics_hub_data_exchange_subscription GoogleBigqueryAnalyticsHubDataExchangeSubscription bigquery
  reference data_exchange_id GoogleBigqueryAnalyticsHubDataExchange data_exchange_id required
  scalar data_exchange_location String required
  scalar data_exchange_project String required
  scalar deletion_policy String
  scalar location String required
  scalar project String
  enumValue refresh_policy BigqueryAnalyticsHubDataExchangeSubscriptionRefreshPolicy
  scalar subscriber_contact String
  scalar subscription_id String required
  helper destination_dataset BigqueryAnalyticsHubDataExchangeSubscriptionDestinationDataset
  get name
  get id
  get creation_time
  get data_exchange
  get last_modify_time
  get linked_dataset_map List<Map<String, Object?>>
  get linked_resources List<Map<String, Object?>>
  get log_linked_dataset_query_user_email bool
  get organization_display_name
  get organization_id
  get resource_type
  get state
  get data_exchange_id
  get data_exchange_location
  get data_exchange_project
  get deletion_policy
  get location
  get project
  get refresh_policy
  get subscriber_contact
  get subscription_id
resource google_ces_evaluation GoogleCesEvaluation ces
  reference app GoogleCesApp app_id required
  scalar deletion_policy String
  scalar description String
  scalar display_name String required
  scalar evaluation_id String required
  scalar location String defaultsFrom=app
  scalar project String defaultsFrom=app
  scalar tags List<String>
  helper golden CesEvaluationGolden
  helper scenario CesEvaluationScenario
  get name
  get id
  get create_time
  get created_by
  get etag
  get evaluation_datasets List<String>
  get evaluation_runs List<String>
  get invalid bool
  get last_updated_by
  get update_time
  get app
  get deletion_policy
  get description
  get display_name
  get evaluation_id
  get location
  get project
  get tags List<String>
resource google_ces_security_settings GoogleCesSecuritySettings ces
  scalar location String required
  scalar project String
  helper endpoint_control_policy CesSecuritySettingsEndpointControlPolicy
  get name
  get id
  get create_time
  get etag
  get update_time
  get location
  get project
resource google_chronicle_soar_domain GoogleChronicleSoarDomain chronicle
  scalar deletion_policy String
  scalar display_name String required
  scalar environments_json String required
  scalar instance String required
  scalar location String required
  scalar project String
  get name
  get id
  get soar_domain_id
  get deletion_policy
  get display_name
  get environments_json
  get instance
  get location
  get project
resource google_compute_backend_bucket_iam_binding GoogleComputeBackendBucketIamBinding compute
  principal members IamPrincipal required repeated bare
  reference name=backendBucket GoogleComputeBackendBucket name required
  scalar project String defaultsFrom=backendBucket
  scalar role String required
  helper condition ComputeBackendBucketIamBindingCondition
  get name
  get id
  get etag
  get members List<String>
  get project
  get role
resource google_compute_backend_bucket_iam_member GoogleComputeBackendBucketIamMember compute
  principal member IamPrincipal required
  reference name=backendBucket GoogleComputeBackendBucket name required
  scalar project String defaultsFrom=backendBucket
  scalar role String required
  helper condition ComputeBackendBucketIamMemberCondition
  get name
  get id
  get etag
  get member
  get project
  get role
resource google_compute_backend_bucket_iam_policy GoogleComputeBackendBucketIamPolicy compute
  reference name=backendBucket GoogleComputeBackendBucket name required
  scalar policy_data String required
  scalar project String defaultsFrom=backendBucket
  get name
  get id
  get etag
  get policy_data
  get project
resource google_compute_backend_service_iam_binding GoogleComputeBackendServiceIamBinding compute
  principal members IamPrincipal required repeated bare
  reference name=backendService GoogleComputeBackendService name required
  scalar project String defaultsFrom=backendService
  scalar role String required
  helper condition ComputeBackendServiceIamBindingCondition
  get name
  get id
  get etag
  get members List<String>
  get project
  get role
resource google_compute_backend_service_iam_member GoogleComputeBackendServiceIamMember compute
  principal member IamPrincipal required
  reference name=backendService GoogleComputeBackendService name required
  scalar project String defaultsFrom=backendService
  scalar role String required
  helper condition ComputeBackendServiceIamMemberCondition
  get name
  get id
  get etag
  get member
  get project
  get role
resource google_compute_backend_service_iam_policy GoogleComputeBackendServiceIamPolicy compute
  reference name=backendService GoogleComputeBackendService name required
  scalar policy_data String required
  scalar project String defaultsFrom=backendService
  get name
  get id
  get etag
  get policy_data
  get project
resource google_compute_future_reservation GoogleComputeFutureReservation compute
  scalar auto_created_reservations_delete_time String
  scalar auto_delete_auto_created_reservations bool
  scalar deletion_policy String
  enumValue deployment_type ComputeFutureReservationDeploymentType
  scalar description String
  scalar name String required
  scalar name_prefix String
  enumValue planning_status ComputeFutureReservationPlanningStatus
  scalar project String
  enumValue reservation_mode ComputeFutureReservationMode
  scalar reservation_name String
  enumValue scheduling_type ComputeFutureReservationSchedulingType
  scalar specific_reservation_required bool
  scalar zone String
  helper aggregate_reservation ComputeFutureReservationAggregateReservation
  helper auto_created_reservations_duration ComputeFutureReservationAutoCreatedReservationsDuration
  helper commitment_info ComputeFutureReservationCommitmentInfo
  helper params ComputeFutureReservationParams
  helper share_settings ComputeFutureReservationShareSettings
  helper specific_sku_properties ComputeFutureReservationSpecificSkuProperties
  helper time_window ComputeFutureReservationTimeWindow required
  get name
  get id
  get creation_timestamp
  get self_link
  get self_link_with_id
  get status List<Map<String, Object?>>
  get auto_created_reservations_delete_time
  get auto_delete_auto_created_reservations bool
  get deletion_policy
  get deployment_type
  get description
  get name_prefix
  get planning_status
  get project
  get reservation_mode
  get reservation_name
  get scheduling_type
  get specific_reservation_required bool
  get zone
resource google_compute_instance_from_machine_image GoogleComputeInstanceFromMachineImage compute
  scalar allow_stopping_for_update bool
  scalar can_ip_forward bool
  scalar deletion_policy String
  scalar deletion_protection bool
  scalar description String
  enumValue desired_status ComputeInstanceFromMachineImageDesiredStatus
  scalar enable_display bool
  scalar erase_windows_vss_signature bool
  scalar hostname String
  enumValue key_revocation_action_type ComputeInstanceFromMachineImageKeyRevocationActionType
  scalar labels Map<String, String>
  scalar machine_type String
  scalar metadata Map<String, String>
  scalar metadata_startup_script String
  scalar min_cpu_platform String
  scalar name String required
  scalar partner_metadata Map<String, String>
  scalar project String
  reference resource_policies GoogleComputeResourcePolicy self_link repeated bare
  reference source_machine_image GoogleComputeMachineImage self_link required
  scalar tags List<String>
  scalar zone String
  helper advanced_machine_features ComputeInstanceFromMachineImageAdvancedMachineFeatures
  helper confidential_instance_config ComputeInstanceFromMachineImageConfidentialInstanceConfig
  helper guest_accelerator ComputeInstanceFromMachineImageGuestAccelerator repeated
  helper instance_encryption_key ComputeInstanceFromMachineImageInstanceEncryptionKey
  helper network_interface ComputeInstanceFromMachineImageNetworkInterface repeated
  helper network_performance_config ComputeInstanceFromMachineImageNetworkPerformanceConfig
  helper params ComputeInstanceFromMachineImageParams
  helper reservation_affinity ComputeInstanceFromMachineImageReservationAffinity
  helper scheduling ComputeInstanceFromMachineImageScheduling
  helper service_account ComputeInstanceFromMachineImageServiceAccount
  helper shielded_instance_config ComputeInstanceFromMachineImageShieldedInstanceConfig
  helper source_machine_image_encryption_key ComputeInstanceFromMachineImageSourceMachineImageEncryptionKey
  helper workload_identity_config ComputeInstanceFromMachineImageWorkloadIdentityConfig
  get name
  get id
  get attached_disk List<Map<String, Object?>>
  get boot_disk List<Map<String, Object?>>
  get cpu_platform
  get creation_timestamp
  get current_status
  get effective_labels Map<String, String>
  get instance_id
  get label_fingerprint
  get metadata_fingerprint
  get scratch_disk List<Map<String, Object?>>
  get self_link
  get tags_fingerprint
  get terraform_labels Map<String, String>
  get allow_stopping_for_update bool
  get can_ip_forward bool
  get deletion_policy
  get deletion_protection bool
  get description
  get desired_status
  get enable_display bool
  get erase_windows_vss_signature bool
  get hostname
  get key_revocation_action_type
  get labels Map<String, String>
  get machine_type
  get metadata Map<String, String>
  get metadata_startup_script
  get min_cpu_platform
  get partner_metadata Map<String, String>
  get project
  get resource_policies List<String>
  get source_machine_image
  get tags List<String>
  get zone
  sensitive source_machine_image_encryption_key.raw_key
  sensitive source_machine_image_encryption_key.rsa_encrypted_key
resource google_compute_machine_image GoogleComputeMachineImage compute
  scalar deletion_policy String
  scalar description String
  scalar guest_flush bool
  scalar name String required
  scalar project String
  reference source_instance GoogleComputeInstance self_link required
  helper machine_image_encryption_key ComputeMachineImageEncryptionKey
  helper params ComputeMachineImageParams
  get name
  get id
  get self_link
  get storage_locations List<String>
  get deletion_policy
  get description
  get guest_flush bool
  get project
  get source_instance
  sensitive machine_image_encryption_key.raw_key
resource google_compute_machine_image_iam_binding GoogleComputeMachineImageIamBinding compute
  reference machine_image GoogleComputeMachineImage name required
  principal members IamPrincipal required repeated bare
  scalar project String defaultsFrom=machineImage
  scalar role String required
  helper condition ComputeMachineImageIamBindingCondition
  get id
  get etag
  get machine_image
  get members List<String>
  get project
  get role
resource google_compute_machine_image_iam_member GoogleComputeMachineImageIamMember compute
  reference machine_image GoogleComputeMachineImage name required
  principal member IamPrincipal required
  scalar project String defaultsFrom=machineImage
  scalar role String required
  helper condition ComputeMachineImageIamMemberCondition
  get id
  get etag
  get machine_image
  get member
  get project
  get role
resource google_compute_machine_image_iam_policy GoogleComputeMachineImageIamPolicy compute
  reference machine_image GoogleComputeMachineImage name required
  scalar policy_data String required
  scalar project String defaultsFrom=machineImage
  get id
  get etag
  get machine_image
  get policy_data
  get project
resource google_compute_network_firewall_policy_packet_mirroring_rule GoogleComputeNetworkFirewallPolicyPacketMirroringRule compute
  scalar action String required
  scalar deletion_policy String
  scalar description String
  enumValue direction ComputeNetworkFirewallPolicyPacketMirroringRuleDirection required
  scalar disabled bool
  reference firewall_policy GoogleComputeNetworkFirewallPolicy name required
  scalar priority num required
  scalar project String
  scalar rule_name String
  scalar security_profile_group String
  scalar tls_inspect bool
  helper match ComputeNetworkFirewallPolicyPacketMirroringRuleMatch required
  helper target_secure_tags ComputeNetworkFirewallPolicyPacketMirroringRuleTargetSecureTags repeated
  get kind=kindAttr
  get id
  get creation_timestamp
  get rule_tuple_count num
  get action
  get deletion_policy
  get description
  get direction
  get disabled bool
  get firewall_policy
  get priority num
  get project
  get rule_name
  get security_profile_group
  get tls_inspect bool
resource google_compute_region_backend_bucket GoogleComputeRegionBackendBucket compute
  reference bucket_name GoogleStorageBucket name required
  scalar deletion_policy String
  scalar description String
  enumValue load_balancing_scheme ComputeRegionBackendBucketLoadBalancingScheme
  scalar name String required
  scalar project String
  scalar region String required
  get name
  get id
  get creation_timestamp
  get self_link
  get bucket_name
  get deletion_policy
  get description
  get load_balancing_scheme
  get project
  get region
resource google_compute_region_backend_bucket_iam_binding GoogleComputeRegionBackendBucketIamBinding compute
  principal members IamPrincipal required repeated bare
  reference name=backendBucket GoogleComputeRegionBackendBucket name required
  scalar project String defaultsFrom=backendBucket
  scalar region String defaultsFrom=backendBucket
  scalar role String required
  helper condition ComputeRegionBackendBucketIamBindingCondition
  get name
  get id
  get etag
  get members List<String>
  get project
  get region
  get role
resource google_compute_region_backend_bucket_iam_member GoogleComputeRegionBackendBucketIamMember compute
  principal member IamPrincipal required
  reference name=backendBucket GoogleComputeRegionBackendBucket name required
  scalar project String defaultsFrom=backendBucket
  scalar region String defaultsFrom=backendBucket
  scalar role String required
  helper condition ComputeRegionBackendBucketIamMemberCondition
  get name
  get id
  get etag
  get member
  get project
  get region
  get role
resource google_compute_region_backend_bucket_iam_policy GoogleComputeRegionBackendBucketIamPolicy compute
  reference name=backendBucket GoogleComputeRegionBackendBucket name required
  scalar policy_data String required
  scalar project String defaultsFrom=backendBucket
  scalar region String defaultsFrom=backendBucket
  get name
  get id
  get etag
  get policy_data
  get project
  get region
resource google_compute_region_backend_service_iam_binding GoogleComputeRegionBackendServiceIamBinding compute
  principal members IamPrincipal required repeated bare
  reference name=backendService GoogleComputeRegionBackendService name required
  scalar project String defaultsFrom=backendService
  scalar region String defaultsFrom=backendService
  scalar role String required
  helper condition ComputeRegionBackendServiceIamBindingCondition
  get name
  get id
  get etag
  get members List<String>
  get project
  get region
  get role
resource google_compute_region_backend_service_iam_member GoogleComputeRegionBackendServiceIamMember compute
  principal member IamPrincipal required
  reference name=backendService GoogleComputeRegionBackendService name required
  scalar project String defaultsFrom=backendService
  scalar region String defaultsFrom=backendService
  scalar role String required
  helper condition ComputeRegionBackendServiceIamMemberCondition
  get name
  get id
  get etag
  get member
  get project
  get region
  get role
resource google_compute_region_backend_service_iam_policy GoogleComputeRegionBackendServiceIamPolicy compute
  reference name=backendService GoogleComputeRegionBackendService name required
  scalar policy_data String required
  scalar project String defaultsFrom=backendService
  scalar region String defaultsFrom=backendService
  get name
  get id
  get etag
  get policy_data
  get project
  get region
resource google_compute_region_network_policy GoogleComputeRegionNetworkPolicy compute
  scalar deletion_policy String
  scalar description String
  scalar name String required
  scalar project String
  scalar region String
  get name
  get id
  get associations List<Map<String, Object?>>
  get creation_timestamp
  get region_network_policy_id
  get rule_tuple_count num
  get self_link
  get self_link_with_id
  get deletion_policy
  get description
  get project
  get region
resource google_compute_region_network_policy_traffic_classification_rule GoogleComputeRegionNetworkPolicyTrafficClassificationRule compute
  scalar deletion_policy String
  scalar description String
  scalar disabled bool
  reference network_policy GoogleComputeRegionNetworkPolicy name required
  scalar priority num required
  scalar project String
  scalar region String
  scalar rule_name String
  sealed =target merged
    target_service_accounts ComputeRegionNetworkPolicyTrafficClassificationRuleTargetServiceAccounts
    target_secure_tags ComputeRegionNetworkPolicyTrafficClassificationRuleTargetSecureTagsChoice
  helper action ComputeRegionNetworkPolicyTrafficClassificationRuleAction
  helper match ComputeRegionNetworkPolicyTrafficClassificationRuleMatch required
  get kind=kindAttr
  get id
  get creation_timestamp
  get rule_tuple_count num
  get deletion_policy
  get description
  get disabled bool
  get network_policy
  get priority num
  get project
  get region
  get rule_name
  get target_service_accounts List<String>
resource google_dataplex_data_asset GoogleDataplexDataAsset dataplex
  scalar data_asset_id String required
  reference data_product_id GoogleDataplexDataProduct data_product_id required
  scalar deletion_policy String
  scalar labels Map<String, String>
  scalar location String required
  scalar project String
  scalar resource String required
  helper access_group_configs DataplexDataAssetAccessGroupConfigs repeated
  get id
  get effective_labels Map<String, String>
  get terraform_labels Map<String, String>
  get uid
  get data_asset_id
  get data_product_id
  get deletion_policy
  get labels Map<String, String>
  get location
  get project
  get resource
resource google_firebase_ai_logic_config GoogleFirebaseAiLogicConfig firebase
  scalar deletion_policy String
  scalar location String
  scalar project String
  helper generative_language_config FirebaseAiLogicConfigGenerativeLanguageConfig
  helper telemetry_config FirebaseAiLogicConfigTelemetryConfig
  helper traffic_filter FirebaseAiLogicConfigTrafficFilter
  get name
  get id
  get deletion_policy
  get location
  get project
  sensitive generative_language_config.api_key
  sensitive generative_language_config.api_key_wo
resource google_firebase_ai_logic_prompt_template GoogleFirebaseAiLogicPromptTemplate firebase
  scalar deletion_policy String
  scalar display_name String
  scalar location String required
  scalar project String
  scalar regional_propagation_disabled bool
  scalar template_id String required
  scalar template_string String required
  get name
  get id
  get create_time
  get locked bool
  get model
  get state_change_time
  get update_time
  get deletion_policy
  get display_name
  get location
  get project
  get regional_propagation_disabled bool
  get template_id
  get template_string
resource google_firebase_ai_logic_prompt_template_lock GoogleFirebaseAiLogicPromptTemplateLock firebase
  scalar deletion_policy String
  scalar location String required
  scalar project String
  scalar regional_propagation_disabled bool
  reference template_id GoogleFirebaseAiLogicPromptTemplate template_id required
  get name
  get id
  get locked bool
  get deletion_policy
  get location
  get project
  get regional_propagation_disabled bool
  get template_id
resource google_firebase_android_app GoogleFirebaseAndroidApp firebase
  scalar api_key_id String
  scalar deletion_policy String
  scalar display_name String required
  scalar package_name String required
  scalar project String
  scalar sha1_hashes List<String>
  scalar sha256_hashes List<String>
  get name
  get id
  get app_id
  get etag
  get api_key_id
  get deletion_policy
  get display_name
  get package_name
  get project
  get sha1_hashes List<String>
  get sha256_hashes List<String>
resource google_firebase_apple_app GoogleFirebaseAppleApp firebase
  scalar api_key_id String
  scalar app_store_id String
  scalar bundle_id String required
  scalar deletion_policy String
  scalar display_name String required
  scalar project String
  scalar team_id String
  get name
  get id
  get app_id
  get api_key_id
  get app_store_id
  get bundle_id
  get deletion_policy
  get display_name
  get project
  get team_id
resource google_firebase_database_instance GoogleFirebaseDatabaseInstance firebase
  scalar deletion_policy String
  enumValue desired_state FirebaseDatabaseInstanceDesiredState
  scalar instance_id String required
  scalar project String
  scalar region String required
  enumValue type FirebaseDatabaseInstanceType
  get name
  get id
  get database_url
  get state
  get deletion_policy
  get desired_state
  get instance_id
  get project
  get region
  get type
resource google_firebase_extensions_instance GoogleFirebaseExtensionsInstance firebase
  scalar deletion_policy String
  scalar instance_id String required
  scalar project String
  helper config FirebaseExtensionsInstanceConfig required
  get name
  get id
  get create_time
  get error_status List<Map<String, Object?>>
  get etag
  get last_operation_name
  get last_operation_type
  get runtime_data List<Map<String, Object?>>
  get service_account_email
  get state
  get update_time
  get deletion_policy
  get instance_id
  get project
resource google_firebase_hosting_channel GoogleFirebaseHostingChannel firebase
  scalar channel_id String required
  scalar deletion_policy String
  sealed =expiration merged
    expire_time FirebaseHostingChannelExpirationExpireTime
    ttl FirebaseHostingChannelExpirationTtl
  scalar labels Map<String, String>
  scalar retained_release_count num
  reference site_id GoogleFirebaseHostingSite site_id required
  get name
  get id
  get effective_labels Map<String, String>
  get terraform_labels Map<String, String>
  get channel_id
  get deletion_policy
  get expire_time
  get labels Map<String, String>
  get retained_release_count num
  get site_id
  get ttl
resource google_firebase_hosting_custom_domain GoogleFirebaseHostingCustomDomain firebase
  enumValue cert_preference FirebaseHostingCustomDomainCertPreference
  scalar custom_domain String required
  scalar deletion_policy String
  scalar project String
  scalar redirect_target String
  reference site_id GoogleFirebaseHostingSite site_id required
  scalar wait_dns_verification bool
  get name
  get id
  get cert List<Map<String, Object?>>
  get create_time
  get delete_time
  get etag
  get expire_time
  get host_state
  get issues List<Map<String, Object?>>
  get ownership_state
  get reconciling bool
  get required_dns_updates List<Map<String, Object?>>
  get update_time
  get cert_preference
  get custom_domain
  get deletion_policy
  get project
  get redirect_target
  get site_id
  get wait_dns_verification bool
resource google_firebase_hosting_release GoogleFirebaseHostingRelease firebase
  reference channel_id GoogleFirebaseHostingChannel channel_id
  scalar message String
  reference site_id GoogleFirebaseHostingSite site_id required
  enumValue type FirebaseHostingReleaseType
  reference version_name GoogleFirebaseHostingVersion name
  get name
  get id
  get release_id
  get channel_id
  get message
  get site_id
  get type
  get version_name
resource google_firebase_hosting_site GoogleFirebaseHostingSite firebase
  reference app_id GoogleFirebaseWebApp app_id
  scalar deletion_policy String
  scalar project String
  scalar site_id String
  get name
  get id
  get default_url
  get type
  get app_id
  get deletion_policy
  get project
  get site_id
resource google_firebase_hosting_version GoogleFirebaseHostingVersion firebase
  reference site_id GoogleFirebaseHostingSite site_id required
  helper config FirebaseHostingVersionConfig
  get name
  get id
  get version_id
  get site_id
resource google_firebase_project GoogleFirebaseProject firebase
  scalar project String
  get id
  get display_name
  get project_number
  get project
resource google_firebase_storage_bucket GoogleFirebaseStorageBucket firebase
  reference bucket_id GoogleStorageBucket name
  scalar deletion_policy String
  scalar project String
  get name
  get id
  get bucket_id
  get deletion_policy
  get project
resource google_firebase_storage_default_bucket GoogleFirebaseStorageDefaultBucket firebase
  scalar deletion_policy String
  scalar location String required
  scalar project String
  get name
  get id
  get bucket List<Map<String, Object?>>
  get deletion_policy
  get location
  get project
resource google_firebase_web_app GoogleFirebaseWebApp firebase
  scalar api_key_id String
  scalar deletion_policy String
  scalar display_name String required
  scalar project String
  get name
  get id
  get app_id
  get app_urls List<String>
  get api_key_id
  get deletion_policy
  get display_name
  get project
resource google_folder_service_identity GoogleFolderServiceIdentity folder principal
  scalar service String required
  scalar folder String required
  get id
  get email
  get member
  get folder
  get service
resource google_gke_hub_membership_rbac_role_binding GoogleGkeHubMembershipRbacRoleBinding container
  scalar deletion_policy String
  scalar location String required
  reference membership_id GoogleGkeHubMembership membership_id required
  scalar membership_rbac_role_binding_id String required
  scalar project String
  scalar user String required
  helper role GkeHubMembershipRbacRoleBindingRole required
  get name
  get id
  get create_time
  get delete_time
  get state List<Map<String, Object?>>
  get uid
  get update_time
  get deletion_policy
  get location
  get membership_id
  get membership_rbac_role_binding_id
  get project
  get user
resource google_kms_folder_kaj_policy_config GoogleKmsFolderKajPolicyConfig kms
  scalar folder String required
  helper default_key_access_justification_policy KmsFolderKajPolicyConfigDefaultKeyAccessJustificationPolicy
  get id
  get folder
resource google_kms_organization_kaj_policy_config GoogleKmsOrganizationKajPolicyConfig kms
  scalar organization String required
  helper default_key_access_justification_policy KmsOrganizationKajPolicyConfigDefaultKeyAccessJustificationPolicy
  get id
  get organization
resource google_kms_project_kaj_policy_config GoogleKmsProjectKajPolicyConfig kms
  scalar project String
  helper default_key_access_justification_policy KmsProjectKajPolicyConfigDefaultKeyAccessJustificationPolicy
  get id
  get project
resource google_network_security_authorization_policy GoogleNetworkSecurityAuthorizationPolicy network
  enumValue action NetworkSecurityAuthorizationPolicyAction required
  scalar deletion_policy String
  scalar description String
  scalar labels Map<String, String>
  scalar location String
  scalar name String required
  scalar project String
  helper rules NetworkSecurityAuthorizationPolicyRules repeated
  get name
  get id
  get create_time
  get effective_labels Map<String, String>
  get terraform_labels Map<String, String>
  get update_time
  get action
  get deletion_policy
  get description
  get labels Map<String, String>
  get location
  get project
resource google_network_security_sac_attachment GoogleNetworkSecuritySacAttachment network
  scalar country String
  scalar deletion_policy String
  scalar labels Map<String, String>
  scalar location String required
  scalar name String required
  scalar ncc_gateway String required
  scalar project String
  reference sac_realm GoogleNetworkSecuritySacRealm id required
  scalar time_zone String
  helper symantec_options NetworkSecuritySacAttachmentSymantecOptions
  get name
  get id
  get create_time
  get effective_labels Map<String, String>
  get state
  get terraform_labels Map<String, String>
  get update_time
  get country
  get deletion_policy
  get labels Map<String, String>
  get location
  get ncc_gateway
  get project
  get sac_realm
  get time_zone
resource google_network_security_sac_realm GoogleNetworkSecuritySacRealm network
  scalar deletion_policy String
  scalar labels Map<String, String>
  scalar name String required
  scalar project String
  enumValue security_service NetworkSecuritySacRealmSecurityService required
  helper symantec_options NetworkSecuritySacRealmSymantecOptions
  get name
  get id
  get create_time
  get effective_labels Map<String, String>
  get pairing_key List<Map<String, Object?>>
  get state
  get terraform_labels Map<String, String>
  get update_time
  get deletion_policy
  get labels Map<String, String>
  get project
  get security_service
resource google_organization_service_identity GoogleOrganizationServiceIdentity organization principal
  scalar service String required
  scalar organization String required
  get id
  get email
  get member
  get organization
  get service
resource google_os_config_guest_policies GoogleOsConfigGuestPolicies os_config
  scalar deletion_policy String
  scalar description String
  scalar etag String
  scalar guest_policy_id String required
  scalar project String
  helper assignment OsConfigGuestPoliciesAssignment required
  helper package_repositories OsConfigGuestPoliciesPackageRepositories repeated
  helper packages OsConfigGuestPoliciesPackages repeated
  helper recipes OsConfigGuestPoliciesRecipes repeated
  get name
  get id
  get create_time
  get update_time
  get deletion_policy
  get description
  get etag
  get guest_policy_id
  get project
resource google_privileged_access_manager_settings GooglePrivilegedAccessManagerSettings privileged_access_manager
  scalar location String required
  scalar parent String required
  sealed email_notification_settings
    disable_all_notifications PrivilegedAccessManagerSettingsEmailNotificationSettingsDisableAllNotifications
    custom_notification_behavior PrivilegedAccessManagerSettingsEmailNotificationSettingsCustomNotificationBehavior
  helper service_account_approver_settings PrivilegedAccessManagerSettingsServiceAccountApproverSettings
  get name
  get id
  get create_time
  get etag
  get update_time
  get location
  get parent
resource google_project_service_identity GoogleProjectServiceIdentity project principal
  scalar service String required
  scalar project String
  get id
  get email
  get member
  get project
  get service
resource google_runtimeconfig_config GoogleRuntimeconfigConfig runtimeconfig
  scalar deletion_policy String
  scalar description String
  scalar name String required
  scalar project String
  get name
  get id
  get deletion_policy
  get description
  get project
resource google_runtimeconfig_config_iam_binding GoogleRuntimeconfigConfigIamBinding runtimeconfig
  reference config GoogleRuntimeconfigConfig name required
  principal members IamPrincipal required repeated bare
  scalar project String defaultsFrom=config
  scalar role String required
  helper condition RuntimeconfigConfigIamBindingCondition
  get id
  get etag
  get config
  get members List<String>
  get project
  get role
resource google_runtimeconfig_config_iam_member GoogleRuntimeconfigConfigIamMember runtimeconfig
  reference config GoogleRuntimeconfigConfig name required
  principal member IamPrincipal required
  scalar project String defaultsFrom=config
  scalar role String required
  helper condition RuntimeconfigConfigIamMemberCondition
  get id
  get etag
  get config
  get member
  get project
  get role
resource google_runtimeconfig_config_iam_policy GoogleRuntimeconfigConfigIamPolicy runtimeconfig
  reference config GoogleRuntimeconfigConfig name required
  scalar policy_data String required
  scalar project String defaultsFrom=config
  get id
  get etag
  get config
  get policy_data
  get project
resource google_runtimeconfig_variable GoogleRuntimeconfigVariable runtimeconfig
  scalar deletion_policy String
  scalar name String required
  reference parent GoogleRuntimeconfigConfig name required
  scalar project String
  scalar text String
  scalar value String
  get name
  get id
  get update_time
  get deletion_policy
  get parent
  get project
  get text
  get value
  sensitive text
  sensitive value
resource google_security_scanner_scan_config GoogleSecurityScannerScanConfig security_scanner
  scalar blacklist_patterns List<String>
  scalar deletion_policy String
  scalar display_name String required
  enumValue export_to_security_command_center SecurityScannerScanConfigExportToSecurityCommandCenter
  scalar ignore_http_status_errors bool
  scalar max_qps num
  scalar project String
  scalar starting_urls List<String> required
  scalar static_ip_scan bool
  enumValue target_platforms SecurityScannerScanConfigTargetPlatforms repeated bare
  enumValue user_agent SecurityScannerScanConfigUserAgent
  helper authentication SecurityScannerScanConfigAuthentication
  helper schedule SecurityScannerScanConfigSchedule
  get name
  get id
  get blacklist_patterns List<String>
  get deletion_policy
  get display_name
  get export_to_security_command_center
  get ignore_http_status_errors bool
  get max_qps num
  get project
  get starting_urls List<String>
  get static_ip_scan bool
  get target_platforms List<String>
  get user_agent
  sensitive authentication.custom_account.password
  sensitive authentication.google_account.password
resource google_service_usage_consumer_quota_override GoogleServiceUsageConsumerQuotaOverride service_usage
  scalar deletion_policy String
  scalar dimensions Map<String, String>
  scalar force bool
  scalar limit String required
  scalar metric String required
  scalar override_value String required
  scalar project String
  scalar service String required
  get name
  get id
  get deletion_policy
  get dimensions Map<String, String>
  get force bool
  get limit
  get metric
  get override_value
  get project
  get service
resource google_tags_tag_binding_collection GoogleTagsTagBindingCollection tags
  scalar full_resource_name String required
  scalar location String
  scalar tags Map<String, String> required
  get name
  get id
  get active_tags Map<String, String>
  get full_resource_name
  get location
  get tags Map<String, String>
resource google_tpu_v2_queued_resource GoogleTpuV2QueuedResource tpu
  scalar deletion_policy String
  scalar name String required
  scalar project String
  scalar zone String
  helper tpu TpuV2QueuedResourceTpu
  get name
  get id
  get deletion_policy
  get project
  get zone
resource google_tpu_v2_vm GoogleTpuV2Vm tpu
  sealed =accelerator merged
    accelerator_type TpuV2VmAcceleratorType
    accelerator_config TpuV2VmAcceleratorConfigChoice
  scalar cidr_block String
  scalar deletion_policy String
  scalar description String
  scalar labels Map<String, String>
  scalar metadata Map<String, String>
  scalar name String required
  scalar project String
  scalar runtime_version String required
  scalar tags List<String>
  scalar zone String
  helper data_disks TpuV2VmDataDisks repeated
  sealed =network merged
    network_config TpuV2VmNetworkConfigChoice
    network_configs TpuV2VmNetworkConfigsChoice
  helper scheduling_config TpuV2VmSchedulingConfig
  helper service_account TpuV2VmServiceAccount
  helper shielded_instance_config TpuV2VmShieldedInstanceConfig
  get name
  get id
  get api_version
  get effective_labels Map<String, String>
  get health
  get health_description
  get multislice_node bool
  get network_endpoints List<Map<String, Object?>>
  get queued_resource
  get state
  get symptoms List<Map<String, Object?>>
  get terraform_labels Map<String, String>
  get accelerator_type
  get cidr_block
  get deletion_policy
  get description
  get labels Map<String, String>
  get metadata Map<String, String>
  get project
  get runtime_version
  get tags List<String>
  get zone
resource google_vertex_ai_endpoint_iam_binding GoogleVertexAiEndpointIamBinding vertex_ai
  reference endpoint GoogleVertexAiEndpoint name required
  scalar location String defaultsFrom=endpoint
  principal members IamPrincipal required repeated bare
  scalar project String defaultsFrom=endpoint
  scalar role String required
  helper condition VertexAiEndpointIamBindingCondition
  get id
  get etag
  get endpoint
  get location
  get members List<String>
  get project
  get role
resource google_vertex_ai_endpoint_iam_member GoogleVertexAiEndpointIamMember vertex_ai
  reference endpoint GoogleVertexAiEndpoint name required
  scalar location String defaultsFrom=endpoint
  principal member IamPrincipal required
  scalar project String defaultsFrom=endpoint
  scalar role String required
  helper condition VertexAiEndpointIamMemberCondition
  get id
  get etag
  get endpoint
  get location
  get member
  get project
  get role
resource google_vertex_ai_endpoint_iam_policy GoogleVertexAiEndpointIamPolicy vertex_ai
  reference endpoint GoogleVertexAiEndpoint name required
  scalar location String defaultsFrom=endpoint
  scalar policy_data String required
  scalar project String defaultsFrom=endpoint
  get id
  get etag
  get endpoint
  get location
  get policy_data
  get project
resource google_vertex_ai_feature_group_iam_binding GoogleVertexAiFeatureGroupIamBinding vertex_ai
  reference feature_group GoogleVertexAiFeatureGroup name required
  principal members IamPrincipal required repeated bare
  scalar project String defaultsFrom=featureGroup
  scalar region String defaultsFrom=featureGroup
  scalar role String required
  helper condition VertexAiFeatureGroupIamBindingCondition
  get id
  get etag
  get feature_group
  get members List<String>
  get project
  get region
  get role
resource google_vertex_ai_feature_group_iam_member GoogleVertexAiFeatureGroupIamMember vertex_ai
  reference feature_group GoogleVertexAiFeatureGroup name required
  principal member IamPrincipal required
  scalar project String defaultsFrom=featureGroup
  scalar region String defaultsFrom=featureGroup
  scalar role String required
  helper condition VertexAiFeatureGroupIamMemberCondition
  get id
  get etag
  get feature_group
  get member
  get project
  get region
  get role
resource google_vertex_ai_feature_group_iam_policy GoogleVertexAiFeatureGroupIamPolicy vertex_ai
  reference feature_group GoogleVertexAiFeatureGroup name required
  scalar policy_data String required
  scalar project String defaultsFrom=featureGroup
  scalar region String defaultsFrom=featureGroup
  get id
  get etag
  get feature_group
  get policy_data
  get project
  get region
resource google_vertex_ai_feature_online_store_featureview_iam_binding GoogleVertexAiFeatureOnlineStoreFeatureviewIamBinding vertex_ai
  scalar feature_online_store String defaultsFrom=featureView
  reference feature_view GoogleVertexAiFeatureOnlineStoreFeatureview name required
  principal members IamPrincipal required repeated bare
  scalar project String defaultsFrom=featureView
  scalar region String defaultsFrom=featureView
  scalar role String required
  helper condition VertexAiFeatureOnlineStoreFeatureviewIamBindingCondition
  get id
  get etag
  get feature_online_store
  get feature_view
  get members List<String>
  get project
  get region
  get role
resource google_vertex_ai_feature_online_store_featureview_iam_member GoogleVertexAiFeatureOnlineStoreFeatureviewIamMember vertex_ai
  scalar feature_online_store String defaultsFrom=featureView
  reference feature_view GoogleVertexAiFeatureOnlineStoreFeatureview name required
  principal member IamPrincipal required
  scalar project String defaultsFrom=featureView
  scalar region String defaultsFrom=featureView
  scalar role String required
  helper condition VertexAiFeatureOnlineStoreFeatureviewIamMemberCondition
  get id
  get etag
  get feature_online_store
  get feature_view
  get member
  get project
  get region
  get role
resource google_vertex_ai_feature_online_store_featureview_iam_policy GoogleVertexAiFeatureOnlineStoreFeatureviewIamPolicy vertex_ai
  scalar feature_online_store String defaultsFrom=featureView
  reference feature_view GoogleVertexAiFeatureOnlineStoreFeatureview name required
  scalar policy_data String required
  scalar project String defaultsFrom=featureView
  scalar region String defaultsFrom=featureView
  get id
  get etag
  get feature_online_store
  get feature_view
  get policy_data
  get project
  get region
resource google_vertex_ai_feature_online_store_iam_binding GoogleVertexAiFeatureOnlineStoreIamBinding vertex_ai
  reference feature_online_store GoogleVertexAiFeatureOnlineStore name required
  principal members IamPrincipal required repeated bare
  scalar project String defaultsFrom=featureOnlineStore
  scalar region String defaultsFrom=featureOnlineStore
  scalar role String required
  helper condition VertexAiFeatureOnlineStoreIamBindingCondition
  get id
  get etag
  get feature_online_store
  get members List<String>
  get project
  get region
  get role
resource google_vertex_ai_feature_online_store_iam_member GoogleVertexAiFeatureOnlineStoreIamMember vertex_ai
  reference feature_online_store GoogleVertexAiFeatureOnlineStore name required
  principal member IamPrincipal required
  scalar project String defaultsFrom=featureOnlineStore
  scalar region String defaultsFrom=featureOnlineStore
  scalar role String required
  helper condition VertexAiFeatureOnlineStoreIamMemberCondition
  get id
  get etag
  get feature_online_store
  get member
  get project
  get region
  get role
resource google_vertex_ai_feature_online_store_iam_policy GoogleVertexAiFeatureOnlineStoreIamPolicy vertex_ai
  reference feature_online_store GoogleVertexAiFeatureOnlineStore name required
  scalar policy_data String required
  scalar project String defaultsFrom=featureOnlineStore
  scalar region String defaultsFrom=featureOnlineStore
  get id
  get etag
  get feature_online_store
  get policy_data
  get project
  get region
resource google_vertex_ai_featurestore_entitytype_iam_binding GoogleVertexAiFeaturestoreEntitytypeIamBinding vertex_ai
  reference entitytype GoogleVertexAiFeaturestoreEntitytype name required
  scalar featurestore String defaultsFrom=entitytype
  principal members IamPrincipal required repeated bare
  scalar role String required
  helper condition VertexAiFeaturestoreEntitytypeIamBindingCondition
  get id
  get etag
  get entitytype
  get featurestore
  get members List<String>
  get role
resource google_vertex_ai_featurestore_entitytype_iam_member GoogleVertexAiFeaturestoreEntitytypeIamMember vertex_ai
  reference entitytype GoogleVertexAiFeaturestoreEntitytype name required
  scalar featurestore String defaultsFrom=entitytype
  principal member IamPrincipal required
  scalar role String required
  helper condition VertexAiFeaturestoreEntitytypeIamMemberCondition
  get id
  get etag
  get entitytype
  get featurestore
  get member
  get role
resource google_vertex_ai_featurestore_entitytype_iam_policy GoogleVertexAiFeaturestoreEntitytypeIamPolicy vertex_ai
  reference entitytype GoogleVertexAiFeaturestoreEntitytype name required
  scalar featurestore String defaultsFrom=entitytype
  scalar policy_data String required
  get id
  get etag
  get entitytype
  get featurestore
  get policy_data
resource google_vertex_ai_featurestore_iam_binding GoogleVertexAiFeaturestoreIamBinding vertex_ai
  reference featurestore GoogleVertexAiFeaturestore name required
  principal members IamPrincipal required repeated bare
  scalar project String defaultsFrom=featurestore
  scalar region String defaultsFrom=featurestore
  scalar role String required
  helper condition VertexAiFeaturestoreIamBindingCondition
  get id
  get etag
  get featurestore
  get members List<String>
  get project
  get region
  get role
resource google_vertex_ai_featurestore_iam_member GoogleVertexAiFeaturestoreIamMember vertex_ai
  reference featurestore GoogleVertexAiFeaturestore name required
  principal member IamPrincipal required
  scalar project String defaultsFrom=featurestore
  scalar region String defaultsFrom=featurestore
  scalar role String required
  helper condition VertexAiFeaturestoreIamMemberCondition
  get id
  get etag
  get featurestore
  get member
  get project
  get region
  get role
resource google_vertex_ai_featurestore_iam_policy GoogleVertexAiFeaturestoreIamPolicy vertex_ai
  reference featurestore GoogleVertexAiFeaturestore name required
  scalar policy_data String required
  scalar project String defaultsFrom=featurestore
  scalar region String defaultsFrom=featurestore
  get id
  get etag
  get featurestore
  get policy_data
  get project
  get region
resource google_vertex_ai_metadata_store GoogleVertexAiMetadataStore vertex_ai
  scalar deletion_policy String
  scalar description String
  scalar name String
  scalar project String
  scalar region String
  helper encryption_spec VertexAiMetadataStoreEncryptionSpec
  get name
  get id
  get create_time
  get state List<Map<String, Object?>>
  get update_time
  get deletion_policy
  get description
  get project
  get region
resource google_vertex_ai_model_garden_enable_model GoogleVertexAiModelGardenEnableModel vertex_ai
  scalar project String
  scalar publisher_model_name String required
  get id
  get enablement_state
  get publisher_endpoint
  get project
  get publisher_model_name
helper ApiGatewayApiConfigBackendConfig
  scalar google_service_account String required
helper ApiGatewayApiConfigDocument
  scalar contents String required
  scalar path String required
helper ApiGatewayApiConfigFileDescriptorSet
  scalar contents String required
  scalar path String required
helper ApiGatewayApiConfigGatewayConfig
  helper backend_config ApiGatewayApiConfigBackendConfig required
helper ApiGatewayApiConfigGrpcServices
  helper file_descriptor_set ApiGatewayApiConfigFileDescriptorSet required
  helper source ApiGatewayApiConfigSource repeated
helper ApiGatewayApiConfigIamBindingCondition
  scalar description String
  scalar expression String required
  scalar title String required
helper ApiGatewayApiConfigIamMemberCondition
  scalar description String
  scalar expression String required
  scalar title String required
helper ApiGatewayApiConfigManagedServiceConfigs
  scalar contents String required
  scalar path String required
helper ApiGatewayApiConfigOpenapiDocuments
  helper document ApiGatewayApiConfigDocument required
helper ApiGatewayApiConfigSource
  scalar contents String required
  scalar path String required
helper ApiGatewayApiConfigSpecGrpcServices .grpcServices
  helper grpc_services ApiGatewayApiConfigGrpcServices required repeated positional
helper ApiGatewayApiConfigSpecOpenapiDocuments .openapiDocuments
  helper openapi_documents ApiGatewayApiConfigOpenapiDocuments required repeated positional
helper ApiGatewayApiIamBindingCondition
  scalar description String
  scalar expression String required
  scalar title String required
helper ApiGatewayApiIamMemberCondition
  scalar description String
  scalar expression String required
  scalar title String required
helper ApiGatewayGatewayIamBindingCondition
  scalar description String
  scalar expression String required
  scalar title String required
helper ApiGatewayGatewayIamMemberCondition
  scalar description String
  scalar expression String required
  scalar title String required
helper BigqueryAnalyticsHubDataExchangeSubscriptionDatasetReference
  scalar dataset_id String required
  scalar project_id String required
helper BigqueryAnalyticsHubDataExchangeSubscriptionDestinationDataset
  scalar description String
  scalar friendly_name String
  scalar labels Map<String, String>
  scalar location String required
  helper dataset_reference BigqueryAnalyticsHubDataExchangeSubscriptionDatasetReference required
helper CesEvaluationAgentResponse
  scalar role String
  helper chunks CesEvaluationChunks repeated
helper CesEvaluationAgentTransfer
  reference target_agent GoogleCesAgent id required
helper CesEvaluationBlob
  scalar data String required
  scalar mime_type String required
helper CesEvaluationChunks
  scalar text String
  scalar updated_variables Map<String, String>
  helper agent_transfer CesEvaluationAgentTransfer
  helper blob CesEvaluationBlob
  helper image CesEvaluationImage
  helper tool_call CesEvaluationToolCall
  helper tool_response CesEvaluationToolResponse
helper CesEvaluationEvent
  scalar event String required
helper CesEvaluationExpectation
  scalar note String
  helper agent_response CesEvaluationAgentResponse
  helper agent_transfer CesEvaluationExpectationAgentTransfer
  helper mock_tool_response CesEvaluationExpectationMockToolResponse
  helper tool_call CesEvaluationToolCall
  helper tool_response CesEvaluationToolResponse
  helper updated_variables CesEvaluationUpdatedVariables
helper CesEvaluationExpectationAgentTransfer
  scalar display_name String
  reference target_agent GoogleCesAgent id
helper CesEvaluationExpectationMockToolResponse
  scalar id String
  scalar response Map<String, String>
  reference tool GoogleCesTool id
  helper toolset_tool CesEvaluationMockToolResponseToolsetTool
helper CesEvaluationExpectedToolCall
  scalar args Map<String, String>
  scalar id String
  reference tool GoogleCesTool id
  helper toolset_tool CesEvaluationToolsetTool
helper CesEvaluationGolden
  scalar evaluation_expectations List<String>
  helper turns CesEvaluationTurns required repeated
helper CesEvaluationImage
  scalar data String required
  scalar mime_type String required
helper CesEvaluationMockToolResponse
  scalar id String
  scalar response Map<String, String>
  reference tool GoogleCesTool id
  helper toolset_tool CesEvaluationToolsetTool
helper CesEvaluationMockToolResponseToolsetTool
  scalar tool_id String
  reference toolset GoogleCesToolset name required
helper CesEvaluationScenario
  scalar evaluation_expectations List<String>
  scalar max_turns num
  scalar rubrics List<String> required
  scalar task String required
  enumValue task_completion_behavior CesEvaluationTaskCompletionBehavior
  enumValue user_goal_behavior CesEvaluationUserGoalBehavior
  scalar variable_overrides Map<String, String>
  helper scenario_expectations CesEvaluationScenarioExpectations required repeated
  helper user_facts CesEvaluationUserFacts repeated
helper CesEvaluationScenarioExpectations
  helper agent_response CesEvaluationAgentResponse
  helper tool_expectation CesEvaluationToolExpectation
helper CesEvaluationSteps
  helper agent_transfer CesEvaluationAgentTransfer
  helper expectation CesEvaluationExpectation
  helper user_input CesEvaluationUserInput
helper CesEvaluationToolCall
  scalar args Map<String, String>
  scalar id String
  reference tool GoogleCesTool id
  helper toolset_tool CesEvaluationMockToolResponseToolsetTool
helper CesEvaluationToolExpectation
  helper expected_tool_call CesEvaluationExpectedToolCall
  helper mock_tool_response CesEvaluationMockToolResponse
helper CesEvaluationToolResponse
  scalar id String
  scalar response Map<String, String>
  reference tool GoogleCesTool id
  helper toolset_tool CesEvaluationMockToolResponseToolsetTool
helper CesEvaluationToolResponses
  helper tool_responses CesEvaluationToolResponsesToolResponses repeated
helper CesEvaluationToolResponsesToolResponses
  scalar id String
  scalar response Map<String, String> required
  reference tool GoogleCesTool id
  helper toolset_tool CesEvaluationMockToolResponseToolsetTool
helper CesEvaluationToolsetTool
  scalar tool_id String
  reference toolset GoogleCesToolset name
helper CesEvaluationTurns
  helper steps CesEvaluationSteps required repeated
helper CesEvaluationUpdatedVariables
  scalar notes String
helper CesEvaluationUserFacts
  scalar name String required
  scalar value String required
helper CesEvaluationUserInput
  scalar audio String
  scalar dtmf String
  scalar text String
  scalar variables Map<String, String>
  scalar will_continue bool
  helper blob CesEvaluationBlob
  helper event CesEvaluationEvent
  helper image CesEvaluationImage
  helper tool_responses CesEvaluationToolResponses
helper CesSecuritySettingsEndpointControlPolicy
  scalar allowed_origins List<String>
  enumValue enforcement_scope CesSecuritySettingsEnforcementScope
helper ComputeBackendBucketIamBindingCondition
  scalar description String
  scalar expression String required
  scalar title String required
helper ComputeBackendBucketIamMemberCondition
  scalar description String
  scalar expression String required
  scalar title String required
helper ComputeBackendServiceIamBindingCondition
  scalar description String
  scalar expression String required
  scalar title String required
helper ComputeBackendServiceIamMemberCondition
  scalar description String
  scalar expression String required
  scalar title String required
helper ComputeFutureReservationAccelerator
  scalar accelerator_count num
  scalar accelerator_type String
helper ComputeFutureReservationAggregateReservation
  enumValue vm_family ComputeFutureReservationVmFamily
  enumValue workload_type ComputeFutureReservationWorkloadType
  helper reserved_resources ComputeFutureReservationReservedResources required repeated
helper ComputeFutureReservationAutoCreatedReservationsDuration
  scalar nanos num
  scalar seconds String
helper ComputeFutureReservationCommitmentInfo
  scalar commitment_name String
  enumValue commitment_plan ComputeFutureReservationCommitmentPlan
  enumValue previous_commitment_terms ComputeFutureReservationPreviousCommitmentTerms
helper ComputeFutureReservationDuration
  scalar nanos num
  scalar seconds String
helper ComputeFutureReservationGuestAccelerators
  scalar accelerator_count num
  scalar accelerator_type String
helper ComputeFutureReservationInstanceProperties
  scalar location_hint String
  scalar machine_type String
  scalar maintenance_freeze_duration_hours num
  enumValue maintenance_interval ComputeFutureReservationMaintenanceInterval
  scalar min_cpu_platform String
  helper guest_accelerators ComputeFutureReservationGuestAccelerators repeated
  helper local_ssds ComputeFutureReservationLocalSsds repeated
helper ComputeFutureReservationLocalSsds
  scalar disk_size_gb String
  enumValue interface ComputeFutureReservationInterface
helper ComputeFutureReservationParams
  scalar resource_manager_tags Map<String, String>
helper ComputeFutureReservationProjectMap
  scalar id String required
  scalar project_id String
helper ComputeFutureReservationReservedResources
  helper accelerator ComputeFutureReservationAccelerator
helper ComputeFutureReservationShareSettings
  scalar projects List<String>
  enumValue share_type ComputeFutureReservationShareType
  helper project_map ComputeFutureReservationProjectMap repeated
helper ComputeFutureReservationSpecificSkuProperties
  scalar source_instance_template String
  scalar total_count String
  helper instance_properties ComputeFutureReservationInstanceProperties
helper ComputeFutureReservationTimeWindow
  scalar end_time String
  scalar start_time String required
  helper duration ComputeFutureReservationDuration
helper ComputeInstanceFromMachineImageAccessConfig
  scalar nat_ip String
  enumValue network_tier ComputeInstanceFromMachineImageNetworkTier
  scalar public_ptr_domain_name String
helper ComputeInstanceFromMachineImageAdvancedMachineFeatures
  scalar enable_nested_virtualization bool
  scalar enable_uefi_networking bool
  enumValue performance_monitoring_unit ComputeInstanceFromMachineImagePerformanceMonitoringUnit
  scalar threads_per_core num
  scalar turbo_mode String
  scalar visible_core_count num
helper ComputeInstanceFromMachineImageAliasIpRange
  scalar ip_cidr_range String required
  scalar subnetwork_range_name String
helper ComputeInstanceFromMachineImageAliasIpv6Range
  scalar ip_cidr_range String required
  scalar subnetwork_range_name String
helper ComputeInstanceFromMachineImageConfidentialInstanceConfig
  enumValue confidential_instance_type ComputeInstanceFromMachineImageConfidentialInstanceType
  scalar enable_confidential_compute bool
helper ComputeInstanceFromMachineImageGracefulShutdown
  scalar enabled bool required
  helper max_duration ComputeInstanceFromMachineImageMaxDuration
helper ComputeInstanceFromMachineImageGuestAccelerator
  scalar count num required
  scalar type String required
helper ComputeInstanceFromMachineImageInstanceEncryptionKey
  reference kms_key_self_link GoogleKmsCryptoKey id
  scalar kms_key_service_account String
helper ComputeInstanceFromMachineImageIpv6AccessConfig
  scalar external_ipv6 String
  scalar external_ipv6_prefix_length String
  scalar name String
  enumValue network_tier ComputeInstanceFromMachineImageNetworkTier required
  scalar public_ptr_domain_name String
helper ComputeInstanceFromMachineImageLocalSsdRecoveryTimeout
  scalar nanos num
  scalar seconds num required
helper ComputeInstanceFromMachineImageMaxDuration
  scalar nanos num
  scalar seconds num required
helper ComputeInstanceFromMachineImageMaxRunDuration
  scalar nanos num
  scalar seconds num required
helper ComputeInstanceFromMachineImageNetworkInterface
  scalar enable_vpc_scoped_dns bool
  enumValue igmp_query ComputeInstanceFromMachineImageIgmpQuery
  scalar internal_ipv6_prefix_length num
  scalar ipv6_address String
  reference network GoogleComputeNetwork id
  reference network_attachment GoogleComputeNetworkAttachment self_link
  scalar network_ip String
  enumValue nic_type ComputeInstanceFromMachineImageNicType
  scalar queue_count num
  reference security_policy GoogleComputeRegionSecurityPolicy self_link
  scalar service_class_id String
  enumValue stack_type ComputeInstanceFromMachineImageStackType
  reference subnetwork GoogleComputeSubnetwork id
  scalar subnetwork_project String
  scalar vlan num
  helper access_config ComputeInstanceFromMachineImageAccessConfig repeated
  helper alias_ip_range ComputeInstanceFromMachineImageAliasIpRange repeated
  helper alias_ipv6_range ComputeInstanceFromMachineImageAliasIpv6Range repeated
  helper ipv6_access_config ComputeInstanceFromMachineImageIpv6AccessConfig repeated
helper ComputeInstanceFromMachineImageNetworkPerformanceConfig
  enumValue total_egress_bandwidth_tier ComputeInstanceFromMachineImageTotalEgressBandwidthTier required
helper ComputeInstanceFromMachineImageNodeAffinities
  scalar key String required
  enumValue operator ComputeInstanceFromMachineImageOperator required
  scalar values List<String> required
helper ComputeInstanceFromMachineImageOnInstanceStopAction
  scalar discard_local_ssd bool
helper ComputeInstanceFromMachineImageParams
  scalar resource_manager_tags Map<String, String>
helper ComputeInstanceFromMachineImagePreemptionNoticeDuration
  scalar nanos num
  scalar seconds num required
helper ComputeInstanceFromMachineImageReservationAffinity
  scalar type String required
  helper specific_reservation ComputeInstanceFromMachineImageSpecificReservation
helper ComputeInstanceFromMachineImageScheduling
  scalar automatic_restart bool
  scalar availability_domain num
  scalar host_error_timeout_seconds num
  enumValue instance_termination_action ComputeInstanceFromMachineImageInstanceTerminationAction
  enumValue maintenance_interval ComputeInstanceFromMachineImageMaintenanceInterval
  scalar min_node_cpus num
  enumValue on_host_maintenance ComputeInstanceFromMachineImageOnHostMaintenance
  scalar preemptible bool
  enumValue provisioning_model ComputeInstanceFromMachineImageProvisioningModel
  scalar skip_guest_os_shutdown bool
  scalar termination_time String
  helper graceful_shutdown ComputeInstanceFromMachineImageGracefulShutdown
  helper local_ssd_recovery_timeout ComputeInstanceFromMachineImageLocalSsdRecoveryTimeout
  helper max_run_duration ComputeInstanceFromMachineImageMaxRunDuration
  helper node_affinities ComputeInstanceFromMachineImageNodeAffinities repeated
  helper on_instance_stop_action ComputeInstanceFromMachineImageOnInstanceStopAction
  helper preemption_notice_duration ComputeInstanceFromMachineImagePreemptionNoticeDuration
helper ComputeInstanceFromMachineImageServiceAccount
  reference email GoogleServiceAccount email
  scalar scopes List<String> required
helper ComputeInstanceFromMachineImageShieldedInstanceConfig
  scalar enable_integrity_monitoring bool
  scalar enable_secure_boot bool
  scalar enable_vtpm bool
helper ComputeInstanceFromMachineImageSourceMachineImageEncryptionKey
  reference kms_key_name GoogleKmsCryptoKey id
  reference kms_key_service_account GoogleServiceAccount email
  scalar raw_key String
  scalar rsa_encrypted_key String
helper ComputeInstanceFromMachineImageSpecificReservation
  scalar key String required
  scalar values List<String> required
helper ComputeInstanceFromMachineImageWorkloadIdentityConfig
  scalar identity String
  scalar identity_certificate_enabled bool
helper ComputeMachineImageEncryptionKey
  reference kms_key_name GoogleKmsCryptoKey id
  reference kms_key_service_account GoogleServiceAccount email
  scalar raw_key String
helper ComputeMachineImageIamBindingCondition
  scalar description String
  scalar expression String required
  scalar title String required
helper ComputeMachineImageIamMemberCondition
  scalar description String
  scalar expression String required
  scalar title String required
helper ComputeMachineImageParams
  scalar resource_manager_tags Map<String, String>
helper ComputeNetworkFirewallPolicyPacketMirroringRuleLayer4Configs
  scalar ip_protocol String required
  scalar ports List<String>
helper ComputeNetworkFirewallPolicyPacketMirroringRuleMatch
  scalar dest_ip_ranges List<String>
  scalar src_ip_ranges List<String>
  helper layer4_configs ComputeNetworkFirewallPolicyPacketMirroringRuleLayer4Configs required repeated
helper ComputeNetworkFirewallPolicyPacketMirroringRuleTargetSecureTags
  scalar name String
helper ComputeRegionBackendBucketIamBindingCondition
  scalar description String
  scalar expression String required
  scalar title String required
helper ComputeRegionBackendBucketIamMemberCondition
  scalar description String
  scalar expression String required
  scalar title String required
helper ComputeRegionBackendServiceIamBindingCondition
  scalar description String
  scalar expression String required
  scalar title String required
helper ComputeRegionBackendServiceIamMemberCondition
  scalar description String
  scalar expression String required
  scalar title String required
helper ComputeRegionNetworkPolicyTrafficClassificationRuleAction
  enumValue dscp_mode ComputeRegionNetworkPolicyTrafficClassificationRuleDscpMode
  scalar dscp_value num
  enumValue traffic_class ComputeRegionNetworkPolicyTrafficClassificationRuleTrafficClass
  enumValue type ComputeRegionNetworkPolicyTrafficClassificationRuleType
helper ComputeRegionNetworkPolicyTrafficClassificationRuleLayer4Configs
  scalar ip_protocol String required
  scalar ports List<String>
helper ComputeRegionNetworkPolicyTrafficClassificationRuleMatch
  scalar dest_ip_ranges List<String>
  scalar src_ip_ranges List<String>
  helper layer4_configs ComputeRegionNetworkPolicyTrafficClassificationRuleLayer4Configs required repeated
helper ComputeRegionNetworkPolicyTrafficClassificationRuleTargetSecureTags
  reference name GoogleTagsTagValue id
helper ComputeRegionNetworkPolicyTrafficClassificationRuleTargetSecureTagsChoice .targetSecureTags
  helper target_secure_tags ComputeRegionNetworkPolicyTrafficClassificationRuleTargetSecureTags required repeated positional
helper ComputeRegionNetworkPolicyTrafficClassificationRuleTargetServiceAccounts .targetServiceAccounts
  scalar target_service_accounts List<String> required positional
helper DataplexDataAssetAccessGroupConfigs
  scalar access_group String required
  scalar iam_roles List<String>
helper FirebaseAiLogicConfigApiKeyChoice .apiKey
  scalar api_key String required positional
helper FirebaseAiLogicConfigApiKeyWo .apiKeyWo
  scalar api_key_wo String required positional
helper FirebaseAiLogicConfigGenerativeLanguageConfig
  sealed =apiKey merged
    api_key FirebaseAiLogicConfigApiKeyChoice
    api_key_wo FirebaseAiLogicConfigApiKeyWo
  scalar api_key_wo_version String
helper FirebaseAiLogicConfigTelemetryConfig
  enumValue mode FirebaseAiLogicConfigMode
  scalar sampling_rate num
helper FirebaseAiLogicConfigTrafficFilter
  scalar template_only bool
helper FirebaseExtensionsInstanceConfig
  scalar allowed_event_types List<String>
  reference eventarc_channel GoogleEventarcChannel id
  scalar extension_ref String required
  scalar extension_version String
  scalar params Map<String, String> required
  scalar system_params Map<String, String>
helper FirebaseHostingChannelExpirationExpireTime .expireTime
  scalar expire_time String required positional
helper FirebaseHostingChannelExpirationTtl .ttl
  scalar ttl String required positional
helper FirebaseHostingVersionConfig
  helper headers FirebaseHostingVersionHeaders repeated
  helper redirects FirebaseHostingVersionRedirects repeated
  helper rewrites FirebaseHostingVersionRewrites repeated
helper FirebaseHostingVersionHeaders
  scalar glob String
  scalar headers Map<String, String> required
  scalar regex String
helper FirebaseHostingVersionRedirects
  scalar glob String
  scalar location String required
  scalar regex String
  scalar status_code num required
helper FirebaseHostingVersionRewrites
  scalar function String
  scalar glob String
  scalar path String
  scalar regex String
  helper run FirebaseHostingVersionRun
helper FirebaseHostingVersionRun
  scalar region String
  scalar service_id String required
helper GkeHubMembershipRbacRoleBindingRole
  enumValue predefined_role GkeHubMembershipRbacRoleBindingPredefinedRole required
helper KmsFolderKajPolicyConfigDefaultKeyAccessJustificationPolicy
  enumValue allowed_access_reasons KmsFolderKajPolicyConfigAllowedAccessReasons repeated bare
helper KmsOrganizationKajPolicyConfigDefaultKeyAccessJustificationPolicy
  enumValue allowed_access_reasons KmsOrganizationKajPolicyConfigAllowedAccessReasons repeated bare
helper KmsProjectKajPolicyConfigDefaultKeyAccessJustificationPolicy
  enumValue allowed_access_reasons KmsProjectKajPolicyConfigAllowedAccessReasons repeated bare
helper NetworkSecurityAuthorizationPolicyDestinations
  scalar hosts List<String> required
  scalar methods List<String> required
  scalar ports List<num> required
  helper http_header_match NetworkSecurityAuthorizationPolicyHttpHeaderMatch
helper NetworkSecurityAuthorizationPolicyHttpHeaderMatch
  scalar header_name String required
  scalar regex_match String required
helper NetworkSecurityAuthorizationPolicyRules
  helper destinations NetworkSecurityAuthorizationPolicyDestinations repeated
  helper sources NetworkSecurityAuthorizationPolicySources repeated
helper NetworkSecurityAuthorizationPolicySources
  scalar ip_blocks List<String>
  scalar principals List<String>
helper NetworkSecuritySacAttachmentSymantecOptions
  scalar symantec_location_name String
  scalar symantec_site String
helper NetworkSecuritySacRealmSymantecOptions
  scalar secret_path String
helper OsConfigGuestPoliciesApt
  enumValue archive_type OsConfigGuestPoliciesArchiveType
  scalar components List<String> required
  scalar distribution String required
  scalar gpg_key String
  scalar uri String required
helper OsConfigGuestPoliciesArchiveExtraction
  scalar artifact_id String required
  scalar destination String
  enumValue type OsConfigGuestPoliciesType required
helper OsConfigGuestPoliciesArtifacts
  scalar allow_insecure bool
  scalar id String required
  helper gcs OsConfigGuestPoliciesGcs
  helper remote OsConfigGuestPoliciesRemote
helper OsConfigGuestPoliciesAssignment
  scalar instance_name_prefixes List<String>
  reference instances GoogleComputeInstance id repeated bare
  scalar zones List<String>
  helper group_labels OsConfigGuestPoliciesGroupLabels repeated
  helper os_types OsConfigGuestPoliciesOsTypes repeated
helper OsConfigGuestPoliciesDpkgInstallation
  scalar artifact_id String required
helper OsConfigGuestPoliciesFileCopy
  scalar artifact_id String required
  scalar destination String required
  scalar overwrite bool
  scalar permissions String
helper OsConfigGuestPoliciesGcs
  reference bucket GoogleStorageBucket name
  scalar generation num
  scalar object String
helper OsConfigGuestPoliciesGoo
  scalar name String required
  scalar url String required
helper OsConfigGuestPoliciesGroupLabels
  scalar labels Map<String, String> required
helper OsConfigGuestPoliciesInstallSteps
  helper archive_extraction OsConfigGuestPoliciesArchiveExtraction
  helper dpkg_installation OsConfigGuestPoliciesDpkgInstallation
  helper file_copy OsConfigGuestPoliciesFileCopy
  helper file_exec OsConfigGuestPoliciesInstallStepsFileExec
  helper msi_installation OsConfigGuestPoliciesMsiInstallation
  helper rpm_installation OsConfigGuestPoliciesRpmInstallation
  helper script_run OsConfigGuestPoliciesScriptRun
helper OsConfigGuestPoliciesInstallStepsFileExec
  scalar allowed_exit_codes String
  scalar args List<String>
  scalar artifact_id String
  scalar local_path String
helper OsConfigGuestPoliciesMsiInstallation
  scalar allowed_exit_codes List<num>
  scalar artifact_id String required
  scalar flags List<String>
helper OsConfigGuestPoliciesOsTypes
  scalar os_architecture String
  scalar os_short_name String
  scalar os_version String
helper OsConfigGuestPoliciesPackageRepositories
  helper apt OsConfigGuestPoliciesApt
  helper goo OsConfigGuestPoliciesGoo
  helper yum OsConfigGuestPoliciesYum
  helper zypper OsConfigGuestPoliciesZypper
helper OsConfigGuestPoliciesPackages
  enumValue desired_state OsConfigGuestPoliciesDesiredState
  enumValue manager OsConfigGuestPoliciesManager
  scalar name String required
helper OsConfigGuestPoliciesRecipes
  enumValue desired_state OsConfigGuestPoliciesDesiredState
  scalar name String required
  scalar version String
  helper artifacts OsConfigGuestPoliciesArtifacts repeated
  helper install_steps OsConfigGuestPoliciesInstallSteps repeated
  helper update_steps OsConfigGuestPoliciesUpdateSteps repeated
helper OsConfigGuestPoliciesRemote
  scalar check_sum String
  scalar uri String
helper OsConfigGuestPoliciesRpmInstallation
  scalar artifact_id String required
helper OsConfigGuestPoliciesScriptRun
  scalar allowed_exit_codes List<num>
  enumValue interpreter OsConfigGuestPoliciesInterpreter
  scalar script String required
helper OsConfigGuestPoliciesUpdateSteps
  helper archive_extraction OsConfigGuestPoliciesArchiveExtraction
  helper dpkg_installation OsConfigGuestPoliciesDpkgInstallation
  helper file_copy OsConfigGuestPoliciesFileCopy
  helper file_exec OsConfigGuestPoliciesUpdateStepsFileExec
  helper msi_installation OsConfigGuestPoliciesMsiInstallation
  helper rpm_installation OsConfigGuestPoliciesRpmInstallation
  helper script_run OsConfigGuestPoliciesScriptRun
helper OsConfigGuestPoliciesUpdateStepsFileExec
  scalar allowed_exit_codes List<num>
  scalar args List<String>
  scalar artifact_id String
  scalar local_path String
helper OsConfigGuestPoliciesYum
  scalar base_url String required
  scalar display_name String
  scalar gpg_keys List<String>
  scalar id String required
helper OsConfigGuestPoliciesZypper
  scalar base_url String required
  scalar display_name String
  scalar gpg_keys List<String>
  scalar id String required
helper PrivilegedAccessManagerSettingsAdminNotifications
  enumValue grant_activated PrivilegedAccessManagerSettingsGrantActivated
  enumValue grant_activation_failed PrivilegedAccessManagerSettingsGrantActivationFailed
  enumValue grant_ended PrivilegedAccessManagerSettingsGrantEnded
  enumValue grant_externally_modified PrivilegedAccessManagerSettingsGrantExternallyModified
helper PrivilegedAccessManagerSettingsApproverNotifications
  enumValue pending_approval PrivilegedAccessManagerSettingsPendingApproval
helper PrivilegedAccessManagerSettingsCustomNotificationBehavior
  helper admin_notifications PrivilegedAccessManagerSettingsAdminNotifications
  helper approver_notifications PrivilegedAccessManagerSettingsApproverNotifications
  helper requester_notifications PrivilegedAccessManagerSettingsRequesterNotifications
helper PrivilegedAccessManagerSettingsDisableAllNotifications
helper PrivilegedAccessManagerSettingsEmailNotificationSettingsCustomNotificationBehavior .customNotificationBehavior
  helper custom_notification_behavior PrivilegedAccessManagerSettingsCustomNotificationBehavior required positional
helper PrivilegedAccessManagerSettingsEmailNotificationSettingsDisableAllNotifications .disableAllNotifications
  helper disable_all_notifications PrivilegedAccessManagerSettingsDisableAllNotifications positional
helper PrivilegedAccessManagerSettingsRequesterNotifications
  enumValue entitlement_assigned PrivilegedAccessManagerSettingsEntitlementAssigned
  enumValue grant_activated PrivilegedAccessManagerSettingsGrantActivated
  enumValue grant_activation_failed PrivilegedAccessManagerSettingsGrantActivationFailed
  enumValue grant_denied PrivilegedAccessManagerSettingsGrantDenied
  enumValue grant_ended PrivilegedAccessManagerSettingsGrantEnded
  enumValue grant_expired PrivilegedAccessManagerSettingsGrantExpired
  enumValue grant_externally_modified PrivilegedAccessManagerSettingsGrantExternallyModified
  enumValue grant_revoked PrivilegedAccessManagerSettingsGrantRevoked
helper PrivilegedAccessManagerSettingsServiceAccountApproverSettings
  scalar enabled bool
helper RuntimeconfigConfigIamBindingCondition
  scalar description String
  scalar expression String required
  scalar title String required
helper RuntimeconfigConfigIamMemberCondition
  scalar description String
  scalar expression String required
  scalar title String required
helper SecurityScannerScanConfigAuthentication
  helper custom_account SecurityScannerScanConfigCustomAccount
  helper google_account SecurityScannerScanConfigGoogleAccount
helper SecurityScannerScanConfigCustomAccount
  scalar login_url String required
  scalar password String required
  scalar username String required
helper SecurityScannerScanConfigGoogleAccount
  scalar password String required
  scalar username String required
helper SecurityScannerScanConfigSchedule
  scalar interval_duration_days num required
  scalar schedule_time String
helper TpuV2QueuedResourceNetworkConfig
  scalar can_ip_forward bool
  scalar enable_external_ips bool
  reference network GoogleComputeNetwork id
  scalar queue_count num
  reference subnetwork GoogleComputeSubnetwork id
helper TpuV2QueuedResourceNode
  scalar accelerator_type String
  scalar description String
  scalar runtime_version String required
  helper network_config TpuV2QueuedResourceNetworkConfig
helper TpuV2QueuedResourceNodeSpec
  scalar node_id String
  scalar parent String required
  helper node TpuV2QueuedResourceNode required
helper TpuV2QueuedResourceTpu
  helper node_spec TpuV2QueuedResourceNodeSpec repeated
helper TpuV2VmAcceleratorConfig
  scalar topology String required
  enumValue type TpuV2VmType required
helper TpuV2VmAcceleratorConfigChoice .acceleratorConfig
  helper accelerator_config TpuV2VmAcceleratorConfig required positional
helper TpuV2VmAcceleratorType .acceleratorType
  scalar accelerator_type String required positional
helper TpuV2VmDataDisks
  enumValue mode TpuV2VmMode
  reference source_disk GoogleComputeDisk id required
helper TpuV2VmNetworkConfig
  scalar can_ip_forward bool
  scalar enable_external_ips bool
  reference network GoogleComputeNetwork id
  scalar queue_count num
  reference subnetwork GoogleComputeSubnetwork id
helper TpuV2VmNetworkConfigChoice .networkConfig
  helper network_config TpuV2VmNetworkConfig required positional
helper TpuV2VmNetworkConfigs
  scalar can_ip_forward bool
  scalar enable_external_ips bool
  reference network GoogleComputeNetwork id
  scalar queue_count num
  reference subnetwork GoogleComputeSubnetwork id
helper TpuV2VmNetworkConfigsChoice .networkConfigs
  helper network_configs TpuV2VmNetworkConfigs required repeated positional
helper TpuV2VmSchedulingConfig
  scalar preemptible bool
  scalar reserved bool
  scalar spot bool
helper TpuV2VmServiceAccount
  reference email GoogleServiceAccount email
  scalar scope List<String>
helper TpuV2VmShieldedInstanceConfig
  scalar enable_secure_boot bool required
helper VertexAiEndpointIamBindingCondition
  scalar description String
  scalar expression String required
  scalar title String required
helper VertexAiEndpointIamMemberCondition
  scalar description String
  scalar expression String required
  scalar title String required
helper VertexAiFeatureGroupIamBindingCondition
  scalar description String
  scalar expression String required
  scalar title String required
helper VertexAiFeatureGroupIamMemberCondition
  scalar description String
  scalar expression String required
  scalar title String required
helper VertexAiFeatureOnlineStoreFeatureviewIamBindingCondition
  scalar description String
  scalar expression String required
  scalar title String required
helper VertexAiFeatureOnlineStoreFeatureviewIamMemberCondition
  scalar description String
  scalar expression String required
  scalar title String required
helper VertexAiFeatureOnlineStoreIamBindingCondition
  scalar description String
  scalar expression String required
  scalar title String required
helper VertexAiFeatureOnlineStoreIamMemberCondition
  scalar description String
  scalar expression String required
  scalar title String required
helper VertexAiFeaturestoreEntitytypeIamBindingCondition
  scalar description String
  scalar expression String required
  scalar title String required
helper VertexAiFeaturestoreEntitytypeIamMemberCondition
  scalar description String
  scalar expression String required
  scalar title String required
helper VertexAiFeaturestoreIamBindingCondition
  scalar description String
  scalar expression String required
  scalar title String required
helper VertexAiFeaturestoreIamMemberCondition
  scalar description String
  scalar expression String required
  scalar title String required
helper VertexAiMetadataStoreEncryptionSpec
  reference kms_key_name GoogleKmsCryptoKey id
enum ArtifactRegistryVpcscConfigVpcscPolicy
  DENY deny
  ALLOW allow
enum BigqueryAnalyticsHubDataExchangeSubscriptionRefreshPolicy
  ON_READ onRead
  ON_STALE onStale
  NEVER never
enum CesEvaluationTaskCompletionBehavior
  TASK_SATISFIED taskSatisfied
  TASK_REJECTED taskRejected
enum CesEvaluationUserGoalBehavior
  USER_GOAL_SATISFIED userGoalSatisfied
  USER_GOAL_REJECTED userGoalRejected
  USER_GOAL_IGNORED userGoalIgnored
enum CesSecuritySettingsEnforcementScope
  ENFORCEMENT_SCOPE_UNSPECIFIED enforcementScopeUnspecified
  VPCSC_ONLY vpcscOnly
  ALWAYS always
enum ComputeFutureReservationCommitmentPlan
  INVALID invalid
  THIRTY_SIX_MONTH thirtySixMonth
  TWELVE_MONTH twelveMonth
enum ComputeFutureReservationDeploymentType
  DENSE dense
  FLEXIBLE flexible
enum ComputeFutureReservationInterface
  SCSI scsi
  NVME nvme
enum ComputeFutureReservationMaintenanceInterval
  PERIODIC periodic
enum ComputeFutureReservationMode
  CALENDAR calendar
  DEFAULT defaultCase
enum ComputeFutureReservationPlanningStatus
  DRAFT draft
  SUBMITTED submitted
enum ComputeFutureReservationPreviousCommitmentTerms
  EXTEND extend
enum ComputeFutureReservationSchedulingType
  GROUPED grouped
  INDEPENDENT independent
enum ComputeFutureReservationShareType
  LOCAL local
  SPECIFIC_PROJECTS specificProjects
enum ComputeFutureReservationVmFamily
  VM_FAMILY_CLOUD_TPU_DEVICE_CT3 vmFamilyCloudTpuDeviceCt3
  VM_FAMILY_CLOUD_TPU_LITE_DEVICE_CT5L vmFamilyCloudTpuLiteDeviceCt5l
  VM_FAMILY_CLOUD_TPU_LITE_POD_SLICE_CT5LP vmFamilyCloudTpuLitePodSliceCt5lp
  VM_FAMILY_CLOUD_TPU_LITE_POD_SLICE_CT6E vmFamilyCloudTpuLitePodSliceCt6e
  VM_FAMILY_CLOUD_TPU_POD_SLICE_CT3P vmFamilyCloudTpuPodSliceCt3p
  VM_FAMILY_CLOUD_TPU_POD_SLICE_CT4P vmFamilyCloudTpuPodSliceCt4p
  VM_FAMILY_CLOUD_TPU_POD_SLICE_CT5P vmFamilyCloudTpuPodSliceCt5p
enum ComputeFutureReservationWorkloadType
  BATCH batch
  SERVING serving
  UNSPECIFIED unspecified
enum ComputeInstanceFromMachineImageConfidentialInstanceType
  BMSAI bmsai
  CCA cca
  SEV sev
  SEV_SNP sevSnp
  TDX tdx
enum ComputeInstanceFromMachineImageDesiredStatus
  RUNNING running
  SUSPENDED suspended
  TERMINATED terminated
enum ComputeInstanceFromMachineImageIgmpQuery
  IGMP_QUERY_DISABLED igmpQueryDisabled
  IGMP_QUERY_V2 igmpQueryV2
enum ComputeInstanceFromMachineImageInstanceTerminationAction
  DELETE delete
  STOP stop
enum ComputeInstanceFromMachineImageKeyRevocationActionType
  NONE none
  STOP stop
enum ComputeInstanceFromMachineImageMaintenanceInterval
  AS_NEEDED asNeeded
  PERIODIC periodic
  RECURRENT recurrent
enum ComputeInstanceFromMachineImageNetworkTier
  FIXED_STANDARD fixedStandard
  PREMIUM premium
  STANDARD standard
  STANDARD_OVERRIDES_FIXED_STANDARD standardOverridesFixedStandard
enum ComputeInstanceFromMachineImageNicType
  GVNIC gvnic
  IDPF idpf
  IRDMA irdma
  MRDMA mrdma
  VIRTIO_NET virtioNet
enum ComputeInstanceFromMachineImageOnHostMaintenance
  MIGRATE migrate
  TERMINATE terminate
enum ComputeInstanceFromMachineImageOperator
  IN inCase
  NOT_IN notIn
enum ComputeInstanceFromMachineImagePerformanceMonitoringUnit
  ARCHITECTURAL architectural
  ENHANCED enhanced
  STANDARD standard
enum ComputeInstanceFromMachineImageProvisioningModel
  FLEX_START flexStart
  RESERVATION_BOUND reservationBound
  SPOT spot
  STANDARD standard
enum ComputeInstanceFromMachineImageStackType
  IPV4_IPV6 ipv4Ipv6
  IPV4_ONLY ipv4Only
  IPV6_ONLY ipv6Only
enum ComputeInstanceFromMachineImageTotalEgressBandwidthTier
  DEFAULT defaultCase
  TIER_1 tier1
enum ComputeNetworkFirewallPolicyPacketMirroringRuleDirection
  INGRESS ingress
  EGRESS egress
enum ComputeRegionBackendBucketLoadBalancingScheme
  INTERNAL_MANAGED internalManaged
  EXTERNAL_MANAGED externalManaged
enum ComputeRegionNetworkPolicyTrafficClassificationRuleDscpMode
  AUTO auto
  CUSTOM custom
enum ComputeRegionNetworkPolicyTrafficClassificationRuleTrafficClass
  TC1 tc1
  TC2 tc2
  TC3 tc3
  TC4 tc4
  TC5 tc5
  TC6 tc6
enum ComputeRegionNetworkPolicyTrafficClassificationRuleType
  apply_traffic_classification applyTrafficClassification
enum FirebaseAiLogicConfigMode
  NONE none
  ALL all
enum FirebaseDatabaseInstanceDesiredState
  ACTIVE active
  DISABLED disabled
enum FirebaseDatabaseInstanceType
  DEFAULT_DATABASE defaultDatabase
  USER_DATABASE userDatabase
enum FirebaseHostingCustomDomainCertPreference
  GROUPED grouped
  PROJECT_GROUPED projectGrouped
  DEDICATED dedicated
enum FirebaseHostingReleaseType
  DEPLOY deploy
  ROLLBACK rollback
  SITE_DISABLE siteDisable
enum GkeHubMembershipRbacRoleBindingPredefinedRole
  UNKNOWN unknown
  ADMIN admin
  EDIT edit
  VIEW view
  ANTHOS_SUPPORT anthosSupport
enum KmsFolderKajPolicyConfigAllowedAccessReasons
  CUSTOMER_INITIATED_SUPPORT customerInitiatedSupport
  GOOGLE_INITIATED_SERVICE googleInitiatedService
  THIRD_PARTY_DATA_REQUEST thirdPartyDataRequest
  GOOGLE_INITIATED_REVIEW googleInitiatedReview
  CUSTOMER_INITIATED_ACCESS customerInitiatedAccess
  GOOGLE_INITIATED_SYSTEM_OPERATION googleInitiatedSystemOperation
  REASON_NOT_EXPECTED reasonNotExpected
  MODIFIED_CUSTOMER_INITIATED_ACCESS modifiedCustomerInitiatedAccess
  MODIFIED_GOOGLE_INITIATED_SYSTEM_OPERATION modifiedGoogleInitiatedSystemOperation
  GOOGLE_RESPONSE_TO_PRODUCTION_ALERT googleResponseToProductionAlert
  CUSTOMER_AUTHORIZED_WORKFLOW_SERVICING customerAuthorizedWorkflowServicing
enum KmsOrganizationKajPolicyConfigAllowedAccessReasons
  CUSTOMER_INITIATED_SUPPORT customerInitiatedSupport
  GOOGLE_INITIATED_SERVICE googleInitiatedService
  THIRD_PARTY_DATA_REQUEST thirdPartyDataRequest
  GOOGLE_INITIATED_REVIEW googleInitiatedReview
  CUSTOMER_INITIATED_ACCESS customerInitiatedAccess
  GOOGLE_INITIATED_SYSTEM_OPERATION googleInitiatedSystemOperation
  REASON_NOT_EXPECTED reasonNotExpected
  MODIFIED_CUSTOMER_INITIATED_ACCESS modifiedCustomerInitiatedAccess
  MODIFIED_GOOGLE_INITIATED_SYSTEM_OPERATION modifiedGoogleInitiatedSystemOperation
  GOOGLE_RESPONSE_TO_PRODUCTION_ALERT googleResponseToProductionAlert
  CUSTOMER_AUTHORIZED_WORKFLOW_SERVICING customerAuthorizedWorkflowServicing
enum KmsProjectKajPolicyConfigAllowedAccessReasons
  CUSTOMER_INITIATED_SUPPORT customerInitiatedSupport
  GOOGLE_INITIATED_SERVICE googleInitiatedService
  THIRD_PARTY_DATA_REQUEST thirdPartyDataRequest
  GOOGLE_INITIATED_REVIEW googleInitiatedReview
  CUSTOMER_INITIATED_ACCESS customerInitiatedAccess
  GOOGLE_INITIATED_SYSTEM_OPERATION googleInitiatedSystemOperation
  REASON_NOT_EXPECTED reasonNotExpected
  MODIFIED_CUSTOMER_INITIATED_ACCESS modifiedCustomerInitiatedAccess
  MODIFIED_GOOGLE_INITIATED_SYSTEM_OPERATION modifiedGoogleInitiatedSystemOperation
  GOOGLE_RESPONSE_TO_PRODUCTION_ALERT googleResponseToProductionAlert
  CUSTOMER_AUTHORIZED_WORKFLOW_SERVICING customerAuthorizedWorkflowServicing
enum NetworkSecurityAuthorizationPolicyAction
  ALLOW allow
  DENY deny
enum NetworkSecuritySacRealmSecurityService
  SECURITY_SERVICE_UNSPECIFIED securityServiceUnspecified
  PALO_ALTO_PRISMA_ACCESS paloAltoPrismaAccess
  SYMANTEC_CLOUD_SWG symantecCloudSwg
enum OsConfigGuestPoliciesArchiveType
  DEB deb
  DEB_SRC debSrc
enum OsConfigGuestPoliciesDesiredState
  INSTALLED installed
  UPDATED updated
  REMOVED removed
enum OsConfigGuestPoliciesInterpreter
  SHELL shell
  POWERSHELL powershell
enum OsConfigGuestPoliciesManager
  ANY any
  APT apt
  YUM yum
  ZYPPER zypper
  GOO goo
enum OsConfigGuestPoliciesType
  TAR tar
  TAR_GZIP tarGzip
  TAR_BZIP tarBzip
  TAR_LZMA tarLzma
  TAR_XZ tarXz
  ZIP zip
enum PrivilegedAccessManagerSettingsEntitlementAssigned
  NOTIFICATION_MODE_UNSPECIFIED notificationModeUnspecified
  ENABLED enabled
  DISABLED disabled
enum PrivilegedAccessManagerSettingsGrantActivated
  NOTIFICATION_MODE_UNSPECIFIED notificationModeUnspecified
  ENABLED enabled
  DISABLED disabled
enum PrivilegedAccessManagerSettingsGrantActivationFailed
  NOTIFICATION_MODE_UNSPECIFIED notificationModeUnspecified
  ENABLED enabled
  DISABLED disabled
enum PrivilegedAccessManagerSettingsGrantDenied
  NOTIFICATION_MODE_UNSPECIFIED notificationModeUnspecified
  ENABLED enabled
  DISABLED disabled
enum PrivilegedAccessManagerSettingsGrantEnded
  NOTIFICATION_MODE_UNSPECIFIED notificationModeUnspecified
  ENABLED enabled
  DISABLED disabled
enum PrivilegedAccessManagerSettingsGrantExpired
  NOTIFICATION_MODE_UNSPECIFIED notificationModeUnspecified
  ENABLED enabled
  DISABLED disabled
enum PrivilegedAccessManagerSettingsGrantExternallyModified
  NOTIFICATION_MODE_UNSPECIFIED notificationModeUnspecified
  ENABLED enabled
  DISABLED disabled
enum PrivilegedAccessManagerSettingsGrantRevoked
  NOTIFICATION_MODE_UNSPECIFIED notificationModeUnspecified
  ENABLED enabled
  DISABLED disabled
enum PrivilegedAccessManagerSettingsPendingApproval
  NOTIFICATION_MODE_UNSPECIFIED notificationModeUnspecified
  ENABLED enabled
  DISABLED disabled
enum SecurityScannerScanConfigExportToSecurityCommandCenter
  ENABLED enabled
  DISABLED disabled
enum SecurityScannerScanConfigTargetPlatforms
  APP_ENGINE appEngine
  COMPUTE compute
enum SecurityScannerScanConfigUserAgent
  USER_AGENT_UNSPECIFIED userAgentUnspecified
  CHROME_LINUX chromeLinux
  CHROME_ANDROID chromeAndroid
  SAFARI_IPHONE safariIphone
enum TpuV2VmMode
  READ_WRITE readWrite
  READ_ONLY readOnly
enum TpuV2VmType
  V2 v2
  V3 v3
  V4 v4
  V5LITE_POD v5litePod
  V5P v5p
  V6E v6e
end
''');
