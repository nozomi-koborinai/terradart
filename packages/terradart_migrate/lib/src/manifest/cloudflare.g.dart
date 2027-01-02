// GENERATED FILE - DO NOT EDIT
// Regenerate with `terradart wrap --migrate-manifest <this file>` (lanes: tool/providers.yaml).
// The imported decoder library describes the payload format.
import '../migrate_manifest_decoder.dart';

/// The migration manifest of `terradart_cloudflare`: one [MigrateEntry] per curated factory.
final MigrateManifest cloudflareMigrateManifest = lazyMigrateManifest(r'''
migrate-manifest 1 terradart_cloudflare caseInsensitiveEnums
resource cloudflare_access_rule CloudflareAccessRule access
  sealed =scope required merged
    account_id AccessRuleScopeAccountId
    zone_id AccessRuleScopeZoneId
  enumValue mode AccessRuleMode required
  scalar notes String
  helper configuration AccessRuleConfiguration required
  get id
  get allowed_modes List<String>
  get created_on
  get modified_on
  get account_id
  get mode
  get notes
  get zone_id
dataSource cloudflare_access_rule DataCloudflareAccessRule access
  sealed =scope required merged
    account_id DataAccessRuleScopeAccountId
    zone_id DataAccessRuleScopeZoneId
  sealed =lookup required merged
    rule_id DataAccessRuleLookupRuleId
    filter DataAccessRuleLookupFilter
  get id
  get allowed_modes List<String>
  get created_on
  get mode
  get modified_on
  get notes
  get account_id
  get rule_id
  get zone_id
dataSource cloudflare_access_rules DataCloudflareAccessRules access
  sealed =scope required merged
    account_id DataAccessRulesScopeAccountId
    zone_id DataAccessRulesScopeZoneId
  enumValue direction DataAccessRulesDirection
  enumValue match DataAccessRulesMatch
  scalar max_items num
  enumValue mode DataAccessRulesMode
  scalar notes String
  enumValue order DataAccessRulesOrder
  helper configuration DataAccessRulesConfiguration
  get account_id
  get direction
  get match
  get max_items num
  get mode
  get notes
  get order
  get zone_id
resource cloudflare_account CloudflareAccount account
  scalar name String required
  scalar standalone bool
  enumValue type AccountType
  helper managed_by AccountManagedBy
  helper settings AccountSettings
  helper unit AccountUnit
  get name
  get id
  get created_on
  get standalone bool
  get type
dataSource cloudflare_account DataCloudflareAccount account
  sealed =lookup required merged
    account_id DataAccountLookupAccountId
    filter DataAccountLookupFilter
  get name
  get id
  get created_on
  get type
  get account_id
dataSource cloudflare_account_api_token_permission_groups DataCloudflareAccountApiTokenPermissionGroups account
  reference account_id CloudflareAccount id
  scalar name String
  scalar scope String
  get name
  get account_id
  get scope
dataSource cloudflare_account_api_token_permission_groups_list DataCloudflareAccountApiTokenPermissionGroupsList account
  reference account_id CloudflareAccount id
  scalar max_items num
  scalar name String
  scalar scope String
  get name
  get account_id
  get max_items num
  get scope
resource cloudflare_account_dns_settings CloudflareAccountDnsSettings account
  reference account_id CloudflareAccount id required
  scalar enforce_dns_only bool
  helper zone_defaults AccountDnsSettingsZoneDefaults
  get account_id
  get enforce_dns_only bool
dataSource cloudflare_account_dns_settings DataCloudflareAccountDnsSettings account
  reference account_id CloudflareAccount id
  get enforce_dns_only bool
  get account_id
resource cloudflare_account_dns_settings_internal_view CloudflareAccountDnsSettingsInternalView account
  reference account_id CloudflareAccount id required
  scalar name String required
  reference zones CloudflareZone id required repeated bare
  get name
  get id
  get created_time
  get modified_time
  get account_id
  get zones List<String>
dataSource cloudflare_account_dns_settings_internal_view DataCloudflareAccountDnsSettingsInternalView account
  reference account_id CloudflareAccount id
  sealed =lookup required merged
    view_id DataAccountDnsSettingsInternalViewLookupViewId
    filter DataAccountDnsSettingsInternalViewLookupFilter
  get name
  get id
  get created_time
  get modified_time
  get zones List<String>
  get account_id
  get view_id
dataSource cloudflare_account_dns_settings_internal_views DataCloudflareAccountDnsSettingsInternalViews account
  reference account_id CloudflareAccount id
  enumValue direction DataAccountDnsSettingsInternalViewsDirection
  enumValue match DataAccountDnsSettingsInternalViewsMatch
  scalar max_items num
  enumValue order DataAccountDnsSettingsInternalViewsOrder
  reference zone_id CloudflareZone id
  reference zone_name CloudflareZone name
  helper name DataAccountDnsSettingsInternalViewsName
  get account_id
  get direction
  get match
  get max_items num
  get order
  get zone_id
  get zone_name
resource cloudflare_account_member CloudflareAccountMember account
  reference account_id CloudflareAccount id required
  scalar email String required
  sealed =access required merged
    roles AccountMemberAccessRoles
    policies AccountMemberAccessPolicies
  enumValue status AccountMemberStatus
  get id
  get account_id
  get email
  get roles List<String>
  get status
dataSource cloudflare_account_member DataCloudflareAccountMember account
  reference account_id CloudflareAccount id
  sealed =lookup required merged
    member_id DataAccountMemberLookupMemberId
    filter DataAccountMemberLookupFilter
  get id
  get email
  get status
  get account_id
  get member_id
dataSource cloudflare_account_members DataCloudflareAccountMembers account
  reference account_id CloudflareAccount id
  enumValue direction DataAccountMembersDirection
  scalar max_items num
  enumValue order DataAccountMembersOrder
  enumValue status DataAccountMembersStatus
  get account_id
  get direction
  get max_items num
  get order
  get status
dataSource cloudflare_account_permission_group DataCloudflareAccountPermissionGroup account
  reference account_id CloudflareAccount id required
  scalar permission_group_id String required
  get name
  get id
  get account_id
  get permission_group_id
dataSource cloudflare_account_permission_groups DataCloudflareAccountPermissionGroups account
  reference account_id CloudflareAccount id
  scalar id String
  scalar label String
  scalar max_items num
  scalar name String
  get name
  get id
  get account_id
  get label
  get max_items num
dataSource cloudflare_account_role DataCloudflareAccountRole account
  reference account_id CloudflareAccount id required
  scalar role_id String required
  get name
  get id
  get description
  get account_id
  get role_id
dataSource cloudflare_account_roles DataCloudflareAccountRoles account
  reference account_id CloudflareAccount id
  scalar max_items num
  get account_id
  get max_items num
resource cloudflare_account_subscription CloudflareAccountSubscription account
  reference account_id CloudflareAccount id
  enumValue frequency AccountSubscriptionFrequency
  helper rate_plan AccountSubscriptionRatePlan
  get id
  get currency
  get current_period_end
  get current_period_start
  get price num
  get state
  get account_id
  get frequency
dataSource cloudflare_account_subscription DataCloudflareAccountSubscription account
  sealed =scope required merged
    account_id DataAccountSubscriptionScopeAccountId
    zone_id DataAccountSubscriptionScopeZoneId
  get id
  get currency
  get current_period_end
  get current_period_start
  get frequency
  get price num
  get state
  get account_id
  get zone_id
resource cloudflare_account_token CloudflareAccountToken account
  reference account_id CloudflareAccount id required
  scalar expires_on String
  scalar name String required
  scalar not_before String
  enumValue status AccountTokenStatus
  helper condition AccountTokenCondition
  helper policies AccountTokenPolicies required repeated
  get name
  get id
  get creator_email_at_creation
  get issued_on
  get last_used_on
  get modified_on
  get provisioner_id
  get provisioner_type
  get token_prefix
  get token_suffix
  get value
  get account_id
  get expires_on
  get not_before
  get status
  sensitive value
dataSource cloudflare_account_token DataCloudflareAccountToken account
  reference account_id CloudflareAccount id
  sealed =lookup required merged
    token_id DataAccountTokenLookupTokenId
    filter DataAccountTokenLookupFilter
  get name
  get id
  get creator_email_at_creation
  get expires_on
  get issued_on
  get last_used_on
  get modified_on
  get not_before
  get provisioner_id
  get provisioner_type
  get status
  get token_prefix
  get token_suffix
  get account_id
  get token_id
dataSource cloudflare_account_tokens DataCloudflareAccountTokens account
  reference account_id CloudflareAccount id
  enumValue direction DataAccountTokensDirection
  scalar include_expired bool
  scalar max_items num
  get account_id
  get direction
  get include_expired bool
  get max_items num
dataSource cloudflare_accounts DataCloudflareAccounts data
  enumValue direction DataAccountsDirection
  scalar max_items num
  scalar name String
  get name
  get direction
  get max_items num
resource cloudflare_address_map CloudflareAddressMap address_map
  reference account_id CloudflareAccount id required
  scalar default_sni String
  scalar description String
  scalar enabled bool
  scalar ips List<String>
  helper memberships AddressMapMemberships repeated
  get id
  get can_delete bool
  get can_modify_ips bool
  get created_at
  get modified_at
  get account_id
  get default_sni
  get description
  get enabled bool
  get ips List<String>
dataSource cloudflare_address_map DataCloudflareAddressMap address_map
  reference account_id CloudflareAccount id
  scalar address_map_id String required
  get id
  get can_delete bool
  get can_modify_ips bool
  get created_at
  get default_sni
  get description
  get enabled bool
  get modified_at
  get account_id
  get address_map_id
dataSource cloudflare_address_maps DataCloudflareAddressMaps data
  reference account_id CloudflareAccount id
  scalar max_items num
  get account_id
  get max_items num
resource cloudflare_ai_gateway CloudflareAiGateway ai
  reference account_id CloudflareAccount id required
  scalar authentication bool
  scalar byok_only bool
  scalar cache_invalidate_on_update bool required
  scalar cache_ttl num required
  scalar collect_logs bool required
  scalar id String required
  scalar log_classification bool
  scalar log_management num
  enumValue log_management_strategy AiGatewayLogManagementStrategy
  scalar logpush bool
  scalar logpush_public_key String
  scalar multiprovider_enabled bool
  scalar rate_limiting_interval num required
  scalar rate_limiting_limit num required
  enumValue rate_limiting_technique AiGatewayRateLimitingTechnique
  enumValue retry_backoff AiGatewayRetryBackoff
  scalar retry_delay num
  scalar retry_max_attempts num
  scalar store_id String
  enumValue workers_ai_billing_mode AiGatewayWorkersAiBillingMode
  scalar zdr bool
  helper dlp AiGatewayDlp
  helper guardrails AiGatewayGuardrails
  helper otel AiGatewayOtel repeated
  helper spend_limits AiGatewaySpendLimits
  helper stripe AiGatewayStripe
  get id
  get created_at
  get fedramp_level
  get fedramp_mode
  get internal_id
  get is_default bool
  get modified_at
  get account_id
  get authentication bool
  get byok_only bool
  get cache_invalidate_on_update bool
  get cache_ttl num
  get collect_logs bool
  get log_classification bool
  get log_management num
  get log_management_strategy
  get logpush bool
  get logpush_public_key
  get multiprovider_enabled bool
  get rate_limiting_interval num
  get rate_limiting_limit num
  get rate_limiting_technique
  get retry_backoff
  get retry_delay num
  get retry_max_attempts num
  get store_id
  get workers_ai_billing_mode
  get zdr bool
dataSource cloudflare_ai_gateway DataCloudflareAiGateway ai
  reference account_id CloudflareAccount id
  sealed =lookup required merged
    id DataAiGatewayLookupId
    filter DataAiGatewayLookupFilter
  get id
  get authentication bool
  get byok_only bool
  get cache_invalidate_on_update bool
  get cache_ttl num
  get collect_logs bool
  get created_at
  get fedramp_level
  get fedramp_mode
  get internal_id
  get is_default bool
  get log_classification bool
  get log_management num
  get log_management_strategy
  get logpush bool
  get logpush_public_key
  get modified_at
  get multiprovider_enabled bool
  get rate_limiting_interval num
  get rate_limiting_limit num
  get rate_limiting_technique
  get retry_backoff
  get retry_delay num
  get retry_max_attempts num
  get store_id
  get workers_ai_billing_mode
  get zdr bool
  get account_id
resource cloudflare_ai_gateway_dynamic_routing CloudflareAiGatewayDynamicRouting ai
  reference account_id CloudflareAccount id required
  reference gateway_id CloudflareAiGateway id required
  scalar name String required
  helper elements AiGatewayDynamicRoutingElements required repeated
  get name
  get id
  get created_at
  get modified_at
  get success bool
  get account_id
  get gateway_id
dataSource cloudflare_ai_gateway_dynamic_routing DataCloudflareAiGatewayDynamicRouting ai
  reference account_id CloudflareAccount id
  reference gateway_id CloudflareAiGateway id required
  scalar id String required
  get name
  get id
  get created_at
  get modified_at
  get account_id
  get gateway_id
dataSource cloudflare_ai_gateways DataCloudflareAiGateways ai
  reference account_id CloudflareAccount id
  scalar max_items num
  scalar search String
  get account_id
  get max_items num
  get search
resource cloudflare_ai_search_instance CloudflareAiSearchInstance ai
  reference account_id CloudflareAccount id required
  reference ai_gateway_id CloudflareAiGateway id
  scalar aisearch_model String
  scalar cache bool
  enumValue cache_threshold AiSearchInstanceCacheThreshold
  scalar cache_ttl num
  scalar chunk bool
  scalar chunk_overlap num
  scalar chunk_size num
  scalar embedding_model String
  enumValue fusion_method AiSearchInstanceFusionMethod
  scalar hybrid_search_enabled bool
  scalar id String required
  scalar max_num_results num
  reference namespace CloudflareAiSearchNamespace name
  scalar paused bool
  scalar reranking bool
  scalar reranking_model String
  scalar rewrite_model String
  scalar rewrite_query bool
  scalar score_threshold num
  scalar source String
  scalar summarization bool
  scalar summarization_model String
  scalar sync_interval num
  scalar system_prompt_aisearch String
  scalar system_prompt_index_summarization String
  scalar system_prompt_rewrite_query String
  reference token_id CloudflareAiSearchToken id
  enumValue type AiSearchInstanceType
  helper custom_metadata AiSearchInstanceCustomMetadata repeated
  helper index_method AiSearchInstanceIndexMethod
  helper indexing_options AiSearchInstanceIndexingOptions
  helper metadata AiSearchInstanceMetadata
  helper public_endpoint_params AiSearchInstancePublicEndpointParams
  helper retrieval_options AiSearchInstanceRetrievalOptions
  helper source_params AiSearchInstanceSourceParams
  get id
  get created_at
  get created_by
  get enable bool
  get engine_version num
  get last_activity
  get modified_at
  get modified_by
  get public_endpoint_id
  get status
  get account_id
  get ai_gateway_id
  get aisearch_model
  get cache bool
  get cache_threshold
  get cache_ttl num
  get chunk bool
  get chunk_overlap num
  get chunk_size num
  get embedding_model
  get fusion_method
  get hybrid_search_enabled bool
  get max_num_results num
  get namespace
  get paused bool
  get reranking bool
  get reranking_model
  get rewrite_model
  get rewrite_query bool
  get score_threshold num
  get source
  get summarization bool
  get summarization_model
  get sync_interval num
  get system_prompt_aisearch
  get system_prompt_index_summarization
  get system_prompt_rewrite_query
  get token_id
  get type
dataSource cloudflare_ai_search_instance DataCloudflareAiSearchInstance ai
  reference account_id CloudflareAccount id
  sealed =lookup required merged
    id DataAiSearchInstanceLookupId
    filter DataAiSearchInstanceLookupFilter
  reference namespace CloudflareAiSearchNamespace name
  get id
  get ai_gateway_id
  get aisearch_model
  get cache bool
  get cache_threshold
  get cache_ttl num
  get chunk_overlap num
  get chunk_size num
  get created_at
  get created_by
  get embedding_model
  get enable bool
  get engine_version num
  get fusion_method
  get hybrid_search_enabled bool
  get last_activity
  get max_num_results num
  get modified_at
  get modified_by
  get paused bool
  get public_endpoint_id
  get reranking bool
  get reranking_model
  get rewrite_model
  get rewrite_query bool
  get score_threshold num
  get source
  get status
  get sync_interval num
  get token_id
  get type
  get account_id
  get namespace
dataSource cloudflare_ai_search_instances DataCloudflareAiSearchInstances ai
  reference account_id CloudflareAccount id
  scalar hostname String
  scalar max_items num
  reference namespace CloudflareAiSearchNamespace name
  enumValue order_by DataAiSearchInstancesOrderBy
  enumValue order_by_direction DataAiSearchInstancesOrderByDirection
  scalar search String
  get account_id
  get hostname
  get max_items num
  get namespace
  get order_by
  get order_by_direction
  get search
resource cloudflare_ai_search_namespace CloudflareAiSearchNamespace ai
  reference account_id CloudflareAccount id required
  scalar description String
  scalar name String required
  helper public_endpoint_params AiSearchNamespacePublicEndpointParams
  get name
  get id
  get created_at
  get public_endpoint_id
  get account_id
  get description
dataSource cloudflare_ai_search_namespace DataCloudflareAiSearchNamespace ai
  reference account_id CloudflareAccount id required
  sealed =lookup required merged
    name DataAiSearchNamespaceLookupName
    filter DataAiSearchNamespaceLookupFilter
  get name
  get id
  get created_at
  get description
  get public_endpoint_id
  get account_id
dataSource cloudflare_ai_search_namespaces DataCloudflareAiSearchNamespaces ai
  reference account_id CloudflareAccount id required
  scalar max_items num
  scalar search String
  get account_id
  get max_items num
  get search
resource cloudflare_ai_search_token CloudflareAiSearchToken ai
  reference account_id CloudflareAccount id required
  reference cf_api_id CloudflareApiToken id required
  scalar cf_api_key String required
  scalar legacy bool
  scalar name String required
  get name
  get id
  get created_at
  get created_by
  get enabled bool
  get modified_at
  get modified_by
  get account_id
  get cf_api_id
  get cf_api_key
  get legacy bool
  sensitive cf_api_key
dataSource cloudflare_ai_search_token DataCloudflareAiSearchToken ai
  reference account_id CloudflareAccount id
  sealed =lookup required merged
    id DataAiSearchTokenLookupId
    filter DataAiSearchTokenLookupFilter
  get name
  get id
  get cf_api_id
  get created_at
  get created_by
  get enabled bool
  get legacy bool
  get modified_at
  get modified_by
  get account_id
dataSource cloudflare_ai_search_tokens DataCloudflareAiSearchTokens ai
  reference account_id CloudflareAccount id
  scalar max_items num
  scalar search String
  get account_id
  get max_items num
  get search
resource cloudflare_ai_security CloudflareAiSecurity ai
  reference zone_id CloudflareZone id required
  scalar enabled bool
  get id
  get enabled bool
  get zone_id
dataSource cloudflare_ai_security DataCloudflareAiSecurity ai
  reference zone_id CloudflareZone id required
  get id
  get enabled bool
  get zone_id
resource cloudflare_ai_security_custom_topics CloudflareAiSecurityCustomTopics ai
  reference zone_id CloudflareZone id required
  helper topics AiSecurityCustomTopics repeated
  get id
  get zone_id
dataSource cloudflare_ai_security_custom_topics DataCloudflareAiSecurityCustomTopics ai
  reference zone_id CloudflareZone id required
  get id
  get zone_id
resource cloudflare_api_shield CloudflareApiShield api_shield
  scalar normalize bool
  reference zone_id CloudflareZone id required
  helper auth_id_characteristics ApiShieldAuthIdCharacteristics required repeated
  get id
  get normalize bool
  get zone_id
dataSource cloudflare_api_shield DataCloudflareApiShield api_shield
  scalar normalize bool
  reference zone_id CloudflareZone id
  get id
  get normalize bool
  get zone_id
resource cloudflare_api_shield_discovery_operation CloudflareApiShieldDiscoveryOperation api_shield
  scalar discovery_id String required
  enumValue state ApiShieldDiscoveryOperationState
  reference zone_id CloudflareZone id required
  get discovery_id
  get state
  get zone_id
dataSource cloudflare_api_shield_discovery_operations DataCloudflareApiShieldDiscoveryOperations api_shield
  scalar diff bool
  enumValue direction DataApiShieldDiscoveryOperationsDirection
  scalar endpoint String
  scalar host List<String>
  scalar max_items num
  scalar method List<String>
  enumValue order DataApiShieldDiscoveryOperationsOrder
  enumValue origin DataApiShieldDiscoveryOperationsOrigin
  enumValue state DataApiShieldDiscoveryOperationsState
  reference zone_id CloudflareZone id
  get diff bool
  get direction
  get endpoint
  get host List<String>
  get max_items num
  get method List<String>
  get order
  get origin
  get state
  get zone_id
resource cloudflare_api_shield_operation CloudflareApiShieldOperation api_shield
  scalar endpoint String required
  scalar host String required
  enumValue method ApiShieldOperationMethod required
  reference zone_id CloudflareZone id required
  get id
  get last_updated
  get operation_id
  get endpoint
  get host
  get method
  get zone_id
dataSource cloudflare_api_shield_operation DataCloudflareApiShieldOperation api_shield
  enumValue feature DataApiShieldOperationFeature repeated bare
  sealed =lookup required merged
    operation_id DataApiShieldOperationLookupOperationId
    filter DataApiShieldOperationLookupFilter
  scalar with_schemas bool
  reference zone_id CloudflareZone id
  get id
  get endpoint
  get host
  get last_updated
  get method
  get feature List<String>
  get operation_id
  get with_schemas bool
  get zone_id
resource cloudflare_api_shield_operation_schema_validation_settings CloudflareApiShieldOperationSchemaValidationSettings api_shield
  enumValue mitigation_action ApiShieldOperationSchemaValidationSettingsMitigationAction
  reference operation_id CloudflareApiShieldOperation id required
  reference zone_id CloudflareZone id required
  get id
  get mitigation_action
  get operation_id
  get zone_id
dataSource cloudflare_api_shield_operation_schema_validation_settings DataCloudflareApiShieldOperationSchemaValidationSettings api_shield
  reference operation_id CloudflareApiShieldOperation id required
  reference zone_id CloudflareZone id
  get mitigation_action
  get operation_id
  get zone_id
dataSource cloudflare_api_shield_operations DataCloudflareApiShieldOperations api_shield
  enumValue direction DataApiShieldOperationsDirection
  scalar endpoint String
  enumValue feature DataApiShieldOperationsFeature repeated bare
  scalar host List<String>
  scalar max_items num
  scalar method List<String>
  enumValue order DataApiShieldOperationsOrder
  reference zone_id CloudflareZone id
  get direction
  get endpoint
  get feature List<String>
  get host List<String>
  get max_items num
  get method List<String>
  get order
  get zone_id
resource cloudflare_api_shield_schema CloudflareApiShieldSchema api_shield
  scalar file String required
  enumValue kind ApiShieldSchemaKind required
  scalar name String
  scalar omit_source bool
  scalar schema_id String
  enumValue validation_enabled ApiShieldSchemaValidationEnabled
  reference zone_id CloudflareZone id required
  get name
  get kind=kindAttr
  get created_at
  get source
  get file
  get omit_source bool
  get schema_id
  get validation_enabled
  get zone_id
dataSource cloudflare_api_shield_schema DataCloudflareApiShieldSchema api_shield
  scalar omit_source bool
  scalar schema_id String required
  reference zone_id CloudflareZone id
  get name
  get kind=kindAttr
  get created_at
  get source
  get validation_enabled bool
  get omit_source bool
  get schema_id
  get zone_id
resource cloudflare_api_shield_schema_validation_settings CloudflareApiShieldSchemaValidationSettings api_shield
  enumValue validation_default_mitigation_action ApiShieldSchemaValidationSettingsValidationDefaultMitigationAction required
  enumValue validation_override_mitigation_action ApiShieldSchemaValidationSettingsValidationOverrideMitigationAction
  reference zone_id CloudflareZone id required
  get id
  get validation_default_mitigation_action
  get validation_override_mitigation_action
  get zone_id
dataSource cloudflare_api_shield_schema_validation_settings DataCloudflareApiShieldSchemaValidationSettings api_shield
  reference zone_id CloudflareZone id
  get id
  get validation_default_mitigation_action
  get validation_override_mitigation_action
  get zone_id
dataSource cloudflare_api_shield_schemas DataCloudflareApiShieldSchemas api_shield
  scalar max_items num
  scalar omit_source bool
  scalar validation_enabled bool
  reference zone_id CloudflareZone id
  get max_items num
  get omit_source bool
  get validation_enabled bool
  get zone_id
resource cloudflare_api_token CloudflareApiToken account
  scalar expires_on String
  scalar name String required
  scalar not_before String
  enumValue status ApiTokenStatus
  helper condition ApiTokenCondition
  helper policies ApiTokenPolicies required repeated
  get name
  get id
  get creator_email_at_creation
  get issued_on
  get last_used_on
  get modified_on
  get provisioner_id
  get provisioner_type
  get token_prefix
  get token_suffix
  get value
  get expires_on
  get not_before
  get status
  sensitive value
dataSource cloudflare_api_token DataCloudflareApiToken account
  sealed =lookup required merged
    token_id DataApiTokenLookupTokenId
    filter DataApiTokenLookupFilter
  get name
  get id
  get creator_email_at_creation
  get expires_on
  get issued_on
  get last_used_on
  get modified_on
  get not_before
  get provisioner_id
  get provisioner_type
  get status
  get token_prefix
  get token_suffix
  get token_id
dataSource cloudflare_api_token_permission_groups_list DataCloudflareApiTokenPermissionGroupsList account
  scalar max_items num
  scalar name String
  scalar scope String
  get name
  get max_items num
  get scope
dataSource cloudflare_api_tokens DataCloudflareApiTokens data
  enumValue direction DataApiTokensDirection
  scalar include_expired bool
  scalar max_items num
  get direction
  get include_expired bool
  get max_items num
resource cloudflare_argo_smart_routing CloudflareArgoSmartRouting argo
  enumValue value ArgoSmartRoutingValue required
  reference zone_id CloudflareZone id required
  get id
  get editable bool
  get modified_on
  get value
  get zone_id
dataSource cloudflare_argo_smart_routing DataCloudflareArgoSmartRouting argo
  reference zone_id CloudflareZone id
  get id
  get editable bool
  get modified_on
  get value
  get zone_id
resource cloudflare_argo_tiered_caching CloudflareArgoTieredCaching argo
  enumValue value ArgoTieredCachingValue required
  reference zone_id CloudflareZone id required
  get id
  get editable bool
  get modified_on
  get value
  get zone_id
dataSource cloudflare_argo_tiered_caching DataCloudflareArgoTieredCaching argo
  reference zone_id CloudflareZone id
  get id
  get editable bool
  get modified_on
  get value
  get zone_id
resource cloudflare_authenticated_origin_pulls CloudflareAuthenticatedOriginPulls ssl
  reference zone_id CloudflareZone id required
  helper config AuthenticatedOriginPullsConfig required repeated
  get id
  get cert_id
  get cert_status
  get cert_updated_at
  get cert_uploaded_on
  get certificate
  get created_at
  get enabled bool
  get expires_on
  get hostname
  get issuer
  get private_key
  get serial_number
  get signature
  get status
  get updated_at
  get zone_id
  sensitive private_key
dataSource cloudflare_authenticated_origin_pulls DataCloudflareAuthenticatedOriginPulls ssl
  scalar hostname String required
  reference zone_id CloudflareZone id required
  get cert_id
  get cert_status
  get cert_updated_at
  get cert_uploaded_on
  get certificate
  get created_at
  get enabled bool
  get expires_on
  get issuer
  get serial_number
  get signature
  get status
  get updated_at
  get hostname
  get zone_id
resource cloudflare_authenticated_origin_pulls_certificate CloudflareAuthenticatedOriginPullsCertificate ssl
  scalar certificate String required
  scalar private_key String required
  reference zone_id CloudflareZone id required
  get id
  get certificate_id
  get enabled bool
  get expires_on
  get issuer
  get serial_number
  get signature
  get status
  get uploaded_on
  get certificate
  get private_key
  get zone_id
  sensitive private_key
dataSource cloudflare_authenticated_origin_pulls_certificate DataCloudflareAuthenticatedOriginPullsCertificate ssl
  scalar certificate_id String required
  reference zone_id CloudflareZone id required
  get id
  get certificate
  get expires_on
  get issuer
  get serial_number
  get signature
  get status
  get uploaded_on
  get certificate_id
  get zone_id
dataSource cloudflare_authenticated_origin_pulls_certificates DataCloudflareAuthenticatedOriginPullsCertificates ssl
  scalar max_items num
  reference zone_id CloudflareZone id required
  get max_items num
  get zone_id
resource cloudflare_authenticated_origin_pulls_hostname_certificate CloudflareAuthenticatedOriginPullsHostnameCertificate ssl
  scalar certificate String required
  scalar private_key String required
  reference zone_id CloudflareZone id required
  get id
  get expires_on
  get issuer
  get serial_number
  get signature
  get status
  get uploaded_on
  get certificate
  get private_key
  get zone_id
  sensitive private_key
dataSource cloudflare_authenticated_origin_pulls_hostname_certificate DataCloudflareAuthenticatedOriginPullsHostnameCertificate ssl
  scalar certificate_id String required
  reference zone_id CloudflareZone id required
  get id
  get certificate
  get expires_on
  get issuer
  get serial_number
  get signature
  get status
  get uploaded_on
  get certificate_id
  get zone_id
dataSource cloudflare_authenticated_origin_pulls_hostname_certificates DataCloudflareAuthenticatedOriginPullsHostnameCertificates ssl
  scalar max_items num
  reference zone_id CloudflareZone id required
  get max_items num
  get zone_id
resource cloudflare_authenticated_origin_pulls_settings CloudflareAuthenticatedOriginPullsSettings ssl
  scalar enabled bool required
  reference zone_id CloudflareZone id required
  get id
  get enabled bool
  get zone_id
dataSource cloudflare_authenticated_origin_pulls_settings DataCloudflareAuthenticatedOriginPullsSettings ssl
  reference zone_id CloudflareZone id
  get id
  get enabled bool
  get zone_id
resource cloudflare_bot_management CloudflareBotManagement security
  scalar ai_bots_migration_opt_out bool
  enumValue ai_bots_protection BotManagementAiBotsProtection
  enumValue ai_training BotManagementAiTraining
  enumValue ai_user BotManagementAiUser
  enumValue aisearch BotManagementAisearch
  scalar auto_update_model bool
  scalar bm_cookie_enabled bool
  scalar bot_preference_sync_enabled bool
  enumValue cf_robots_variant BotManagementCfRobotsVariant
  enumValue content_bots_protection BotManagementContentBotsProtection
  enumValue crawler_protection BotManagementCrawlerProtection
  scalar enable_js bool
  scalar fight_mode bool
  scalar is_robots_txt_managed bool
  scalar jsd_api_results_enabled bool
  scalar optimize_wordpress bool
  enumValue sbfm_definitely_automated BotManagementSbfmDefinitelyAutomated
  enumValue sbfm_likely_automated BotManagementSbfmLikelyAutomated
  scalar sbfm_static_resource_protection bool
  enumValue sbfm_verified_bots BotManagementSbfmVerifiedBots
  scalar suppress_session_score bool
  reference zone_id CloudflareZone id required
  helper ai_agents BotManagementAiAgents
  get id
  get using_latest_model bool
  get ai_bots_migration_opt_out bool
  get ai_bots_protection
  get ai_training
  get ai_user
  get aisearch
  get auto_update_model bool
  get bm_cookie_enabled bool
  get bot_preference_sync_enabled bool
  get cf_robots_variant
  get content_bots_protection
  get crawler_protection
  get enable_js bool
  get fight_mode bool
  get is_robots_txt_managed bool
  get jsd_api_results_enabled bool
  get optimize_wordpress bool
  get sbfm_definitely_automated
  get sbfm_likely_automated
  get sbfm_static_resource_protection bool
  get sbfm_verified_bots
  get suppress_session_score bool
  get zone_id
dataSource cloudflare_bot_management DataCloudflareBotManagement security
  reference zone_id CloudflareZone id
  get id
  get ai_bots_migration_opt_out bool
  get ai_bots_protection
  get ai_training
  get ai_user
  get aisearch
  get auto_update_model bool
  get bm_cookie_enabled bool
  get bot_preference_sync_enabled bool
  get cf_robots_variant
  get content_bots_protection
  get crawler_protection
  get enable_js bool
  get fight_mode bool
  get is_robots_txt_managed bool
  get jsd_api_results_enabled bool
  get optimize_wordpress bool
  get sbfm_definitely_automated
  get sbfm_likely_automated
  get sbfm_static_resource_protection bool
  get sbfm_verified_bots
  get suppress_session_score bool
  get using_latest_model bool
  get zone_id
dataSource cloudflare_botnet_feed_config_asn DataCloudflareBotnetFeedConfigAsn data
  reference account_id CloudflareAccount id
  get asn num
  get account_id
resource cloudflare_byo_ip_prefix CloudflareByoIpPrefix byo_ip
  reference account_id CloudflareAccount id required
  scalar asn num required
  scalar cidr String required
  scalar delegate_loa_creation bool
  scalar description String
  scalar loa_document_id String
  get id
  get advertised bool
  get advertised_modified_at
  get approved
  get asn_ownership_validation_state
  get aspa_validation_state
  get created_at
  get irr_validation_state
  get modified_at
  get on_demand_enabled bool
  get on_demand_locked bool
  get ownership_validation_state
  get ownership_validation_token
  get rpki_validation_state
  get account_id
  get asn num
  get cidr
  get delegate_loa_creation bool
  get description
  get loa_document_id
dataSource cloudflare_byo_ip_prefix DataCloudflareByoIpPrefix byo_ip
  reference account_id CloudflareAccount id
  scalar prefix_id String required
  get id
  get advertised bool
  get advertised_modified_at
  get approved
  get asn num
  get asn_ownership_validation_state
  get aspa_validation_state
  get cidr
  get created_at
  get delegate_loa_creation bool
  get description
  get irr_validation_state
  get loa_document_id
  get modified_at
  get on_demand_enabled bool
  get on_demand_locked bool
  get ownership_validation_state
  get ownership_validation_token
  get rpki_validation_state
  get account_id
  get prefix_id
dataSource cloudflare_byo_ip_prefixes DataCloudflareByoIpPrefixes byo_ip
  reference account_id CloudflareAccount id
  scalar max_items num
  get account_id
  get max_items num
resource cloudflare_calls_sfu_app CloudflareCallsSfuApp calls
  reference account_id CloudflareAccount id required
  scalar app_id String
  scalar name String
  get name
  get created
  get modified
  get secret
  get uid
  get account_id
  get app_id
  sensitive secret
dataSource cloudflare_calls_sfu_app DataCloudflareCallsSfuApp calls
  reference account_id CloudflareAccount id required
  scalar app_id String required
  get name
  get created
  get modified
  get uid
  get account_id
  get app_id
dataSource cloudflare_calls_sfu_apps DataCloudflareCallsSfuApps calls
  reference account_id CloudflareAccount id
  scalar max_items num
  get account_id
  get max_items num
resource cloudflare_calls_turn_app CloudflareCallsTurnApp calls
  reference account_id CloudflareAccount id required
  scalar key_id String
  scalar name String
  get name
  get created
  get key
  get modified
  get uid
  get account_id
  get key_id
  sensitive key
dataSource cloudflare_calls_turn_app DataCloudflareCallsTurnApp calls
  reference account_id CloudflareAccount id required
  scalar key_id String required
  get name
  get created
  get modified
  get uid
  get account_id
  get key_id
dataSource cloudflare_calls_turn_apps DataCloudflareCallsTurnApps calls
  reference account_id CloudflareAccount id
  scalar max_items num
  get account_id
  get max_items num
resource cloudflare_certificate_authorities_hostname_associations CloudflareCertificateAuthoritiesHostnameAssociations ssl
  scalar hostnames List<String>
  reference mtls_certificate_id CloudflareMtlsCertificate id
  reference zone_id CloudflareZone id required
  get id
  get hostnames List<String>
  get mtls_certificate_id
  get zone_id
dataSource cloudflare_certificate_authorities_hostname_associations DataCloudflareCertificateAuthoritiesHostnameAssociations ssl
  reference mtls_certificate_id CloudflareMtlsCertificate id
  reference zone_id CloudflareZone id
  get id
  get hostnames List<String>
  get mtls_certificate_id
  get zone_id
resource cloudflare_certificate_pack CloudflareCertificatePack ssl
  enumValue certificate_authority CertificatePackCertificateAuthority required
  scalar cloudflare_branding bool
  scalar hosts List<String>
  enumValue type CertificatePackType required
  enumValue validation_method CertificatePackValidationMethod required
  scalar validity_days num required
  reference zone_id CloudflareZone id required
  get id
  get primary_certificate
  get status
  get certificate_authority
  get cloudflare_branding bool
  get hosts List<String>
  get type
  get validation_method
  get validity_days num
  get zone_id
dataSource cloudflare_certificate_pack DataCloudflareCertificatePack ssl
  sealed =lookup required merged
    certificate_pack_id DataCertificatePackLookupCertificatePackId
    filter DataCertificatePackLookupFilter
  reference zone_id CloudflareZone id
  get id
  get certificate_authority
  get cloudflare_branding bool
  get hosts List<String>
  get primary_certificate
  get status
  get type
  get validation_method
  get validity_days num
  get certificate_pack_id
  get zone_id
dataSource cloudflare_certificate_packs DataCloudflareCertificatePacks data
  enumValue deploy DataCertificatePacksDeploy
  scalar max_items num
  enumValue status DataCertificatePacksStatus
  reference zone_id CloudflareZone id
  get deploy
  get max_items num
  get status
  get zone_id
resource cloudflare_client_certificate CloudflareClientCertificate ssl
  scalar csr String required
  scalar reactivate bool
  scalar validity_days num required
  reference zone_id CloudflareZone id required
  get id
  get certificate
  get common_name
  get country
  get expires_on
  get fingerprint_sha256
  get issued_on
  get location
  get organization
  get organizational_unit
  get serial_number
  get signature
  get ski
  get state
  get status
  get csr
  get reactivate bool
  get validity_days num
  get zone_id
dataSource cloudflare_client_certificate DataCloudflareClientCertificate ssl
  sealed =lookup required merged
    client_certificate_id DataClientCertificateLookupClientCertificateId
    filter DataClientCertificateLookupFilter
  reference zone_id CloudflareZone id
  get id
  get certificate
  get common_name
  get country
  get csr
  get expires_on
  get fingerprint_sha256
  get issued_on
  get location
  get organization
  get organizational_unit
  get serial_number
  get signature
  get ski
  get state
  get status
  get validity_days num
  get client_certificate_id
  get zone_id
dataSource cloudflare_client_certificates DataCloudflareClientCertificates data
  scalar limit num
  scalar max_items num
  scalar offset num
  enumValue status DataClientCertificatesStatus
  reference zone_id CloudflareZone id
  get limit num
  get max_items num
  get offset num
  get status
  get zone_id
resource cloudflare_cloud_connector_rules CloudflareCloudConnectorRules cloud_connector
  reference zone_id CloudflareZone id required
  helper rules CloudConnectorRules required repeated
  get id
  get zone_id
dataSource cloudflare_cloud_connector_rules DataCloudflareCloudConnectorRules cloud_connector
  reference zone_id CloudflareZone id required
  get id
  get cloud_connector_rules_provider
  get description
  get enabled bool
  get expression
  get zone_id
resource cloudflare_cloudforce_one_request CloudflareCloudforceOneRequest cloudforce_one
  reference account_id CloudflareAccount id required
  scalar content String
  scalar priority String
  scalar request_type String
  scalar summary String
  enumValue tlp CloudforceOneRequestTlp
  get id
  get completed
  get created
  get message_tokens num
  get readable_id
  get request
  get status
  get tokens num
  get updated
  get account_id
  get content
  get priority
  get request_type
  get summary
  get tlp
dataSource cloudflare_cloudforce_one_request DataCloudflareCloudforceOneRequest cloudforce_one
  reference account_id CloudflareAccount id
  sealed =lookup required merged
    request_id DataCloudforceOneRequestLookupRequestId
    filter DataCloudforceOneRequestLookupFilter
  get id
  get completed
  get content
  get created
  get message_tokens num
  get priority
  get readable_id
  get request
  get status
  get summary
  get tlp
  get tokens num
  get updated
  get account_id
  get request_id
resource cloudflare_cloudforce_one_request_asset CloudflareCloudforceOneRequestAsset cloudforce_one
  reference account_id CloudflareAccount id required
  scalar page num required
  scalar per_page num required
  reference request_id CloudflareCloudforceOneRequest id required
  scalar source String
  get name
  get id
  get created
  get description
  get file_type
  get account_id
  get page num
  get per_page num
  get request_id
  get source
dataSource cloudflare_cloudforce_one_request_asset DataCloudflareCloudforceOneRequestAsset cloudforce_one
  reference account_id CloudflareAccount id required
  scalar asset_id String required
  reference request_id CloudflareCloudforceOneRequest id required
  get name
  get id
  get created
  get description
  get file_type
  get account_id
  get asset_id
  get request_id
resource cloudflare_cloudforce_one_request_message CloudflareCloudforceOneRequestMessage cloudforce_one
  reference account_id CloudflareAccount id required
  scalar content String
  reference request_id CloudflareCloudforceOneRequest id required
  get id
  get author
  get created
  get is_follow_on_request bool
  get updated
  get account_id
  get content
  get request_id
dataSource cloudflare_cloudforce_one_request_message DataCloudflareCloudforceOneRequestMessage cloudforce_one
  reference account_id CloudflareAccount id
  scalar after String
  scalar before String
  scalar page num required
  scalar per_page num required
  reference request_id CloudflareCloudforceOneRequest id required
  scalar sort_by String
  enumValue sort_order DataCloudforceOneRequestMessageSortOrder
  get id
  get author
  get content
  get created
  get is_follow_on_request bool
  get updated
  get account_id
  get after
  get before
  get page num
  get per_page num
  get request_id
  get sort_by
  get sort_order
resource cloudflare_cloudforce_one_request_priority CloudflareCloudforceOneRequestPriority cloudforce_one
  reference account_id CloudflareAccount id required
  scalar labels List<String> required
  scalar priority num required
  scalar requirement String required
  enumValue tlp CloudforceOneRequestPriorityTlp required
  get id
  get completed
  get content
  get created
  get message_tokens num
  get readable_id
  get request
  get status
  get summary
  get tokens num
  get updated
  get account_id
  get labels List<String>
  get priority num
  get requirement
  get tlp
dataSource cloudflare_cloudforce_one_request_priority DataCloudflareCloudforceOneRequestPriority cloudforce_one
  reference account_id CloudflareAccount id
  scalar priority_id String required
  get id
  get completed
  get content
  get created
  get message_tokens num
  get priority
  get readable_id
  get request
  get status
  get summary
  get tlp
  get tokens num
  get updated
  get account_id
  get priority_id
dataSource cloudflare_cloudforce_one_requests DataCloudflareCloudforceOneRequests cloudforce_one
  reference account_id CloudflareAccount id
  scalar completed_after String
  scalar completed_before String
  scalar created_after String
  scalar created_before String
  scalar max_items num
  scalar page num required
  scalar per_page num required
  scalar request_type String
  scalar sort_by String
  enumValue sort_order DataCloudforceOneRequestsSortOrder
  enumValue status DataCloudforceOneRequestsStatus
  get account_id
  get completed_after
  get completed_before
  get created_after
  get created_before
  get max_items num
  get page num
  get per_page num
  get request_type
  get sort_by
  get sort_order
  get status
resource cloudflare_connectivity_directory_service CloudflareConnectivityDirectoryService connectivity
  reference account_id CloudflareAccount id required
  enumValue app_protocol ConnectivityDirectoryServiceAppProtocol
  scalar http_port num
  scalar https_port num
  scalar name String required
  scalar tcp_port num
  enumValue type ConnectivityDirectoryServiceType required
  helper host ConnectivityDirectoryServiceHost required
  helper tls_settings ConnectivityDirectoryServiceTlsSettings
  get name
  get id
  get created_at
  get service_id
  get updated_at
  get account_id
  get app_protocol
  get http_port num
  get https_port num
  get tcp_port num
  get type
dataSource cloudflare_connectivity_directory_service DataCloudflareConnectivityDirectoryService connectivity
  reference account_id CloudflareAccount id
  sealed =lookup required merged
    service_id DataConnectivityDirectoryServiceLookupServiceId
    filter DataConnectivityDirectoryServiceLookupFilter
  get name
  get id
  get app_protocol
  get created_at
  get http_port num
  get https_port num
  get tcp_port num
  get type
  get updated_at
  get account_id
  get service_id
dataSource cloudflare_connectivity_directory_services DataCloudflareConnectivityDirectoryServices connectivity
  reference account_id CloudflareAccount id
  scalar max_items num
  enumValue type DataConnectivityDirectoryServicesType
  get account_id
  get max_items num
  get type
resource cloudflare_content_scanning CloudflareContentScanning security
  enumValue value ContentScanningValue required
  reference zone_id CloudflareZone id required
  get modified
  get value
  get zone_id
dataSource cloudflare_content_scanning DataCloudflareContentScanning security
  reference zone_id CloudflareZone id
  get modified
  get value
  get zone_id
resource cloudflare_content_scanning_expression CloudflareContentScanningExpression security
  scalar payload String
  reference zone_id CloudflareZone id required
  helper body ContentScanningExpressionBody required repeated
  get id
  get payload
  get zone_id
dataSource cloudflare_content_scanning_expressions DataCloudflareContentScanningExpressions security
  scalar max_items num
  reference zone_id CloudflareZone id
  get max_items num
  get zone_id
resource cloudflare_ct_alerting CloudflareCtAlerting ct
  reference zone_id CloudflareZone id required
  scalar enabled bool required
  scalar emails List<String>
  get id
  get emails List<String>
  get enabled bool
  get zone_id
dataSource cloudflare_ct_alerting DataCloudflareCtAlerting ct
  reference zone_id CloudflareZone id required
  get id
  get emails List<String>
  get enabled bool
  get zone_id
resource cloudflare_custom_csr CloudflareCustomCsr ssl
  sealed =scope required merged
    account_id CustomCsrScopeAccountId
    zone_id CustomCsrScopeZoneId
  scalar common_name String required
  scalar country String required
  scalar description String
  enumValue key_type CustomCsrKeyType
  scalar locality String required
  scalar name String
  scalar organization String required
  scalar organizational_unit String
  scalar sans List<String> required
  scalar state String required
  get name
  get id
  get account_tag
  get created_at
  get csr
  get account_id
  get common_name
  get country
  get description
  get key_type
  get locality
  get organization
  get organizational_unit
  get sans List<String>
  get state
  get zone_id
dataSource cloudflare_custom_csr DataCloudflareCustomCsr ssl
  sealed =scope required merged
    account_id DataCustomCsrScopeAccountId
    zone_id DataCustomCsrScopeZoneId
  sealed =lookup required merged
    custom_csr_id DataCustomCsrLookupCustomCsrId
    filter DataCustomCsrLookupFilter
  get name
  get id
  get account_tag
  get common_name
  get country
  get created_at
  get csr
  get description
  get key_type
  get locality
  get organization
  get organizational_unit
  get sans List<String>
  get state
  get account_id
  get custom_csr_id
  get zone_id
dataSource cloudflare_custom_csrs DataCloudflareCustomCsrs data
  sealed =scope required merged
    account_id DataCustomCsrsScopeAccountId
    zone_id DataCustomCsrsScopeZoneId
  scalar max_items num
  get account_id
  get max_items num
  get zone_id
resource cloudflare_custom_hostname CloudflareCustomHostname custom_hostname
  scalar custom_metadata Map<String, String>
  scalar custom_origin_server String
  scalar custom_origin_sni String
  scalar hostname String required
  reference zone_id CloudflareZone id required
  helper ssl CustomHostnameSsl
  get id
  get created_at
  get status
  get verification_errors List<String>
  get custom_metadata Map<String, String>
  get custom_origin_server
  get custom_origin_sni
  get hostname
  get zone_id
  sensitive ssl.custom_cert_bundle.custom_key
  sensitive ssl.custom_key
dataSource cloudflare_custom_hostname DataCloudflareCustomHostname custom_hostname
  sealed =lookup required merged
    custom_hostname_id DataCustomHostnameLookupCustomHostnameId
    filter DataCustomHostnameLookupFilter
  reference zone_id CloudflareZone id
  get id
  get created_at
  get custom_metadata Map<String, String>
  get custom_origin_server
  get custom_origin_sni
  get hostname
  get status
  get verification_errors List<String>
  get custom_hostname_id
  get zone_id
resource cloudflare_custom_hostname_fallback_origin CloudflareCustomHostnameFallbackOrigin custom_hostname
  scalar origin String required
  reference zone_id CloudflareZone id required
  get id
  get created_at
  get errors List<String>
  get status
  get updated_at
  get origin
  get zone_id
dataSource cloudflare_custom_hostname_fallback_origin DataCloudflareCustomHostnameFallbackOrigin custom_hostname
  reference zone_id CloudflareZone id
  get id
  get created_at
  get errors List<String>
  get origin
  get status
  get updated_at
  get zone_id
dataSource cloudflare_custom_hostnames DataCloudflareCustomHostnames data
  enumValue certificate_authority DataCustomHostnamesCertificateAuthority
  scalar custom_origin_server String
  enumValue direction DataCustomHostnamesDirection
  enumValue hostname_status DataCustomHostnamesHostnameStatus
  scalar id String
  scalar max_items num
  enumValue order DataCustomHostnamesOrder
  scalar ssl num
  enumValue ssl_status DataCustomHostnamesSslStatus
  scalar wildcard bool
  reference zone_id CloudflareZone id
  helper hostname DataCustomHostnamesHostname
  get id
  get certificate_authority
  get custom_origin_server
  get direction
  get hostname_status
  get max_items num
  get order
  get ssl num
  get ssl_status
  get wildcard bool
  get zone_id
resource cloudflare_custom_origin_trust_store CloudflareCustomOriginTrustStore ssl
  scalar certificate String required
  reference zone_id CloudflareZone id required
  get id
  get expires_on
  get issuer
  get signature
  get status
  get updated_at
  get uploaded_on
  get certificate
  get zone_id
dataSource cloudflare_custom_origin_trust_store DataCloudflareCustomOriginTrustStore ssl
  sealed =lookup required merged
    custom_origin_trust_store_id DataCustomOriginTrustStoreLookupCustomOriginTrustStoreId
    filter DataCustomOriginTrustStoreLookupFilter
  reference zone_id CloudflareZone id
  get id
  get certificate
  get expires_on
  get issuer
  get signature
  get status
  get updated_at
  get uploaded_on
  get custom_origin_trust_store_id
  get zone_id
dataSource cloudflare_custom_origin_trust_stores DataCloudflareCustomOriginTrustStores ssl
  scalar limit num
  scalar max_items num
  scalar offset num
  reference zone_id CloudflareZone id
  get limit num
  get max_items num
  get offset num
  get zone_id
resource cloudflare_custom_page_asset CloudflareCustomPageAsset pages
  sealed =scope required merged
    account_id CustomPageAssetScopeAccountId
    zone_id CustomPageAssetScopeZoneId
  scalar description String required
  scalar name String required
  scalar url String required
  get name
  get id
  get last_updated
  get size_bytes num
  get account_id
  get description
  get url
  get zone_id
dataSource cloudflare_custom_page_asset DataCloudflareCustomPageAsset pages
  sealed =scope required merged
    account_id DataCustomPageAssetScopeAccountId
    zone_id DataCustomPageAssetScopeZoneId
  scalar asset_name String required
  get name
  get id
  get description
  get last_updated
  get size_bytes num
  get url
  get account_id
  get asset_name
  get zone_id
dataSource cloudflare_custom_page_assets DataCloudflareCustomPageAssets pages
  sealed =scope required merged
    account_id DataCustomPageAssetsScopeAccountId
    zone_id DataCustomPageAssetsScopeZoneId
  scalar max_items num
  get account_id
  get max_items num
  get zone_id
resource cloudflare_custom_pages CloudflareCustomPages pages
  sealed =scope required merged
    account_id CustomPagesScopeAccountId
    zone_id CustomPagesScopeZoneId
  enumValue identifier CustomPagesIdentifier required
  enumValue state CustomPagesState required
  scalar url String
  get id
  get created_on
  get description
  get modified_on
  get preview_target
  get required_tokens List<String>
  get account_id
  get identifier
  get state
  get url
  get zone_id
dataSource cloudflare_custom_pages DataCloudflareCustomPages pages
  sealed =scope required merged
    account_id DataCustomPagesScopeAccountId
    zone_id DataCustomPagesScopeZoneId
  enumValue identifier DataCustomPagesIdentifier required
  get id
  get created_on
  get description
  get modified_on
  get preview_target
  get required_tokens List<String>
  get state
  get url
  get account_id
  get identifier
  get zone_id
dataSource cloudflare_custom_pages_list DataCloudflareCustomPagesList pages
  sealed =scope required merged
    account_id DataCustomPagesListScopeAccountId
    zone_id DataCustomPagesListScopeZoneId
  scalar max_items num
  get account_id
  get max_items num
  get zone_id
resource cloudflare_custom_ssl CloudflareCustomSsl ssl
  enumValue bundle_method CustomSslBundleMethod
  scalar certificate String required
  reference custom_csr_id CloudflareCustomCsr id
  enumValue deploy CustomSslDeploy
  scalar policy String
  scalar private_key String
  enumValue type CustomSslType
  reference zone_id CloudflareZone id required
  helper geo_restrictions CustomSslGeoRestrictions
  get id
  get expires_on
  get hosts List<String>
  get issuer
  get modified_on
  get policy_restrictions
  get priority num
  get signature
  get status
  get uploaded_on
  get bundle_method
  get certificate
  get custom_csr_id
  get deploy
  get policy
  get private_key
  get type
  get zone_id
  sensitive private_key
dataSource cloudflare_custom_ssl DataCloudflareCustomSsl ssl
  sealed =lookup required merged
    custom_certificate_id DataCustomSslLookupCustomCertificateId
    filter DataCustomSslLookupFilter
  reference zone_id CloudflareZone id
  get id
  get bundle_method
  get custom_csr_id
  get expires_on
  get hosts List<String>
  get issuer
  get modified_on
  get policy_restrictions
  get priority num
  get signature
  get status
  get uploaded_on
  get custom_certificate_id
  get zone_id
dataSource cloudflare_custom_ssls DataCloudflareCustomSsls data
  enumValue match DataCustomSslsMatch
  scalar max_items num
  enumValue status DataCustomSslsStatus
  reference zone_id CloudflareZone id
  get match
  get max_items num
  get status
  get zone_id
resource cloudflare_d1_database CloudflareD1Database d1
  reference account_id CloudflareAccount id required
  enumValue fields D1DatabaseFields repeated bare
  enumValue jurisdiction D1DatabaseJurisdiction
  scalar name String required
  enumValue primary_location_hint D1DatabasePrimaryLocationHint
  helper read_replication D1DatabaseReadReplication
  get name
  get id
  get created_at
  get file_size num
  get num_tables num
  get uuid
  get version
  get account_id
  get fields List<String>
  get jurisdiction
  get primary_location_hint
dataSource cloudflare_d1_database DataCloudflareD1Database d1
  reference account_id CloudflareAccount id
  sealed =lookup required merged
    database_id DataD1DatabaseLookupDatabaseId
    filter DataD1DatabaseLookupFilter
  enumValue fields DataD1DatabaseFields repeated bare
  get name
  get id
  get created_at
  get file_size num
  get jurisdiction
  get num_tables num
  get uuid
  get version
  get account_id
  get database_id
  get fields List<String>
dataSource cloudflare_d1_databases DataCloudflareD1Databases d1
  reference account_id CloudflareAccount id
  enumValue fields DataD1DatabasesFields repeated bare
  scalar max_items num
  scalar name String
  get name
  get account_id
  get fields List<String>
  get max_items num
dataSource cloudflare_dcv_delegation DataCloudflareDcvDelegation data
  reference zone_id CloudflareZone id
  get uuid
  get zone_id
resource cloudflare_dls_prefix_binding CloudflareDlsPrefixBinding dls
  reference account_id CloudflareAccount id required
  scalar cidr String required
  scalar prefix_id String required
  scalar region_key String required
  get id
  get account_id
  get cidr
  get prefix_id
  get region_key
dataSource cloudflare_dls_prefix_binding DataCloudflareDlsPrefixBinding dls
  reference account_id CloudflareAccount id required
  scalar binding_id String required
  get id
  get cidr
  get prefix_id
  get region_key
  get account_id
  get binding_id
dataSource cloudflare_dls_prefix_bindings DataCloudflareDlsPrefixBindings dls
  reference account_id CloudflareAccount id required
  scalar max_items num
  get account_id
  get max_items num
resource cloudflare_dns_firewall CloudflareDnsFirewall dns
  reference account_id CloudflareAccount id required
  scalar deprecate_any_requests bool
  scalar dns_firewall_ip_count num
  scalar ecs_fallback bool
  scalar maximum_cache_ttl num
  scalar minimum_cache_ttl num
  scalar name String required
  scalar negative_cache_ttl num
  scalar ratelimit num
  scalar retries num
  scalar upstream_ips List<String> required
  helper attack_mitigation DnsFirewallAttackMitigation
  get name
  get id
  get dns_firewall_ips List<String>
  get modified_on
  get account_id
  get deprecate_any_requests bool
  get dns_firewall_ip_count num
  get ecs_fallback bool
  get maximum_cache_ttl num
  get minimum_cache_ttl num
  get negative_cache_ttl num
  get ratelimit num
  get retries num
  get upstream_ips List<String>
dataSource cloudflare_dns_firewall DataCloudflareDnsFirewall dns
  reference account_id CloudflareAccount id
  scalar dns_firewall_id String required
  get name
  get id
  get deprecate_any_requests bool
  get dns_firewall_ips List<String>
  get ecs_fallback bool
  get maximum_cache_ttl num
  get minimum_cache_ttl num
  get modified_on
  get negative_cache_ttl num
  get ratelimit num
  get retries num
  get upstream_ips List<String>
  get account_id
  get dns_firewall_id
dataSource cloudflare_dns_firewalls DataCloudflareDnsFirewalls dns
  reference account_id CloudflareAccount id
  scalar max_items num
  get account_id
  get max_items num
resource cloudflare_dns_record CloudflareDnsRecord dns
  reference zone_id CloudflareZone id required
  scalar name String required
  enumValue type DnsRecordType required
  scalar ttl num required
  sealed =content merged
    content DnsRecordContentChoice
    data DnsRecordContentData
  scalar proxied bool
  scalar comment String
  scalar priority num
  scalar tags List<String>
  helper settings DnsRecordSettings
  scalar private_routing bool
  get name
  get id
  get comment_modified_on
  get created_on
  get meta
  get modified_on
  get proxiable bool
  get tags_modified_on
  get comment
  get content
  get include_shadow_metadata bool
  get priority num
  get private_routing bool
  get proxied bool
  get tags List<String>
  get ttl num
  get type
  get zone_id
dataSource cloudflare_dns_record DataCloudflareDnsRecord dns
  sealed =lookup required merged
    dns_record_id DataDnsRecordLookupDnsRecordId
    filter DataDnsRecordLookupFilter
  scalar include_shadow_metadata bool
  reference zone_id CloudflareZone id
  get name
  get id
  get comment
  get comment_modified_on
  get content
  get created_on
  get modified_on
  get priority num
  get private_routing bool
  get proxiable bool
  get proxied bool
  get tags List<String>
  get tags_modified_on
  get ttl num
  get type
  get dns_record_id
  get include_shadow_metadata bool
  get zone_id
dataSource cloudflare_dns_records DataCloudflareDnsRecords dns
  scalar cursor String
  enumValue direction DataDnsRecordsDirection
  scalar include_shadow_metadata bool
  enumValue match DataDnsRecordsMatch
  scalar max_items num
  enumValue order DataDnsRecordsOrder
  scalar prev_cursor String
  scalar proxied bool
  scalar search String
  scalar shadowed_by_name String
  scalar shadowing_name String
  enumValue tag_match DataDnsRecordsTagMatch
  enumValue type DataDnsRecordsType
  reference zone_id CloudflareZone id
  helper comment DataDnsRecordsComment
  helper content DataDnsRecordsContent
  helper name DataDnsRecordsName
  helper tag DataDnsRecordsTag
  get cursor
  get direction
  get include_shadow_metadata bool
  get match
  get max_items num
  get order
  get prev_cursor
  get proxied bool
  get search
  get shadowed_by_name
  get shadowing_name
  get tag_match
  get type
  get zone_id
resource cloudflare_dns_zone_transfers_acl CloudflareDnsZoneTransfersAcl dns
  reference account_id CloudflareAccount id required
  scalar ip_range String required
  scalar name String required
  get name
  get id
  get account_id
  get ip_range
dataSource cloudflare_dns_zone_transfers_acl DataCloudflareDnsZoneTransfersAcl dns
  reference account_id CloudflareAccount id
  scalar acl_id String required
  get name
  get id
  get ip_range
  get account_id
  get acl_id
dataSource cloudflare_dns_zone_transfers_acls DataCloudflareDnsZoneTransfersAcls dns
  reference account_id CloudflareAccount id
  scalar max_items num
  get account_id
  get max_items num
resource cloudflare_dns_zone_transfers_incoming CloudflareDnsZoneTransfersIncoming dns
  scalar auto_refresh_seconds num
  scalar name String required
  reference peers CloudflareDnsZoneTransfersPeer id required repeated bare
  reference zone_id CloudflareZone id required
  get name
  get id
  get checked_time
  get created_time
  get modified_time
  get soa_serial num
  get auto_refresh_seconds num
  get peers List<String>
  get zone_id
dataSource cloudflare_dns_zone_transfers_incoming DataCloudflareDnsZoneTransfersIncoming dns
  reference zone_id CloudflareZone id
  get name
  get id
  get auto_refresh_seconds num
  get checked_time
  get created_time
  get modified_time
  get peers List<String>
  get soa_serial num
  get zone_id
resource cloudflare_dns_zone_transfers_outgoing CloudflareDnsZoneTransfersOutgoing dns
  scalar name String required
  reference peers CloudflareDnsZoneTransfersPeer id required repeated bare
  reference zone_id CloudflareZone id required
  get name
  get id
  get checked_time
  get created_time
  get last_transferred_time
  get soa_serial num
  get peers List<String>
  get zone_id
dataSource cloudflare_dns_zone_transfers_outgoing DataCloudflareDnsZoneTransfersOutgoing dns
  reference zone_id CloudflareZone id
  get name
  get id
  get checked_time
  get created_time
  get last_transferred_time
  get peers List<String>
  get soa_serial num
  get zone_id
resource cloudflare_dns_zone_transfers_peer CloudflareDnsZoneTransfersPeer dns
  reference account_id CloudflareAccount id required
  scalar ip String
  scalar ixfr_enable bool
  scalar name String required
  scalar port num
  reference tsig_id CloudflareDnsZoneTransfersTsig id
  get name
  get id
  get account_id
  get ip
  get ixfr_enable bool
  get port num
  get tsig_id
dataSource cloudflare_dns_zone_transfers_peer DataCloudflareDnsZoneTransfersPeer dns
  reference account_id CloudflareAccount id
  scalar peer_id String required
  get name
  get id
  get ip
  get ixfr_enable bool
  get port num
  get tsig_id
  get account_id
  get peer_id
dataSource cloudflare_dns_zone_transfers_peers DataCloudflareDnsZoneTransfersPeers dns
  reference account_id CloudflareAccount id
  scalar max_items num
  get account_id
  get max_items num
resource cloudflare_dns_zone_transfers_tsig CloudflareDnsZoneTransfersTsig dns
  reference account_id CloudflareAccount id required
  scalar algo String required
  scalar name String required
  scalar secret String required
  get name
  get id
  get account_id
  get algo
  get secret
  sensitive secret
dataSource cloudflare_dns_zone_transfers_tsig DataCloudflareDnsZoneTransfersTsig dns
  reference account_id CloudflareAccount id
  scalar tsig_id String required
  get name
  get id
  get algo
  get secret
  get account_id
  get tsig_id
  sensitive secret
dataSource cloudflare_dns_zone_transfers_tsigs DataCloudflareDnsZoneTransfersTsigs dns
  reference account_id CloudflareAccount id
  scalar max_items num
  get account_id
  get max_items num
  sensitive result.secret
resource cloudflare_email_routing_address CloudflareEmailRoutingAddress email
  reference account_id CloudflareAccount id required
  scalar email String required
  enumValue status EmailRoutingAddressStatus
  get id
  get created
  get modified
  get tag
  get verified
  get account_id
  get email
  get status
dataSource cloudflare_email_routing_address DataCloudflareEmailRoutingAddress email
  reference account_id CloudflareAccount id
  sealed =lookup required merged
    destination_address_identifier DataEmailRoutingAddressLookupDestinationAddressIdentifier
    filter DataEmailRoutingAddressLookupFilter
  get id
  get created
  get email
  get modified
  get tag
  get verified
  get account_id
  get destination_address_identifier
dataSource cloudflare_email_routing_addresses DataCloudflareEmailRoutingAddresses email
  reference account_id CloudflareAccount id
  enumValue direction DataEmailRoutingAddressesDirection
  scalar max_items num
  scalar verified bool
  get account_id
  get direction
  get max_items num
  get verified bool
resource cloudflare_email_routing_catch_all CloudflareEmailRoutingCatchAll email
  scalar enabled bool
  scalar name String
  scalar owner_worker_tag String
  enumValue source EmailRoutingCatchAllSource
  reference zone_id CloudflareZone id required
  helper actions EmailRoutingCatchAllActions required repeated
  helper matchers EmailRoutingCatchAllMatchers required repeated
  get name
  get id
  get tag
  get enabled bool
  get owner_worker_tag
  get source
  get zone_id
dataSource cloudflare_email_routing_catch_all DataCloudflareEmailRoutingCatchAll email
  reference zone_id CloudflareZone id
  get name
  get id
  get enabled bool
  get source
  get tag
  get zone_id
resource cloudflare_email_routing_dns CloudflareEmailRoutingDns email
  scalar name String
  scalar subdomain String
  reference zone_id CloudflareZone id required
  get name
  get id
  get created
  get enabled bool
  get modified
  get skip_wizard bool
  get status
  get support_subaddress bool
  get tag
  get subdomain
  get zone_id
dataSource cloudflare_email_routing_dns DataCloudflareEmailRoutingDns email
  scalar subdomain String
  reference zone_id CloudflareZone id required
  get id
  get subdomain
  get zone_id
resource cloudflare_email_routing_rule CloudflareEmailRoutingRule email
  scalar enabled bool
  scalar name String
  scalar owner_worker_tag String
  scalar priority num
  enumValue source EmailRoutingRuleSource
  reference zone_id CloudflareZone id required
  helper actions EmailRoutingRuleActions required repeated
  helper matchers EmailRoutingRuleMatchers required repeated
  get name
  get id
  get tag
  get enabled bool
  get owner_worker_tag
  get priority num
  get source
  get zone_id
dataSource cloudflare_email_routing_rule DataCloudflareEmailRoutingRule email
  sealed =lookup required merged
    rule_identifier DataEmailRoutingRuleLookupRuleIdentifier
    filter DataEmailRoutingRuleLookupFilter
  reference zone_id CloudflareZone id
  get name
  get id
  get enabled bool
  get priority num
  get source
  get tag
  get rule_identifier
  get zone_id
dataSource cloudflare_email_routing_rules DataCloudflareEmailRoutingRules email
  scalar enabled bool
  scalar max_items num
  reference zone_id CloudflareZone id
  get enabled bool
  get max_items num
  get zone_id
resource cloudflare_email_routing_settings CloudflareEmailRoutingSettings email
  scalar support_subaddress bool
  reference zone_id CloudflareZone id required
  get name
  get id
  get created
  get enabled bool
  get modified
  get skip_wizard bool
  get status
  get tag
  get support_subaddress bool
  get zone_id
dataSource cloudflare_email_routing_settings DataCloudflareEmailRoutingSettings email
  reference zone_id CloudflareZone id
  get name
  get id
  get created
  get enabled bool
  get modified
  get skip_wizard bool
  get status
  get tag
  get zone_id
dataSource cloudflare_email_security_allow_policies DataCloudflareEmailSecurityAllowPolicies email
  reference account_id CloudflareAccount id required
  enumValue direction DataEmailSecurityAllowPoliciesDirection
  scalar expired bool
  scalar is_acceptable_sender bool
  scalar is_exempt_recipient bool
  scalar is_trusted_sender bool
  scalar max_items num
  enumValue order DataEmailSecurityAllowPoliciesOrder
  scalar pattern String
  enumValue pattern_type DataEmailSecurityAllowPoliciesPatternType
  scalar search String
  scalar verify_sender bool
  get account_id
  get direction
  get expired bool
  get is_acceptable_sender bool
  get is_exempt_recipient bool
  get is_trusted_sender bool
  get max_items num
  get order
  get pattern
  get pattern_type
  get search
  get verify_sender bool
resource cloudflare_email_security_allow_policy CloudflareEmailSecurityAllowPolicy email
  reference account_id CloudflareAccount id required
  scalar pattern String required
  enumValue pattern_type EmailSecurityAllowPolicyPatternType required
  scalar is_regex bool required
  scalar is_trusted_sender bool required
  scalar is_acceptable_sender bool required
  scalar is_exempt_recipient bool required
  scalar verify_sender bool required
  scalar comments String
  get id
  get created_at
  get last_modified
  get modified_at
  get account_id
  get comments
  get expires_at
  get is_acceptable_sender bool
  get is_exempt_recipient bool
  get is_recipient bool
  get is_regex bool
  get is_sender bool
  get is_spoof bool
  get is_trusted_sender bool
  get pattern
  get pattern_type
  get verify_sender bool
dataSource cloudflare_email_security_allow_policy DataCloudflareEmailSecurityAllowPolicy email
  reference account_id CloudflareAccount id required
  sealed =lookup required merged
    policy_id DataEmailSecurityAllowPolicyLookupPolicyId
    filter DataEmailSecurityAllowPolicyLookupFilter
  get id
  get comments
  get created_at
  get expires_at
  get is_acceptable_sender bool
  get is_exempt_recipient bool
  get is_recipient bool
  get is_regex bool
  get is_sender bool
  get is_spoof bool
  get is_trusted_sender bool
  get last_modified
  get modified_at
  get pattern
  get pattern_type
  get verify_sender bool
  get account_id
  get policy_id
resource cloudflare_email_security_block_sender CloudflareEmailSecurityBlockSender email
  reference account_id CloudflareAccount id required
  scalar comments String
  scalar expires_at String
  scalar is_regex bool required
  scalar pattern String required
  enumValue pattern_type EmailSecurityBlockSenderPatternType required
  get id
  get created_at
  get last_modified
  get modified_at
  get account_id
  get comments
  get expires_at
  get is_regex bool
  get pattern
  get pattern_type
dataSource cloudflare_email_security_block_sender DataCloudflareEmailSecurityBlockSender email
  reference account_id CloudflareAccount id required
  sealed =lookup required merged
    pattern_id DataEmailSecurityBlockSenderLookupPatternId
    filter DataEmailSecurityBlockSenderLookupFilter
  get id
  get comments
  get created_at
  get expires_at
  get is_regex bool
  get last_modified
  get modified_at
  get pattern
  get pattern_type
  get account_id
  get pattern_id
dataSource cloudflare_email_security_block_senders DataCloudflareEmailSecurityBlockSenders email
  reference account_id CloudflareAccount id required
  enumValue direction DataEmailSecurityBlockSendersDirection
  scalar expired bool
  scalar max_items num
  enumValue order DataEmailSecurityBlockSendersOrder
  scalar pattern String
  enumValue pattern_type DataEmailSecurityBlockSendersPatternType
  scalar search String
  get account_id
  get direction
  get expired bool
  get max_items num
  get order
  get pattern
  get pattern_type
  get search
resource cloudflare_email_security_domain CloudflareEmailSecurityDomain email
  reference account_id CloudflareAccount id required
  scalar domain String required
  scalar allowed_delivery_modes List<String> required
  scalar drop_dispositions List<String> required
  scalar ip_restrictions List<String> required
  scalar regions List<String> required
  enumValue folder EmailSecurityDomainFolder
  scalar integration_id String
  scalar lookback_hops num
  scalar require_tls_inbound bool
  scalar require_tls_outbound bool
  scalar transport String
  get id
  get created_at
  get dmarc_status
  get inbox_provider
  get last_modified
  get modified_at
  get o365_tenant_id
  get spf_status
  get status
  get account_id
  get allowed_delivery_modes List<String>
  get domain
  get drop_dispositions List<String>
  get folder
  get integration_id
  get ip_restrictions List<String>
  get lookback_hops num
  get regions List<String>
  get require_tls_inbound bool
  get require_tls_outbound bool
  get transport
dataSource cloudflare_email_security_domain DataCloudflareEmailSecurityDomain email
  reference account_id CloudflareAccount id required
  sealed =lookup required merged
    domain_id DataEmailSecurityDomainLookupDomainId
    filter DataEmailSecurityDomainLookupFilter
  get id
  get allowed_delivery_modes List<String>
  get created_at
  get dmarc_status
  get domain
  get drop_dispositions List<String>
  get folder
  get inbox_provider
  get integration_id
  get ip_restrictions List<String>
  get last_modified
  get lookback_hops num
  get modified_at
  get o365_tenant_id
  get regions List<String>
  get require_tls_inbound bool
  get require_tls_outbound bool
  get spf_status
  get status
  get transport
  get account_id
  get domain_id
dataSource cloudflare_email_security_domains DataCloudflareEmailSecurityDomains email
  reference account_id CloudflareAccount id required
  enumValue active_delivery_mode DataEmailSecurityDomainsActiveDeliveryMode
  enumValue allowed_delivery_mode DataEmailSecurityDomainsAllowedDeliveryMode
  enumValue direction DataEmailSecurityDomainsDirection
  scalar domain List<String>
  scalar integration_id String
  scalar max_items num
  enumValue order DataEmailSecurityDomainsOrder
  scalar search String
  enumValue status DataEmailSecurityDomainsStatus
  get account_id
  get active_delivery_mode
  get allowed_delivery_mode
  get direction
  get domain List<String>
  get integration_id
  get max_items num
  get order
  get search
  get status
dataSource cloudflare_email_security_impersonation_registries DataCloudflareEmailSecurityImpersonationRegistries email
  reference account_id CloudflareAccount id
  enumValue direction DataEmailSecurityImpersonationRegistriesDirection
  scalar max_items num
  enumValue order DataEmailSecurityImpersonationRegistriesOrder
  enumValue provenance DataEmailSecurityImpersonationRegistriesProvenance
  scalar search String
  get account_id
  get direction
  get max_items num
  get order
  get provenance
  get search
resource cloudflare_email_security_impersonation_registry CloudflareEmailSecurityImpersonationRegistry email
  reference account_id CloudflareAccount id required
  scalar comments String
  scalar directory_id num
  scalar directory_node_id num
  scalar email String required
  scalar external_directory_node_id String
  scalar is_email_regex bool required
  scalar name String required
  enumValue provenance EmailSecurityImpersonationRegistryProvenance
  get name
  get id
  get created_at
  get last_modified
  get modified_at
  get account_id
  get comments
  get directory_id num
  get directory_node_id num
  get email
  get external_directory_node_id
  get is_email_regex bool
  get provenance
dataSource cloudflare_email_security_impersonation_registry DataCloudflareEmailSecurityImpersonationRegistry email
  reference account_id CloudflareAccount id
  sealed =lookup required merged
    impersonation_registry_id DataEmailSecurityImpersonationRegistryLookupImpersonationRegistryId
    filter DataEmailSecurityImpersonationRegistryLookupFilter
  get name
  get id
  get comments
  get created_at
  get directory_id num
  get directory_node_id num
  get email
  get external_directory_node_id
  get is_email_regex bool
  get last_modified
  get modified_at
  get provenance
  get account_id
  get impersonation_registry_id
resource cloudflare_email_security_trusted_domains CloudflareEmailSecurityTrustedDomains email
  reference account_id CloudflareAccount id required
  scalar comments String
  scalar is_recent bool required
  scalar is_regex bool required
  scalar is_similarity bool required
  scalar pattern String required
  get id
  get created_at
  get last_modified
  get modified_at
  get account_id
  get comments
  get is_recent bool
  get is_regex bool
  get is_similarity bool
  get pattern
dataSource cloudflare_email_security_trusted_domains DataCloudflareEmailSecurityTrustedDomains email
  reference account_id CloudflareAccount id
  sealed =lookup required merged
    trusted_domain_id DataEmailSecurityTrustedDomainsLookupTrustedDomainId
    filter DataEmailSecurityTrustedDomainsLookupFilter
  get id
  get comments
  get created_at
  get is_recent bool
  get is_regex bool
  get is_similarity bool
  get last_modified
  get modified_at
  get pattern
  get account_id
  get trusted_domain_id
dataSource cloudflare_email_security_trusted_domains_list DataCloudflareEmailSecurityTrustedDomainsList email
  reference account_id CloudflareAccount id
  enumValue direction DataEmailSecurityTrustedDomainsListDirection
  scalar is_recent bool
  scalar is_similarity bool
  scalar max_items num
  enumValue order DataEmailSecurityTrustedDomainsListOrder
  scalar pattern String
  scalar search String
  get account_id
  get direction
  get is_recent bool
  get is_similarity bool
  get max_items num
  get order
  get pattern
  get search
resource cloudflare_email_sending_subdomain CloudflareEmailSendingSubdomain email
  reference zone_id CloudflareZone id required
  scalar name String required
  scalar drop_suppressed_recipients bool
  scalar preview_enabled bool
  get name
  get id
  get created
  get dkim_selector
  get enabled bool
  get modified
  get return_path_domain
  get tag
  get drop_suppressed_recipients bool
  get preview_enabled bool
  get zone_id
dataSource cloudflare_email_sending_subdomain DataCloudflareEmailSendingSubdomain email
  scalar subdomain_id String required
  reference zone_id CloudflareZone id required
  get name
  get id
  get created
  get dkim_selector
  get drop_suppressed_recipients bool
  get enabled bool
  get modified
  get preview_enabled bool
  get return_path_domain
  get tag
  get subdomain_id
  get zone_id
dataSource cloudflare_email_sending_subdomains DataCloudflareEmailSendingSubdomains email
  scalar max_items num
  reference zone_id CloudflareZone id required
  get max_items num
  get zone_id
resource cloudflare_field_extractor CloudflareFieldExtractor field
  reference account_id CloudflareAccount id required
  scalar extractor String required
  helper rules FieldExtractorRules required repeated
  get id
  get account_id
  get extractor
dataSource cloudflare_field_extractor DataCloudflareFieldExtractor field
  reference account_id CloudflareAccount id required
  scalar extractor String required
  get account_id
  get extractor
resource cloudflare_filter CloudflareFilter rules
  scalar description String
  scalar expression String
  scalar paused bool
  scalar ref String
  reference zone_id CloudflareZone id required
  helper body FilterBody required repeated
  get id
  get description
  get expression
  get paused bool
  get ref=refAttr
  get zone_id
dataSource cloudflare_filter DataCloudflareFilter rules
  sealed =lookup required merged
    filter_id DataFilterLookupFilterId
    filter DataFilterLookupFilter
  reference zone_id CloudflareZone id
  get id
  get description
  get expression
  get paused bool
  get ref=refAttr
  get filter_id
  get zone_id
dataSource cloudflare_filters DataCloudflareFilters data
  scalar description String
  scalar expression String
  scalar id String
  scalar max_items num
  scalar paused bool
  scalar ref String
  reference zone_id CloudflareZone id
  get id
  get description
  get expression
  get max_items num
  get paused bool
  get ref=refAttr
  get zone_id
resource cloudflare_firewall_rule CloudflareFirewallRule security
  reference zone_id CloudflareZone id required
  helper action FirewallRuleAction required
  helper filter FirewallRuleFilter required
  get id
  get description
  get paused bool
  get priority num
  get products List<String>
  get ref=refAttr
  get zone_id
dataSource cloudflare_firewall_rule DataCloudflareFirewallRule security
  scalar rule_id String
  reference zone_id CloudflareZone id
  get id
  get action
  get description
  get paused bool
  get priority num
  get products List<String>
  get ref=refAttr
  get rule_id
  get zone_id
dataSource cloudflare_firewall_rules DataCloudflareFirewallRules data
  scalar action String
  scalar description String
  scalar id String
  scalar max_items num
  scalar paused bool
  reference zone_id CloudflareZone id
  get id
  get action
  get description
  get max_items num
  get paused bool
  get zone_id
resource cloudflare_flagship_app CloudflareFlagshipApp flagship
  reference account_id CloudflareAccount id required
  scalar name String required
  get name
  get id
  get created_at
  get updated_at
  get updated_by
  get account_id
dataSource cloudflare_flagship_app DataCloudflareFlagshipApp flagship
  reference account_id CloudflareAccount id required
  scalar app_id String required
  get name
  get id
  get created_at
  get updated_at
  get updated_by
  get account_id
  get app_id
dataSource cloudflare_flagship_apps DataCloudflareFlagshipApps flagship
  reference account_id CloudflareAccount id required
  scalar max_items num
  get account_id
  get max_items num
resource cloudflare_flagship_flag CloudflareFlagshipFlag flagship
  reference account_id CloudflareAccount id required
  reference app_id CloudflareFlagshipApp id required
  scalar default_variation String required
  scalar description String
  scalar enabled bool required
  scalar key String required
  scalar metadata Object
  enumValue type FlagshipFlagType
  scalar variations Object required
  helper rules FlagshipFlagRules required repeated
  get id
  get updated_at
  get updated_by
  get account_id
  get app_id
  get default_variation
  get description
  get enabled bool
  get key
  get metadata Object?
  get type
  get variations Object?
dataSource cloudflare_flagship_flag DataCloudflareFlagshipFlag flagship
  reference account_id CloudflareAccount id required
  reference app_id CloudflareFlagshipApp id required
  sealed =lookup required merged
    flag_key DataFlagshipFlagLookupFlagKey
    filter DataFlagshipFlagLookupFilter
  get id
  get default_variation
  get description
  get enabled bool
  get key
  get metadata Object?
  get type
  get updated_at
  get updated_by
  get variations Map<String, String>
  get account_id
  get app_id
  get flag_key
dataSource cloudflare_flagship_flags DataCloudflareFlagshipFlags flagship
  reference account_id CloudflareAccount id required
  reference app_id CloudflareFlagshipApp id required
  scalar limit num
  scalar max_items num
  get account_id
  get app_id
  get limit num
  get max_items num
resource cloudflare_google_tag_gateway CloudflareGoogleTagGateway google_tag
  scalar enabled bool required
  scalar endpoint String required
  scalar hide_original_ip bool
  scalar measurement_id String required
  scalar set_up_tag bool
  reference zone_id CloudflareZone id required
  get id
  get enabled bool
  get endpoint
  get hide_original_ip bool
  get measurement_id
  get set_up_tag bool
  get zone_id
dataSource cloudflare_google_tag_gateway DataCloudflareGoogleTagGateway google_tag
  reference zone_id CloudflareZone id required
  get id
  get enabled bool
  get endpoint
  get hide_original_ip bool
  get measurement_id
  get set_up_tag bool
  get zone_id
resource cloudflare_healthcheck CloudflareHealthcheck healthcheck
  scalar address String required
  enumValue check_regions HealthcheckCheckRegions repeated bare
  scalar consecutive_fails num
  scalar consecutive_successes num
  scalar description String
  scalar interval num
  scalar name String required
  scalar retries num
  scalar suspended bool
  scalar timeout num
  scalar type String
  reference zone_id CloudflareZone id required
  helper http_config HealthcheckHttpConfig
  helper tcp_config HealthcheckTcpConfig
  get name
  get id
  get created_on
  get failure_reason
  get modified_on
  get status
  get address
  get check_regions List<String>
  get consecutive_fails num
  get consecutive_successes num
  get description
  get interval num
  get retries num
  get suspended bool
  get timeout num
  get type
  get zone_id
dataSource cloudflare_healthcheck DataCloudflareHealthcheck healthcheck
  scalar healthcheck_id String required
  reference zone_id CloudflareZone id
  get name
  get id
  get address
  get check_regions List<String>
  get consecutive_fails num
  get consecutive_successes num
  get created_on
  get description
  get failure_reason
  get interval num
  get modified_on
  get retries num
  get status
  get suspended bool
  get timeout num
  get type
  get healthcheck_id
  get zone_id
dataSource cloudflare_healthchecks DataCloudflareHealthchecks data
  scalar max_items num
  reference zone_id CloudflareZone id
  get max_items num
  get zone_id
resource cloudflare_hostname_tls_setting CloudflareHostnameTlsSetting ssl
  scalar hostname String required
  enumValue setting_id HostnameTlsSettingName required
  scalar value Object required
  reference zone_id CloudflareZone id required
  get id
  get created_at
  get status
  get updated_at
  get hostname
  get setting_id
  get value Object?
  get zone_id
dataSource cloudflare_hostname_tls_setting DataCloudflareHostnameTlsSetting ssl
  scalar hostname String required
  enumValue setting_id DataHostnameTlsSettingName required
  reference zone_id CloudflareZone id
  get created_at
  get status
  get updated_at
  get value
  get hostname
  get setting_id
  get zone_id
dataSource cloudflare_hostname_tls_settings DataCloudflareHostnameTlsSettings ssl
  scalar limit num
  scalar max_items num
  scalar offset num
  enumValue setting_id DataHostnameTlsSettingsName required
  reference zone_id CloudflareZone id required
  get limit num
  get max_items num
  get offset num
  get setting_id
  get zone_id
resource cloudflare_hyperdrive_config CloudflareHyperdriveConfig hyperdrive
  reference account_id CloudflareAccount id required
  scalar integration String
  scalar name String required
  scalar origin_connection_limit num
  helper caching HyperdriveConfigCaching
  helper mtls HyperdriveConfigMtls
  helper origin HyperdriveConfigOrigin
  get name
  get id
  get created_on
  get modified_on
  get restarted_on
  get account_id
  get integration
  get origin_connection_limit num
  sensitive origin.access_client_secret
  sensitive origin.password
dataSource cloudflare_hyperdrive_config DataCloudflareHyperdriveConfig hyperdrive
  reference account_id CloudflareAccount id
  scalar hyperdrive_id String required
  get name
  get id
  get created_on
  get modified_on
  get origin_connection_limit num
  get restarted_on
  get account_id
  get hyperdrive_id
  sensitive origin.access_client_secret
  sensitive origin.password
dataSource cloudflare_hyperdrive_configs DataCloudflareHyperdriveConfigs hyperdrive
  reference account_id CloudflareAccount id
  scalar max_items num
  get account_id
  get max_items num
  sensitive result.origin.access_client_secret
  sensitive result.origin.password
resource cloudflare_image CloudflareImage image
  reference account_id CloudflareAccount id required
  scalar creator String
  scalar file String
  scalar id String required
  scalar metadata String
  scalar require_signed_urls bool
  scalar url String
  get id
  get filename
  get meta
  get uploaded
  get variants List<String>
  get account_id
  get creator
  get file
  get metadata
  get require_signed_urls bool
  get url
dataSource cloudflare_image DataCloudflareImage image
  reference account_id CloudflareAccount id
  scalar image_id String required
  get id
  get creator
  get filename
  get meta
  get require_signed_urls bool
  get uploaded
  get variants List<String>
  get account_id
  get image_id
resource cloudflare_image_variant CloudflareImageVariant image
  reference account_id CloudflareAccount id required
  scalar id String required
  scalar never_require_signed_urls bool
  helper options ImageVariantOptions required
  get id
  get account_id
  get never_require_signed_urls bool
dataSource cloudflare_image_variant DataCloudflareImageVariant image
  reference account_id CloudflareAccount id
  scalar variant_id String required
  get id
  get account_id
  get variant_id
dataSource cloudflare_images DataCloudflareImages data
  reference account_id CloudflareAccount id
  scalar creator String
  scalar max_items num
  get account_id
  get creator
  get max_items num
dataSource cloudflare_ip_ranges DataCloudflareIpRanges data
  scalar networks String
  get etag
  get ipv4_cidrs List<String>
  get ipv6_cidrs List<String>
  get jdcloud_cidrs List<String>
  get networks
resource cloudflare_keyless_certificate CloudflareKeylessCertificate ssl
  enumValue bundle_method KeylessCertificateBundleMethod
  scalar certificate String required
  scalar enabled bool
  scalar host String required
  scalar name String
  scalar port num
  reference zone_id CloudflareZone id required
  helper tunnel KeylessCertificateTunnel
  get name
  get id
  get created_on
  get modified_on
  get permissions List<String>
  get status
  get bundle_method
  get certificate
  get enabled bool
  get host
  get port num
  get zone_id
dataSource cloudflare_keyless_certificate DataCloudflareKeylessCertificate ssl
  scalar keyless_certificate_id String required
  reference zone_id CloudflareZone id
  get name
  get id
  get created_on
  get enabled bool
  get host
  get modified_on
  get permissions List<String>
  get port num
  get status
  get keyless_certificate_id
  get zone_id
dataSource cloudflare_keyless_certificates DataCloudflareKeylessCertificates data
  scalar max_items num
  reference zone_id CloudflareZone id
  get max_items num
  get zone_id
resource cloudflare_leaked_credential_check CloudflareLeakedCredentialCheck security
  scalar enabled bool
  reference zone_id CloudflareZone id required
  get enabled bool
  get zone_id
dataSource cloudflare_leaked_credential_check DataCloudflareLeakedCredentialCheck security
  reference zone_id CloudflareZone id
  get enabled bool
  get zone_id
resource cloudflare_leaked_credential_check_rule CloudflareLeakedCredentialCheckRule security
  scalar password String
  scalar username String
  reference zone_id CloudflareZone id required
  get id
  get password
  get username
  get zone_id
dataSource cloudflare_leaked_credential_check_rule DataCloudflareLeakedCredentialCheckRule security
  scalar detection_id String required
  reference zone_id CloudflareZone id
  get id
  get password
  get username
  get detection_id
  get zone_id
dataSource cloudflare_leaked_credential_check_rules DataCloudflareLeakedCredentialCheckRules security
  scalar max_items num
  reference zone_id CloudflareZone id
  get max_items num
  get zone_id
resource cloudflare_list CloudflareList rules
  reference account_id CloudflareAccount id required
  scalar description String
  enumValue kind ListKind required
  scalar name String required
  helper items ListItems repeated
  get name
  get kind=kindAttr
  get id
  get created_on
  get modified_on
  get num_items num
  get num_referencing_filters num
  get account_id
  get description
dataSource cloudflare_list DataCloudflareList rules
  reference account_id CloudflareAccount id
  scalar list_id String required
  scalar search String
  get name
  get kind=kindAttr
  get id
  get created_on
  get description
  get modified_on
  get num_items num
  get num_referencing_filters num
  get account_id
  get list_id
  get search
resource cloudflare_list_item CloudflareListItem rules
  reference account_id CloudflareAccount id required
  scalar asn num
  scalar comment String
  scalar ip String
  reference list_id CloudflareList id required
  helper hostname ListItemHostname
  helper redirect ListItemRedirect
  get id
  get created_on
  get modified_on
  get operation_id
  get account_id
  get asn num
  get comment
  get ip
  get list_id
dataSource cloudflare_list_item DataCloudflareListItem rules
  reference account_id CloudflareAccount id
  scalar item_id String required
  reference list_id CloudflareList id required
  get id
  get asn num
  get comment
  get created_on
  get ip
  get modified_on
  get account_id
  get item_id
  get list_id
dataSource cloudflare_list_items DataCloudflareListItems data
  reference account_id CloudflareAccount id
  reference list_id CloudflareList id required
  scalar max_items num
  scalar per_page num
  scalar search String
  get account_id
  get list_id
  get max_items num
  get per_page num
  get search
dataSource cloudflare_lists DataCloudflareLists data
  reference account_id CloudflareAccount id
  scalar max_items num
  get account_id
  get max_items num
resource cloudflare_load_balancer CloudflareLoadBalancer load_balancer
  scalar country_pools Map<String, List<String>>
  reference default_pools CloudflareLoadBalancerPool id required repeated bare
  scalar description String
  scalar enabled bool
  reference fallback_pool CloudflareLoadBalancerPool id required
  scalar name String required
  scalar networks List<String>
  scalar pop_pools Map<String, List<String>>
  scalar proxied bool
  scalar region_pools Map<String, List<String>>
  enumValue session_affinity LoadBalancerSessionAffinity
  scalar session_affinity_ttl num
  enumValue steering_policy LoadBalancerSteeringPolicy
  scalar ttl num
  reference zone_id CloudflareZone id required
  helper adaptive_routing LoadBalancerAdaptiveRouting
  helper location_strategy LoadBalancerLocationStrategy
  helper pool_sets LoadBalancerPoolSets repeated
  helper random_steering LoadBalancerRandomSteering
  helper rules LoadBalancerRules repeated
  helper session_affinity_attributes LoadBalancerSessionAffinityAttributes
  get name
  get id
  get created_on
  get modified_on
  get zone_name
  get country_pools Map<String, List<String>>
  get default_pools List<String>
  get description
  get enabled bool
  get fallback_pool
  get networks List<String>
  get pop_pools Map<String, List<String>>
  get proxied bool
  get region_pools Map<String, List<String>>
  get session_affinity
  get session_affinity_ttl num
  get steering_policy
  get ttl num
  get zone_id
dataSource cloudflare_load_balancer DataCloudflareLoadBalancer load_balancer
  scalar load_balancer_id String required
  scalar pop_pools Map<String, List<String>>
  scalar region_pools Map<String, List<String>>
  reference zone_id CloudflareZone id
  get name
  get id
  get country_pools Map<String, List<String>>
  get created_on
  get default_pools List<String>
  get description
  get enabled bool
  get fallback_pool
  get modified_on
  get networks List<String>
  get proxied bool
  get session_affinity
  get session_affinity_ttl num
  get steering_policy
  get ttl num
  get load_balancer_id
  get pop_pools Map<String, List<String>>
  get region_pools Map<String, List<String>>
  get zone_id
resource cloudflare_load_balancer_monitor CloudflareLoadBalancerMonitor load_balancer
  reference account_id CloudflareAccount id required
  scalar allow_insecure bool
  scalar consecutive_down num
  scalar consecutive_up num
  scalar description String
  scalar expected_body String
  scalar expected_codes String
  scalar follow_redirects bool
  scalar header Map<String, List<String>>
  scalar interval num
  scalar method String
  scalar path String
  scalar port num
  scalar probe_zone String
  scalar retries num
  scalar timeout num
  enumValue type LoadBalancerMonitorType
  get id
  get created_on
  get modified_on
  get account_id
  get allow_insecure bool
  get consecutive_down num
  get consecutive_up num
  get description
  get expected_body
  get expected_codes
  get follow_redirects bool
  get header Map<String, List<String>>
  get interval num
  get method
  get path
  get port num
  get probe_zone
  get retries num
  get timeout num
  get type
dataSource cloudflare_load_balancer_monitor DataCloudflareLoadBalancerMonitor load_balancer
  reference account_id CloudflareAccount id
  scalar monitor_id String required
  get id
  get allow_insecure bool
  get consecutive_down num
  get consecutive_up num
  get created_on
  get description
  get expected_body
  get expected_codes
  get follow_redirects bool
  get header Map<String, List<String>>
  get interval num
  get method
  get modified_on
  get path
  get port num
  get probe_zone
  get retries num
  get timeout num
  get type
  get account_id
  get monitor_id
resource cloudflare_load_balancer_monitor_group CloudflareLoadBalancerMonitorGroup load_balancer
  reference account_id CloudflareAccount id required
  scalar description String required
  helper members LoadBalancerMonitorGroupMembers required repeated
  get id
  get created_on
  get modified_on
  get account_id
  get description
dataSource cloudflare_load_balancer_monitor_group DataCloudflareLoadBalancerMonitorGroup load_balancer
  reference account_id CloudflareAccount id required
  scalar monitor_group_id String required
  get id
  get created_on
  get description
  get modified_on
  get account_id
  get monitor_group_id
dataSource cloudflare_load_balancer_monitor_groups DataCloudflareLoadBalancerMonitorGroups load_balancer
  reference account_id CloudflareAccount id required
  scalar max_items num
  get account_id
  get max_items num
dataSource cloudflare_load_balancer_monitors DataCloudflareLoadBalancerMonitors load_balancer
  reference account_id CloudflareAccount id
  scalar max_items num
  get account_id
  get max_items num
resource cloudflare_load_balancer_pool CloudflareLoadBalancerPool load_balancer
  reference account_id CloudflareAccount id required
  enumValue check_regions LoadBalancerPoolCheckRegions repeated bare
  scalar description String
  scalar enabled bool
  enumValue health_sources LoadBalancerPoolHealthSources repeated bare
  scalar latitude num
  scalar longitude num
  scalar minimum_origins num
  reference monitor CloudflareLoadBalancerMonitor id
  reference monitor_group CloudflareLoadBalancerMonitorGroup id
  scalar name String required
  scalar notification_email String
  helper load_shedding LoadBalancerPoolLoadShedding
  helper notification_filter LoadBalancerPoolNotificationFilter
  helper origin_steering LoadBalancerPoolOriginSteering
  helper origins LoadBalancerPoolOrigins required repeated
  get name
  get id
  get created_on
  get disabled_at
  get modified_on
  get networks List<String>
  get account_id
  get check_regions List<String>
  get description
  get enabled bool
  get health_sources List<String>
  get latitude num
  get longitude num
  get minimum_origins num
  get monitor
  get monitor_group
  get notification_email
dataSource cloudflare_load_balancer_pool DataCloudflareLoadBalancerPool load_balancer
  reference account_id CloudflareAccount id
  sealed =lookup required merged
    pool_id DataLoadBalancerPoolLookupPoolId
    filter DataLoadBalancerPoolLookupFilter
  get name
  get id
  get check_regions List<String>
  get created_on
  get description
  get disabled_at
  get enabled bool
  get health_sources List<String>
  get latitude num
  get longitude num
  get minimum_origins num
  get modified_on
  get monitor
  get monitor_group
  get networks List<String>
  get notification_email
  get account_id
  get pool_id
dataSource cloudflare_load_balancer_pools DataCloudflareLoadBalancerPools load_balancer
  reference account_id CloudflareAccount id
  scalar max_items num
  reference monitor CloudflareLoadBalancerMonitor id
  get account_id
  get max_items num
  get monitor
dataSource cloudflare_load_balancers DataCloudflareLoadBalancers data
  scalar max_items num
  reference zone_id CloudflareZone id
  get max_items num
  get zone_id
resource cloudflare_log_explorer_dataset CloudflareLogExplorerDataset logs
  sealed =scope required merged
    account_id LogExplorerDatasetScopeAccountId
    zone_id LogExplorerDatasetScopeZoneId
  scalar dataset String required
  scalar enabled bool
  helper fields LogExplorerDatasetFields repeated
  scalar filter String
  scalar filter_attack_traffic bool
  scalar deletion_protection bool
  get id
  get created_at
  get dataset_id
  get object_id
  get object_type
  get updated_at
  get account_id
  get dataset
  get deletion_protection bool
  get enabled bool
  get filter
  get filter_attack_traffic bool
  get zone_id
dataSource cloudflare_log_explorer_datasets DataCloudflareLogExplorerDatasets logs
  sealed =scope required merged
    account_id DataLogExplorerDatasetsScopeAccountId
    zone_id DataLogExplorerDatasetsScopeZoneId
  scalar include_zones bool
  scalar max_items num
  get account_id
  get include_zones bool
  get max_items num
  get zone_id
resource cloudflare_logpull_retention CloudflareLogpullRetention logs
  scalar flag bool
  reference zone_id CloudflareZone id required
  get id
  get flag bool
  get zone_id
dataSource cloudflare_logpull_retention DataCloudflareLogpullRetention logs
  reference zone_id CloudflareZone id
  get id
  get flag bool
  get zone_id
dataSource cloudflare_logpush_dataset_field DataCloudflareLogpushDatasetField data
  sealed =scope required merged
    account_id DataLogpushDatasetFieldScopeAccountId
    zone_id DataLogpushDatasetFieldScopeZoneId
  enumValue dataset_id DataLogpushDatasetFieldDatasetId
  get fields Map<String, String>
  get account_id
  get dataset_id
  get zone_id
dataSource cloudflare_logpush_dataset_job DataCloudflareLogpushDatasetJob data
  sealed =scope required merged
    account_id DataLogpushDatasetJobScopeAccountId
    zone_id DataLogpushDatasetJobScopeZoneId
  enumValue dataset_id DataLogpushDatasetJobDatasetId
  get name
  get kind=kindAttr
  get id
  get dataset
  get destination_conf
  get destination_name
  get enabled bool
  get error_message
  get filter_attack_traffic bool
  get frequency
  get last_complete
  get last_error
  get logpull_options
  get max_upload_bytes num
  get max_upload_interval_seconds num
  get max_upload_records num
  get account_id
  get dataset_id
  get zone_id
  sensitive destination_conf
resource cloudflare_logpush_job CloudflareLogpushJob logs
  sealed =scope required merged
    account_id LogpushJobScopeAccountId
    zone_id LogpushJobScopeZoneId
  enumValue dataset LogpushJobDataset
  scalar destination_conf String required
  scalar enabled bool
  scalar filter String
  scalar filter_attack_traffic bool
  enumValue frequency LogpushJobFrequency
  enumValue kind LogpushJobKind
  scalar logpull_options String
  scalar max_upload_bytes num
  scalar max_upload_interval_seconds num
  scalar max_upload_records num
  scalar name String
  scalar ownership_challenge String
  helper output_options LogpushJobOutputOptions
  get name
  get kind=kindAttr
  get id
  get destination_name
  get error_message
  get last_complete
  get last_error
  get account_id
  get dataset
  get destination_conf
  get enabled bool
  get filter
  get filter_attack_traffic bool
  get frequency
  get logpull_options
  get max_upload_bytes num
  get max_upload_interval_seconds num
  get max_upload_records num
  get ownership_challenge
  get zone_id
  sensitive destination_conf
  sensitive ownership_challenge
dataSource cloudflare_logpush_job DataCloudflareLogpushJob logs
  sealed =scope required merged
    account_id DataLogpushJobScopeAccountId
    zone_id DataLogpushJobScopeZoneId
  scalar job_id num required
  get name
  get kind=kindAttr
  get id
  get dataset
  get destination_conf
  get destination_name
  get enabled bool
  get error_message
  get filter_attack_traffic bool
  get frequency
  get last_complete
  get last_error
  get logpull_options
  get max_upload_bytes num
  get max_upload_interval_seconds num
  get max_upload_records num
  get account_id
  get job_id num
  get zone_id
  sensitive destination_conf
dataSource cloudflare_logpush_jobs DataCloudflareLogpushJobs data
  sealed =scope required merged
    account_id DataLogpushJobsScopeAccountId
    zone_id DataLogpushJobsScopeZoneId
  scalar max_items num
  get account_id
  get max_items num
  get zone_id
  sensitive result.destination_conf
resource cloudflare_logpush_ownership_challenge CloudflareLogpushOwnershipChallenge logs
  sealed =scope required merged
    account_id LogpushOwnershipChallengeScopeAccountId
    zone_id LogpushOwnershipChallengeScopeZoneId
  scalar destination_conf String required
  get filename
  get message
  get valid bool
  get account_id
  get destination_conf
  get zone_id
  sensitive destination_conf
resource cloudflare_magic_network_monitoring_configuration CloudflareMagicNetworkMonitoringConfiguration magic
  reference account_id CloudflareAccount id required
  scalar default_sampling num
  scalar name String required
  scalar router_ips List<String>
  helper warp_devices MagicNetworkMonitoringConfigurationWarpDevices repeated
  get name
  get account_id
  get default_sampling num
  get router_ips List<String>
dataSource cloudflare_magic_network_monitoring_configuration DataCloudflareMagicNetworkMonitoringConfiguration magic
  reference account_id CloudflareAccount id
  get name
  get default_sampling num
  get router_ips List<String>
  get account_id
resource cloudflare_magic_network_monitoring_rule CloudflareMagicNetworkMonitoringRule magic
  reference account_id CloudflareAccount id required
  scalar automatic_advertisement bool required
  scalar bandwidth_threshold num
  enumValue duration MagicNetworkMonitoringRuleDuration
  scalar name String required
  scalar packet_threshold num
  enumValue prefix_match MagicNetworkMonitoringRulePrefixMatch
  scalar prefixes List<String> required
  enumValue type MagicNetworkMonitoringRuleType required
  enumValue zscore_sensitivity MagicNetworkMonitoringRuleZscoreSensitivity
  enumValue zscore_target MagicNetworkMonitoringRuleZscoreTarget
  get name
  get id
  get account_id
  get automatic_advertisement bool
  get bandwidth_threshold num
  get duration
  get packet_threshold num
  get prefix_match
  get prefixes List<String>
  get type
  get zscore_sensitivity
  get zscore_target
dataSource cloudflare_magic_network_monitoring_rule DataCloudflareMagicNetworkMonitoringRule magic
  reference account_id CloudflareAccount id
  scalar rule_id String required
  get name
  get id
  get automatic_advertisement bool
  get bandwidth_threshold num
  get duration
  get packet_threshold num
  get prefix_match
  get prefixes List<String>
  get type
  get zscore_sensitivity
  get zscore_target
  get account_id
  get rule_id
dataSource cloudflare_magic_network_monitoring_rules DataCloudflareMagicNetworkMonitoringRules magic
  reference account_id CloudflareAccount id
  scalar max_items num
  get account_id
  get max_items num
resource cloudflare_magic_transit_cf1_site CloudflareMagicTransitCf1Site magic
  reference account_id CloudflareAccount id required
  scalar description String
  scalar name String
  helper body MagicTransitCf1SiteBody required repeated
  helper location MagicTransitCf1SiteLocation
  get name
  get id
  get created_on
  get modified_on
  get account_id
  get description
dataSource cloudflare_magic_transit_cf1_site DataCloudflareMagicTransitCf1Site magic
  reference account_id CloudflareAccount id required
  scalar cf1_site_id String required
  get name
  get id
  get created_on
  get description
  get modified_on
  get account_id
  get cf1_site_id
dataSource cloudflare_magic_transit_cf1_sites DataCloudflareMagicTransitCf1Sites magic
  reference account_id CloudflareAccount id required
  scalar max_items num
  get account_id
  get max_items num
resource cloudflare_magic_transit_connector CloudflareMagicTransitConnector magic
  reference account_id CloudflareAccount id required
  scalar activated bool
  scalar interrupt_window_duration_hours num
  scalar interrupt_window_hour_of_day num
  scalar notes String
  scalar timezone String
  helper device MagicTransitConnectorDevice required
  get id
  get license_key
  get account_id
  get activated bool
  get interrupt_window_duration_hours num
  get interrupt_window_hour_of_day num
  get notes
  get timezone
  sensitive license_key
dataSource cloudflare_magic_transit_connector DataCloudflareMagicTransitConnector magic
  reference account_id CloudflareAccount id required
  sealed =lookup required merged
    connector_id DataMagicTransitConnectorLookupConnectorId
    filter DataMagicTransitConnectorLookupFilter
  get id
  get activated bool
  get interrupt_window_days_of_week List<String>
  get interrupt_window_duration_hours num
  get interrupt_window_embargo_dates List<String>
  get interrupt_window_hour_of_day num
  get last_heartbeat
  get last_seen_version
  get last_updated
  get license_key
  get notes
  get timezone
  get account_id
  get connector_id
dataSource cloudflare_magic_transit_connectors DataCloudflareMagicTransitConnectors magic
  reference account_id CloudflareAccount id required
  enumValue device_type DataMagicTransitConnectorsDeviceType
  scalar max_items num
  get account_id
  get device_type
  get max_items num
resource cloudflare_magic_transit_site CloudflareMagicTransitSite magic
  reference account_id CloudflareAccount id required
  reference connector_id CloudflareMagicTransitConnector id
  scalar description String
  scalar ha_mode bool
  scalar name String required
  scalar secondary_connector_id String
  helper location MagicTransitSiteLocation
  get name
  get id
  get account_id
  get connector_id
  get description
  get ha_mode bool
  get secondary_connector_id
dataSource cloudflare_magic_transit_site DataCloudflareMagicTransitSite magic
  reference account_id CloudflareAccount id
  sealed =lookup required merged
    site_id DataMagicTransitSiteLookupSiteId
    filter DataMagicTransitSiteLookupFilter
  get name
  get id
  get connector_id
  get description
  get ha_mode bool
  get secondary_connector_id
  get account_id
  get site_id
resource cloudflare_magic_transit_site_acl CloudflareMagicTransitSiteAcl magic
  reference account_id CloudflareAccount id required
  scalar description String
  scalar forward_locally bool
  scalar name String required
  enumValue protocols MagicTransitSiteAclProtocols repeated bare
  reference site_id CloudflareMagicTransitSite id required
  scalar unidirectional bool
  helper lan_1 MagicTransitSiteAclLan1 required
  helper lan_2 MagicTransitSiteAclLan2 required
  get name
  get id
  get account_id
  get description
  get forward_locally bool
  get protocols List<String>
  get site_id
  get unidirectional bool
dataSource cloudflare_magic_transit_site_acl DataCloudflareMagicTransitSiteAcl magic
  reference account_id CloudflareAccount id required
  scalar acl_id String required
  reference site_id CloudflareMagicTransitSite id required
  get name
  get id
  get description
  get forward_locally bool
  get protocols List<String>
  get unidirectional bool
  get account_id
  get acl_id
  get site_id
dataSource cloudflare_magic_transit_site_acls DataCloudflareMagicTransitSiteAcls magic
  reference account_id CloudflareAccount id
  scalar max_items num
  reference site_id CloudflareMagicTransitSite id required
  get account_id
  get max_items num
  get site_id
resource cloudflare_magic_transit_site_lan CloudflareMagicTransitSiteLan magic
  reference account_id CloudflareAccount id required
  scalar bond_id num
  scalar ha_link bool
  scalar is_breakout bool
  scalar is_prioritized bool
  scalar name String
  scalar physport num
  reference site_id CloudflareMagicTransitSite id required
  scalar vlan_tag num
  helper nat MagicTransitSiteLanNat
  helper remote_subnets MagicTransitSiteLanRemoteSubnets repeated
  helper routed_subnets MagicTransitSiteLanRoutedSubnets repeated
  helper static_addressing MagicTransitSiteLanStaticAddressing
  get name
  get id
  get account_id
  get bond_id num
  get ha_link bool
  get is_breakout bool
  get is_prioritized bool
  get physport num
  get site_id
  get vlan_tag num
dataSource cloudflare_magic_transit_site_lan DataCloudflareMagicTransitSiteLan magic
  reference account_id CloudflareAccount id required
  scalar lan_id String required
  reference site_id CloudflareMagicTransitSite id required
  get name
  get id
  get bond_id num
  get ha_link bool
  get is_breakout bool
  get is_prioritized bool
  get physport num
  get vlan_tag num
  get account_id
  get lan_id
  get site_id
dataSource cloudflare_magic_transit_site_lans DataCloudflareMagicTransitSiteLans magic
  reference account_id CloudflareAccount id
  scalar max_items num
  reference site_id CloudflareMagicTransitSite id required
  get account_id
  get max_items num
  get site_id
resource cloudflare_magic_transit_site_wan CloudflareMagicTransitSiteWan magic
  reference account_id CloudflareAccount id required
  enumValue health_check_rate MagicTransitSiteWanHealthCheckRate
  scalar load_balance_inner_flows bool
  scalar name String
  scalar physport num required
  scalar priority num
  scalar provisioned_download_kbps num
  scalar provisioned_upload_kbps num
  reference site_id CloudflareMagicTransitSite id required
  scalar vlan_tag num
  helper static_addressing MagicTransitSiteWanStaticAddressing
  get name
  get id
  get account_id
  get health_check_rate
  get load_balance_inner_flows bool
  get physport num
  get priority num
  get provisioned_download_kbps num
  get provisioned_upload_kbps num
  get site_id
  get vlan_tag num
dataSource cloudflare_magic_transit_site_wan DataCloudflareMagicTransitSiteWan magic
  reference account_id CloudflareAccount id required
  reference site_id CloudflareMagicTransitSite id required
  scalar wan_id String required
  get name
  get id
  get health_check_rate
  get load_balance_inner_flows bool
  get physport num
  get priority num
  get provisioned_download_kbps num
  get provisioned_upload_kbps num
  get vlan_tag num
  get account_id
  get site_id
  get wan_id
dataSource cloudflare_magic_transit_site_wans DataCloudflareMagicTransitSiteWans magic
  reference account_id CloudflareAccount id
  scalar max_items num
  reference site_id CloudflareMagicTransitSite id required
  get account_id
  get max_items num
  get site_id
dataSource cloudflare_magic_transit_sites DataCloudflareMagicTransitSites magic
  reference account_id CloudflareAccount id
  scalar connectorid String
  scalar max_items num
  get account_id
  get connectorid
  get max_items num
resource cloudflare_magic_wan_bgp_filter_profile CloudflareMagicWanBgpFilterProfile magic
  reference account_id CloudflareAccount id required
  scalar name String required
  enumValue match_action MagicWanBgpFilterProfileMatchAction required
  scalar targets List<String> required
  scalar description String
  get name
  get id
  get created_on
  get modified_on
  get account_id
  get description
  get match_action
  get targets List<String>
dataSource cloudflare_magic_wan_bgp_filter_profile DataCloudflareMagicWanBgpFilterProfile magic
  reference account_id CloudflareAccount id required
  scalar profile_id String required
  get name
  get id
  get created_on
  get description
  get match_action
  get modified_on
  get targets List<String>
  get account_id
  get profile_id
dataSource cloudflare_magic_wan_bgp_filter_profiles DataCloudflareMagicWanBgpFilterProfiles magic
  reference account_id CloudflareAccount id required
  scalar max_items num
  get account_id
  get max_items num
resource cloudflare_magic_wan_gre_tunnel CloudflareMagicWanGreTunnel magic
  reference account_id CloudflareAccount id required
  scalar automatic_return_routing bool
  scalar cloudflare_gre_endpoint String required
  scalar customer_gre_endpoint String required
  scalar description String
  scalar interface_address String required
  scalar interface_address6 String
  scalar mtu num
  scalar name String required
  scalar ttl num
  helper bgp MagicWanGreTunnelBgp
  helper health_check MagicWanGreTunnelHealthCheck
  get name
  get id
  get created_on
  get modified_on
  get account_id
  get automatic_return_routing bool
  get cloudflare_gre_endpoint
  get customer_gre_endpoint
  get description
  get interface_address
  get interface_address6
  get mtu num
  get ttl num
dataSource cloudflare_magic_wan_gre_tunnel DataCloudflareMagicWanGreTunnel magic
  reference account_id CloudflareAccount id
  scalar gre_tunnel_id String required
  get id
  get account_id
  get gre_tunnel_id
resource cloudflare_magic_wan_ipsec_tunnel CloudflareMagicWanIpsecTunnel magic
  reference account_id CloudflareAccount id required
  scalar automatic_return_routing bool
  scalar cloudflare_endpoint String required
  scalar customer_endpoint String
  scalar description String
  scalar interface_address String required
  scalar interface_address6 String
  scalar name String required
  scalar psk String
  scalar replay_protection bool
  helper bgp MagicWanIpsecTunnelBgp
  helper custom_remote_identities MagicWanIpsecTunnelCustomRemoteIdentities
  helper health_check MagicWanIpsecTunnelHealthCheck
  get name
  get id
  get allow_null_cipher bool
  get created_on
  get modified_on
  get account_id
  get automatic_return_routing bool
  get cloudflare_endpoint
  get customer_endpoint
  get description
  get interface_address
  get interface_address6
  get psk
  get replay_protection bool
  sensitive psk
dataSource cloudflare_magic_wan_ipsec_tunnel DataCloudflareMagicWanIpsecTunnel magic
  reference account_id CloudflareAccount id
  scalar ipsec_tunnel_id String required
  get id
  get account_id
  get ipsec_tunnel_id
resource cloudflare_magic_wan_static_route CloudflareMagicWanStaticRoute magic
  reference account_id CloudflareAccount id required
  scalar description String
  scalar nexthop String required
  scalar prefix String required
  scalar priority num required
  scalar weight num
  helper scope MagicWanStaticRouteScope
  get id
  get created_on
  get modified_on
  get account_id
  get description
  get nexthop
  get prefix
  get priority num
  get weight num
dataSource cloudflare_magic_wan_static_route DataCloudflareMagicWanStaticRoute magic
  reference account_id CloudflareAccount id
  scalar route_id String required
  get id
  get account_id
  get route_id
resource cloudflare_managed_transforms CloudflareManagedTransforms transforms
  reference zone_id CloudflareZone id required
  helper managed_request_headers ManagedTransformsManagedRequestHeaders repeated
  helper managed_response_headers ManagedTransformsManagedResponseHeaders repeated
  get id
  get zone_id
dataSource cloudflare_managed_transforms DataCloudflareManagedTransforms transforms
  reference zone_id CloudflareZone id
  get id
  get zone_id
resource cloudflare_monetization_rules CloudflareMonetizationRules monetization
  reference zone_id CloudflareZone id required
  helper rules MonetizationRules required repeated
  get id
  get zone_id
dataSource cloudflare_monetization_rules DataCloudflareMonetizationRules monetization
  reference zone_id CloudflareZone id required
  get id
  get zone_id
resource cloudflare_moq_relay CloudflareMoqRelay moq
  reference account_id CloudflareAccount id required
  scalar name String required
  helper config MoqRelayConfig
  get name
  get id
  get created
  get modified
  get status
  get token_publish_subscribe
  get token_subscribe
  get uid
  get account_id
  sensitive token_publish_subscribe
  sensitive token_subscribe
dataSource cloudflare_moq_relay DataCloudflareMoqRelay moq
  reference account_id CloudflareAccount id required
  sealed =lookup required merged
    relay_id DataMoqRelayLookupRelayId
    filter DataMoqRelayLookupFilter
  get name
  get id
  get created
  get modified
  get status
  get uid
  get account_id
  get relay_id
dataSource cloudflare_moq_relays DataCloudflareMoqRelays moq
  reference account_id CloudflareAccount id required
  scalar asc bool
  scalar created_after String
  scalar created_before String
  scalar max_items num
  scalar per_page num
  get account_id
  get asc bool
  get created_after
  get created_before
  get max_items num
  get per_page num
resource cloudflare_mtls_certificate CloudflareMtlsCertificate ssl
  reference account_id CloudflareAccount id required
  scalar ca bool required
  scalar certificates String required
  scalar name String
  scalar private_key String
  get name
  get id
  get expires_on
  get issuer
  get serial_number
  get signature
  get updated_at
  get uploaded_on
  get account_id
  get ca bool
  get certificates
  get private_key
  sensitive private_key
dataSource cloudflare_mtls_certificate DataCloudflareMtlsCertificate ssl
  reference account_id CloudflareAccount id required
  scalar mtls_certificate_id String required
  get name
  get id
  get ca bool
  get certificates
  get expires_on
  get issuer
  get serial_number
  get signature
  get uploaded_on
  get account_id
  get mtls_certificate_id
dataSource cloudflare_mtls_certificate_associations DataCloudflareMtlsCertificateAssociations ssl
  reference account_id CloudflareAccount id required
  reference mtls_certificate_id CloudflareMtlsCertificate id required
  get service
  get status
  get account_id
  get mtls_certificate_id
dataSource cloudflare_mtls_certificates DataCloudflareMtlsCertificates data
  reference account_id CloudflareAccount id required
  scalar max_items num
  get account_id
  get max_items num
resource cloudflare_nel_setting CloudflareNelSetting nel
  reference zone_id CloudflareZone id required
  helper value NelSettingValue required
  get id
  get editable bool
  get modified_on
  get zone_id
dataSource cloudflare_nel_setting DataCloudflareNelSetting nel
  reference zone_id CloudflareZone id required
  get id
  get editable bool
  get modified_on
  get zone_id
dataSource cloudflare_notification_policies DataCloudflareNotificationPolicies data
  reference account_id CloudflareAccount id
  scalar max_items num
  get account_id
  get max_items num
resource cloudflare_notification_policy CloudflareNotificationPolicy notifications
  reference account_id CloudflareAccount id required
  scalar alert_interval String
  enumValue alert_type NotificationPolicyAlertType required
  scalar description String
  scalar enabled bool
  scalar name String required
  helper filters NotificationPolicyFilters
  helper mechanisms NotificationPolicyMechanisms required
  get name
  get id
  get created
  get modified
  get account_id
  get alert_interval
  get alert_type
  get description
  get enabled bool
dataSource cloudflare_notification_policy DataCloudflareNotificationPolicy notifications
  reference account_id CloudflareAccount id
  scalar policy_id String required
  get name
  get id
  get alert_interval
  get alert_type
  get created
  get description
  get enabled bool
  get modified
  get account_id
  get policy_id
resource cloudflare_notification_policy_webhooks CloudflareNotificationPolicyWebhooks notifications
  reference account_id CloudflareAccount id required
  scalar name String required
  scalar secret String
  scalar url String required
  get name
  get id
  get created_at
  get last_failure
  get last_success
  get type
  get account_id
  get secret
  get url
  sensitive secret
dataSource cloudflare_notification_policy_webhooks DataCloudflareNotificationPolicyWebhooks notifications
  reference account_id CloudflareAccount id
  scalar webhook_id String required
  get name
  get id
  get created_at
  get last_failure
  get last_success
  get secret
  get type
  get url
  get account_id
  get webhook_id
  sensitive secret
dataSource cloudflare_notification_policy_webhooks_list DataCloudflareNotificationPolicyWebhooksList notifications
  reference account_id CloudflareAccount id
  scalar max_items num
  get account_id
  get max_items num
  sensitive result.secret
resource cloudflare_oauth_client CloudflareOauthClient account
  reference account_id CloudflareAccount id required
  scalar allowed_cors_origins List<String>
  scalar client_name String required
  scalar client_uri String
  enumValue grant_types OauthClientGrantTypes required repeated bare
  scalar logo_uri String
  scalar oauth_client_id String
  scalar optional_scopes List<String>
  scalar policy_uri String
  scalar post_logout_redirect_uris List<String>
  scalar redirect_uris List<String> required
  enumValue response_types OauthClientResponseTypes required repeated bare
  scalar scopes List<String> required
  enumValue token_endpoint_auth_method OauthClientTokenEndpointAuthMethod required
  scalar tos_uri String
  enumValue visibility OauthClientVisibility
  get client_id
  get client_secret
  get created_at
  get has_rotated_secret bool
  get promoted_at
  get updated_at
  get account_id
  get allowed_cors_origins List<String>
  get client_name
  get client_uri
  get grant_types List<String>
  get logo_uri
  get oauth_client_id
  get optional_scopes List<String>
  get policy_uri
  get post_logout_redirect_uris List<String>
  get redirect_uris List<String>
  get response_types List<String>
  get scopes List<String>
  get token_endpoint_auth_method
  get tos_uri
  get visibility
  sensitive client_secret
dataSource cloudflare_oauth_client DataCloudflareOauthClient account
  reference account_id CloudflareAccount id required
  scalar oauth_client_id String required
  get allowed_cors_origins List<String>
  get client_id
  get client_name
  get client_uri
  get created_at
  get grant_types List<String>
  get has_rotated_secret bool
  get logo_uri
  get optional_scopes List<String>
  get policy_uri
  get post_logout_redirect_uris List<String>
  get promoted_at
  get redirect_uris List<String>
  get response_types List<String>
  get scopes List<String>
  get token_endpoint_auth_method
  get tos_uri
  get updated_at
  get visibility
  get account_id
  get oauth_client_id
dataSource cloudflare_oauth_clients DataCloudflareOauthClients data
  reference account_id CloudflareAccount id required
  scalar max_items num
  get account_id
  get max_items num
dataSource cloudflare_oauth_scopes DataCloudflareOauthScopes data
  scalar max_items num
  get max_items num
resource cloudflare_observatory_scheduled_test CloudflareObservatoryScheduledTest observatory
  enumValue frequency ObservatoryScheduledTestFrequency
  enumValue region ObservatoryScheduledTestRegion
  scalar url String required
  reference zone_id CloudflareZone id required
  get id
  get frequency
  get region
  get url
  get zone_id
dataSource cloudflare_observatory_scheduled_test DataCloudflareObservatoryScheduledTest observatory
  enumValue region DataObservatoryScheduledTestRegion
  scalar url String required
  reference zone_id CloudflareZone id
  get frequency
  get region
  get url
  get zone_id
resource cloudflare_organization CloudflareOrganization account
  scalar name String required
  scalar parent_id String
  helper parent OrganizationParent
  helper profile OrganizationProfile
  get name
  get id
  get create_time
  get parent_id
dataSource cloudflare_organization DataCloudflareOrganization account
  sealed =lookup required merged
    organization_id DataOrganizationLookupOrganizationId
    filter DataOrganizationLookupFilter
  get name
  get id
  get create_time
  get organization_id
resource cloudflare_organization_profile CloudflareOrganizationProfile account
  scalar business_address String
  scalar business_email String
  scalar business_name String
  scalar business_phone String
  scalar external_metadata String
  reference organization_id CloudflareOrganization id required
  get business_address
  get business_email
  get business_name
  get business_phone
  get external_metadata
  get organization_id
dataSource cloudflare_organization_profile DataCloudflareOrganizationProfile account
  reference organization_id CloudflareOrganization id required
  get business_address
  get business_email
  get business_name
  get business_phone
  get external_metadata
  get organization_id
dataSource cloudflare_organizations DataCloudflareOrganizations data
  enumValue direction DataOrganizationsDirection
  scalar id List<String>
  scalar max_items num
  enumValue order_by DataOrganizationsOrderBy
  scalar page_size num
  scalar page_token String
  helper containing DataOrganizationsContaining
  helper member DataOrganizationsMember
  helper name DataOrganizationsName
  helper parent DataOrganizationsParent
  get id
  get direction
  get max_items num
  get order_by
  get page_size num
  get page_token
resource cloudflare_origin_ca_certificate CloudflareOriginCaCertificate ssl
  scalar csr String required
  scalar hostnames List<String> required
  enumValue request_type OriginCaCertificateRequestType required
  scalar requested_validity num
  reference zone_id CloudflareZone id
  get id
  get certificate
  get expires_on
  get revoked_at
  get csr
  get hostnames List<String>
  get request_type
  get requested_validity num
  get zone_id
dataSource cloudflare_origin_ca_certificate DataCloudflareOriginCaCertificate ssl
  sealed =lookup required merged
    certificate_id DataOriginCaCertificateLookupCertificateId
    filter DataOriginCaCertificateLookupFilter
  get id
  get certificate
  get csr
  get expires_on
  get hostnames List<String>
  get request_type
  get requested_validity num
  get revoked_at
  get certificate_id
dataSource cloudflare_origin_ca_certificates DataCloudflareOriginCaCertificates origin
  scalar max_items num
  reference zone_id CloudflareZone id required
  get max_items num
  get zone_id
resource cloudflare_origin_cloud_region CloudflareOriginCloudRegion origin
  scalar origin_ip String required
  scalar region String required
  enumValue vendor OriginCloudRegionVendor required
  reference zone_id CloudflareZone id required
  get id
  get modified_on
  get origin_ip
  get region
  get vendor
  get zone_id
dataSource cloudflare_origin_cloud_region DataCloudflareOriginCloudRegion origin
  scalar origin_ip String required
  reference zone_id CloudflareZone id required
  get id
  get modified_on
  get region
  get vendor
  get origin_ip
  get zone_id
dataSource cloudflare_origin_cloud_regions DataCloudflareOriginCloudRegions origin
  scalar max_items num
  reference zone_id CloudflareZone id required
  get max_items num
  get zone_id
resource cloudflare_origin_tls_compliance_modes CloudflareOriginTlsComplianceModes ssl
  scalar value List<String> required
  reference zone_id CloudflareZone id required
  get id
  get editable bool
  get modified_on
  get value List<String>
  get zone_id
dataSource cloudflare_origin_tls_compliance_modes DataCloudflareOriginTlsComplianceModes ssl
  reference zone_id CloudflareZone id required
  get id
  get editable bool
  get modified_on
  get value List<String>
  get zone_id
resource cloudflare_page_rule CloudflarePageRule rules
  scalar priority num
  enumValue status PageRuleStatus
  scalar target String required
  reference zone_id CloudflareZone id required
  helper actions PageRuleActions required
  get id
  get created_on
  get modified_on
  get priority num
  get status
  get target
  get zone_id
dataSource cloudflare_page_rule DataCloudflarePageRule rules
  scalar pagerule_id String required
  reference zone_id CloudflareZone id
  get id
  get created_on
  get modified_on
  get priority num
  get status
  get pagerule_id
  get zone_id
dataSource cloudflare_page_shield_connections DataCloudflarePageShieldConnections security
  scalar connection_id String required
  reference zone_id CloudflareZone id
  get id
  get added_at
  get domain_reported_malicious bool
  get first_page_url
  get first_seen_at
  get host
  get last_seen_at
  get malicious_domain_categories List<String>
  get malicious_url_categories List<String>
  get page_urls List<String>
  get url
  get url_contains_cdn_cgi_path bool
  get url_reported_malicious bool
  get connection_id
  get zone_id
dataSource cloudflare_page_shield_connections_list DataCloudflarePageShieldConnectionsList security
  enumValue direction DataPageShieldConnectionsListDirection
  scalar exclude_cdn_cgi bool
  scalar exclude_urls String
  enumValue export DataPageShieldConnectionsListExport
  scalar hosts String
  scalar max_items num
  enumValue order_by DataPageShieldConnectionsListOrderBy
  scalar page String
  scalar page_url String
  scalar per_page num
  scalar prioritize_malicious bool
  enumValue status DataPageShieldConnectionsListStatus
  scalar urls String
  reference zone_id CloudflareZone id
  get direction
  get exclude_cdn_cgi bool
  get exclude_urls
  get export
  get hosts
  get max_items num
  get order_by
  get page
  get page_url
  get per_page num
  get prioritize_malicious bool
  get status
  get urls
  get zone_id
dataSource cloudflare_page_shield_cookies DataCloudflarePageShieldCookies security
  scalar cookie_id String required
  reference zone_id CloudflareZone id
  get name
  get id
  get domain_attribute
  get expires_attribute
  get first_seen_at
  get host
  get http_only_attribute bool
  get last_seen_at
  get max_age_attribute num
  get page_urls List<String>
  get path_attribute
  get same_site_attribute
  get secure_attribute bool
  get type
  get cookie_id
  get zone_id
dataSource cloudflare_page_shield_cookies_list DataCloudflarePageShieldCookiesList security
  enumValue direction DataPageShieldCookiesListDirection
  scalar domain String
  enumValue export DataPageShieldCookiesListExport
  scalar hosts String
  scalar http_only bool
  scalar max_items num
  scalar name String
  enumValue order_by DataPageShieldCookiesListOrderBy
  scalar page String
  scalar page_url String
  scalar path String
  scalar per_page num
  enumValue same_site DataPageShieldCookiesListSameSite
  scalar secure bool
  enumValue type DataPageShieldCookiesListType
  reference zone_id CloudflareZone id
  get name
  get direction
  get domain
  get export
  get hosts
  get http_only bool
  get max_items num
  get order_by
  get page
  get page_url
  get path
  get per_page num
  get same_site
  get secure bool
  get type
  get zone_id
dataSource cloudflare_page_shield_policies DataCloudflarePageShieldPolicies security
  scalar max_items num
  reference zone_id CloudflareZone id
  get max_items num
  get zone_id
resource cloudflare_page_shield_policy CloudflarePageShieldPolicy security
  enumValue action PageShieldPolicyAction required
  scalar description String required
  scalar enabled bool required
  scalar expression String required
  scalar value String required
  reference zone_id CloudflareZone id required
  get id
  get action
  get description
  get enabled bool
  get expression
  get value
  get zone_id
dataSource cloudflare_page_shield_policy DataCloudflarePageShieldPolicy security
  scalar policy_id String required
  reference zone_id CloudflareZone id
  get id
  get action
  get description
  get enabled bool
  get expression
  get value
  get policy_id
  get zone_id
dataSource cloudflare_page_shield_scripts DataCloudflarePageShieldScripts security
  scalar script_id String required
  reference zone_id CloudflareZone id
  get id
  get added_at
  get cryptomining_score num
  get dataflow_score num
  get domain_reported_malicious bool
  get fetched_at
  get first_page_url
  get first_seen_at
  get hash
  get host
  get js_integrity_score num
  get last_seen_at
  get magecart_score num
  get malicious_domain_categories List<String>
  get malicious_url_categories List<String>
  get malware_score num
  get obfuscation_score num
  get page_urls List<String>
  get url
  get url_contains_cdn_cgi_path bool
  get url_reported_malicious bool
  get script_id
  get zone_id
dataSource cloudflare_page_shield_scripts_list DataCloudflarePageShieldScriptsList security
  enumValue direction DataPageShieldScriptsListDirection
  scalar exclude_cdn_cgi bool
  scalar exclude_duplicates bool
  scalar exclude_urls String
  enumValue export DataPageShieldScriptsListExport
  scalar hosts String
  scalar max_items num
  enumValue order_by DataPageShieldScriptsListOrderBy
  scalar page String
  scalar page_url String
  scalar per_page num
  scalar prioritize_malicious bool
  enumValue status DataPageShieldScriptsListStatus
  scalar urls String
  reference zone_id CloudflareZone id
  get direction
  get exclude_cdn_cgi bool
  get exclude_duplicates bool
  get exclude_urls
  get export
  get hosts
  get max_items num
  get order_by
  get page
  get page_url
  get per_page num
  get prioritize_malicious bool
  get status
  get urls
  get zone_id
resource cloudflare_pages_domain CloudflarePagesDomain pages
  reference account_id CloudflareAccount id required
  scalar name String required
  reference project_name CloudflarePagesProject name required
  get name
  get id
  get certificate_authority
  get created_on
  get domain_id
  get status
  get zone_tag
  get account_id
  get project_name
dataSource cloudflare_pages_domain DataCloudflarePagesDomain pages
  reference account_id CloudflareAccount id required
  scalar domain_name String required
  reference project_name CloudflarePagesProject name required
  get name
  get id
  get certificate_authority
  get created_on
  get domain_id
  get status
  get zone_tag
  get account_id
  get domain_name
  get project_name
dataSource cloudflare_pages_domains DataCloudflarePagesDomains pages
  reference account_id CloudflareAccount id
  scalar max_items num
  reference project_name CloudflarePagesProject name required
  get account_id
  get max_items num
  get project_name
resource cloudflare_pages_project CloudflarePagesProject pages
  reference account_id CloudflareAccount id required
  scalar name String required
  scalar production_branch String required
  helper build_config PagesProjectBuildConfig
  helper deployment_configs PagesProjectDeploymentConfigs
  helper source PagesProjectSource
  get name
  get id
  get created_on
  get domains List<String>
  get framework
  get framework_version
  get preview_script_name
  get production_script_name
  get subdomain
  get uses_functions bool
  get account_id
  get production_branch
  sensitive build_config.web_analytics_token
  sensitive canonical_deployment.build_config.web_analytics_token
  sensitive canonical_deployment.env_vars.*.value
  sensitive deployment_configs.preview.env_vars.*.value
  sensitive deployment_configs.production.env_vars.*.value
  sensitive latest_deployment.build_config.web_analytics_token
  sensitive latest_deployment.env_vars.*.value
dataSource cloudflare_pages_project DataCloudflarePagesProject pages
  reference account_id CloudflareAccount id
  scalar project_name String required
  get name
  get id
  get created_on
  get domains List<String>
  get framework
  get framework_version
  get preview_script_name
  get production_branch
  get production_script_name
  get subdomain
  get uses_functions bool
  get account_id
  get project_name
  sensitive build_config.web_analytics_token
  sensitive canonical_deployment.build_config.web_analytics_token
  sensitive canonical_deployment.env_vars.*.value
  sensitive deployment_configs.preview.env_vars.*.value
  sensitive deployment_configs.production.env_vars.*.value
  sensitive latest_deployment.build_config.web_analytics_token
  sensitive latest_deployment.env_vars.*.value
dataSource cloudflare_pages_projects DataCloudflarePagesProjects pages
  reference account_id CloudflareAccount id
  scalar max_items num
  get account_id
  get max_items num
  sensitive result.build_config.web_analytics_token
  sensitive result.canonical_deployment.build_config.web_analytics_token
  sensitive result.canonical_deployment.env_vars.*.value
  sensitive result.deployment_configs.preview.env_vars.*.value
  sensitive result.deployment_configs.production.env_vars.*.value
  sensitive result.latest_deployment.build_config.web_analytics_token
  sensitive result.latest_deployment.env_vars.*.value
resource cloudflare_pipeline CloudflarePipeline pipeline
  reference account_id CloudflareAccount id required
  scalar name String required
  scalar sql String required
  get name
  get id
  get created_at
  get failure_reason
  get modified_at
  get outdated bool
  get status
  get account_id
  get sql
dataSource cloudflare_pipeline DataCloudflarePipeline pipeline
  reference account_id CloudflareAccount id
  scalar pipeline_id String required
  get name
  get id
  get created_at
  get failure_reason
  get modified_at
  get outdated bool
  get sql
  get status
  get account_id
  get pipeline_id
resource cloudflare_pipeline_sink CloudflarePipelineSink pipeline
  reference account_id CloudflareAccount id required
  scalar name String required
  enumValue type PipelineSinkType required
  helper config PipelineSinkConfig
  helper format PipelineSinkFormat
  helper schema PipelineSinkSchema
  get name
  get id
  get created_at
  get latest num
  get modified_at
  get version num
  get account_id
  get type
  sensitive config.credentials.secret_access_key
  sensitive config.token
dataSource cloudflare_pipeline_sink DataCloudflarePipelineSink pipeline
  reference account_id CloudflareAccount id
  sealed =lookup required merged
    sink_id DataPipelineSinkLookupSinkId
    filter DataPipelineSinkLookupFilter
  get name
  get id
  get created_at
  get latest num
  get modified_at
  get type
  get version num
  get account_id
  get sink_id
dataSource cloudflare_pipeline_sinks DataCloudflarePipelineSinks pipeline
  reference account_id CloudflareAccount id
  enumValue direction DataPipelineSinksDirection
  scalar max_items num
  scalar name String
  enumValue order_by DataPipelineSinksOrderBy
  reference pipeline_id CloudflarePipeline id
  get name
  get account_id
  get direction
  get max_items num
  get order_by
  get pipeline_id
resource cloudflare_pipeline_stream CloudflarePipelineStream pipeline
  reference account_id CloudflareAccount id required
  scalar name String required
  helper format PipelineStreamFormat
  helper http PipelineStreamHttp
  helper schema PipelineStreamSchema
  helper worker_binding PipelineStreamWorkerBinding
  get name
  get id
  get created_at
  get endpoint
  get modified_at
  get version num
  get account_id
dataSource cloudflare_pipeline_stream DataCloudflarePipelineStream pipeline
  reference account_id CloudflareAccount id
  sealed =lookup required merged
    stream_id DataPipelineStreamLookupStreamId
    filter DataPipelineStreamLookupFilter
  get name
  get id
  get created_at
  get endpoint
  get modified_at
  get version num
  get account_id
  get stream_id
dataSource cloudflare_pipeline_streams DataCloudflarePipelineStreams pipeline
  reference account_id CloudflareAccount id
  enumValue direction DataPipelineStreamsDirection
  scalar max_items num
  scalar name String
  enumValue order_by DataPipelineStreamsOrderBy
  reference pipeline_id CloudflarePipeline id
  get name
  get account_id
  get direction
  get max_items num
  get order_by
  get pipeline_id
resource cloudflare_precursor CloudflarePrecursor precursor
  reference zone_id CloudflareZone id required
  enumValue mode PrecursorMode
  scalar show_interstitial bool
  helper rules PrecursorRules repeated
  get id
  get mode
  get show_interstitial bool
  get zone_id
dataSource cloudflare_precursor DataCloudflarePrecursor precursor
  reference zone_id CloudflareZone id required
  get id
  get mode
  get show_interstitial bool
  get zone_id
resource cloudflare_queue CloudflareQueue queues
  reference account_id CloudflareAccount id required
  enumValue jurisdiction QueueJurisdiction
  scalar queue_name String required
  helper settings QueueSettings
  get id
  get consumers_total_count num
  get created_on
  get modified_on
  get producers_total_count num
  get queue_id
  get account_id
  get jurisdiction
  get queue_name
dataSource cloudflare_queue DataCloudflareQueue queues
  reference account_id CloudflareAccount id
  scalar queue_id String required
  get id
  get consumers_total_count num
  get created_on
  get jurisdiction
  get modified_on
  get producers_total_count num
  get queue_name
  get account_id
  get queue_id
resource cloudflare_queue_consumer CloudflareQueueConsumer queues
  reference account_id CloudflareAccount id required
  reference dead_letter_queue CloudflareQueue queue_name
  reference queue_id CloudflareQueue id required
  scalar script_name String
  enumValue type QueueConsumerType required
  helper settings QueueConsumerSettings
  get id
  get consumer_id
  get created_on
  get queue_name
  get account_id
  get dead_letter_queue
  get queue_id
  get script_name
  get type
dataSource cloudflare_queue_consumer DataCloudflareQueueConsumer queues
  reference account_id CloudflareAccount id required
  scalar consumer_id String required
  reference queue_id CloudflareQueue id required
  get id
  get created_on
  get dead_letter_queue
  get queue_name
  get script_name
  get type
  get account_id
  get consumer_id
  get queue_id
dataSource cloudflare_queue_consumers DataCloudflareQueueConsumers data
  reference account_id CloudflareAccount id
  scalar max_items num
  reference queue_id CloudflareQueue id required
  get account_id
  get max_items num
  get queue_id
dataSource cloudflare_queues DataCloudflareQueues queues
  reference account_id CloudflareAccount id
  scalar max_items num
  get account_id
  get max_items num
resource cloudflare_r2_bucket CloudflareR2Bucket r2
  reference account_id CloudflareAccount id required
  scalar force_destroy bool
  enumValue jurisdiction R2BucketJurisdiction
  enumValue location R2BucketLocation
  scalar name String required
  enumValue storage_class R2BucketStorageClass
  get name
  get id
  get creation_date
  get account_id
  get force_destroy bool
  get jurisdiction
  get location
  get storage_class
dataSource cloudflare_r2_bucket DataCloudflareR2Bucket r2
  reference account_id CloudflareAccount id
  scalar bucket_name String required
  get name
  get id
  get creation_date
  get jurisdiction
  get location
  get storage_class
  get account_id
  get bucket_name
resource cloudflare_r2_bucket_cors CloudflareR2BucketCors r2
  reference account_id CloudflareAccount id required
  reference bucket_name CloudflareR2Bucket name required
  enumValue jurisdiction R2BucketCorsJurisdiction
  helper rules R2BucketCorsRules repeated
  get account_id
  get bucket_name
  get jurisdiction
dataSource cloudflare_r2_bucket_cors DataCloudflareR2BucketCors r2
  reference account_id CloudflareAccount id required
  reference bucket_name CloudflareR2Bucket name required
  get account_id
  get bucket_name
resource cloudflare_r2_bucket_event_notification CloudflareR2BucketEventNotification r2
  reference account_id CloudflareAccount id required
  reference bucket_name CloudflareR2Bucket name required
  enumValue jurisdiction R2BucketEventNotificationJurisdiction
  reference queue_id CloudflareQueue id required
  helper rules R2BucketEventNotificationRules required repeated
  get queue_name
  get account_id
  get bucket_name
  get jurisdiction
  get queue_id
dataSource cloudflare_r2_bucket_event_notification DataCloudflareR2BucketEventNotification r2
  reference account_id CloudflareAccount id required
  reference bucket_name CloudflareR2Bucket name required
  reference queue_id CloudflareQueue id required
  get queue_name
  get account_id
  get bucket_name
  get queue_id
resource cloudflare_r2_bucket_lifecycle CloudflareR2BucketLifecycle r2
  reference account_id CloudflareAccount id required
  reference bucket_name CloudflareR2Bucket name required
  enumValue jurisdiction R2BucketLifecycleJurisdiction
  helper rules R2BucketLifecycleRules repeated
  get account_id
  get bucket_name
  get jurisdiction
dataSource cloudflare_r2_bucket_lifecycle DataCloudflareR2BucketLifecycle r2
  reference account_id CloudflareAccount id required
  reference bucket_name CloudflareR2Bucket name required
  get account_id
  get bucket_name
resource cloudflare_r2_bucket_lock CloudflareR2BucketLock r2
  reference account_id CloudflareAccount id required
  reference bucket_name CloudflareR2Bucket name required
  enumValue jurisdiction R2BucketLockJurisdiction
  helper rules R2BucketLockRules repeated
  get account_id
  get bucket_name
  get jurisdiction
dataSource cloudflare_r2_bucket_lock DataCloudflareR2BucketLock r2
  reference account_id CloudflareAccount id required
  reference bucket_name CloudflareR2Bucket name required
  get account_id
  get bucket_name
resource cloudflare_r2_bucket_sippy CloudflareR2BucketSippy r2
  reference account_id CloudflareAccount id required
  reference bucket_name CloudflareR2Bucket name required
  enumValue jurisdiction R2BucketSippyJurisdiction
  helper destination R2BucketSippyDestination
  helper source R2BucketSippySource
  get enabled bool
  get account_id
  get bucket_name
  get jurisdiction
  sensitive destination.secret_access_key
  sensitive source.account_key
  sensitive source.private_key
  sensitive source.sas_token
  sensitive source.secret_access_key
dataSource cloudflare_r2_bucket_sippy DataCloudflareR2BucketSippy r2
  reference account_id CloudflareAccount id required
  reference bucket_name CloudflareR2Bucket name required
  get enabled bool
  get account_id
  get bucket_name
resource cloudflare_r2_custom_domain CloudflareR2CustomDomain r2
  reference account_id CloudflareAccount id required
  reference bucket_name CloudflareR2Bucket name required
  scalar ciphers List<String>
  scalar domain String required
  scalar enabled bool required
  enumValue jurisdiction R2CustomDomainJurisdiction
  enumValue min_tls R2CustomDomainMinTls
  reference zone_id CloudflareZone id required
  get zone_name
  get account_id
  get bucket_name
  get ciphers List<String>
  get domain
  get enabled bool
  get jurisdiction
  get min_tls
  get zone_id
dataSource cloudflare_r2_custom_domain DataCloudflareR2CustomDomain r2
  reference account_id CloudflareAccount id required
  reference bucket_name CloudflareR2Bucket name required
  scalar domain String required
  get ciphers List<String>
  get enabled bool
  get min_tls
  get zone_id
  get zone_name
  get account_id
  get bucket_name
  get domain
resource cloudflare_r2_data_catalog CloudflareR2DataCatalog r2
  reference account_id CloudflareAccount id required
  reference bucket_name CloudflareR2Bucket name required
  helper credential R2DataCatalogCredential
  get name
  get id
  get bucket
  get catalog_uri
  get credential_status
  get jurisdiction
  get status
  get account_id
  get bucket_name
  sensitive credential.token
dataSource cloudflare_r2_data_catalog DataCloudflareR2DataCatalog r2
  reference account_id CloudflareAccount id
  reference bucket_name CloudflareR2Bucket name required
  get name
  get id
  get bucket
  get catalog_uri
  get credential_status
  get jurisdiction
  get status
  get account_id
  get bucket_name
resource cloudflare_r2_managed_domain CloudflareR2ManagedDomain r2
  reference account_id CloudflareAccount id required
  reference bucket_name CloudflareR2Bucket name required
  scalar enabled bool required
  enumValue jurisdiction R2ManagedDomainJurisdiction
  get bucket_id
  get domain
  get account_id
  get bucket_name
  get enabled bool
  get jurisdiction
resource cloudflare_rate_limit CloudflareRateLimit security
  scalar period num required
  scalar rate_limit_id String
  scalar threshold num required
  reference zone_id CloudflareZone id required
  helper action RateLimitAction required
  helper match RateLimitMatch required
  get period num
  get rate_limit_id
  get threshold num
  get zone_id
dataSource cloudflare_rate_limit DataCloudflareRateLimit security
  scalar rate_limit_id String required
  reference zone_id CloudflareZone id
  get id
  get description
  get disabled bool
  get period num
  get threshold num
  get rate_limit_id
  get zone_id
resource cloudflare_regional_hostname CloudflareRegionalHostname regional
  scalar hostname String required
  scalar region_key String required
  scalar routing String
  reference zone_id CloudflareZone id required
  get id
  get created_on
  get hostname
  get region_key
  get routing
  get zone_id
dataSource cloudflare_regional_hostname DataCloudflareRegionalHostname regional
  scalar hostname String required
  reference zone_id CloudflareZone id
  get id
  get created_on
  get region_key
  get routing
  get hostname
  get zone_id
dataSource cloudflare_regional_hostnames DataCloudflareRegionalHostnames regional
  scalar max_items num
  reference zone_id CloudflareZone id
  get max_items num
  get zone_id
resource cloudflare_regional_tiered_cache CloudflareRegionalTieredCache cache
  enumValue value RegionalTieredCacheValue
  reference zone_id CloudflareZone id required
  get id
  get editable bool
  get modified_on
  get value
  get zone_id
dataSource cloudflare_regional_tiered_cache DataCloudflareRegionalTieredCache cache
  reference zone_id CloudflareZone id
  get id
  get editable bool
  get modified_on
  get value
  get zone_id
dataSource cloudflare_resource_group DataCloudflareResourceGroup data
  reference account_id CloudflareAccount id required
  scalar resource_group_id String required
  get name
  get id
  get account_id
  get resource_group_id
dataSource cloudflare_resource_groups DataCloudflareResourceGroups data
  reference account_id CloudflareAccount id
  scalar id String
  scalar max_items num
  scalar name String
  get name
  get id
  get account_id
  get max_items num
resource cloudflare_ruleset CloudflareRuleset rules
  sealed =scope required merged
    account_id RulesetScopeAccountId
    zone_id RulesetScopeZoneId
  scalar description String
  enumValue kind RulesetKind required
  scalar name String required
  enumValue phase RulesetPhase required
  helper rules RulesetRules repeated
  get name
  get kind=kindAttr
  get id
  get last_updated
  get version
  get account_id
  get description
  get phase
  get zone_id
dataSource cloudflare_ruleset DataCloudflareRuleset rules
  sealed =scope required merged
    account_id DataRulesetScopeAccountId
    zone_id DataRulesetScopeZoneId
  sealed =lookup required merged
    id DataRulesetLookupId
    ruleset_id DataRulesetLookupRulesetId
  scalar include_rules bool
  get name
  get kind=kindAttr
  get id
  get description
  get last_updated
  get phase
  get version
  get account_id
  get include_rules bool
  get ruleset_id
  get zone_id
dataSource cloudflare_rulesets DataCloudflareRulesets data
  sealed =scope required merged
    account_id DataRulesetsScopeAccountId
    zone_id DataRulesetsScopeZoneId
  scalar max_items num
  get account_id
  get max_items num
  get zone_id
resource cloudflare_schema_validation_operation_settings CloudflareSchemaValidationOperationSettings api_shield
  enumValue mitigation_action SchemaValidationOperationSettingsMitigationAction required
  reference operation_id CloudflareApiShieldOperation operation_id required
  reference zone_id CloudflareZone id required
  get mitigation_action
  get operation_id
  get zone_id
dataSource cloudflare_schema_validation_operation_settings DataCloudflareSchemaValidationOperationSettings api_shield
  reference operation_id CloudflareApiShieldOperation operation_id required
  reference zone_id CloudflareZone id
  get mitigation_action
  get operation_id
  get zone_id
dataSource cloudflare_schema_validation_operation_settings_list DataCloudflareSchemaValidationOperationSettingsList api_shield
  scalar max_items num
  reference zone_id CloudflareZone id
  get max_items num
  get zone_id
resource cloudflare_schema_validation_schemas CloudflareSchemaValidationSchemas api_shield
  enumValue kind SchemaValidationSchemasKind required
  scalar name String required
  scalar omit_source bool
  scalar source String required
  scalar validation_enabled bool required
  reference zone_id CloudflareZone id required
  get name
  get kind=kindAttr
  get id
  get created_at
  get schema_id
  get omit_source bool
  get source
  get validation_enabled bool
  get zone_id
dataSource cloudflare_schema_validation_schemas DataCloudflareSchemaValidationSchemas api_shield
  scalar omit_source bool
  sealed =lookup required merged
    schema_id DataSchemaValidationSchemasLookupSchemaId
    filter DataSchemaValidationSchemasLookupFilter
  reference zone_id CloudflareZone id
  get name
  get kind=kindAttr
  get id
  get created_at
  get source
  get validation_enabled bool
  get omit_source bool
  get schema_id
  get zone_id
dataSource cloudflare_schema_validation_schemas_list DataCloudflareSchemaValidationSchemasList api_shield
  scalar max_items num
  scalar omit_source bool
  scalar validation_enabled bool
  reference zone_id CloudflareZone id
  get max_items num
  get omit_source bool
  get validation_enabled bool
  get zone_id
resource cloudflare_schema_validation_settings CloudflareSchemaValidationSettings api_shield
  enumValue validation_default_mitigation_action SchemaValidationSettingsValidationDefaultMitigationAction required
  enumValue validation_override_mitigation_action SchemaValidationSettingsValidationOverrideMitigationAction
  reference zone_id CloudflareZone id required
  get validation_default_mitigation_action
  get validation_override_mitigation_action
  get zone_id
dataSource cloudflare_schema_validation_settings DataCloudflareSchemaValidationSettings api_shield
  reference zone_id CloudflareZone id
  get validation_default_mitigation_action
  get validation_override_mitigation_action
  get zone_id
resource cloudflare_secrets_store CloudflareSecretsStore secrets
  reference account_id CloudflareAccount id required
  scalar force bool
  scalar name String required
  get name
  get id
  get created
  get modified
  get account_id
  get force bool
dataSource cloudflare_secrets_store DataCloudflareSecretsStore secrets
  reference account_id CloudflareAccount id required
  sealed =lookup required merged
    store_id DataSecretsStoreLookupStoreId
    filter DataSecretsStoreLookupFilter
  get name
  get id
  get created
  get modified
  get account_id
  get store_id
resource cloudflare_secrets_store_secret CloudflareSecretsStoreSecret secrets
  reference account_id CloudflareAccount id required
  scalar comment String
  scalar name String required
  enumValue scopes SecretsStoreSecretScopes repeated bare
  reference store_id CloudflareSecretsStore id required
  scalar value String required
  get name
  get id
  get created
  get modified
  get status
  get account_id
  get comment
  get scopes List<String>
  get store_id
  get value
  sensitive value
dataSource cloudflare_secrets_store_secret DataCloudflareSecretsStoreSecret secrets
  reference account_id CloudflareAccount id required
  sealed =lookup required merged
    secret_id DataSecretsStoreSecretLookupSecretId
    filter DataSecretsStoreSecretLookupFilter
  reference store_id CloudflareSecretsStore id required
  get name
  get id
  get comment
  get created
  get modified
  get scopes List<String>
  get status
  get account_id
  get secret_id
  get store_id
dataSource cloudflare_secrets_store_secrets DataCloudflareSecretsStoreSecrets secrets
  reference account_id CloudflareAccount id required
  enumValue direction DataSecretsStoreSecretsDirection
  scalar max_items num
  enumValue order DataSecretsStoreSecretsOrder
  enumValue scopes DataSecretsStoreSecretsScopes repeated bare
  scalar search String
  reference store_id CloudflareSecretsStore id required
  get account_id
  get direction
  get max_items num
  get order
  get scopes List<String>
  get search
  get store_id
dataSource cloudflare_secrets_stores DataCloudflareSecretsStores secrets
  reference account_id CloudflareAccount id required
  enumValue direction DataSecretsStoresDirection
  scalar max_items num
  enumValue order DataSecretsStoresOrder
  get account_id
  get direction
  get max_items num
  get order
resource cloudflare_security_insights_configuration CloudflareSecurityInsightsConfiguration security
  reference account_id CloudflareAccount id required
  scalar scans_enabled bool required
  get id
  get account_id
  get scans_enabled bool
dataSource cloudflare_security_insights_configuration DataCloudflareSecurityInsightsConfiguration security
  reference account_id CloudflareAccount id required
  get id
  get scans_enabled bool
  get account_id
resource cloudflare_security_txt CloudflareSecurityTxt security
  reference zone_id CloudflareZone id required
  scalar enabled bool required
  scalar contact List<String> required
  scalar expires String required
  scalar policy List<String>
  scalar encryption List<String>
  scalar acknowledgments List<String>
  scalar hiring List<String>
  scalar canonical List<String>
  scalar preferred_languages String
  get id
  get acknowledgments List<String>
  get canonical List<String>
  get contact List<String>
  get enabled bool
  get encryption List<String>
  get expires
  get hiring List<String>
  get policy List<String>
  get preferred_languages
  get zone_id
dataSource cloudflare_security_txt DataCloudflareSecurityTxt security
  reference zone_id CloudflareZone id required
  get id
  get acknowledgments List<String>
  get canonical List<String>
  get contact List<String>
  get enabled bool
  get encryption List<String>
  get expires
  get hiring List<String>
  get policy List<String>
  get preferred_languages
  get zone_id
resource cloudflare_share CloudflareShare share
  reference account_id CloudflareAccount id required
  scalar include_recipient_counts bool
  scalar include_resources bool
  enumValue include_tags_from ShareIncludeTagsFrom
  scalar name String required
  scalar tags Map<String, String>
  helper excluded_recipients ShareExcludedRecipients repeated
  helper recipients ShareRecipients repeated
  helper resources ShareResources repeated
  get name
  get kind=kindAttr
  get id
  get account_name
  get associated_recipient_count num
  get associating_recipient_count num
  get created
  get disassociated_recipient_count num
  get disassociating_recipient_count num
  get modified
  get organization_id
  get status
  get target_type
  get account_id
  get include_recipient_counts bool
  get include_resources bool
  get include_tags_from
  get tags Map<String, String>
dataSource cloudflare_share DataCloudflareShare share
  reference account_id CloudflareAccount id required
  scalar include_recipient_counts bool
  scalar include_resources bool
  enumValue include_tags_from DataShareIncludeTagsFrom
  sealed =lookup required merged
    share_id DataShareLookupShareId
    filter DataShareLookupFilter
  get name
  get kind=kindAttr
  get id
  get account_name
  get associated_recipient_count num
  get associating_recipient_count num
  get created
  get disassociated_recipient_count num
  get disassociating_recipient_count num
  get modified
  get organization_id
  get status
  get tags Map<String, String>
  get target_type
  get account_id
  get include_recipient_counts bool
  get include_resources bool
  get include_tags_from
  get share_id
resource cloudflare_share_recipient CloudflareShareRecipient share
  reference account_id CloudflareAccount id required
  scalar include_resources bool
  scalar recipient_account_id String
  reference share_id CloudflareShare id required
  get id
  get association_status
  get created
  get modified
  get account_id
  get include_resources bool
  get recipient_account_id
  get share_id
dataSource cloudflare_share_recipient DataCloudflareShareRecipient share
  reference account_id CloudflareAccount id required
  scalar include_resources bool
  scalar recipient_id String required
  reference share_id CloudflareShare id required
  get id
  get association_status
  get created
  get modified
  get account_id
  get include_resources bool
  get recipient_id
  get share_id
dataSource cloudflare_share_recipients DataCloudflareShareRecipients share
  reference account_id CloudflareAccount id required
  scalar include_resources bool
  scalar max_items num
  reference share_id CloudflareShare id required
  get account_id
  get include_resources bool
  get max_items num
  get share_id
resource cloudflare_share_resource CloudflareShareResource share
  reference account_id CloudflareAccount id required
  scalar meta String required
  scalar resource_account_id String required
  scalar resource_id String required
  enumValue resource_type ShareResourceResourceType required
  reference share_id CloudflareShare id required
  get id
  get created
  get modified
  get resource_version num
  get status
  get account_id
  get meta
  get resource_account_id
  get resource_id
  get resource_type
  get share_id
dataSource cloudflare_share_resource DataCloudflareShareResource share
  reference account_id CloudflareAccount id required
  reference share_id CloudflareShare id required
  sealed =lookup required merged
    share_resource_id DataShareResourceLookupShareResourceId
    filter DataShareResourceLookupFilter
  get id
  get created
  get meta
  get modified
  get resource_account_id
  get resource_id
  get resource_type
  get resource_version num
  get status
  get account_id
  get share_id
  get share_resource_id
dataSource cloudflare_share_resources DataCloudflareShareResources share
  reference account_id CloudflareAccount id required
  scalar max_items num
  enumValue resource_type DataShareResourcesResourceType
  reference share_id CloudflareShare id required
  enumValue status DataShareResourcesStatus
  get account_id
  get max_items num
  get resource_type
  get share_id
  get status
dataSource cloudflare_shares DataCloudflareShares data
  reference account_id CloudflareAccount id required
  enumValue direction DataSharesDirection
  scalar include_recipient_counts bool
  scalar include_resources bool
  enumValue include_tags_from DataSharesIncludeTagsFrom
  enumValue kind DataSharesKind
  scalar max_items num
  enumValue order DataSharesOrder
  enumValue resource_types DataSharesResourceTypes repeated bare
  enumValue status DataSharesStatus
  scalar tag List<String>
  enumValue target_type DataSharesTargetType
  get kind=kindAttr
  get account_id
  get direction
  get include_recipient_counts bool
  get include_resources bool
  get include_tags_from
  get max_items num
  get order
  get resource_types List<String>
  get status
  get tag List<String>
  get target_type
resource cloudflare_snippet CloudflareSnippet snippet
  scalar files List<Map<String, Object?>> required
  scalar snippet_name String required
  reference zone_id CloudflareZone id required
  helper metadata SnippetMetadata required
  get id
  get created_on
  get modified_on
  get files List<Map<String, Object?>>
  get snippet_name
  get zone_id
dataSource cloudflare_snippet DataCloudflareSnippet snippet
  scalar snippet_name String required
  reference zone_id CloudflareZone id
  get id
  get created_on
  get modified_on
  get snippet_name
  get zone_id
dataSource cloudflare_snippet_list DataCloudflareSnippetList snippet
  scalar max_items num
  reference zone_id CloudflareZone id
  get max_items num
  get zone_id
resource cloudflare_snippet_rules CloudflareSnippetRules snippet
  reference zone_id CloudflareZone id required
  helper rules SnippetRules required repeated
  get id
  get zone_id
dataSource cloudflare_snippet_rules DataCloudflareSnippetRules snippet
  reference zone_id CloudflareZone id required
  get id
  get zone_id
dataSource cloudflare_snippet_rules_list DataCloudflareSnippetRulesList snippet
  scalar max_items num
  reference zone_id CloudflareZone id required
  get max_items num
  get zone_id
resource cloudflare_snippets CloudflareSnippets snippet
  scalar files List<String> required
  scalar snippet_name String required
  reference zone_id CloudflareZone id required
  helper metadata SnippetsMetadata required
  get created_on
  get modified_on
  get files List<String>
  get snippet_name
  get zone_id
dataSource cloudflare_snippets DataCloudflareSnippets snippet
  scalar snippet_name String required
  reference zone_id CloudflareZone id required
  get created_on
  get modified_on
  get snippet_name
  get zone_id
dataSource cloudflare_snippets_list DataCloudflareSnippetsList data
  scalar max_items num
  reference zone_id CloudflareZone id required
  get max_items num
  get zone_id
resource cloudflare_spectrum_application CloudflareSpectrumApplication spectrum
  scalar argo_smart_routing bool
  scalar edge_alpn_protocols List<String>
  scalar ip_firewall bool
  scalar origin_direct List<String>
  scalar origin_port Object
  scalar origin_worker_id String
  scalar protocol String required
  enumValue proxy_protocol SpectrumApplicationProxyProtocol
  enumValue tls SpectrumApplicationTls
  enumValue traffic_type SpectrumApplicationTrafficType
  scalar virtual_network_id String
  reference zone_id CloudflareZone id required
  helper dns SpectrumApplicationDns required
  helper edge_ips SpectrumApplicationEdgeIps
  helper origin_dns SpectrumApplicationOriginDns
  get id
  get created_on
  get modified_on
  get origin_worker_name
  get origin_worker_status
  get argo_smart_routing bool
  get edge_alpn_protocols List<String>
  get ip_firewall bool
  get origin_direct List<String>
  get origin_port Object?
  get origin_worker_id
  get protocol
  get proxy_protocol
  get tls
  get traffic_type
  get virtual_network_id
  get zone_id
dataSource cloudflare_spectrum_application DataCloudflareSpectrumApplication spectrum
  sealed =lookup required merged
    app_id DataSpectrumApplicationLookupAppId
    filter DataSpectrumApplicationLookupFilter
  reference zone_id CloudflareZone id
  get id
  get argo_smart_routing bool
  get created_on
  get edge_alpn_protocols List<String>
  get ip_firewall bool
  get modified_on
  get origin_direct List<String>
  get origin_port Object?
  get origin_worker_id
  get origin_worker_name
  get origin_worker_status
  get protocol
  get proxy_protocol
  get tls
  get traffic_type
  get virtual_network_id
  get app_id
  get zone_id
dataSource cloudflare_spectrum_applications DataCloudflareSpectrumApplications spectrum
  enumValue direction DataSpectrumApplicationsDirection
  scalar max_items num
  enumValue order DataSpectrumApplicationsOrder
  reference zone_id CloudflareZone id
  get direction
  get max_items num
  get order
  get zone_id
dataSource cloudflare_spectrum_protocols DataCloudflareSpectrumProtocols spectrum
  scalar max_items num
  reference zone_id CloudflareZone id required
  get max_items num
  get zone_id
resource cloudflare_sso_connector CloudflareSsoConnector account
  reference account_id CloudflareAccount id required
  scalar begin_verification bool
  scalar email_domain String required
  scalar enabled bool
  scalar use_fedramp_language bool
  get id
  get created_on
  get updated_on
  get account_id
  get begin_verification bool
  get email_domain
  get enabled bool
  get use_fedramp_language bool
dataSource cloudflare_sso_connector DataCloudflareSsoConnector account
  reference account_id CloudflareAccount id
  scalar sso_connector_id String required
  get id
  get created_on
  get email_domain
  get enabled bool
  get updated_on
  get use_fedramp_language bool
  get account_id
  get sso_connector_id
dataSource cloudflare_sso_connectors DataCloudflareSsoConnectors data
  reference account_id CloudflareAccount id
  scalar max_items num
  get account_id
  get max_items num
resource cloudflare_stream CloudflareStream stream
  reference account_id CloudflareAccount id required
  scalar allowed_origins List<String>
  scalar creator String
  scalar direct_user bool
  scalar identifier String
  scalar max_duration_seconds num
  scalar meta String
  scalar require_signed_urls bool
  scalar scheduled_deletion String
  scalar thumbnail_timestamp_pct num
  scalar uid String
  scalar upload_expiry String
  helper public_details StreamPublicDetails
  get clipped_from
  get created
  get customer_code
  get duration num
  get encoding_mode
  get live_input
  get max_size_bytes num
  get modified
  get preview
  get preview_status
  get ready_to_stream bool
  get ready_to_stream_at
  get size num
  get thumbnail
  get uploaded
  get account_id
  get allowed_origins List<String>
  get creator
  get direct_user bool
  get identifier
  get max_duration_seconds num
  get meta
  get require_signed_urls bool
  get scheduled_deletion
  get thumbnail_timestamp_pct num
  get uid
  get upload_expiry
dataSource cloudflare_stream DataCloudflareStream stream
  reference account_id CloudflareAccount id required
  scalar identifier String required
  get allowed_origins List<String>
  get clipped_from
  get created
  get creator
  get customer_code
  get duration num
  get encoding_mode
  get live_input
  get max_duration_seconds num
  get max_size_bytes num
  get meta
  get modified
  get preview
  get preview_status
  get ready_to_stream bool
  get ready_to_stream_at
  get require_signed_urls bool
  get scheduled_deletion
  get size num
  get thumbnail
  get thumbnail_timestamp_pct num
  get uid
  get upload_expiry
  get uploaded
  get account_id
  get identifier
resource cloudflare_stream_audio_track CloudflareStreamAudioTrack stream
  reference account_id CloudflareAccount id required
  scalar audio_identifier String
  scalar default=defaultCase bool
  scalar identifier String required
  scalar label String
  get status
  get uid
  get account_id
  get audio_identifier
  get default=defaultAttr bool
  get identifier
  get label
dataSource cloudflare_stream_audio_track DataCloudflareStreamAudioTrack stream
  reference account_id CloudflareAccount id required
  scalar identifier String required
  get account_id
  get identifier
resource cloudflare_stream_caption_language CloudflareStreamCaptionLanguage stream
  reference account_id CloudflareAccount id required
  scalar file String
  scalar identifier String required
  scalar language String required
  get generated bool
  get label
  get status
  get account_id
  get file
  get identifier
  get language
dataSource cloudflare_stream_caption_language DataCloudflareStreamCaptionLanguage stream
  reference account_id CloudflareAccount id required
  scalar identifier String required
  scalar language String required
  get generated bool
  get label
  get status
  get account_id
  get identifier
  get language
resource cloudflare_stream_download CloudflareStreamDownload stream
  reference account_id CloudflareAccount id required
  scalar identifier String required
  get account_id
  get identifier
dataSource cloudflare_stream_download DataCloudflareStreamDownload stream
  reference account_id CloudflareAccount id required
  scalar identifier String required
  get account_id
  get identifier
resource cloudflare_stream_key CloudflareStreamKey stream
  reference account_id CloudflareAccount id required
  get id
  get created
  get jwk
  get key_id
  get pem
  get account_id
  sensitive jwk
  sensitive pem
dataSource cloudflare_stream_key DataCloudflareStreamKey stream
  reference account_id CloudflareAccount id
  scalar key_id String
  get id
  get created
  get account_id
  get key_id
resource cloudflare_stream_live_input CloudflareStreamLiveInput stream
  reference account_id CloudflareAccount id required
  scalar default_creator String
  scalar delete_recording_after_days num
  scalar enabled bool
  scalar live_input_identifier String
  scalar meta String
  scalar prefer_low_latency bool
  helper recording StreamLiveInputRecording
  get created
  get keys_rotated_at
  get modified
  get status
  get uid
  get account_id
  get default_creator
  get delete_recording_after_days num
  get enabled bool
  get live_input_identifier
  get meta
  get prefer_low_latency bool
  sensitive rtmps.stream_key
  sensitive rtmps.url
  sensitive rtmps_playback.stream_key
  sensitive rtmps_playback.url
  sensitive srt.passphrase
  sensitive srt.url
  sensitive srt_playback.passphrase
  sensitive srt_playback.url
  sensitive web_rtc.url
  sensitive web_rtc_playback.url
dataSource cloudflare_stream_live_input DataCloudflareStreamLiveInput stream
  reference account_id CloudflareAccount id required
  scalar live_input_identifier String required
  get created
  get delete_recording_after_days num
  get enabled bool
  get keys_rotated_at
  get meta
  get modified
  get prefer_low_latency bool
  get status
  get uid
  get account_id
  get live_input_identifier
  sensitive rtmps.stream_key
  sensitive rtmps.url
  sensitive rtmps_playback.stream_key
  sensitive rtmps_playback.url
  sensitive srt.passphrase
  sensitive srt.url
  sensitive srt_playback.passphrase
  sensitive srt_playback.url
  sensitive web_rtc.url
  sensitive web_rtc_playback.url
resource cloudflare_stream_watermark CloudflareStreamWatermark stream
  reference account_id CloudflareAccount id required
  scalar identifier String
  scalar name String
  scalar opacity num
  scalar padding num
  scalar position String
  scalar scale num
  scalar url String
  get name
  get created
  get downloaded_from
  get height num
  get size num
  get uid
  get width num
  get account_id
  get identifier
  get opacity num
  get padding num
  get position
  get scale num
  get url
dataSource cloudflare_stream_watermark DataCloudflareStreamWatermark stream
  reference account_id CloudflareAccount id required
  scalar identifier String required
  get name
  get created
  get downloaded_from
  get height num
  get opacity num
  get padding num
  get position
  get scale num
  get size num
  get uid
  get width num
  get account_id
  get identifier
dataSource cloudflare_stream_watermarks DataCloudflareStreamWatermarks stream
  reference account_id CloudflareAccount id
  scalar max_items num
  get account_id
  get max_items num
resource cloudflare_stream_webhook CloudflareStreamWebhook stream
  reference account_id CloudflareAccount id required
  scalar notification_url String
  get modified
  get secret
  get account_id
  get notification_url
  sensitive secret
dataSource cloudflare_stream_webhook DataCloudflareStreamWebhook stream
  reference account_id CloudflareAccount id
  get modified
  get notification_url
  get secret
  get account_id
  sensitive secret
dataSource cloudflare_streams DataCloudflareStreams data
  reference account_id CloudflareAccount id
  scalar after String
  scalar asc bool
  scalar before String
  scalar creator String
  scalar end String
  scalar id String
  scalar include_counts bool
  scalar limit num
  scalar live_input_id String
  scalar max_items num
  scalar name String
  scalar search String
  scalar start String
  enumValue status DataStreamsStatus
  scalar type String
  scalar video_name String
  get name
  get id
  get account_id
  get after
  get asc bool
  get before
  get creator
  get end
  get include_counts bool
  get limit num
  get live_input_id
  get max_items num
  get search
  get start
  get status
  get type
  get video_name
resource cloudflare_tiered_cache CloudflareTieredCache cache
  enumValue value TieredCacheValue required
  reference zone_id CloudflareZone id required
  get id
  get editable bool
  get modified_on
  get value
  get zone_id
dataSource cloudflare_tiered_cache DataCloudflareTieredCache cache
  reference zone_id CloudflareZone id
  get id
  get editable bool
  get modified_on
  get value
  get zone_id
resource cloudflare_token_validation_config CloudflareTokenValidationConfig api_shield
  scalar description String required
  scalar title String required
  scalar token_sources List<String> required
  enumValue token_type TokenValidationConfigTokenType required
  reference zone_id CloudflareZone id required
  helper credentials TokenValidationConfigCredentials required
  get id
  get created_at
  get last_updated
  get description
  get title
  get token_sources List<String>
  get token_type
  get zone_id
dataSource cloudflare_token_validation_config DataCloudflareTokenValidationConfig api_shield
  scalar config_id String required
  reference zone_id CloudflareZone id
  get id
  get created_at
  get description
  get last_updated
  get title
  get token_sources List<String>
  get token_type
  get config_id
  get zone_id
dataSource cloudflare_token_validation_configs DataCloudflareTokenValidationConfigs api_shield
  scalar max_items num
  reference zone_id CloudflareZone id
  get max_items num
  get zone_id
resource cloudflare_token_validation_rules CloudflareTokenValidationRules api_shield
  enumValue action TokenValidationRulesAction required
  scalar description String required
  scalar enabled bool required
  scalar expression String required
  scalar title String required
  reference zone_id CloudflareZone id required
  helper position TokenValidationRulesPosition
  helper selector TokenValidationRulesSelector required
  get id
  get created_at
  get last_updated
  get action
  get description
  get enabled bool
  get expression
  get title
  get zone_id
dataSource cloudflare_token_validation_rules DataCloudflareTokenValidationRules api_shield
  sealed =lookup required merged
    rule_id DataTokenValidationRulesLookupRuleId
    filter DataTokenValidationRulesLookupFilter
  reference zone_id CloudflareZone id
  get id
  get action
  get created_at
  get description
  get enabled bool
  get expression
  get last_updated
  get title
  get rule_id
  get zone_id
dataSource cloudflare_token_validation_rules_list DataCloudflareTokenValidationRulesList api_shield
  enumValue action DataTokenValidationRulesListAction
  scalar enabled bool
  scalar host String
  scalar hostname String
  scalar id String
  scalar max_items num
  scalar rule_id String
  scalar token_configuration List<String>
  reference zone_id CloudflareZone id
  get id
  get action
  get enabled bool
  get host
  get hostname
  get max_items num
  get rule_id
  get token_configuration List<String>
  get zone_id
resource cloudflare_total_tls CloudflareTotalTls ssl
  enumValue certificate_authority TotalTlsCertificateAuthority
  scalar enabled bool required
  reference zone_id CloudflareZone id required
  get id
  get validity_period num
  get certificate_authority
  get enabled bool
  get zone_id
dataSource cloudflare_total_tls DataCloudflareTotalTls ssl
  reference zone_id CloudflareZone id
  get id
  get certificate_authority
  get enabled bool
  get validity_period num
  get zone_id
resource cloudflare_turnstile_widget CloudflareTurnstileWidget turnstile
  reference account_id CloudflareAccount id required
  scalar bot_fight_mode bool
  enumValue clearance_level TurnstileWidgetClearanceLevel
  scalar domains List<String> required
  scalar ephemeral_id bool
  enumValue mode TurnstileWidgetMode required
  scalar name String required
  scalar offlabel bool
  enumValue region TurnstileWidgetRegion
  get name
  get id
  get created_on
  get deployed_via
  get last_modified_via
  get modified_on
  get secret
  get sitekey
  get account_id
  get bot_fight_mode bool
  get clearance_level
  get domains List<String>
  get ephemeral_id bool
  get mode
  get offlabel bool
  get region
  sensitive secret
dataSource cloudflare_turnstile_widget DataCloudflareTurnstileWidget turnstile
  reference account_id CloudflareAccount id
  sealed =lookup required merged
    sitekey DataTurnstileWidgetLookupSitekey
    filter DataTurnstileWidgetLookupFilter
  get name
  get id
  get bot_fight_mode bool
  get clearance_level
  get created_on
  get deployed_via
  get domains List<String>
  get ephemeral_id bool
  get last_modified_via
  get mode
  get modified_on
  get offlabel bool
  get region
  get secret
  get account_id
  get sitekey
  sensitive secret
dataSource cloudflare_turnstile_widgets DataCloudflareTurnstileWidgets turnstile
  reference account_id CloudflareAccount id
  enumValue direction DataTurnstileWidgetsDirection
  scalar filter String
  scalar max_items num
  enumValue order DataTurnstileWidgetsOrder
  get account_id
  get direction
  get filter
  get max_items num
  get order
resource cloudflare_universal_ssl_setting CloudflareUniversalSslSetting ssl
  scalar enabled bool
  reference zone_id CloudflareZone id required
  get id
  get enabled bool
  get zone_id
dataSource cloudflare_universal_ssl_setting DataCloudflareUniversalSslSetting ssl
  reference zone_id CloudflareZone id
  get id
  get enabled bool
  get zone_id
resource cloudflare_url_normalization_settings CloudflareUrlNormalizationSettings rules
  enumValue scope UrlNormalizationSettingsScope required
  enumValue type UrlNormalizationSettingsType required
  reference zone_id CloudflareZone id required
  get id
  get scope
  get type
  get zone_id
dataSource cloudflare_url_normalization_settings DataCloudflareUrlNormalizationSettings rules
  reference zone_id CloudflareZone id
  get id
  get scope
  get type
  get zone_id
resource cloudflare_user CloudflareUser user
  scalar country String
  scalar first_name String
  scalar last_name String
  scalar telephone String
  scalar zipcode String
  get id
  get betas List<String>
  get email
  get has_business_zones bool
  get has_enterprise_zones bool
  get has_pro_zones bool
  get suspended bool
  get two_factor_authentication_enabled bool
  get two_factor_authentication_locked bool
  get country
  get first_name
  get last_name
  get telephone
  get zipcode
dataSource cloudflare_user DataCloudflareUser user
  get id
  get betas List<String>
  get country
  get email
  get first_name
  get has_business_zones bool
  get has_enterprise_zones bool
  get has_pro_zones bool
  get last_name
  get suspended bool
  get telephone
  get two_factor_authentication_enabled bool
  get two_factor_authentication_locked bool
  get zipcode
resource cloudflare_user_agent_blocking_rule CloudflareUserAgentBlockingRule security
  scalar description String
  enumValue mode UserAgentBlockingRuleMode required
  scalar paused bool
  reference zone_id CloudflareZone id required
  helper configuration UserAgentBlockingRuleConfiguration required
  get id
  get description
  get mode
  get paused bool
  get zone_id
dataSource cloudflare_user_agent_blocking_rule DataCloudflareUserAgentBlockingRule security
  sealed =lookup required merged
    ua_rule_id DataUserAgentBlockingRuleLookupUaRuleId
    filter DataUserAgentBlockingRuleLookupFilter
  reference zone_id CloudflareZone id
  get id
  get description
  get mode
  get paused bool
  get ua_rule_id
  get zone_id
dataSource cloudflare_user_agent_blocking_rules DataCloudflareUserAgentBlockingRules user
  scalar description String
  scalar max_items num
  scalar paused bool
  scalar user_agent String
  reference zone_id CloudflareZone id
  get description
  get max_items num
  get paused bool
  get user_agent
  get zone_id
resource cloudflare_user_group CloudflareUserGroup user
  reference account_id CloudflareAccount id required
  scalar name String required
  helper policies UserGroupPolicies repeated
  get name
  get id
  get created_on
  get modified_on
  get account_id
dataSource cloudflare_user_group DataCloudflareUserGroup user
  reference account_id CloudflareAccount id required
  sealed =lookup required merged
    user_group_id DataUserGroupLookupUserGroupId
    filter DataUserGroupLookupFilter
  get name
  get id
  get created_on
  get modified_on
  get account_id
  get user_group_id
resource cloudflare_user_group_members CloudflareUserGroupMembers user
  reference account_id CloudflareAccount id required
  enumValue direction UserGroupMembersDirection
  scalar fuzzy_email String
  scalar page num
  scalar per_page num
  reference user_group_id CloudflareUserGroup id required
  helper members UserGroupMembers required repeated
  get id
  get account_id
  get direction
  get fuzzy_email
  get page num
  get per_page num
  get user_group_id
dataSource cloudflare_user_group_members DataCloudflareUserGroupMembers user
  reference account_id CloudflareAccount id required
  enumValue direction DataUserGroupMembersDirection
  scalar fuzzy_email String
  reference user_group_id CloudflareUserGroup id required
  get id
  get account_id
  get direction
  get fuzzy_email
  get user_group_id
dataSource cloudflare_user_groups DataCloudflareUserGroups user
  reference account_id CloudflareAccount id required
  enumValue direction DataUserGroupsDirection
  scalar fuzzy_name String
  scalar id String
  scalar max_items num
  scalar name String
  get name
  get id
  get account_id
  get direction
  get fuzzy_name
  get max_items num
resource cloudflare_vulnerability_scanner_credential CloudflareVulnerabilityScannerCredential security
  reference account_id CloudflareAccount id required
  reference credential_set_id CloudflareVulnerabilityScannerCredentialSet id required
  enumValue location VulnerabilityScannerCredentialLocation required
  scalar location_name String required
  scalar name String required
  scalar value String required
  get name
  get id
  get account_id
  get credential_set_id
  get location
  get location_name
  get value
  sensitive value
dataSource cloudflare_vulnerability_scanner_credential DataCloudflareVulnerabilityScannerCredential security
  reference account_id CloudflareAccount id
  scalar credential_id String required
  reference credential_set_id CloudflareVulnerabilityScannerCredentialSet id required
  get name
  get id
  get location
  get location_name
  get account_id
  get credential_id
  get credential_set_id
resource cloudflare_vulnerability_scanner_credential_set CloudflareVulnerabilityScannerCredentialSet security
  reference account_id CloudflareAccount id required
  scalar name String required
  get name
  get id
  get account_id
dataSource cloudflare_vulnerability_scanner_credential_set DataCloudflareVulnerabilityScannerCredentialSet security
  reference account_id CloudflareAccount id
  scalar credential_set_id String required
  get name
  get id
  get account_id
  get credential_set_id
dataSource cloudflare_vulnerability_scanner_credential_sets DataCloudflareVulnerabilityScannerCredentialSets security
  reference account_id CloudflareAccount id
  scalar max_items num
  get account_id
  get max_items num
dataSource cloudflare_vulnerability_scanner_credentials DataCloudflareVulnerabilityScannerCredentials security
  reference account_id CloudflareAccount id
  reference credential_set_id CloudflareVulnerabilityScannerCredentialSet id required
  scalar max_items num
  get account_id
  get credential_set_id
  get max_items num
resource cloudflare_vulnerability_scanner_target_environment CloudflareVulnerabilityScannerTargetEnvironment security
  reference account_id CloudflareAccount id required
  scalar description String
  scalar name String required
  helper target VulnerabilityScannerTargetEnvironmentTarget required
  get name
  get id
  get account_id
  get description
dataSource cloudflare_vulnerability_scanner_target_environment DataCloudflareVulnerabilityScannerTargetEnvironment security
  reference account_id CloudflareAccount id
  scalar target_environment_id String required
  get name
  get id
  get description
  get account_id
  get target_environment_id
dataSource cloudflare_vulnerability_scanner_target_environments DataCloudflareVulnerabilityScannerTargetEnvironments security
  reference account_id CloudflareAccount id
  scalar max_items num
  get account_id
  get max_items num
resource cloudflare_waf_payload_logging_key CloudflareWafPayloadLoggingKey security
  sealed =scope required merged
    account_id WafPayloadLoggingKeyScopeAccountId
    zone_id WafPayloadLoggingKeyScopeZoneId
  scalar public_key String required
  get account_id
  get public_key
  get zone_id
dataSource cloudflare_waf_payload_logging_key DataCloudflareWafPayloadLoggingKey security
  sealed =scope required merged
    account_id DataWafPayloadLoggingKeyScopeAccountId
    zone_id DataWafPayloadLoggingKeyScopeZoneId
  get public_key
  get account_id
  get zone_id
resource cloudflare_waiting_room CloudflareWaitingRoom waiting_room
  scalar cookie_suffix String
  scalar custom_page_html String
  enumValue default_template_language WaitingRoomDefaultTemplateLanguage
  scalar description String
  scalar disable_session_renewal bool
  enumValue enabled_origin_commands WaitingRoomEnabledOriginCommands repeated bare
  scalar host String required
  scalar json_response_enabled bool
  scalar name String required
  scalar new_users_per_minute num required
  scalar path String
  scalar queue_all bool
  enumValue queueing_method WaitingRoomQueueingMethod
  scalar queueing_status_code num
  scalar session_duration num
  scalar suspended bool
  scalar total_active_users num required
  enumValue turnstile_action WaitingRoomTurnstileAction
  enumValue turnstile_mode WaitingRoomTurnstileMode
  reference zone_id CloudflareZone id required
  helper additional_routes WaitingRoomAdditionalRoutes repeated
  helper cookie_attributes WaitingRoomCookieAttributes
  get name
  get id
  get created_on
  get modified_on
  get next_event_prequeue_start_time
  get next_event_start_time
  get cookie_suffix
  get custom_page_html
  get default_template_language
  get description
  get disable_session_renewal bool
  get enabled_origin_commands List<String>
  get host
  get json_response_enabled bool
  get new_users_per_minute num
  get path
  get queue_all bool
  get queueing_method
  get queueing_status_code num
  get session_duration num
  get suspended bool
  get total_active_users num
  get turnstile_action
  get turnstile_mode
  get zone_id
dataSource cloudflare_waiting_room DataCloudflareWaitingRoom waiting_room
  scalar waiting_room_id String required
  reference zone_id CloudflareZone id
  get name
  get id
  get cookie_suffix
  get created_on
  get custom_page_html
  get default_template_language
  get description
  get disable_session_renewal bool
  get enabled_origin_commands List<String>
  get host
  get json_response_enabled bool
  get modified_on
  get new_users_per_minute num
  get next_event_prequeue_start_time
  get next_event_start_time
  get path
  get queue_all bool
  get queueing_method
  get queueing_status_code num
  get session_duration num
  get suspended bool
  get total_active_users num
  get turnstile_action
  get turnstile_mode
  get waiting_room_id
  get zone_id
resource cloudflare_waiting_room_event CloudflareWaitingRoomEvent waiting_room
  scalar custom_page_html String
  scalar description String
  scalar disable_session_renewal bool
  scalar event_end_time String required
  scalar event_start_time String required
  scalar name String required
  scalar new_users_per_minute num
  scalar prequeue_start_time String
  scalar queueing_method String
  scalar session_duration num
  scalar shuffle_at_event_start bool
  scalar suspended bool
  scalar total_active_users num
  enumValue turnstile_action WaitingRoomEventTurnstileAction
  enumValue turnstile_mode WaitingRoomEventTurnstileMode
  reference waiting_room_id CloudflareWaitingRoom id required
  reference zone_id CloudflareZone id required
  get name
  get id
  get created_on
  get modified_on
  get custom_page_html
  get description
  get disable_session_renewal bool
  get event_end_time
  get event_start_time
  get new_users_per_minute num
  get prequeue_start_time
  get queueing_method
  get session_duration num
  get shuffle_at_event_start bool
  get suspended bool
  get total_active_users num
  get turnstile_action
  get turnstile_mode
  get waiting_room_id
  get zone_id
dataSource cloudflare_waiting_room_event DataCloudflareWaitingRoomEvent waiting_room
  scalar event_id String required
  reference waiting_room_id CloudflareWaitingRoom id required
  reference zone_id CloudflareZone id
  get name
  get id
  get created_on
  get custom_page_html
  get description
  get disable_session_renewal bool
  get event_end_time
  get event_start_time
  get modified_on
  get new_users_per_minute num
  get prequeue_start_time
  get queueing_method
  get session_duration num
  get shuffle_at_event_start bool
  get suspended bool
  get total_active_users num
  get turnstile_action
  get turnstile_mode
  get event_id
  get waiting_room_id
  get zone_id
dataSource cloudflare_waiting_room_events DataCloudflareWaitingRoomEvents waiting_room
  scalar max_items num
  reference waiting_room_id CloudflareWaitingRoom id required
  reference zone_id CloudflareZone id
  get max_items num
  get waiting_room_id
  get zone_id
resource cloudflare_waiting_room_rules CloudflareWaitingRoomRules waiting_room
  reference waiting_room_id CloudflareWaitingRoom id required
  reference zone_id CloudflareZone id required
  helper rules WaitingRoomRules required repeated
  get id
  get waiting_room_id
  get zone_id
dataSource cloudflare_waiting_room_rules DataCloudflareWaitingRoomRules waiting_room
  reference waiting_room_id CloudflareWaitingRoom id required
  reference zone_id CloudflareZone id
  get id
  get action
  get description
  get enabled bool
  get expression
  get last_updated
  get version
  get waiting_room_id
  get zone_id
resource cloudflare_waiting_room_settings CloudflareWaitingRoomSettings waiting_room
  scalar search_engine_crawler_bypass bool
  reference zone_id CloudflareZone id required
  get id
  get search_engine_crawler_bypass bool
  get zone_id
dataSource cloudflare_waiting_room_settings DataCloudflareWaitingRoomSettings waiting_room
  reference zone_id CloudflareZone id
  get id
  get search_engine_crawler_bypass bool
  get zone_id
dataSource cloudflare_waiting_rooms DataCloudflareWaitingRooms data
  sealed =scope required merged
    account_id DataWaitingRoomsScopeAccountId
    zone_id DataWaitingRoomsScopeZoneId
  scalar max_items num
  get account_id
  get max_items num
  get zone_id
resource cloudflare_web3_hostname CloudflareWeb3Hostname web3
  scalar description String
  scalar dnslink String
  scalar name String required
  enumValue target Web3HostnameTarget required
  reference zone_id CloudflareZone id required
  get name
  get id
  get created_on
  get modified_on
  get status
  get description
  get dnslink
  get target
  get zone_id
dataSource cloudflare_web3_hostname DataCloudflareWeb3Hostname web3
  scalar identifier String required
  reference zone_id CloudflareZone id
  get name
  get id
  get created_on
  get description
  get dnslink
  get modified_on
  get status
  get target
  get identifier
  get zone_id
dataSource cloudflare_web3_hostnames DataCloudflareWeb3Hostnames web3
  scalar max_items num
  reference zone_id CloudflareZone id
  get max_items num
  get zone_id
resource cloudflare_web_analytics_rule CloudflareWebAnalyticsRule web_analytics
  reference account_id CloudflareAccount id required
  scalar host String
  scalar inclusive bool
  scalar is_paused bool
  scalar paths List<String>
  scalar ruleset_id String required
  get id
  get created
  get priority num
  get account_id
  get host
  get inclusive bool
  get is_paused bool
  get paths List<String>
  get ruleset_id
resource cloudflare_web_analytics_site CloudflareWebAnalyticsSite web_analytics
  reference account_id CloudflareAccount id required
  scalar auto_install bool
  scalar enabled bool
  scalar host String
  scalar lite bool
  scalar zone_tag String
  get id
  get created
  get site_tag
  get site_token
  get snippet
  get account_id
  get auto_install bool
  get enabled bool
  get host
  get lite bool
  get zone_tag
dataSource cloudflare_web_analytics_site DataCloudflareWebAnalyticsSite web_analytics
  reference account_id CloudflareAccount id
  sealed =lookup required merged
    site_id DataWebAnalyticsSiteLookupSiteId
    filter DataWebAnalyticsSiteLookupFilter
  get id
  get auto_install bool
  get created
  get site_tag
  get site_token
  get snippet
  get account_id
  get site_id
dataSource cloudflare_web_analytics_sites DataCloudflareWebAnalyticsSites web_analytics
  reference account_id CloudflareAccount id
  scalar max_items num
  enumValue order_by DataWebAnalyticsSitesOrderBy
  get account_id
  get max_items num
  get order_by
resource cloudflare_worker CloudflareWorker workers
  reference account_id CloudflareAccount id required
  scalar force bool
  scalar logpush bool
  scalar name String required
  scalar tags List<String>
  helper observability WorkerObservability
  helper previews_base_config WorkerPreviewsBaseConfig
  helper subdomain WorkerSubdomain
  helper tail_consumers WorkerTailConsumers repeated
  get name
  get id
  get created_on
  get deployed_on
  get updated_on
  get account_id
  get force bool
  get logpush bool
  get tags List<String>
dataSource cloudflare_worker DataCloudflareWorker workers
  reference account_id CloudflareAccount id
  sealed =lookup required merged
    worker_id DataWorkerLookupWorkerId
    filter DataWorkerLookupFilter
  get name
  get id
  get created_on
  get deployed_on
  get immutable_id
  get logpush bool
  get tags List<String>
  get updated_on
  get account_id
  get worker_id
resource cloudflare_worker_version CloudflareWorkerVersion workers
  reference account_id CloudflareAccount id required
  scalar compatibility_date String
  scalar compatibility_flags List<String>
  scalar deploy bool
  enumValue include WorkerVersionInclude
  scalar main_module String
  enumValue usage_model WorkerVersionUsageModel
  reference worker_id CloudflareWorker id required
  helper annotations WorkerVersionAnnotations
  helper assets WorkerVersionAssets
  helper bindings WorkerVersionBindings repeated
  helper cache_options WorkerVersionCacheOptions
  helper containers WorkerVersionContainers repeated
  helper exports WorkerVersionExports keyed
  helper limits WorkerVersionLimits
  helper migrations WorkerVersionMigrations
  helper modules WorkerVersionModules repeated
  helper package_dependencies WorkerVersionPackageDependencies repeated
  helper placement WorkerVersionPlacement
  get id
  get author_email
  get author_id
  get created_on
  get main_script_base64
  get migration_tag
  get number num
  get source
  get startup_time_ms num
  get urls List<String>
  get account_id
  get compatibility_date
  get compatibility_flags List<String>
  get deploy bool
  get include
  get main_module
  get usage_model
  get worker_id
  sensitive assets.jwt
  sensitive bindings.key_base64
  sensitive bindings.key_jwk
  sensitive bindings.text
dataSource cloudflare_worker_version DataCloudflareWorkerVersion workers
  reference account_id CloudflareAccount id required
  enumValue include DataWorkerVersionInclude
  scalar version_id String required
  reference worker_id CloudflareWorker id required
  get id
  get author_email
  get author_id
  get compatibility_date
  get compatibility_flags List<String>
  get created_on
  get main_module
  get main_script_base64
  get migration_tag
  get number num
  get source
  get startup_time_ms num
  get urls List<String>
  get usage_model
  get account_id
  get include
  get version_id
  get worker_id
  sensitive assets.jwt
  sensitive bindings.key_base64
  sensitive bindings.key_jwk
  sensitive bindings.text
dataSource cloudflare_worker_versions DataCloudflareWorkerVersions data
  reference account_id CloudflareAccount id
  scalar max_items num
  reference worker_id CloudflareWorker id required
  get account_id
  get max_items num
  get worker_id
  sensitive result.assets.jwt
  sensitive result.bindings.key_base64
  sensitive result.bindings.key_jwk
  sensitive result.bindings.text
dataSource cloudflare_workers DataCloudflareWorkers workers
  reference account_id CloudflareAccount id
  scalar max_items num
  enumValue order DataWorkersOrder
  enumValue order_by DataWorkersOrderBy
  get account_id
  get max_items num
  get order
  get order_by
resource cloudflare_workers_cron_trigger CloudflareWorkersCronTrigger workers
  reference account_id CloudflareAccount id required
  scalar script_name String required
  helper schedules WorkersCronTriggerSchedules required repeated
  get id
  get account_id
  get script_name
dataSource cloudflare_workers_cron_trigger DataCloudflareWorkersCronTrigger workers
  reference account_id CloudflareAccount id
  scalar script_name String required
  get id
  get account_id
  get script_name
resource cloudflare_workers_custom_domain CloudflareWorkersCustomDomain workers
  reference account_id CloudflareAccount id required
  scalar enabled bool
  scalar environment String
  scalar hostname String required
  scalar previews_enabled bool
  scalar service String required
  reference zone_id CloudflareZone id
  reference zone_name CloudflareZone name
  get id
  get cert_id
  get account_id
  get enabled bool
  get environment
  get hostname
  get previews_enabled bool
  get service
  get zone_id
  get zone_name
dataSource cloudflare_workers_custom_domain DataCloudflareWorkersCustomDomain workers
  reference account_id CloudflareAccount id required
  sealed =lookup required merged
    domain_id DataWorkersCustomDomainLookupDomainId
    filter DataWorkersCustomDomainLookupFilter
  get id
  get cert_id
  get enabled bool
  get environment
  get hostname
  get previews_enabled bool
  get service
  get zone_id
  get zone_name
  get account_id
  get domain_id
dataSource cloudflare_workers_custom_domains DataCloudflareWorkersCustomDomains workers
  reference account_id CloudflareAccount id required
  scalar enabled bool
  scalar environment String
  scalar hostname String
  scalar max_items num
  scalar previews_enabled bool
  scalar service String
  reference zone_id CloudflareZone id
  reference zone_name CloudflareZone name
  get account_id
  get enabled bool
  get environment
  get hostname
  get max_items num
  get previews_enabled bool
  get service
  get zone_id
  get zone_name
resource cloudflare_workers_deployment CloudflareWorkersDeployment workers
  reference account_id CloudflareAccount id required
  scalar force bool
  reference script_name CloudflareWorker name required
  enumValue strategy WorkersDeploymentStrategy required
  helper annotations WorkersDeploymentAnnotations
  helper code_update_strategy WorkersDeploymentCodeUpdateStrategy
  helper versions WorkersDeploymentVersions required repeated
  get id
  get author_email
  get created_on
  get source
  get account_id
  get force bool
  get script_name
  get strategy
dataSource cloudflare_workers_deployment DataCloudflareWorkersDeployment workers
  reference account_id CloudflareAccount id required
  scalar deployment_id String required
  reference script_name CloudflareWorker name required
  get id
  get author_email
  get created_on
  get source
  get strategy
  get account_id
  get deployment_id
  get script_name
dataSource cloudflare_workers_deployments DataCloudflareWorkersDeployments workers
  reference account_id CloudflareAccount id required
  scalar max_items num
  reference script_name CloudflareWorker name required
  scalar since String
  scalar until String
  get account_id
  get max_items num
  get script_name
  get since
  get until
resource cloudflare_workers_for_platforms_dispatch_namespace CloudflareWorkersForPlatformsDispatchNamespace workers
  reference account_id CloudflareAccount id required
  scalar name String
  scalar trusted_workers bool
  get name
  get id
  get created_by
  get created_on
  get modified_by
  get modified_on
  get namespace_id
  get namespace_name
  get script_count num
  get account_id
  get trusted_workers bool
dataSource cloudflare_workers_for_platforms_dispatch_namespace DataCloudflareWorkersForPlatformsDispatchNamespace workers
  reference account_id CloudflareAccount id
  scalar dispatch_namespace String required
  get id
  get created_by
  get created_on
  get modified_by
  get modified_on
  get namespace_id
  get namespace_name
  get script_count num
  get trusted_workers bool
  get account_id
  get dispatch_namespace
dataSource cloudflare_workers_for_platforms_dispatch_namespaces DataCloudflareWorkersForPlatformsDispatchNamespaces workers
  reference account_id CloudflareAccount id
  scalar max_items num
  get account_id
  get max_items num
resource cloudflare_workers_kv CloudflareWorkersKv workers
  reference account_id CloudflareAccount id required
  scalar expiration num
  scalar expiration_ttl num
  scalar key_name String required
  scalar metadata String
  reference namespace_id CloudflareWorkersKvNamespace id required
  scalar value String required
  get id
  get account_id
  get expiration num
  get expiration_ttl num
  get key_name
  get metadata
  get namespace_id
  get value
dataSource cloudflare_workers_kv DataCloudflareWorkersKv workers
  reference account_id CloudflareAccount id required
  scalar key_name String required
  reference namespace_id CloudflareWorkersKvNamespace id required
  get id
  get value
  get account_id
  get key_name
  get namespace_id
resource cloudflare_workers_kv_namespace CloudflareWorkersKvNamespace workers
  reference account_id CloudflareAccount id required
  enumValue jurisdiction WorkersKvNamespaceJurisdiction
  enumValue mode WorkersKvNamespaceMode
  scalar title String required
  get id
  get supports_url_encoding bool
  get account_id
  get jurisdiction
  get mode
  get title
dataSource cloudflare_workers_kv_namespace DataCloudflareWorkersKvNamespace workers
  reference account_id CloudflareAccount id
  sealed =lookup required merged
    namespace_id DataWorkersKvNamespaceLookupNamespaceId
    filter DataWorkersKvNamespaceLookupFilter
  get id
  get jurisdiction
  get mode
  get supports_url_encoding bool
  get title
  get account_id
  get namespace_id
dataSource cloudflare_workers_kv_namespaces DataCloudflareWorkersKvNamespaces workers
  reference account_id CloudflareAccount id
  enumValue direction DataWorkersKvNamespacesDirection
  scalar max_items num
  enumValue order DataWorkersKvNamespacesOrder
  get account_id
  get direction
  get max_items num
  get order
resource cloudflare_workers_route CloudflareWorkersRoute workers
  scalar pattern String required
  scalar script String
  reference zone_id CloudflareZone id required
  get id
  get pattern
  get script
  get zone_id
dataSource cloudflare_workers_route DataCloudflareWorkersRoute workers
  scalar route_id String required
  reference zone_id CloudflareZone id
  get id
  get pattern
  get script
  get route_id
  get zone_id
dataSource cloudflare_workers_routes DataCloudflareWorkersRoutes workers
  scalar max_items num
  reference zone_id CloudflareZone id
  get max_items num
  get zone_id
resource cloudflare_workers_script CloudflareWorkersScript workers
  reference account_id CloudflareAccount id required
  enumValue bindings_inherit WorkersScriptBindingsInherit
  scalar body_part String
  scalar compatibility_date String
  scalar compatibility_flags List<String>
  sealed =content merged
    content WorkersScriptContentChoice
    content_file WorkersScriptContentFile
  scalar content_sha256 String
  enumValue content_type WorkersScriptContentType
  scalar force bool
  scalar keep_assets bool
  scalar keep_bindings List<String>
  scalar logpush bool
  scalar main_module String
  scalar script_name String required
  enumValue usage_model WorkersScriptUsageModel
  helper annotations WorkersScriptAnnotations
  helper assets WorkersScriptAssets
  helper bindings WorkersScriptBindings repeated
  helper cache_options WorkersScriptCacheOptions
  helper code_update_strategy WorkersScriptCodeUpdateStrategy
  helper exports WorkersScriptExports keyed
  helper files WorkersScriptFiles keyed
  helper limits WorkersScriptLimits
  helper migrations WorkersScriptMigrations
  helper observability WorkersScriptObservability
  helper package_dependencies WorkersScriptPackageDependencies repeated
  helper placement WorkersScriptPlacement
  helper tail_consumers WorkersScriptTailConsumers repeated
  get id
  get created_on
  get etag
  get handlers List<String>
  get has_assets bool
  get has_modules bool
  get last_deployed_from
  get migration_tag
  get modified_on
  get placement_mode
  get placement_status
  get startup_time_ms num
  get account_id
  get bindings_inherit
  get body_part
  get compatibility_date
  get compatibility_flags List<String>
  get content
  get content_file
  get content_sha256
  get content_type
  get force bool
  get keep_assets bool
  get keep_bindings List<String>
  get logpush bool
  get main_module
  get script_name
  get usage_model
  sensitive assets.jwt
  sensitive bindings.key_base64
  sensitive bindings.key_jwk
  sensitive bindings.text
dataSource cloudflare_workers_script DataCloudflareWorkersScript workers
  reference account_id CloudflareAccount id
  sealed =lookup required merged
    script_name DataWorkersScriptLookupScriptName
    filter DataWorkersScriptLookupFilter
  get id
  get script
  get account_id
  get script_name
resource cloudflare_workers_script_subdomain CloudflareWorkersScriptSubdomain workers
  reference account_id CloudflareAccount id required
  scalar enabled bool required
  scalar previews_enabled bool
  scalar script_name String required
  get id
  get account_id
  get enabled bool
  get previews_enabled bool
  get script_name
dataSource cloudflare_workers_script_subdomain DataCloudflareWorkersScriptSubdomain workers
  reference account_id CloudflareAccount id required
  scalar script_name String required
  get enabled bool
  get previews_enabled bool
  get account_id
  get script_name
dataSource cloudflare_workers_scripts DataCloudflareWorkersScripts workers
  reference account_id CloudflareAccount id
  scalar max_items num
  scalar tags String
  get account_id
  get max_items num
  get tags
resource cloudflare_workflow CloudflareWorkflow workflow
  reference account_id CloudflareAccount id required
  scalar class_name String required
  enumValue jurisdiction WorkflowJurisdiction
  scalar script_name String required
  scalar workflow_name String required
  helper concurrency WorkflowConcurrency
  helper default_retention WorkflowDefaultRetention
  helper limits WorkflowLimits
  helper schedules WorkflowSchedules repeated
  get name
  get id
  get created_on
  get instances Map<String, num>
  get is_deleted num
  get modified_on
  get script_deleted bool
  get terminator_running num
  get triggered_on
  get version_id
  get account_id
  get class_name
  get jurisdiction
  get script_name
  get workflow_name
dataSource cloudflare_workflow DataCloudflareWorkflow workflow
  reference account_id CloudflareAccount id
  sealed =lookup required merged
    workflow_name DataWorkflowLookupWorkflowName
    filter DataWorkflowLookupFilter
  get name
  get id
  get class_name
  get created_on
  get instances Map<String, num>
  get jurisdiction
  get modified_on
  get script_deleted bool
  get script_name
  get triggered_on
  get account_id
  get workflow_name
dataSource cloudflare_workflows DataCloudflareWorkflows data
  reference account_id CloudflareAccount id
  scalar max_items num
  scalar search String
  get account_id
  get max_items num
  get search
resource cloudflare_zero_trust_access_ai_controls_mcp_portal CloudflareZeroTrustAccessAiControlsMcpPortal zero_trust
  reference account_id CloudflareAccount id required
  scalar allow_code_mode bool
  enumValue code_mode ZeroTrustAccessAiControlsMcpPortalCodeMode
  scalar description String
  scalar hostname String required
  scalar id String required
  scalar name String required
  scalar secure_web_gateway bool
  helper servers ZeroTrustAccessAiControlsMcpPortalServers repeated
  get name
  get id
  get created_at
  get created_by
  get modified_at
  get modified_by
  get account_id
  get allow_code_mode bool
  get code_mode
  get description
  get hostname
  get secure_web_gateway bool
dataSource cloudflare_zero_trust_access_ai_controls_mcp_portal DataCloudflareZeroTrustAccessAiControlsMcpPortal zero_trust
  reference account_id CloudflareAccount id
  sealed =lookup required merged
    id DataZeroTrustAccessAiControlsMcpPortalLookupId
    filter DataZeroTrustAccessAiControlsMcpPortalLookupFilter
  get name
  get id
  get allow_code_mode bool
  get code_mode
  get created_at
  get created_by
  get description
  get hostname
  get modified_at
  get modified_by
  get secure_web_gateway bool
  get account_id
dataSource cloudflare_zero_trust_access_ai_controls_mcp_portals DataCloudflareZeroTrustAccessAiControlsMcpPortals zero_trust
  reference account_id CloudflareAccount id
  scalar max_items num
  scalar search String
  get account_id
  get max_items num
  get search
resource cloudflare_zero_trust_access_ai_controls_mcp_server CloudflareZeroTrustAccessAiControlsMcpServer zero_trust
  reference account_id CloudflareAccount id required
  scalar auth_credentials String
  enumValue auth_type ZeroTrustAccessAiControlsMcpServerAuthType required
  scalar client_secret String
  scalar description String
  scalar hostname String required
  scalar id String required
  scalar is_shared_oauth_callback_enabled bool
  scalar name String required
  scalar secure_web_gateway bool
  helper updated_prompts ZeroTrustAccessAiControlsMcpServerUpdatedPrompts repeated
  helper updated_tools ZeroTrustAccessAiControlsMcpServerUpdatedTools repeated
  get name
  get id
  get authentication_status
  get created_at
  get created_by
  get error
  get last_successful_sync
  get last_synced
  get modified_at
  get modified_by
  get prompts List<Map<String, String>>
  get registered_at
  get status
  get tools List<Map<String, String>>
  get account_id
  get auth_credentials
  get auth_type
  get client_secret
  get description
  get hostname
  get is_shared_oauth_callback_enabled bool
  get secure_web_gateway bool
  sensitive auth_credentials
  sensitive client_secret
dataSource cloudflare_zero_trust_access_ai_controls_mcp_server DataCloudflareZeroTrustAccessAiControlsMcpServer zero_trust
  reference account_id CloudflareAccount id
  sealed =lookup required merged
    id DataZeroTrustAccessAiControlsMcpServerLookupId
    filter DataZeroTrustAccessAiControlsMcpServerLookupFilter
  get name
  get id
  get auth_type
  get authentication_status
  get created_at
  get created_by
  get description
  get error
  get hostname
  get is_shared_oauth_callback_enabled bool
  get last_successful_sync
  get last_synced
  get modified_at
  get modified_by
  get prompts List<Map<String, String>>
  get registered_at
  get secure_web_gateway bool
  get status
  get tools List<Map<String, String>>
  get account_id
dataSource cloudflare_zero_trust_access_ai_controls_mcp_servers DataCloudflareZeroTrustAccessAiControlsMcpServers zero_trust
  reference account_id CloudflareAccount id
  scalar max_items num
  scalar search String
  get account_id
  get max_items num
  get search
resource cloudflare_zero_trust_access_application CloudflareZeroTrustAccessApplication zero_trust
  sealed =scope required merged
    account_id ZeroTrustAccessApplicationScopeAccountId
    zone_id ZeroTrustAccessApplicationScopeZoneId
  scalar allow_authenticate_via_warp bool
  scalar allow_iframe bool
  reference allowed_idps CloudflareZeroTrustAccessIdentityProvider id repeated bare
  scalar app_launcher_logo_url String
  scalar app_launcher_visible bool
  scalar auto_redirect_to_identity bool
  scalar bg_color String
  scalar custom_deny_message String
  scalar custom_deny_url String
  scalar custom_non_identity_deny_url String
  reference custom_pages CloudflareZeroTrustAccessCustomPage id repeated bare
  scalar domain String
  scalar enable_binding_cookie bool
  scalar header_bg_color String
  scalar http_only_cookie_attribute bool
  scalar logo_url String
  scalar name String
  scalar options_preflight_bypass bool
  scalar path_cookie_attribute bool
  scalar read_service_tokens_from_header String
  scalar same_site_cookie_attribute String
  sealed =targets merged
    self_hosted_domains ZeroTrustAccessApplicationTargetsSelfHostedDomains
    destinations ZeroTrustAccessApplicationTargetsDestinations
  scalar service_auth_401_redirect bool
  scalar session_duration String
  scalar skip_app_launcher_login_page bool
  scalar skip_interstitial bool
  reference tags CloudflareZeroTrustAccessTag name repeated bare
  enumValue type ZeroTrustAccessApplicationType
  helper cors_headers ZeroTrustAccessApplicationCorsHeaders
  helper footer_links ZeroTrustAccessApplicationFooterLinks repeated
  helper landing_page_design ZeroTrustAccessApplicationLandingPageDesign
  helper mfa_config ZeroTrustAccessApplicationMfaConfig
  helper oauth_configuration ZeroTrustAccessApplicationOauthConfiguration
  helper policies ZeroTrustAccessApplicationPolicies repeated
  helper saas_app ZeroTrustAccessApplicationSaasApp
  helper scim_config ZeroTrustAccessApplicationScimConfig
  helper target_criteria ZeroTrustAccessApplicationTargetCriteria repeated
  get name
  get id
  get aud
  get account_id
  get allow_authenticate_via_warp bool
  get allow_iframe bool
  get allowed_idps List<String>
  get app_launcher_logo_url
  get app_launcher_visible bool
  get auto_redirect_to_identity bool
  get bg_color
  get custom_deny_message
  get custom_deny_url
  get custom_non_identity_deny_url
  get custom_pages List<String>
  get domain
  get enable_binding_cookie bool
  get header_bg_color
  get http_only_cookie_attribute bool
  get logo_url
  get options_preflight_bypass bool
  get path_cookie_attribute bool
  get read_service_tokens_from_header
  get same_site_cookie_attribute
  get self_hosted_domains List<String>
  get service_auth_401_redirect bool
  get session_duration
  get skip_app_launcher_login_page bool
  get skip_interstitial bool
  get tags List<String>
  get type
  get zone_id
  sensitive saas_app.client_secret
  sensitive scim_config.authentication.client_secret
  sensitive scim_config.authentication.password
  sensitive scim_config.authentication.token
dataSource cloudflare_zero_trust_access_application DataCloudflareZeroTrustAccessApplication zero_trust
  sealed =scope required merged
    account_id DataZeroTrustAccessApplicationScopeAccountId
    zone_id DataZeroTrustAccessApplicationScopeZoneId
  sealed =lookup required merged
    app_id DataZeroTrustAccessApplicationLookupAppId
    filter DataZeroTrustAccessApplicationLookupFilter
  get name
  get id
  get allow_authenticate_via_warp bool
  get allow_iframe bool
  get allowed_idps List<String>
  get app_launcher_logo_url
  get app_launcher_visible bool
  get aud
  get auto_redirect_to_identity bool
  get bg_color
  get custom_deny_message
  get custom_deny_url
  get custom_non_identity_deny_url
  get custom_pages List<String>
  get domain
  get enable_binding_cookie bool
  get header_bg_color
  get http_only_cookie_attribute bool
  get logo_url
  get options_preflight_bypass bool
  get path_cookie_attribute bool
  get read_service_tokens_from_header
  get same_site_cookie_attribute
  get self_hosted_domains List<String>
  get service_auth_401_redirect bool
  get session_duration
  get skip_app_launcher_login_page bool
  get skip_interstitial bool
  get tags List<String>
  get type
  get account_id
  get app_id
  get zone_id
  sensitive saas_app.client_secret
  sensitive scim_config.authentication.client_secret
  sensitive scim_config.authentication.token
dataSource cloudflare_zero_trust_access_applications DataCloudflareZeroTrustAccessApplications zero_trust
  sealed =scope required merged
    account_id DataZeroTrustAccessApplicationsScopeAccountId
    zone_id DataZeroTrustAccessApplicationsScopeZoneId
  scalar aud String
  scalar domain String
  scalar exact bool
  scalar max_items num
  scalar name String
  scalar search String
  get name
  get account_id
  get aud
  get domain
  get exact bool
  get max_items num
  get search
  get zone_id
  sensitive result.saas_app.client_secret
  sensitive result.scim_config.authentication.client_secret
  sensitive result.scim_config.authentication.token
resource cloudflare_zero_trust_access_custom_page CloudflareZeroTrustAccessCustomPage zero_trust
  reference account_id CloudflareAccount id required
  scalar contract_version num
  scalar custom_html String required
  scalar name String required
  enumValue type ZeroTrustAccessCustomPageType required
  get name
  get id
  get uid
  get account_id
  get contract_version num
  get custom_html
  get type
dataSource cloudflare_zero_trust_access_custom_page DataCloudflareZeroTrustAccessCustomPage zero_trust
  reference account_id CloudflareAccount id
  scalar custom_page_id String required
  get name
  get id
  get contract_version num
  get custom_html
  get type
  get uid
  get account_id
  get custom_page_id
dataSource cloudflare_zero_trust_access_custom_pages DataCloudflareZeroTrustAccessCustomPages zero_trust
  reference account_id CloudflareAccount id
  scalar max_items num
  get account_id
  get max_items num
resource cloudflare_zero_trust_access_group CloudflareZeroTrustAccessGroup zero_trust
  sealed =scope required merged
    account_id ZeroTrustAccessGroupScopeAccountId
    zone_id ZeroTrustAccessGroupScopeZoneId
  scalar is_default bool
  scalar name String required
  helper exclude ZeroTrustAccessGroupExclude repeated
  helper include ZeroTrustAccessGroupInclude required repeated
  helper require ZeroTrustAccessGroupRequire repeated
  get name
  get id
  get account_id
  get is_default bool
  get zone_id
dataSource cloudflare_zero_trust_access_group DataCloudflareZeroTrustAccessGroup zero_trust
  sealed =scope required merged
    account_id DataZeroTrustAccessGroupScopeAccountId
    zone_id DataZeroTrustAccessGroupScopeZoneId
  sealed =lookup required merged
    group_id DataZeroTrustAccessGroupLookupGroupId
    filter DataZeroTrustAccessGroupLookupFilter
  get name
  get id
  get account_id
  get group_id
  get zone_id
dataSource cloudflare_zero_trust_access_groups DataCloudflareZeroTrustAccessGroups zero_trust
  sealed =scope required merged
    account_id DataZeroTrustAccessGroupsScopeAccountId
    zone_id DataZeroTrustAccessGroupsScopeZoneId
  scalar max_items num
  scalar name String
  scalar search String
  get name
  get account_id
  get max_items num
  get search
  get zone_id
resource cloudflare_zero_trust_access_identity_provider CloudflareZeroTrustAccessIdentityProvider zero_trust
  sealed =scope required merged
    account_id ZeroTrustAccessIdentityProviderScopeAccountId
    zone_id ZeroTrustAccessIdentityProviderScopeZoneId
  scalar name String required
  scalar read_only bool
  scalar saml_certificate_set_id String
  enumValue type ZeroTrustAccessIdentityProviderType required
  helper config ZeroTrustAccessIdentityProviderConfig required
  helper scim_config ZeroTrustAccessIdentityProviderScimConfig
  get name
  get id
  get account_id
  get read_only bool
  get saml_certificate_set_id
  get type
  get zone_id
  sensitive config.client_secret
  sensitive scim_config.secret
dataSource cloudflare_zero_trust_access_identity_provider DataCloudflareZeroTrustAccessIdentityProvider zero_trust
  sealed =scope required merged
    account_id DataZeroTrustAccessIdentityProviderScopeAccountId
    zone_id DataZeroTrustAccessIdentityProviderScopeZoneId
  sealed =lookup required merged
    identity_provider_id DataZeroTrustAccessIdentityProviderLookupIdentityProviderId
    filter DataZeroTrustAccessIdentityProviderLookupFilter
  get name
  get id
  get read_only bool
  get saml_certificate_set_id
  get type
  get account_id
  get identity_provider_id
  get zone_id
  sensitive config.client_secret
  sensitive scim_config.secret
dataSource cloudflare_zero_trust_access_identity_providers DataCloudflareZeroTrustAccessIdentityProviders zero_trust
  sealed =scope required merged
    account_id DataZeroTrustAccessIdentityProvidersScopeAccountId
    zone_id DataZeroTrustAccessIdentityProvidersScopeZoneId
  scalar max_items num
  scalar scim_enabled String
  get account_id
  get max_items num
  get scim_enabled
  get zone_id
  sensitive result.config.client_secret
  sensitive result.scim_config.secret
resource cloudflare_zero_trust_access_infrastructure_target CloudflareZeroTrustAccessInfrastructureTarget zero_trust
  reference account_id CloudflareAccount id required
  scalar hostname String required
  scalar tags Map<String, String>
  helper ip ZeroTrustAccessInfrastructureTargetIp required
  get id
  get created_at
  get modified_at
  get account_id
  get hostname
  get tags Map<String, String>
dataSource cloudflare_zero_trust_access_infrastructure_target DataCloudflareZeroTrustAccessInfrastructureTarget zero_trust
  reference account_id CloudflareAccount id
  sealed =lookup required merged
    target_id DataZeroTrustAccessInfrastructureTargetLookupTargetId
    filter DataZeroTrustAccessInfrastructureTargetLookupFilter
  get id
  get created_at
  get hostname
  get modified_at
  get tags Map<String, String>
  get account_id
  get target_id
dataSource cloudflare_zero_trust_access_infrastructure_targets DataCloudflareZeroTrustAccessInfrastructureTargets zero_trust
  reference account_id CloudflareAccount id
  scalar created_after String
  scalar created_before String
  enumValue direction DataZeroTrustAccessInfrastructureTargetsDirection
  scalar hostname String
  scalar hostname_contains String
  scalar ip_like String
  scalar ip_v4 String
  scalar ip_v6 String
  scalar ips List<String>
  scalar ipv4_end String
  scalar ipv4_start String
  scalar ipv6_end String
  scalar ipv6_start String
  scalar max_items num
  scalar modified_after String
  scalar modified_before String
  enumValue order DataZeroTrustAccessInfrastructureTargetsOrder
  scalar tag List<String>
  scalar target_ids List<String>
  scalar virtual_network_id String
  get account_id
  get created_after
  get created_before
  get direction
  get hostname
  get hostname_contains
  get ip_like
  get ip_v4
  get ip_v6
  get ips List<String>
  get ipv4_end
  get ipv4_start
  get ipv6_end
  get ipv6_start
  get max_items num
  get modified_after
  get modified_before
  get order
  get tag List<String>
  get target_ids List<String>
  get virtual_network_id
resource cloudflare_zero_trust_access_key_configuration CloudflareZeroTrustAccessKeyConfiguration zero_trust
  reference account_id CloudflareAccount id required
  scalar key_rotation_interval_days num required
  get id
  get days_until_next_rotation num
  get last_key_rotation_at
  get account_id
  get key_rotation_interval_days num
dataSource cloudflare_zero_trust_access_key_configuration DataCloudflareZeroTrustAccessKeyConfiguration zero_trust
  reference account_id CloudflareAccount id
  get id
  get days_until_next_rotation num
  get key_rotation_interval_days num
  get last_key_rotation_at
  get account_id
resource cloudflare_zero_trust_access_mtls_certificate CloudflareZeroTrustAccessMtlsCertificate zero_trust
  sealed =scope required merged
    account_id ZeroTrustAccessMtlsCertificateScopeAccountId
    zone_id ZeroTrustAccessMtlsCertificateScopeZoneId
  scalar associated_hostnames List<String>
  scalar certificate String required
  scalar name String required
  get name
  get id
  get expires_on
  get fingerprint
  get account_id
  get associated_hostnames List<String>
  get certificate
  get zone_id
dataSource cloudflare_zero_trust_access_mtls_certificate DataCloudflareZeroTrustAccessMtlsCertificate zero_trust
  sealed =scope required merged
    account_id DataZeroTrustAccessMtlsCertificateScopeAccountId
    zone_id DataZeroTrustAccessMtlsCertificateScopeZoneId
  scalar certificate_id String required
  get name
  get id
  get associated_hostnames List<String>
  get expires_on
  get fingerprint
  get account_id
  get certificate_id
  get zone_id
dataSource cloudflare_zero_trust_access_mtls_certificates DataCloudflareZeroTrustAccessMtlsCertificates zero_trust
  sealed =scope required merged
    account_id DataZeroTrustAccessMtlsCertificatesScopeAccountId
    zone_id DataZeroTrustAccessMtlsCertificatesScopeZoneId
  scalar max_items num
  get account_id
  get max_items num
  get zone_id
resource cloudflare_zero_trust_access_mtls_hostname_settings CloudflareZeroTrustAccessMtlsHostnameSettings zero_trust
  sealed =scope required merged
    account_id ZeroTrustAccessMtlsHostnameSettingsScopeAccountId
    zone_id ZeroTrustAccessMtlsHostnameSettingsScopeZoneId
  helper settings ZeroTrustAccessMtlsHostnameSettings required repeated
  get china_network bool
  get client_certificate_forwarding bool
  get hostname
  get account_id
  get zone_id
dataSource cloudflare_zero_trust_access_mtls_hostname_settings DataCloudflareZeroTrustAccessMtlsHostnameSettings zero_trust
  sealed =scope required merged
    account_id DataZeroTrustAccessMtlsHostnameSettingsScopeAccountId
    zone_id DataZeroTrustAccessMtlsHostnameSettingsScopeZoneId
  get china_network bool
  get client_certificate_forwarding bool
  get hostname
  get account_id
  get zone_id
dataSource cloudflare_zero_trust_access_policies DataCloudflareZeroTrustAccessPolicies zero_trust
  reference account_id CloudflareAccount id
  scalar max_items num
  get account_id
  get max_items num
resource cloudflare_zero_trust_access_policy CloudflareZeroTrustAccessPolicy zero_trust
  reference account_id CloudflareAccount id required
  scalar approval_required bool
  enumValue decision ZeroTrustAccessPolicyDecision required
  scalar isolation_required bool
  scalar name String required
  scalar policy_resolution_account_id String
  scalar purpose_justification_prompt String
  scalar purpose_justification_required bool
  scalar session_duration String
  helper approval_groups ZeroTrustAccessPolicyApprovalGroups repeated
  helper connection_rules ZeroTrustAccessPolicyConnectionRules
  helper exclude ZeroTrustAccessPolicyExclude repeated
  helper include ZeroTrustAccessPolicyInclude repeated
  helper mfa_config ZeroTrustAccessPolicyMfaConfig
  helper require ZeroTrustAccessPolicyRequire repeated
  get name
  get id
  get created_at
  get reusable bool
  get updated_at
  get account_id
  get approval_required bool
  get decision
  get isolation_required bool
  get policy_resolution_account_id
  get purpose_justification_prompt
  get purpose_justification_required bool
  get session_duration
dataSource cloudflare_zero_trust_access_policy DataCloudflareZeroTrustAccessPolicy zero_trust
  reference account_id CloudflareAccount id
  scalar policy_id String required
  get name
  get id
  get app_count num
  get approval_required bool
  get created_at
  get decision
  get isolation_required bool
  get policy_resolution_account_id
  get purpose_justification_prompt
  get purpose_justification_required bool
  get reusable bool
  get session_duration
  get updated_at
  get account_id
  get policy_id
resource cloudflare_zero_trust_access_service_token CloudflareZeroTrustAccessServiceToken zero_trust
  sealed =scope required merged
    account_id ZeroTrustAccessServiceTokenScopeAccountId
    zone_id ZeroTrustAccessServiceTokenScopeZoneId
  scalar client_secret_version num
  scalar duration String
  scalar enabled bool
  scalar name String required
  scalar previous_client_secret_expires_at String
  scalar tags Map<String, String>
  get name
  get id
  get client_id
  get client_secret
  get expires_at
  get leak_report_url
  get leak_reported_at
  get leak_reporter
  get account_id
  get client_secret_version num
  get duration
  get enabled bool
  get previous_client_secret_expires_at
  get tags Map<String, String>
  get zone_id
  sensitive client_secret
dataSource cloudflare_zero_trust_access_service_token DataCloudflareZeroTrustAccessServiceToken zero_trust
  sealed =scope required merged
    account_id DataZeroTrustAccessServiceTokenScopeAccountId
    zone_id DataZeroTrustAccessServiceTokenScopeZoneId
  sealed =lookup required merged
    service_token_id DataZeroTrustAccessServiceTokenLookupServiceTokenId
    filter DataZeroTrustAccessServiceTokenLookupFilter
  get name
  get id
  get client_id
  get duration
  get enabled bool
  get expires_at
  get leak_report_url
  get leak_reported_at
  get leak_reporter
  get tags Map<String, String>
  get account_id
  get service_token_id
  get zone_id
dataSource cloudflare_zero_trust_access_service_tokens DataCloudflareZeroTrustAccessServiceTokens zero_trust
  sealed =scope required merged
    account_id DataZeroTrustAccessServiceTokensScopeAccountId
    zone_id DataZeroTrustAccessServiceTokensScopeZoneId
  scalar max_items num
  scalar name String
  scalar search String
  get name
  get account_id
  get max_items num
  get search
  get zone_id
resource cloudflare_zero_trust_access_short_lived_certificate CloudflareZeroTrustAccessShortLivedCertificate zero_trust
  sealed =scope required merged
    account_id ZeroTrustAccessShortLivedCertificateScopeAccountId
    zone_id ZeroTrustAccessShortLivedCertificateScopeZoneId
  reference app_id CloudflareZeroTrustAccessApplication id required
  get id
  get aud
  get public_key
  get account_id
  get app_id
  get zone_id
dataSource cloudflare_zero_trust_access_short_lived_certificate DataCloudflareZeroTrustAccessShortLivedCertificate zero_trust
  sealed =scope required merged
    account_id DataZeroTrustAccessShortLivedCertificateScopeAccountId
    zone_id DataZeroTrustAccessShortLivedCertificateScopeZoneId
  reference app_id CloudflareZeroTrustAccessApplication id required
  get id
  get aud
  get public_key
  get account_id
  get app_id
  get zone_id
dataSource cloudflare_zero_trust_access_short_lived_certificates DataCloudflareZeroTrustAccessShortLivedCertificates zero_trust
  sealed =scope required merged
    account_id DataZeroTrustAccessShortLivedCertificatesScopeAccountId
    zone_id DataZeroTrustAccessShortLivedCertificatesScopeZoneId
  scalar max_items num
  get account_id
  get max_items num
  get zone_id
resource cloudflare_zero_trust_access_tag CloudflareZeroTrustAccessTag zero_trust
  reference account_id CloudflareAccount id required
  scalar name String required
  get name
  get id
  get account_id
dataSource cloudflare_zero_trust_access_tag DataCloudflareZeroTrustAccessTag zero_trust
  reference account_id CloudflareAccount id
  scalar tag_name String required
  get name
  get id
  get account_id
  get tag_name
dataSource cloudflare_zero_trust_access_tags DataCloudflareZeroTrustAccessTags zero_trust
  reference account_id CloudflareAccount id
  scalar max_items num
  get account_id
  get max_items num
resource cloudflare_zero_trust_casb_finding_type CloudflareZeroTrustCasbFindingType zero_trust
  reference account_id CloudflareAccount id required
  scalar name String required
  scalar description String required
  enumValue asset_vendor ZeroTrustCasbFindingTypeAssetVendor required
  scalar asset_class String required
  enumValue severity ZeroTrustCasbFindingTypeSeverity required
  scalar expression String required
  scalar applies_to_all_integrations bool required
  reference integration_ids CloudflareZeroTrustCasbIntegration id repeated bare
  get name
  get id
  get created_at
  get match_count num
  get origin
  get quarantined bool
  get updated_at
  get vendor
  get version num
  get account_id
  get applies_to_all_integrations bool
  get asset_class
  get asset_vendor
  get description
  get expression
  get integration_ids List<String>
  get severity
dataSource cloudflare_zero_trust_casb_finding_type DataCloudflareZeroTrustCasbFindingType zero_trust
  reference account_id CloudflareAccount id required
  sealed =lookup required merged
    finding_type_id DataZeroTrustCasbFindingTypeLookupFindingTypeId
    filter DataZeroTrustCasbFindingTypeLookupFilter
  get name
  get id
  get applies_to_all_integrations bool
  get asset_class
  get asset_vendor
  get created_at
  get description
  get expression
  get integration_ids List<String>
  get match_count num
  get origin
  get quarantined bool
  get severity
  get updated_at
  get vendor
  get version num
  get account_id
  get finding_type_id
dataSource cloudflare_zero_trust_casb_finding_types DataCloudflareZeroTrustCasbFindingTypes zero_trust
  reference account_id CloudflareAccount id required
  enumValue direction DataZeroTrustCasbFindingTypesDirection
  scalar max_items num
  scalar max_updated_at String
  scalar min_updated_at String
  enumValue order DataZeroTrustCasbFindingTypesOrder
  enumValue origins DataZeroTrustCasbFindingTypesOrigins repeated bare
  scalar quarantined bool
  scalar search String
  enumValue severities DataZeroTrustCasbFindingTypesSeverities repeated bare
  enumValue types DataZeroTrustCasbFindingTypes repeated bare
  enumValue vendors DataZeroTrustCasbFindingTypesVendors repeated bare
  get account_id
  get direction
  get max_items num
  get max_updated_at
  get min_updated_at
  get order
  get origins List<String>
  get quarantined bool
  get search
  get severities List<String>
  get types List<String>
  get vendors List<String>
resource cloudflare_zero_trust_casb_integration CloudflareZeroTrustCasbIntegration zero_trust
  reference account_id CloudflareAccount id required
  scalar name String required
  sealed =vendor required merged
    anthropic ZeroTrustCasbIntegrationVendorAnthropic
    aws ZeroTrustCasbIntegrationVendorAws
    box ZeroTrustCasbIntegrationVendorBox
    google_cloud_platform ZeroTrustCasbIntegrationVendorGoogleCloudPlatform
    google_workspace ZeroTrustCasbIntegrationVendorGoogleWorkspace
    openai ZeroTrustCasbIntegrationVendorOpenai
  scalar paused bool required
  enumValue use_cases ZeroTrustCasbIntegrationUseCases repeated bare
  scalar permissions List<String>
  scalar dlp_profiles List<String>
  get name
  get id
  get secrets_digest
  get account_id
  get dlp_profiles List<String>
  get paused bool
  get permissions List<String>
  get use_cases List<String>
  sensitive anthropic.anthropic_admin_api_key.api_key
  sensitive anthropic.anthropic_compliance_api_key.compliance_api_key
  sensitive anthropic.anthropic_workspace_api_key.api_key
  sensitive google_cloud_platform.google_cloud_platform_service_account.service_account_key_json
  sensitive google_workspace.google_domain_wide_delegation_service_account.service_account_key_json
  sensitive openai.chatgpt_compliance_api_key.admin_api_key
  sensitive openai.chatgpt_compliance_api_key.compliance_api_key
  sensitive openai.chatgpt_compliance_api_key.project_api_key
  sensitive openai.chatgpt_standard_api_key.admin_api_key
  sensitive openai.chatgpt_standard_api_key.project_api_key
dataSource cloudflare_zero_trust_casb_integration DataCloudflareZeroTrustCasbIntegration zero_trust
  reference account_id CloudflareAccount id required
  sealed =lookup required merged
    id DataZeroTrustCasbIntegrationLookupId
    filter DataZeroTrustCasbIntegrationLookupFilter
  get name
  get id
  get application Map<String, String>
  get auth_method Map<String, String>
  get created
  get credentials_expiry
  get dlp_profiles List<String>
  get health_details List<Map<String, String>>
  get is_paused bool
  get last_hydrated
  get status
  get updated
  get use_cases List<Map<String, String>>
  get account_id
dataSource cloudflare_zero_trust_casb_integrations DataCloudflareZeroTrustCasbIntegrations zero_trust
  reference account_id CloudflareAccount id required
  scalar application String
  enumValue direction DataZeroTrustCasbIntegrationsDirection
  scalar dlp_enabled bool
  scalar max_items num
  enumValue order DataZeroTrustCasbIntegrationsOrder
  scalar page num
  scalar page_size num
  scalar search String
  enumValue status DataZeroTrustCasbIntegrationsStatus
  scalar use_cases String
  get account_id
  get application
  get direction
  get dlp_enabled bool
  get max_items num
  get order
  get page num
  get page_size num
  get search
  get status
  get use_cases
dataSource cloudflare_zero_trust_casb_policies DataCloudflareZeroTrustCasbPolicies zero_trust
  reference account_id CloudflareAccount id required
  scalar max_items num
  get account_id
  get max_items num
resource cloudflare_zero_trust_casb_policy CloudflareZeroTrustCasbPolicy zero_trust
  reference account_id CloudflareAccount id required
  scalar display_name String required
  reference finding_type_id CloudflareZeroTrustCasbFindingType id required
  scalar enabled bool required
  scalar applies_to_all_integrations bool required
  reference integration_ids CloudflareZeroTrustCasbIntegration id repeated bare
  helper actions ZeroTrustCasbPolicyActions required
  scalar description String
  get id
  get created_at
  get disabled_at
  get last_triggered_at
  get updated_at
  get account_id
  get applies_to_all_integrations bool
  get description
  get display_name
  get enabled bool
  get finding_type_id
  get integration_ids List<String>
dataSource cloudflare_zero_trust_casb_policy DataCloudflareZeroTrustCasbPolicy zero_trust
  reference account_id CloudflareAccount id required
  scalar policy_id String required
  get id
  get applies_to_all_integrations bool
  get created_at
  get description
  get disabled_at
  get display_name
  get enabled bool
  get finding_type_id
  get integration_ids List<String>
  get last_triggered_at
  get updated_at
  get account_id
  get policy_id
resource cloudflare_zero_trust_casb_webhook CloudflareZeroTrustCasbWebhook zero_trust
  reference account_id CloudflareAccount id required
  scalar label String required
  scalar destination_url String required
  enumValue authentication_type ZeroTrustCasbWebhookAuthenticationType required
  scalar signing_secret String
  helper headers ZeroTrustCasbWebhookHeaders repeated
  enumValue status ZeroTrustCasbWebhookStatus
  get id
  get created_at
  get updated_at
  get version num
  get account_id
  get authentication_type
  get destination_url
  get label
  get signing_secret
  get status
  sensitive headers.value
  sensitive signing_secret
dataSource cloudflare_zero_trust_casb_webhook DataCloudflareZeroTrustCasbWebhook zero_trust
  reference account_id CloudflareAccount id required
  scalar webhook_id String required
  get id
  get authentication_type
  get created_at
  get destination_url
  get label
  get status
  get updated_at
  get version num
  get account_id
  get webhook_id
  sensitive headers.value
dataSource cloudflare_zero_trust_casb_webhooks DataCloudflareZeroTrustCasbWebhooks zero_trust
  reference account_id CloudflareAccount id required
  scalar max_items num
  get account_id
  get max_items num
  sensitive result.headers.value
resource cloudflare_zero_trust_connectivity_settings CloudflareZeroTrustConnectivitySettings zero_trust
  reference account_id CloudflareAccount id required
  scalar icmp_proxy_enabled bool
  scalar offramp_warp_enabled bool
  get id
  get account_id
  get icmp_proxy_enabled bool
  get offramp_warp_enabled bool
dataSource cloudflare_zero_trust_connectivity_settings DataCloudflareZeroTrustConnectivitySettings zero_trust
  reference account_id CloudflareAccount id required
  get id
  get icmp_proxy_enabled bool
  get offramp_warp_enabled bool
  get account_id
resource cloudflare_zero_trust_cws_basic_auth_credential CloudflareZeroTrustCwsBasicAuthCredential zero_trust
  reference account_id CloudflareAccount id required
  scalar username String required
  get id
  get created_at
  get updated_at
  get account_id
  get username
dataSource cloudflare_zero_trust_cws_basic_auth_credential DataCloudflareZeroTrustCwsBasicAuthCredential zero_trust
  reference account_id CloudflareAccount id required
  sealed =lookup required merged
    credential_id DataZeroTrustCwsBasicAuthCredentialLookupCredentialId
    filter DataZeroTrustCwsBasicAuthCredentialLookupFilter
  get id
  get created_at
  get updated_at
  get username
  get account_id
  get credential_id
dataSource cloudflare_zero_trust_cws_basic_auth_credentials DataCloudflareZeroTrustCwsBasicAuthCredentials zero_trust
  reference account_id CloudflareAccount id required
  reference deployment_id CloudflareZeroTrustCwsDeployment id
  enumValue direction DataZeroTrustCwsBasicAuthCredentialsDirection
  scalar max_items num
  enumValue order DataZeroTrustCwsBasicAuthCredentialsOrder
  scalar username String
  get account_id
  get deployment_id
  get direction
  get max_items num
  get order
  get username
resource cloudflare_zero_trust_cws_basic_auth_secret CloudflareZeroTrustCwsBasicAuthSecret zero_trust
  reference account_id CloudflareAccount id required
  reference credential_id CloudflareZeroTrustCwsBasicAuthCredential id required
  scalar password String
  scalar expires_at String
  get id
  get created_at
  get account_id
  get credential_id
  get expires_at
  get password
  sensitive password
dataSource cloudflare_zero_trust_cws_basic_auth_secret DataCloudflareZeroTrustCwsBasicAuthSecret zero_trust
  reference account_id CloudflareAccount id required
  reference credential_id CloudflareZeroTrustCwsBasicAuthCredential id required
  sealed =lookup required merged
    secret_id DataZeroTrustCwsBasicAuthSecretLookupSecretId
    filter DataZeroTrustCwsBasicAuthSecretLookupFilter
  get id
  get created_at
  get expires_at
  get account_id
  get credential_id
  get secret_id
dataSource cloudflare_zero_trust_cws_basic_auth_secrets DataCloudflareZeroTrustCwsBasicAuthSecrets zero_trust
  reference account_id CloudflareAccount id required
  reference credential_id CloudflareZeroTrustCwsBasicAuthCredential id required
  enumValue direction DataZeroTrustCwsBasicAuthSecretsDirection
  scalar max_items num
  enumValue order DataZeroTrustCwsBasicAuthSecretsOrder
  get account_id
  get credential_id
  get direction
  get max_items num
  get order
resource cloudflare_zero_trust_cws_deployment CloudflareZeroTrustCwsDeployment zero_trust
  reference account_id CloudflareAccount id required
  scalar name String required
  scalar description String
  enumValue default_mode ZeroTrustCwsDeploymentDefaultMode required
  reference policy_set_ids CloudflareZeroTrustCwsPolicySet id required repeated bare
  reference domain_acl_id CloudflareZeroTrustCwsDomainAcl id
  reference basic_auth_credential_ids CloudflareZeroTrustCwsBasicAuthCredential id required repeated bare
  enumValue on_error_action ZeroTrustCwsDeploymentOnErrorAction
  scalar rego_raise_error bool
  scalar tags Map<String, String>
  get name
  get id
  get created_at
  get updated_at
  get account_id
  get basic_auth_credential_ids List<String>
  get default_mode
  get description
  get domain_acl_id
  get on_error_action
  get policy_set_ids List<String>
  get rego_raise_error bool
  get tags Map<String, String>
dataSource cloudflare_zero_trust_cws_deployment DataCloudflareZeroTrustCwsDeployment zero_trust
  reference account_id CloudflareAccount id required
  sealed =lookup required merged
    deployment_id DataZeroTrustCwsDeploymentLookupDeploymentId
    filter DataZeroTrustCwsDeploymentLookupFilter
  get name
  get id
  get basic_auth_credential_ids List<String>
  get created_at
  get default_mode
  get description
  get domain_acl_id
  get on_error_action
  get policy_set_ids List<String>
  get rego_raise_error bool
  get tags Map<String, String>
  get updated_at
  get account_id
  get deployment_id
dataSource cloudflare_zero_trust_cws_deployments DataCloudflareZeroTrustCwsDeployments zero_trust
  reference account_id CloudflareAccount id required
  enumValue direction DataZeroTrustCwsDeploymentsDirection
  scalar max_items num
  scalar name String
  enumValue order DataZeroTrustCwsDeploymentsOrder
  get name
  get account_id
  get direction
  get max_items num
  get order
resource cloudflare_zero_trust_cws_domain_acl CloudflareZeroTrustCwsDomainAcl zero_trust
  reference account_id CloudflareAccount id required
  scalar name String required
  enumValue default_action ZeroTrustCwsDomainAclDefaultAction required
  helper entries ZeroTrustCwsDomainAclEntries required repeated
  get name
  get id
  get created_at
  get updated_at
  get account_id
  get default_action
dataSource cloudflare_zero_trust_cws_domain_acl DataCloudflareZeroTrustCwsDomainAcl zero_trust
  reference account_id CloudflareAccount id required
  sealed =lookup required merged
    domain_acl_id DataZeroTrustCwsDomainAclLookupDomainAclId
    filter DataZeroTrustCwsDomainAclLookupFilter
  get name
  get id
  get created_at
  get default_action
  get updated_at
  get account_id
  get domain_acl_id
dataSource cloudflare_zero_trust_cws_domain_acls DataCloudflareZeroTrustCwsDomainAcls zero_trust
  reference account_id CloudflareAccount id required
  reference deployment_id CloudflareZeroTrustCwsDeployment id
  enumValue direction DataZeroTrustCwsDomainAclsDirection
  scalar max_items num
  scalar name String
  enumValue order DataZeroTrustCwsDomainAclsOrder
  get name
  get account_id
  get deployment_id
  get direction
  get max_items num
  get order
dataSource cloudflare_zero_trust_cws_policies DataCloudflareZeroTrustCwsPolicies zero_trust
  reference account_id CloudflareAccount id required
  enumValue direction DataZeroTrustCwsPoliciesDirection
  scalar max_items num
  scalar name String
  enumValue order DataZeroTrustCwsPoliciesOrder
  scalar package_path String
  reference policy_set_id CloudflareZeroTrustCwsPolicySet id
  get name
  get account_id
  get direction
  get max_items num
  get order
  get package_path
  get policy_set_id
resource cloudflare_zero_trust_cws_policy CloudflareZeroTrustCwsPolicy zero_trust
  reference account_id CloudflareAccount id required
  scalar name String required
  scalar description String
  scalar filter String required
  scalar rego_source String required
  scalar entrypoint String required
  scalar tags Map<String, String>
  get name
  get id
  get created_at
  get package_path
  get updated_at
  get account_id
  get description
  get entrypoint
  get filter
  get rego_source
  get tags Map<String, String>
dataSource cloudflare_zero_trust_cws_policy DataCloudflareZeroTrustCwsPolicy zero_trust
  reference account_id CloudflareAccount id required
  sealed =lookup required merged
    policy_id DataZeroTrustCwsPolicyLookupPolicyId
    find_one_by DataZeroTrustCwsPolicyLookupFindOneBy
  get name
  get id
  get created_at
  get description
  get entrypoint
  get filter
  get package_path
  get rego_source
  get tags Map<String, String>
  get updated_at
  get account_id
  get policy_id
resource cloudflare_zero_trust_cws_policy_set CloudflareZeroTrustCwsPolicySet zero_trust
  reference account_id CloudflareAccount id required
  scalar name String required
  scalar description String
  helper policies ZeroTrustCwsPolicySetPolicies required repeated
  scalar include_workload_ids List<String>
  scalar exclude_workload_ids List<String>
  scalar tags Map<String, String>
  get name
  get id
  get created_at
  get updated_at
  get account_id
  get description
  get exclude_workload_ids List<String>
  get include_workload_ids List<String>
  get tags Map<String, String>
dataSource cloudflare_zero_trust_cws_policy_set DataCloudflareZeroTrustCwsPolicySet zero_trust
  reference account_id CloudflareAccount id required
  sealed =lookup required merged
    policy_set_id DataZeroTrustCwsPolicySetLookupPolicySetId
    filter DataZeroTrustCwsPolicySetLookupFilter
  get name
  get id
  get created_at
  get description
  get exclude_workload_ids List<String>
  get include_workload_ids List<String>
  get tags Map<String, String>
  get updated_at
  get account_id
  get policy_set_id
dataSource cloudflare_zero_trust_cws_policy_sets DataCloudflareZeroTrustCwsPolicySets zero_trust
  reference account_id CloudflareAccount id required
  reference deployment_id CloudflareZeroTrustCwsDeployment id
  enumValue direction DataZeroTrustCwsPolicySetsDirection
  scalar max_items num
  scalar name String
  enumValue order DataZeroTrustCwsPolicySetsOrder
  get name
  get account_id
  get deployment_id
  get direction
  get max_items num
  get order
resource cloudflare_zero_trust_cws_rego_metadata CloudflareZeroTrustCwsRegoMetadata zero_trust
  reference account_id CloudflareAccount id required
  scalar name String required
  scalar import_path String required
  scalar data String required
  get name
  get id
  get created_at
  get updated_at
  get account_id
  get data
  get import_path
dataSource cloudflare_zero_trust_cws_rego_metadata DataCloudflareZeroTrustCwsRegoMetadata zero_trust
  reference account_id CloudflareAccount id required
  sealed =lookup required merged
    rego_metadata_id DataZeroTrustCwsRegoMetadataLookupRegoMetadataId
    filter DataZeroTrustCwsRegoMetadataLookupFilter
  get name
  get id
  get created_at
  get data
  get import_path
  get updated_at
  get account_id
  get rego_metadata_id
dataSource cloudflare_zero_trust_cws_rego_metadata_list DataCloudflareZeroTrustCwsRegoMetadataList zero_trust
  reference account_id CloudflareAccount id required
  enumValue direction DataZeroTrustCwsRegoMetadataListDirection
  scalar import_path String
  scalar max_items num
  scalar name String
  enumValue order DataZeroTrustCwsRegoMetadataListOrder
  get name
  get account_id
  get direction
  get import_path
  get max_items num
  get order
resource cloudflare_zero_trust_cws_rego_module CloudflareZeroTrustCwsRegoModule zero_trust
  reference account_id CloudflareAccount id required
  scalar name String required
  scalar rego_source String required
  get name
  get id
  get created_at
  get package_path
  get updated_at
  get account_id
  get rego_source
dataSource cloudflare_zero_trust_cws_rego_module DataCloudflareZeroTrustCwsRegoModule zero_trust
  reference account_id CloudflareAccount id required
  sealed =lookup required merged
    rego_module_id DataZeroTrustCwsRegoModuleLookupRegoModuleId
    filter DataZeroTrustCwsRegoModuleLookupFilter
  get name
  get id
  get created_at
  get package_path
  get rego_source
  get updated_at
  get account_id
  get rego_module_id
dataSource cloudflare_zero_trust_cws_rego_modules DataCloudflareZeroTrustCwsRegoModules zero_trust
  reference account_id CloudflareAccount id required
  enumValue direction DataZeroTrustCwsRegoModulesDirection
  scalar max_items num
  scalar name String
  enumValue order DataZeroTrustCwsRegoModulesOrder
  scalar package_path String
  get name
  get account_id
  get direction
  get max_items num
  get order
  get package_path
resource cloudflare_zero_trust_cws_tenant_structure CloudflareZeroTrustCwsTenantStructure zero_trust
  reference account_id CloudflareAccount id required
  scalar name String required
  enumValue application ZeroTrustCwsTenantStructureApplication required
  scalar import_path String
  get name
  get id
  get created_at
  get updated_at
  get account_id
  get application
  get import_path
dataSource cloudflare_zero_trust_cws_tenant_structure DataCloudflareZeroTrustCwsTenantStructure zero_trust
  reference account_id CloudflareAccount id required
  sealed =lookup required merged
    structure_id DataZeroTrustCwsTenantStructureLookupStructureId
    filter DataZeroTrustCwsTenantStructureLookupFilter
  get name
  get id
  get application
  get created_at
  get import_path
  get updated_at
  get account_id
  get structure_id
resource cloudflare_zero_trust_cws_tenant_structure_node CloudflareZeroTrustCwsTenantStructureNode zero_trust
  reference account_id CloudflareAccount id required
  reference structure_id CloudflareZeroTrustCwsTenantStructure id required
  scalar native_id String required
  scalar node_kind String required
  scalar parent String
  scalar name String
  get name
  get id
  get created_at
  get updated_at
  get account_id
  get native_id
  get node_kind
  get parent
  get structure_id
dataSource cloudflare_zero_trust_cws_tenant_structure_node DataCloudflareZeroTrustCwsTenantStructureNode zero_trust
  reference account_id CloudflareAccount id required
  sealed =lookup required merged
    node_id DataZeroTrustCwsTenantStructureNodeLookupNodeId
    filter DataZeroTrustCwsTenantStructureNodeLookupFilter
  reference structure_id CloudflareZeroTrustCwsTenantStructure id required
  get name
  get id
  get created_at
  get native_id
  get node_kind
  get parent
  get updated_at
  get account_id
  get node_id
  get structure_id
dataSource cloudflare_zero_trust_cws_tenant_structure_nodes DataCloudflareZeroTrustCwsTenantStructureNodes zero_trust
  reference account_id CloudflareAccount id required
  enumValue direction DataZeroTrustCwsTenantStructureNodesDirection
  scalar max_items num
  scalar name String
  scalar native_id String
  scalar node_kind String
  enumValue order DataZeroTrustCwsTenantStructureNodesOrder
  scalar parent String
  reference structure_id CloudflareZeroTrustCwsTenantStructure id required
  get name
  get account_id
  get direction
  get max_items num
  get native_id
  get node_kind
  get order
  get parent
  get structure_id
dataSource cloudflare_zero_trust_cws_tenant_structures DataCloudflareZeroTrustCwsTenantStructures zero_trust
  reference account_id CloudflareAccount id required
  enumValue direction DataZeroTrustCwsTenantStructuresDirection
  scalar import_path String
  scalar max_items num
  scalar name String
  enumValue order DataZeroTrustCwsTenantStructuresOrder
  get name
  get account_id
  get direction
  get import_path
  get max_items num
  get order
resource cloudflare_zero_trust_cws_workload CloudflareZeroTrustCwsWorkload zero_trust
  reference account_id CloudflareAccount id required
  scalar name String required
  scalar description String
  scalar filter String required
  scalar tags Map<String, String>
  get name
  get id
  get created_at
  get updated_at
  get account_id
  get description
  get filter
  get tags Map<String, String>
dataSource cloudflare_zero_trust_cws_workload DataCloudflareZeroTrustCwsWorkload zero_trust
  reference account_id CloudflareAccount id required
  sealed =lookup required merged
    workload_id DataZeroTrustCwsWorkloadLookupWorkloadId
    find_one_by DataZeroTrustCwsWorkloadLookupFindOneBy
  get name
  get id
  get created_at
  get description
  get filter
  get tags Map<String, String>
  get updated_at
  get account_id
  get workload_id
dataSource cloudflare_zero_trust_cws_workloads DataCloudflareZeroTrustCwsWorkloads zero_trust
  reference account_id CloudflareAccount id required
  enumValue direction DataZeroTrustCwsWorkloadsDirection
  scalar max_items num
  scalar name String
  enumValue order DataZeroTrustCwsWorkloadsOrder
  reference policy_set_id CloudflareZeroTrustCwsPolicySet id
  get name
  get account_id
  get direction
  get max_items num
  get order
  get policy_set_id
resource cloudflare_zero_trust_device_custom_profile CloudflareZeroTrustDeviceCustomProfile zero_trust
  reference account_id CloudflareAccount id required
  scalar allow_mode_switch bool
  scalar allow_updates bool
  scalar allowed_to_leave bool
  scalar always_exclude List<Map<String, String>>
  scalar always_include List<Map<String, String>>
  scalar auto_connect num
  scalar captive_portal num
  scalar description String
  scalar disable_auto_fallback bool
  scalar enable_device_credential_authentication bool
  scalar enable_netbt bool
  scalar enabled bool
  scalar exclude_office_ips bool
  scalar lan_allow_minutes num
  scalar lan_allow_subnet_size num
  scalar match String
  scalar name String required
  scalar precedence num
  enumValue profile_type ZeroTrustDeviceCustomProfileType
  scalar register_interface_ip_with_dns bool
  scalar sccm_vpn_boundary_support bool
  scalar speed_test_settings Map<String, String>
  scalar support_url String
  scalar switch_locked bool
  scalar tunnel_protocol String
  scalar uninstall_protection bool
  helper browser_extension_config ZeroTrustDeviceCustomProfileBrowserExtensionConfig
  helper dns_search_suffixes ZeroTrustDeviceCustomProfileDnsSearchSuffixes repeated
  sealed =splitTunnel merged
    exclude ZeroTrustDeviceCustomProfileSplitTunnelExclude
    include ZeroTrustDeviceCustomProfileSplitTunnelInclude
  helper global_acceleration ZeroTrustDeviceCustomProfileGlobalAcceleration
  helper service_mode_v2 ZeroTrustDeviceCustomProfileServiceModeV2
  helper virtual_networks ZeroTrustDeviceCustomProfileVirtualNetworks
  get name
  get id
  get default=defaultAttr bool
  get gateway_unique_id
  get policy_id
  get account_id
  get allow_mode_switch bool
  get allow_updates bool
  get allowed_to_leave bool
  get always_exclude List<Map<String, String>>
  get always_include List<Map<String, String>>
  get auto_connect num
  get captive_portal num
  get description
  get disable_auto_fallback bool
  get enable_device_credential_authentication bool
  get enable_netbt bool
  get enabled bool
  get exclude_office_ips bool
  get lan_allow_minutes num
  get lan_allow_subnet_size num
  get match
  get precedence num
  get profile_type
  get register_interface_ip_with_dns bool
  get sccm_vpn_boundary_support bool
  get speed_test_settings Map<String, String>
  get support_url
  get switch_locked bool
  get tunnel_protocol
  get uninstall_protection bool
dataSource cloudflare_zero_trust_device_custom_profile DataCloudflareZeroTrustDeviceCustomProfile zero_trust
  reference account_id CloudflareAccount id
  sealed =lookup required merged
    policy_id DataZeroTrustDeviceCustomProfileLookupPolicyId
    filter DataZeroTrustDeviceCustomProfileLookupFilter
  get name
  get id
  get allow_mode_switch bool
  get allow_updates bool
  get allowed_to_leave bool
  get auto_connect num
  get captive_portal num
  get default=defaultAttr bool
  get description
  get disable_auto_fallback bool
  get enable_device_credential_authentication bool
  get enable_netbt bool
  get enabled bool
  get exclude_office_ips bool
  get gateway_unique_id
  get lan_allow_minutes num
  get lan_allow_subnet_size num
  get match
  get precedence num
  get profile_type
  get register_interface_ip_with_dns bool
  get sccm_vpn_boundary_support bool
  get support_url
  get switch_locked bool
  get tunnel_protocol
  get uninstall_protection bool
  get account_id
  get policy_id
resource cloudflare_zero_trust_device_custom_profile_local_domain_fallback CloudflareZeroTrustDeviceCustomProfileLocalDomainFallback zero_trust
  reference account_id CloudflareAccount id required
  reference policy_id CloudflareZeroTrustDeviceCustomProfile id required
  helper domains ZeroTrustDeviceCustomProfileLocalDomainFallbackDomains required repeated
  get id
  get account_id
  get policy_id
dataSource cloudflare_zero_trust_device_custom_profile_local_domain_fallback DataCloudflareZeroTrustDeviceCustomProfileLocalDomainFallback zero_trust
  reference account_id CloudflareAccount id
  reference policy_id CloudflareZeroTrustDeviceCustomProfile id required
  get id
  get description
  get dns_server List<String>
  get suffix
  get account_id
  get policy_id
dataSource cloudflare_zero_trust_device_custom_profiles DataCloudflareZeroTrustDeviceCustomProfiles zero_trust
  reference account_id CloudflareAccount id
  scalar max_items num
  enumValue profile_type DataZeroTrustDeviceCustomProfilesProfileType
  get account_id
  get max_items num
  get profile_type
resource cloudflare_zero_trust_device_default_profile CloudflareZeroTrustDeviceDefaultProfile zero_trust
  reference account_id CloudflareAccount id required
  scalar allow_mode_switch bool
  scalar allow_updates bool
  scalar allowed_to_leave bool
  scalar always_exclude List<Map<String, String>>
  scalar always_include List<Map<String, String>>
  scalar auto_connect num
  scalar captive_portal num
  scalar description String
  scalar disable_auto_fallback bool
  scalar enable_device_credential_authentication bool
  scalar enable_netbt bool
  scalar exclude_office_ips bool
  scalar lan_allow_minutes num
  scalar lan_allow_subnet_size num
  scalar register_interface_ip_with_dns bool
  scalar sccm_vpn_boundary_support bool
  scalar speed_test_settings Map<String, String>
  scalar support_url String
  scalar switch_locked bool
  scalar tunnel_protocol String
  scalar uninstall_protection bool
  helper dns_search_suffixes ZeroTrustDeviceDefaultProfileDnsSearchSuffixes repeated
  sealed =splitTunnel merged
    exclude ZeroTrustDeviceDefaultProfileSplitTunnelExclude
    include ZeroTrustDeviceDefaultProfileSplitTunnelInclude
  helper global_acceleration ZeroTrustDeviceDefaultProfileGlobalAcceleration
  helper service_mode_v2 ZeroTrustDeviceDefaultProfileServiceModeV2
  helper virtual_networks ZeroTrustDeviceDefaultProfileVirtualNetworks
  get id
  get default=defaultAttr bool
  get enabled bool
  get gateway_unique_id
  get policy_id
  get profile_type
  get account_id
  get allow_mode_switch bool
  get allow_updates bool
  get allowed_to_leave bool
  get always_exclude List<Map<String, String>>
  get always_include List<Map<String, String>>
  get auto_connect num
  get captive_portal num
  get description
  get disable_auto_fallback bool
  get enable_device_credential_authentication bool
  get enable_netbt bool
  get exclude_office_ips bool
  get lan_allow_minutes num
  get lan_allow_subnet_size num
  get register_interface_ip_with_dns bool
  get sccm_vpn_boundary_support bool
  get speed_test_settings Map<String, String>
  get support_url
  get switch_locked bool
  get tunnel_protocol
  get uninstall_protection bool
dataSource cloudflare_zero_trust_device_default_profile DataCloudflareZeroTrustDeviceDefaultProfile zero_trust
  reference account_id CloudflareAccount id
  get id
  get allow_mode_switch bool
  get allow_updates bool
  get allowed_to_leave bool
  get auto_connect num
  get captive_portal num
  get default=defaultAttr bool
  get description
  get disable_auto_fallback bool
  get enable_device_credential_authentication bool
  get enable_netbt bool
  get enabled bool
  get exclude_office_ips bool
  get gateway_unique_id
  get lan_allow_minutes num
  get lan_allow_subnet_size num
  get policy_id
  get profile_type
  get register_interface_ip_with_dns bool
  get sccm_vpn_boundary_support bool
  get support_url
  get switch_locked bool
  get tunnel_protocol
  get uninstall_protection bool
  get account_id
resource cloudflare_zero_trust_device_default_profile_certificates CloudflareZeroTrustDeviceDefaultProfileCertificates zero_trust
  scalar enabled bool required
  reference zone_id CloudflareZone id required
  get enabled bool
  get zone_id
dataSource cloudflare_zero_trust_device_default_profile_certificates DataCloudflareZeroTrustDeviceDefaultProfileCertificates zero_trust
  reference zone_id CloudflareZone id
  get enabled bool
  get zone_id
resource cloudflare_zero_trust_device_default_profile_local_domain_fallback CloudflareZeroTrustDeviceDefaultProfileLocalDomainFallback zero_trust
  reference account_id CloudflareAccount id required
  helper domains ZeroTrustDeviceDefaultProfileLocalDomainFallbackDomains required repeated
  get id
  get account_id
dataSource cloudflare_zero_trust_device_default_profile_local_domain_fallback DataCloudflareZeroTrustDeviceDefaultProfileLocalDomainFallback zero_trust
  reference account_id CloudflareAccount id
  get id
  get description
  get dns_server List<String>
  get suffix
  get account_id
resource cloudflare_zero_trust_device_deployment_groups CloudflareZeroTrustDeviceDeploymentGroups zero_trust
  reference account_id CloudflareAccount id required
  scalar name String required
  scalar policy_ids List<String>
  helper version_config ZeroTrustDeviceDeploymentGroupsVersionConfig required repeated
  get name
  get id
  get created_at
  get updated_at
  get account_id
  get policy_ids List<String>
dataSource cloudflare_zero_trust_device_deployment_groups DataCloudflareZeroTrustDeviceDeploymentGroups zero_trust
  reference account_id CloudflareAccount id required
  scalar group_id String required
  get name
  get id
  get created_at
  get policy_ids List<String>
  get updated_at
  get account_id
  get group_id
dataSource cloudflare_zero_trust_device_deployment_groups_list DataCloudflareZeroTrustDeviceDeploymentGroupsList zero_trust
  reference account_id CloudflareAccount id required
  scalar max_items num
  get account_id
  get max_items num
resource cloudflare_zero_trust_device_ip_profile CloudflareZeroTrustDeviceIpProfile zero_trust
  reference account_id CloudflareAccount id required
  scalar description String
  scalar enabled bool
  scalar match String required
  scalar name String required
  scalar precedence num required
  reference subnet_id CloudflareZeroTrustDeviceSubnet id required
  get name
  get id
  get created_at
  get updated_at
  get account_id
  get description
  get enabled bool
  get match
  get precedence num
  get subnet_id
dataSource cloudflare_zero_trust_device_ip_profile DataCloudflareZeroTrustDeviceIpProfile zero_trust
  reference account_id CloudflareAccount id
  sealed =lookup required merged
    profile_id DataZeroTrustDeviceIpProfileLookupProfileId
    filter DataZeroTrustDeviceIpProfileLookupFilter
  get name
  get id
  get created_at
  get description
  get enabled bool
  get match
  get precedence num
  get subnet_id
  get updated_at
  get account_id
  get profile_id
dataSource cloudflare_zero_trust_device_ip_profiles DataCloudflareZeroTrustDeviceIpProfiles zero_trust
  reference account_id CloudflareAccount id
  scalar max_items num
  scalar per_page num
  get account_id
  get max_items num
  get per_page num
resource cloudflare_zero_trust_device_managed_networks CloudflareZeroTrustDeviceManagedNetworks zero_trust
  reference account_id CloudflareAccount id required
  scalar name String required
  enumValue type ZeroTrustDeviceManagedNetworksType required
  helper config ZeroTrustDeviceManagedNetworksConfig required
  get name
  get id
  get network_id
  get account_id
  get type
dataSource cloudflare_zero_trust_device_managed_networks DataCloudflareZeroTrustDeviceManagedNetworks zero_trust
  reference account_id CloudflareAccount id
  scalar network_id String required
  get name
  get id
  get type
  get account_id
  get network_id
dataSource cloudflare_zero_trust_device_managed_networks_list DataCloudflareZeroTrustDeviceManagedNetworksList zero_trust
  reference account_id CloudflareAccount id
  scalar max_items num
  get account_id
  get max_items num
resource cloudflare_zero_trust_device_posture_integration CloudflareZeroTrustDevicePostureIntegration zero_trust
  reference account_id CloudflareAccount id required
  scalar interval String required
  scalar name String required
  enumValue type ZeroTrustDevicePostureIntegrationType required
  helper config ZeroTrustDevicePostureIntegrationConfig required
  get name
  get id
  get account_id
  get interval
  get type
  sensitive config.access_client_secret
  sensitive config.client_key
  sensitive config.client_secret
dataSource cloudflare_zero_trust_device_posture_integration DataCloudflareZeroTrustDevicePostureIntegration zero_trust
  reference account_id CloudflareAccount id
  scalar integration_id String required
  get name
  get id
  get interval
  get type
  get account_id
  get integration_id
dataSource cloudflare_zero_trust_device_posture_integrations DataCloudflareZeroTrustDevicePostureIntegrations zero_trust
  reference account_id CloudflareAccount id
  scalar max_items num
  get account_id
  get max_items num
resource cloudflare_zero_trust_device_posture_rule CloudflareZeroTrustDevicePostureRule zero_trust
  reference account_id CloudflareAccount id required
  scalar description String
  scalar expiration String
  scalar name String
  scalar schedule String
  enumValue type ZeroTrustDevicePostureRuleType required
  helper input ZeroTrustDevicePostureRuleInput
  helper match ZeroTrustDevicePostureRuleMatch repeated
  get name
  get id
  get enabled bool
  get account_id
  get description
  get expiration
  get schedule
  get type
dataSource cloudflare_zero_trust_device_posture_rule DataCloudflareZeroTrustDevicePostureRule zero_trust
  reference account_id CloudflareAccount id
  scalar rule_id String required
  get name
  get id
  get description
  get enabled bool
  get expiration
  get schedule
  get type
  get account_id
  get rule_id
dataSource cloudflare_zero_trust_device_posture_rules DataCloudflareZeroTrustDevicePostureRules zero_trust
  reference account_id CloudflareAccount id
  scalar max_items num
  get account_id
  get max_items num
resource cloudflare_zero_trust_device_settings CloudflareZeroTrustDeviceSettings zero_trust
  reference account_id CloudflareAccount id required
  scalar disable_for_time num
  scalar external_emergency_signal_enabled bool
  scalar external_emergency_signal_fingerprint String
  scalar external_emergency_signal_interval String
  scalar external_emergency_signal_url String
  scalar gateway_proxy_enabled bool
  scalar gateway_udp_proxy_enabled bool
  scalar root_certificate_installation_enabled bool
  scalar use_zt_virtual_ip bool
  get id
  get account_id
  get disable_for_time num
  get external_emergency_signal_enabled bool
  get external_emergency_signal_fingerprint
  get external_emergency_signal_interval
  get external_emergency_signal_url
  get gateway_proxy_enabled bool
  get gateway_udp_proxy_enabled bool
  get root_certificate_installation_enabled bool
  get use_zt_virtual_ip bool
dataSource cloudflare_zero_trust_device_settings DataCloudflareZeroTrustDeviceSettings zero_trust
  reference account_id CloudflareAccount id
  get id
  get disable_for_time num
  get external_emergency_signal_enabled bool
  get external_emergency_signal_fingerprint
  get external_emergency_signal_interval
  get external_emergency_signal_url
  get gateway_proxy_enabled bool
  get gateway_udp_proxy_enabled bool
  get root_certificate_installation_enabled bool
  get use_zt_virtual_ip bool
  get account_id
resource cloudflare_zero_trust_device_subnet CloudflareZeroTrustDeviceSubnet zero_trust
  reference account_id CloudflareAccount id required
  scalar comment String
  scalar is_default_network bool
  scalar name String required
  scalar network String required
  get name
  get id
  get created_at
  get deleted_at
  get subnet_type
  get account_id
  get comment
  get is_default_network bool
  get network
dataSource cloudflare_zero_trust_device_subnet DataCloudflareZeroTrustDeviceSubnet zero_trust
  reference account_id CloudflareAccount id
  scalar subnet_id String required
  get name
  get id
  get comment
  get created_at
  get deleted_at
  get is_default_network bool
  get network
  get subnet_type
  get account_id
  get subnet_id
resource cloudflare_zero_trust_dex_rule CloudflareZeroTrustDexRule zero_trust
  reference account_id CloudflareAccount id required
  scalar description String
  scalar match String required
  scalar name String required
  get name
  get id
  get created_at
  get updated_at
  get account_id
  get description
  get match
dataSource cloudflare_zero_trust_dex_rule DataCloudflareZeroTrustDexRule zero_trust
  reference account_id CloudflareAccount id
  scalar rule_id String required
  get name
  get id
  get created_at
  get description
  get match
  get updated_at
  get account_id
  get rule_id
dataSource cloudflare_zero_trust_dex_rules DataCloudflareZeroTrustDexRules zero_trust
  reference account_id CloudflareAccount id
  scalar max_items num
  scalar name String
  enumValue sort_by DataZeroTrustDexRulesSortBy
  enumValue sort_order DataZeroTrustDexRulesSortOrder
  get name
  get account_id
  get max_items num
  get sort_by
  get sort_order
resource cloudflare_zero_trust_dex_test CloudflareZeroTrustDexTest zero_trust
  reference account_id CloudflareAccount id required
  scalar description String
  scalar enabled bool required
  scalar interval String required
  scalar name String required
  helper data ZeroTrustDexTestData required
  helper target_policies ZeroTrustDexTestTargetPolicies repeated
  get name
  get id
  get targeted bool
  get test_id
  get account_id
  get description
  get enabled bool
  get interval
dataSource cloudflare_zero_trust_dex_test DataCloudflareZeroTrustDexTest zero_trust
  reference account_id CloudflareAccount id
  sealed =lookup required merged
    dex_test_id DataZeroTrustDexTestLookupDexTestId
    filter DataZeroTrustDexTestLookupFilter
  helper target_policies DataZeroTrustDexTestTargetPolicies repeated
  get name
  get id
  get created
  get description
  get enabled bool
  get interval
  get targeted bool
  get test_id
  get updated
  get account_id
  get dex_test_id
dataSource cloudflare_zero_trust_dex_tests DataCloudflareZeroTrustDexTests zero_trust
  reference account_id CloudflareAccount id
  enumValue kind DataZeroTrustDexTestsKind
  scalar max_items num
  scalar test_name String
  get kind=kindAttr
  get account_id
  get max_items num
  get test_name
dataSource cloudflare_zero_trust_dlp_custom_entries DataCloudflareZeroTrustDlpCustomEntries zero_trust
  reference account_id CloudflareAccount id
  scalar max_items num
  get account_id
  get max_items num
resource cloudflare_zero_trust_dlp_custom_entry CloudflareZeroTrustDlpCustomEntry zero_trust
  reference account_id CloudflareAccount id required
  scalar description String
  scalar enabled bool required
  scalar name String required
  reference profile_id CloudflareZeroTrustDlpCustomProfile id
  scalar validator_ids List<String>
  helper pattern ZeroTrustDlpCustomEntryPattern required
  get name
  get id
  get case_sensitive bool
  get created_at
  get deprecated bool
  get secret bool
  get type
  get updated_at
  get upload_status
  get word_list List<String>
  get account_id
  get description
  get enabled bool
  get profile_id
  get validator_ids List<String>
dataSource cloudflare_zero_trust_dlp_custom_entry DataCloudflareZeroTrustDlpCustomEntry zero_trust
  reference account_id CloudflareAccount id
  scalar entry_id String required
  get name
  get id
  get case_sensitive bool
  get created_at
  get deprecated bool
  get description
  get enabled bool
  get profile_id
  get secret bool
  get type
  get updated_at
  get upload_status
  get validator_ids List<String>
  get word_list List<String>
  get account_id
  get entry_id
resource cloudflare_zero_trust_dlp_custom_profile CloudflareZeroTrustDlpCustomProfile zero_trust
  reference account_id CloudflareAccount id required
  scalar ai_context_enabled bool
  scalar allowed_match_count num
  scalar confidence_threshold String
  reference data_classes CloudflareZeroTrustDlpDataClass id repeated bare
  reference data_tags CloudflareZeroTrustDlpDataTag id repeated bare
  scalar description String
  scalar name String required
  scalar ocr_enabled bool
  helper context_awareness ZeroTrustDlpCustomProfileContextAwareness
  helper entries ZeroTrustDlpCustomProfileEntries repeated
  helper sensitivity_levels ZeroTrustDlpCustomProfileSensitivityLevels repeated
  helper shared_entries ZeroTrustDlpCustomProfileSharedEntries repeated
  get name
  get id
  get created_at
  get integration_id
  get open_access bool
  get type
  get updated_at
  get account_id
  get ai_context_enabled bool
  get allowed_match_count num
  get confidence_threshold
  get data_classes List<String>
  get data_tags List<String>
  get description
  get ocr_enabled bool
dataSource cloudflare_zero_trust_dlp_custom_profile DataCloudflareZeroTrustDlpCustomProfile zero_trust
  reference account_id CloudflareAccount id
  scalar profile_id String required
  get name
  get id
  get ai_context_enabled bool
  get allowed_match_count num
  get confidence_threshold
  get created_at
  get data_classes List<String>
  get data_tags List<String>
  get description
  get integration_id
  get ocr_enabled bool
  get open_access bool
  get type
  get updated_at
  get account_id
  get profile_id
dataSource cloudflare_zero_trust_dlp_custom_prompt_topic DataCloudflareZeroTrustDlpCustomPromptTopic zero_trust
  reference account_id CloudflareAccount id required
  scalar entry_id String required
  get name
  get id
  get created_at
  get description
  get enabled bool
  get profile_id
  get topic
  get updated_at
  get account_id
  get entry_id
dataSource cloudflare_zero_trust_dlp_custom_prompt_topics DataCloudflareZeroTrustDlpCustomPromptTopics zero_trust
  reference account_id CloudflareAccount id required
  scalar max_items num
  get account_id
  get max_items num
resource cloudflare_zero_trust_dlp_data_class CloudflareZeroTrustDlpDataClass zero_trust
  reference account_id CloudflareAccount id required
  reference data_tags CloudflareZeroTrustDlpDataTag id required repeated bare
  scalar description String
  scalar expression String required
  scalar name String required
  helper sensitivity_levels ZeroTrustDlpDataClassSensitivityLevels required repeated
  get name
  get id
  get created_at
  get updated_at
  get account_id
  get data_tags List<String>
  get description
  get expression
dataSource cloudflare_zero_trust_dlp_data_class DataCloudflareZeroTrustDlpDataClass zero_trust
  reference account_id CloudflareAccount id required
  scalar data_class_id String required
  get name
  get id
  get created_at
  get data_tags List<String>
  get description
  get expression
  get updated_at
  get account_id
  get data_class_id
dataSource cloudflare_zero_trust_dlp_data_classes DataCloudflareZeroTrustDlpDataClasses zero_trust
  reference account_id CloudflareAccount id required
  scalar max_items num
  get account_id
  get max_items num
resource cloudflare_zero_trust_dlp_data_tag CloudflareZeroTrustDlpDataTag zero_trust
  reference account_id CloudflareAccount id required
  reference category_id CloudflareZeroTrustDlpDataTagCategory id required
  scalar description String
  scalar name String required
  get name
  get id
  get created_at
  get updated_at
  get account_id
  get category_id
  get description
dataSource cloudflare_zero_trust_dlp_data_tag DataCloudflareZeroTrustDlpDataTag zero_trust
  reference account_id CloudflareAccount id required
  reference category_id CloudflareZeroTrustDlpDataTagCategory id required
  scalar tag_id String required
  get name
  get id
  get created_at
  get description
  get updated_at
  get account_id
  get category_id
  get tag_id
dataSource cloudflare_zero_trust_dlp_data_tag_categories DataCloudflareZeroTrustDlpDataTagCategories zero_trust
  reference account_id CloudflareAccount id required
  scalar max_items num
  get account_id
  get max_items num
resource cloudflare_zero_trust_dlp_data_tag_category CloudflareZeroTrustDlpDataTagCategory zero_trust
  reference account_id CloudflareAccount id required
  scalar description String
  scalar name String required
  get name
  get id
  get created_at
  get template_id
  get updated_at
  get account_id
  get description
dataSource cloudflare_zero_trust_dlp_data_tag_category DataCloudflareZeroTrustDlpDataTagCategory zero_trust
  reference account_id CloudflareAccount id required
  scalar category_id String required
  get name
  get id
  get created_at
  get description
  get template_id
  get updated_at
  get account_id
  get category_id
dataSource cloudflare_zero_trust_dlp_data_tags DataCloudflareZeroTrustDlpDataTags zero_trust
  reference account_id CloudflareAccount id required
  scalar category_id String required
  scalar max_items num
  get account_id
  get category_id
  get max_items num
resource cloudflare_zero_trust_dlp_dataset CloudflareZeroTrustDlpDataset zero_trust
  reference account_id CloudflareAccount id required
  scalar case_sensitive bool
  scalar dataset_id String
  scalar description String
  scalar encoding_version num
  scalar name String required
  scalar secret bool
  get name
  get id
  get created_at
  get max_cells num
  get num_cells num
  get status
  get updated_at
  get version num
  get account_id
  get case_sensitive bool
  get dataset_id
  get description
  get encoding_version num
  get secret bool
dataSource cloudflare_zero_trust_dlp_dataset DataCloudflareZeroTrustDlpDataset zero_trust
  reference account_id CloudflareAccount id
  scalar dataset_id String required
  get name
  get id
  get case_sensitive bool
  get created_at
  get description
  get encoding_version num
  get num_cells num
  get secret bool
  get status
  get updated_at
  get account_id
  get dataset_id
dataSource cloudflare_zero_trust_dlp_datasets DataCloudflareZeroTrustDlpDatasets zero_trust
  reference account_id CloudflareAccount id
  scalar max_items num
  get account_id
  get max_items num
dataSource cloudflare_zero_trust_dlp_entries DataCloudflareZeroTrustDlpEntries zero_trust
  reference account_id CloudflareAccount id
  scalar max_items num
  get account_id
  get max_items num
resource cloudflare_zero_trust_dlp_entry CloudflareZeroTrustDlpEntry zero_trust
  reference account_id CloudflareAccount id required
  scalar description String
  scalar enabled bool required
  scalar name String required
  scalar profile_id String
  enumValue type ZeroTrustDlpEntryType
  scalar validator_ids List<String>
  helper pattern ZeroTrustDlpEntryPattern required
  get name
  get id
  get case_sensitive bool
  get created_at
  get deprecated bool
  get secret bool
  get updated_at
  get upload_status
  get word_list List<String>
  get account_id
  get description
  get enabled bool
  get profile_id
  get type
  get validator_ids List<String>
dataSource cloudflare_zero_trust_dlp_entry DataCloudflareZeroTrustDlpEntry zero_trust
  reference account_id CloudflareAccount id
  scalar entry_id String required
  get name
  get id
  get case_sensitive bool
  get created_at
  get deprecated bool
  get description
  get enabled bool
  get profile_id
  get secret bool
  get type
  get updated_at
  get upload_status
  get validator_ids List<String>
  get word_list List<String>
  get account_id
  get entry_id
dataSource cloudflare_zero_trust_dlp_integration_entries DataCloudflareZeroTrustDlpIntegrationEntries zero_trust
  reference account_id CloudflareAccount id
  scalar max_items num
  get account_id
  get max_items num
resource cloudflare_zero_trust_dlp_integration_entry CloudflareZeroTrustDlpIntegrationEntry zero_trust
  reference account_id CloudflareAccount id required
  scalar enabled bool required
  scalar entry_id String required
  scalar profile_id String
  get name
  get id
  get case_sensitive bool
  get created_at
  get deprecated bool
  get description
  get secret bool
  get type
  get updated_at
  get upload_status
  get validator_ids List<String>
  get word_list List<String>
  get account_id
  get enabled bool
  get entry_id
  get profile_id
dataSource cloudflare_zero_trust_dlp_integration_entry DataCloudflareZeroTrustDlpIntegrationEntry zero_trust
  reference account_id CloudflareAccount id
  scalar entry_id String required
  get name
  get id
  get case_sensitive bool
  get created_at
  get deprecated bool
  get description
  get enabled bool
  get profile_id
  get secret bool
  get type
  get updated_at
  get upload_status
  get validator_ids List<String>
  get word_list List<String>
  get account_id
  get entry_id
dataSource cloudflare_zero_trust_dlp_predefined_entries DataCloudflareZeroTrustDlpPredefinedEntries zero_trust
  reference account_id CloudflareAccount id
  scalar max_items num
  get account_id
  get max_items num
resource cloudflare_zero_trust_dlp_predefined_entry CloudflareZeroTrustDlpPredefinedEntry zero_trust
  reference account_id CloudflareAccount id required
  scalar enabled bool required
  scalar entry_id String required
  scalar profile_id String
  get name
  get id
  get case_sensitive bool
  get created_at
  get deprecated bool
  get description
  get secret bool
  get type
  get updated_at
  get upload_status
  get validator_ids List<String>
  get word_list List<String>
  get account_id
  get enabled bool
  get entry_id
  get profile_id
dataSource cloudflare_zero_trust_dlp_predefined_entry DataCloudflareZeroTrustDlpPredefinedEntry zero_trust
  reference account_id CloudflareAccount id
  scalar entry_id String required
  get name
  get id
  get case_sensitive bool
  get created_at
  get deprecated bool
  get description
  get enabled bool
  get profile_id
  get secret bool
  get type
  get updated_at
  get upload_status
  get validator_ids List<String>
  get word_list List<String>
  get account_id
  get entry_id
resource cloudflare_zero_trust_dlp_predefined_profile CloudflareZeroTrustDlpPredefinedProfile zero_trust
  reference account_id CloudflareAccount id required
  scalar ai_context_enabled bool
  scalar allowed_match_count num
  scalar confidence_threshold String
  scalar enabled_entries List<String>
  scalar ocr_enabled bool
  scalar profile_id String required
  helper entries ZeroTrustDlpPredefinedProfileEntries repeated
  get name
  get id
  get open_access bool
  get account_id
  get ai_context_enabled bool
  get allowed_match_count num
  get confidence_threshold
  get enabled_entries List<String>
  get ocr_enabled bool
  get profile_id
dataSource cloudflare_zero_trust_dlp_predefined_profile DataCloudflareZeroTrustDlpPredefinedProfile zero_trust
  reference account_id CloudflareAccount id
  scalar profile_id String required
  get name
  get id
  get ai_context_enabled bool
  get allowed_match_count num
  get confidence_threshold
  get enabled_entries List<String>
  get ocr_enabled bool
  get open_access bool
  get account_id
  get profile_id
resource cloudflare_zero_trust_dlp_proximity_validator CloudflareZeroTrustDlpProximityValidator zero_trust
  reference account_id CloudflareAccount id required
  scalar name String required
  helper words ZeroTrustDlpProximityValidatorWords required repeated
  get name
  get id
  get created_at
  get updated_at
  get account_id
dataSource cloudflare_zero_trust_dlp_proximity_validator DataCloudflareZeroTrustDlpProximityValidator zero_trust
  reference account_id CloudflareAccount id required
  scalar validator_id String required
  get name
  get id
  get created_at
  get updated_at
  get account_id
  get validator_id
dataSource cloudflare_zero_trust_dlp_proximity_validators DataCloudflareZeroTrustDlpProximityValidators zero_trust
  reference account_id CloudflareAccount id required
  scalar max_items num
  get account_id
  get max_items num
resource cloudflare_zero_trust_dlp_sensitivity_group CloudflareZeroTrustDlpSensitivityGroup zero_trust
  reference account_id CloudflareAccount id required
  scalar description String
  scalar name String required
  get name
  get id
  get created_at
  get template_id
  get updated_at
  get account_id
  get description
dataSource cloudflare_zero_trust_dlp_sensitivity_group DataCloudflareZeroTrustDlpSensitivityGroup zero_trust
  reference account_id CloudflareAccount id required
  scalar sensitivity_group_id String required
  get name
  get id
  get created_at
  get description
  get template_id
  get updated_at
  get account_id
  get sensitivity_group_id
dataSource cloudflare_zero_trust_dlp_sensitivity_groups DataCloudflareZeroTrustDlpSensitivityGroups zero_trust
  reference account_id CloudflareAccount id required
  scalar max_items num
  get account_id
  get max_items num
resource cloudflare_zero_trust_dlp_sensitivity_level CloudflareZeroTrustDlpSensitivityLevel zero_trust
  reference account_id CloudflareAccount id required
  scalar description String
  scalar name String required
  reference sensitivity_group_id CloudflareZeroTrustDlpSensitivityGroup id required
  get name
  get id
  get created_at
  get updated_at
  get account_id
  get description
  get sensitivity_group_id
dataSource cloudflare_zero_trust_dlp_sensitivity_level DataCloudflareZeroTrustDlpSensitivityLevel zero_trust
  reference account_id CloudflareAccount id required
  reference sensitivity_group_id CloudflareZeroTrustDlpSensitivityGroup id required
  scalar sensitivity_level_id String required
  get name
  get id
  get created_at
  get description
  get updated_at
  get account_id
  get sensitivity_group_id
  get sensitivity_level_id
resource cloudflare_zero_trust_dlp_sensitivity_level_order CloudflareZeroTrustDlpSensitivityLevelOrder zero_trust
  reference account_id CloudflareAccount id required
  reference level_ids CloudflareZeroTrustDlpSensitivityLevel id required repeated bare
  reference sensitivity_group_id CloudflareZeroTrustDlpSensitivityGroup id required
  get id
  get account_id
  get level_ids List<String>
  get sensitivity_group_id
dataSource cloudflare_zero_trust_dlp_sensitivity_level_order DataCloudflareZeroTrustDlpSensitivityLevelOrder zero_trust
  reference account_id CloudflareAccount id required
  reference sensitivity_group_id CloudflareZeroTrustDlpSensitivityGroup id required
  get id
  get level_ids List<String>
  get account_id
  get sensitivity_group_id
dataSource cloudflare_zero_trust_dlp_sensitivity_levels DataCloudflareZeroTrustDlpSensitivityLevels zero_trust
  reference account_id CloudflareAccount id required
  scalar max_items num
  reference sensitivity_group_id CloudflareZeroTrustDlpSensitivityGroup id required
  get account_id
  get max_items num
  get sensitivity_group_id
resource cloudflare_zero_trust_dlp_settings CloudflareZeroTrustDlpSettings zero_trust
  reference account_id CloudflareAccount id required
  scalar ai_context_analysis bool
  scalar ocr bool
  helper payload_logging ZeroTrustDlpSettingsPayloadLogging
  get id
  get account_id
  get ai_context_analysis bool
  get ocr bool
dataSource cloudflare_zero_trust_dlp_settings DataCloudflareZeroTrustDlpSettings zero_trust
  reference account_id CloudflareAccount id required
  get id
  get ai_context_analysis bool
  get ocr bool
  get account_id
resource cloudflare_zero_trust_dns_location CloudflareZeroTrustDnsLocation zero_trust
  reference account_id CloudflareAccount id required
  scalar client_default bool
  scalar dns64_enabled bool
  scalar dns_destination_ips_id String
  scalar ecs_support bool
  scalar name String required
  helper endpoints ZeroTrustDnsLocationEndpoints
  helper max_ttl ZeroTrustDnsLocationMaxTtl
  helper networks ZeroTrustDnsLocationNetworks repeated
  get name
  get id
  get created_at
  get dns_destination_ipv6_block_id
  get doh_subdomain
  get ip
  get ipv4_destination
  get ipv4_destination_backup
  get updated_at
  get account_id
  get client_default bool
  get dns64_enabled bool
  get dns_destination_ips_id
  get ecs_support bool
dataSource cloudflare_zero_trust_dns_location DataCloudflareZeroTrustDnsLocation zero_trust
  reference account_id CloudflareAccount id
  sealed =lookup required merged
    location_id DataZeroTrustDnsLocationLookupLocationId
    filter DataZeroTrustDnsLocationLookupFilter
  get name
  get id
  get client_default bool
  get created_at
  get dns64_enabled bool
  get dns_destination_ips_id
  get dns_destination_ipv6_block_id
  get doh_subdomain
  get ecs_support bool
  get ip
  get ipv4_destination
  get ipv4_destination_backup
  get updated_at
  get account_id
  get location_id
dataSource cloudflare_zero_trust_dns_locations DataCloudflareZeroTrustDnsLocations zero_trust
  reference account_id CloudflareAccount id
  enumValue direction DataZeroTrustDnsLocationsDirection
  scalar filter List<String>
  scalar max_items num
  enumValue order_by DataZeroTrustDnsLocationsOrderBy
  scalar search String
  get account_id
  get direction
  get filter List<String>
  get max_items num
  get order_by
  get search
dataSource cloudflare_zero_trust_gateway_app_types_list DataCloudflareZeroTrustGatewayAppTypesList zero_trust
  reference account_id CloudflareAccount id
  scalar max_items num
  get account_id
  get max_items num
dataSource cloudflare_zero_trust_gateway_categories_list DataCloudflareZeroTrustGatewayCategoriesList zero_trust
  reference account_id CloudflareAccount id
  scalar max_items num
  get account_id
  get max_items num
resource cloudflare_zero_trust_gateway_certificate CloudflareZeroTrustGatewayCertificate zero_trust
  reference account_id CloudflareAccount id required
  scalar activate bool
  scalar region String
  scalar validity_period_days num
  get id
  get binding_status
  get certificate
  get created_at
  get expires_on
  get fingerprint
  get in_use bool
  get issuer_org
  get issuer_raw
  get type
  get updated_at
  get uploaded_on
  get account_id
  get activate bool
  get region
  get validity_period_days num
dataSource cloudflare_zero_trust_gateway_certificate DataCloudflareZeroTrustGatewayCertificate zero_trust
  reference account_id CloudflareAccount id
  scalar certificate_id String required
  get id
  get binding_status
  get certificate
  get created_at
  get expires_on
  get fingerprint
  get in_use bool
  get issuer_org
  get issuer_raw
  get region
  get type
  get updated_at
  get uploaded_on
  get account_id
  get certificate_id
dataSource cloudflare_zero_trust_gateway_certificates DataCloudflareZeroTrustGatewayCertificates zero_trust
  reference account_id CloudflareAccount id
  scalar max_items num
  get account_id
  get max_items num
dataSource cloudflare_zero_trust_gateway_dns_destination_ips_list DataCloudflareZeroTrustGatewayDnsDestinationIpsList zero_trust
  reference account_id CloudflareAccount id required
  scalar max_items num
  get account_id
  get max_items num
resource cloudflare_zero_trust_gateway_logging CloudflareZeroTrustGatewayLogging zero_trust
  reference account_id CloudflareAccount id required
  scalar redact_pii bool
  helper settings_by_rule_type ZeroTrustGatewayLoggingSettingsByRuleType
  get id
  get account_id
  get redact_pii bool
dataSource cloudflare_zero_trust_gateway_logging DataCloudflareZeroTrustGatewayLogging zero_trust
  reference account_id CloudflareAccount id
  get id
  get redact_pii bool
  get account_id
resource cloudflare_zero_trust_gateway_pacfile CloudflareZeroTrustGatewayPacfile zero_trust
  reference account_id CloudflareAccount id required
  scalar contents String required
  scalar description String
  scalar name String required
  scalar slug String
  get name
  get id
  get created_at
  get updated_at
  get url
  get account_id
  get contents
  get description
  get slug
dataSource cloudflare_zero_trust_gateway_pacfile DataCloudflareZeroTrustGatewayPacfile zero_trust
  reference account_id CloudflareAccount id
  scalar pacfile_id String required
  get name
  get id
  get contents
  get created_at
  get description
  get slug
  get updated_at
  get url
  get account_id
  get pacfile_id
dataSource cloudflare_zero_trust_gateway_pacfiles DataCloudflareZeroTrustGatewayPacfiles zero_trust
  reference account_id CloudflareAccount id
  scalar max_items num
  get account_id
  get max_items num
dataSource cloudflare_zero_trust_gateway_policies DataCloudflareZeroTrustGatewayPolicies zero_trust
  reference account_id CloudflareAccount id
  enumValue direction DataZeroTrustGatewayPoliciesDirection
  scalar filter List<String>
  scalar max_items num
  enumValue order_by DataZeroTrustGatewayPoliciesOrderBy
  scalar search String
  get account_id
  get direction
  get filter List<String>
  get max_items num
  get order_by
  get search
resource cloudflare_zero_trust_gateway_policy CloudflareZeroTrustGatewayPolicy zero_trust
  reference account_id CloudflareAccount id required
  enumValue action ZeroTrustGatewayPolicyAction required
  scalar description String
  scalar device_posture String
  scalar enabled bool
  enumValue filters ZeroTrustGatewayPolicyFilters repeated bare
  scalar identity String
  scalar name String required
  scalar precedence num
  scalar traffic String
  helper expiration ZeroTrustGatewayPolicyExpiration
  helper rule_settings ZeroTrustGatewayPolicyRuleSettings
  helper schedule ZeroTrustGatewayPolicySchedule
  get name
  get id
  get created_at
  get deleted_at
  get read_only bool
  get sharable bool
  get source_account
  get updated_at
  get version num
  get warning_status
  get account_id
  get action
  get description
  get device_posture
  get enabled bool
  get filters List<String>
  get identity
  get precedence num
  get traffic
dataSource cloudflare_zero_trust_gateway_policy DataCloudflareZeroTrustGatewayPolicy zero_trust
  reference account_id CloudflareAccount id
  sealed =lookup required merged
    rule_id DataZeroTrustGatewayPolicyLookupRuleId
    filter DataZeroTrustGatewayPolicyLookupFilter
  get name
  get id
  get action
  get created_at
  get deleted_at
  get description
  get device_posture
  get enabled bool
  get filters List<String>
  get identity
  get precedence num
  get read_only bool
  get sharable bool
  get source_account
  get traffic
  get updated_at
  get version num
  get warning_status
  get account_id
  get rule_id
resource cloudflare_zero_trust_gateway_proxy_endpoint CloudflareZeroTrustGatewayProxyEndpoint zero_trust
  reference account_id CloudflareAccount id required
  scalar ips List<String>
  enumValue kind ZeroTrustGatewayProxyEndpointKind
  scalar name String required
  get name
  get kind=kindAttr
  get id
  get created_at
  get subdomain
  get updated_at
  get account_id
  get ips List<String>
dataSource cloudflare_zero_trust_gateway_proxy_endpoint DataCloudflareZeroTrustGatewayProxyEndpoint zero_trust
  reference account_id CloudflareAccount id
  sealed =lookup required merged
    proxy_endpoint_id DataZeroTrustGatewayProxyEndpointLookupProxyEndpointId
    filter DataZeroTrustGatewayProxyEndpointLookupFilter
  get name
  get kind=kindAttr
  get id
  get created_at
  get ips List<String>
  get subdomain
  get updated_at
  get account_id
  get proxy_endpoint_id
dataSource cloudflare_zero_trust_gateway_proxy_endpoints DataCloudflareZeroTrustGatewayProxyEndpoints zero_trust
  reference account_id CloudflareAccount id
  enumValue direction DataZeroTrustGatewayProxyEndpointsDirection
  scalar filter List<String>
  scalar max_items num
  enumValue order_by DataZeroTrustGatewayProxyEndpointsOrderBy
  scalar search String
  get account_id
  get direction
  get filter List<String>
  get max_items num
  get order_by
  get search
resource cloudflare_zero_trust_gateway_settings CloudflareZeroTrustGatewaySettings zero_trust
  reference account_id CloudflareAccount id required
  helper settings ZeroTrustGatewaySettings
  get id
  get created_at
  get updated_at
  get account_id
dataSource cloudflare_zero_trust_gateway_settings DataCloudflareZeroTrustGatewaySettings zero_trust
  reference account_id CloudflareAccount id
  get id
  get created_at
  get updated_at
  get account_id
resource cloudflare_zero_trust_list CloudflareZeroTrustList zero_trust
  reference account_id CloudflareAccount id required
  scalar description String
  scalar name String required
  enumValue type ZeroTrustListType required
  helper items ZeroTrustListItems repeated
  get name
  get id
  get created_at
  get list_count num
  get updated_at
  get account_id
  get description
  get type
dataSource cloudflare_zero_trust_list DataCloudflareZeroTrustList zero_trust
  reference account_id CloudflareAccount id
  sealed =lookup required merged
    list_id DataZeroTrustListLookupListId
    filter DataZeroTrustListLookupFilter
  get name
  get id
  get created_at
  get description
  get list_count num
  get type
  get updated_at
  get account_id
  get list_id
dataSource cloudflare_zero_trust_lists DataCloudflareZeroTrustLists zero_trust
  reference account_id CloudflareAccount id
  enumValue direction DataZeroTrustListsDirection
  scalar filter List<String>
  scalar max_items num
  enumValue order_by DataZeroTrustListsOrderBy
  scalar search String
  enumValue type DataZeroTrustListsType
  get account_id
  get direction
  get filter List<String>
  get max_items num
  get order_by
  get search
  get type
resource cloudflare_zero_trust_network_hostname_route CloudflareZeroTrustNetworkHostnameRoute zero_trust
  reference account_id CloudflareAccount id required
  scalar comment String
  scalar hostname String
  scalar tunnel_id String
  get id
  get created_at
  get deleted_at
  get tun_type
  get tunnel_name
  get account_id
  get comment
  get hostname
  get tunnel_id
dataSource cloudflare_zero_trust_network_hostname_route DataCloudflareZeroTrustNetworkHostnameRoute zero_trust
  reference account_id CloudflareAccount id
  sealed =lookup required merged
    hostname_route_id DataZeroTrustNetworkHostnameRouteLookupHostnameRouteId
    filter DataZeroTrustNetworkHostnameRouteLookupFilter
  get id
  get comment
  get created_at
  get deleted_at
  get hostname
  get tun_type
  get tunnel_id
  get tunnel_name
  get account_id
  get hostname_route_id
dataSource cloudflare_zero_trust_network_hostname_routes DataCloudflareZeroTrustNetworkHostnameRoutes zero_trust
  reference account_id CloudflareAccount id
  scalar comment String
  scalar existed_at String
  scalar hostname String
  scalar id String
  scalar is_deleted bool
  scalar max_items num
  scalar tunnel_id String
  get id
  get account_id
  get comment
  get existed_at
  get hostname
  get is_deleted bool
  get max_items num
  get tunnel_id
resource cloudflare_zero_trust_organization CloudflareZeroTrustOrganization zero_trust
  sealed =scope required merged
    account_id ZeroTrustOrganizationScopeAccountId
    zone_id ZeroTrustOrganizationScopeZoneId
  scalar allow_authenticate_via_warp bool
  scalar auth_domain String
  scalar auto_redirect_to_identity bool
  scalar deny_unmatched_requests bool
  scalar deny_unmatched_requests_exempted_zone_names List<String>
  scalar disable_end_user_app_creation bool
  scalar is_ui_read_only bool
  scalar mfa_configuration_allowed bool
  scalar mfa_required_for_all_apps bool
  scalar name String
  scalar session_duration String
  scalar strict_service_token_auth bool
  scalar ui_read_only_toggle_reason String
  scalar user_seat_expiration_inactive_time String
  scalar warp_auth_non_browser_401 bool
  scalar warp_auth_session_duration String
  helper custom_pages ZeroTrustOrganizationCustomPages
  helper login_design ZeroTrustOrganizationLoginDesign
  helper mfa_config ZeroTrustOrganizationMfaConfig
  helper mfa_piv_key_requirements ZeroTrustOrganizationMfaPivKeyRequirements
  helper service_token_inactivity ZeroTrustOrganizationServiceTokenInactivity
  get name
  get trusted_accounts List<String>
  get account_id
  get allow_authenticate_via_warp bool
  get auth_domain
  get auto_redirect_to_identity bool
  get deny_unmatched_requests bool
  get deny_unmatched_requests_exempted_zone_names List<String>
  get disable_end_user_app_creation bool
  get is_ui_read_only bool
  get mfa_configuration_allowed bool
  get mfa_required_for_all_apps bool
  get session_duration
  get strict_service_token_auth bool
  get ui_read_only_toggle_reason
  get user_seat_expiration_inactive_time
  get warp_auth_non_browser_401 bool
  get warp_auth_session_duration
  get zone_id
dataSource cloudflare_zero_trust_organization DataCloudflareZeroTrustOrganization zero_trust
  sealed =scope required merged
    account_id DataZeroTrustOrganizationScopeAccountId
    zone_id DataZeroTrustOrganizationScopeZoneId
  get name
  get allow_authenticate_via_warp bool
  get auth_domain
  get auto_redirect_to_identity bool
  get deny_unmatched_requests bool
  get deny_unmatched_requests_exempted_zone_names List<String>
  get disable_end_user_app_creation bool
  get is_ui_read_only bool
  get mfa_required_for_all_apps bool
  get session_duration
  get strict_service_token_auth bool
  get trusted_accounts List<String>
  get ui_read_only_toggle_reason
  get user_seat_expiration_inactive_time
  get warp_auth_non_browser_401 bool
  get warp_auth_session_duration
  get account_id
  get zone_id
resource cloudflare_zero_trust_organization_trust_settings CloudflareZeroTrustOrganizationTrustSettings zero_trust
  reference account_id CloudflareAccount id required
  scalar grant_trust_to_all_accounts_in_org bool required
  scalar trusting_accounts List<String>
  get id
  get account_id
  get grant_trust_to_all_accounts_in_org bool
  get trusting_accounts List<String>
dataSource cloudflare_zero_trust_organization_trust_settings DataCloudflareZeroTrustOrganizationTrustSettings zero_trust
  reference account_id CloudflareAccount id required
  get id
  get grant_trust_to_all_accounts_in_org bool
  get trusting_accounts List<String>
  get account_id
resource cloudflare_zero_trust_resource_library_application CloudflareZeroTrustResourceLibraryApplication zero_trust
  reference account_id CloudflareAccount id required
  scalar name String
  scalar hostnames List<String>
  scalar ip_subnets List<String>
  scalar port_protocols List<String>
  scalar support_domains List<String>
  scalar category_id num
  scalar human_id String
  get name
  get id
  get application_confidence_score num
  get application_score_composition
  get application_source
  get application_type
  get application_type_description
  get created_at
  get gen_ai_score num
  get supported List<String>
  get updated_at
  get version
  get account_id
  get category_id num
  get hostnames List<String>
  get human_id
  get ip_subnets List<String>
  get port_protocols List<String>
  get support_domains List<String>
dataSource cloudflare_zero_trust_resource_library_application DataCloudflareZeroTrustResourceLibraryApplication zero_trust
  reference account_id CloudflareAccount id required
  sealed =lookup required merged
    id DataZeroTrustResourceLibraryApplicationLookupId
    filter DataZeroTrustResourceLibraryApplicationLookupFilter
  get name
  get id
  get application_confidence_score num
  get application_score_composition
  get application_source
  get application_type
  get application_type_description
  get category_id num
  get created_at
  get gen_ai_score num
  get hostnames List<String>
  get human_id
  get ip_subnets List<String>
  get port_protocols List<String>
  get support_domains List<String>
  get supported List<String>
  get updated_at
  get version
  get account_id
dataSource cloudflare_zero_trust_resource_library_applications DataCloudflareZeroTrustResourceLibraryApplications zero_trust
  reference account_id CloudflareAccount id required
  scalar fields String
  scalar filter String
  scalar limit num
  scalar lookup String
  scalar max_items num
  scalar offset num
  scalar order_by String
  scalar search String
  get account_id
  get fields
  get filter
  get limit num
  get lookup
  get max_items num
  get offset num
  get order_by
  get search
dataSource cloudflare_zero_trust_resource_library_categories DataCloudflareZeroTrustResourceLibraryCategories zero_trust
  reference account_id CloudflareAccount id required
  scalar limit num
  scalar max_items num
  scalar offset num
  get account_id
  get limit num
  get max_items num
  get offset num
dataSource cloudflare_zero_trust_resource_library_category DataCloudflareZeroTrustResourceLibraryCategory zero_trust
  reference account_id CloudflareAccount id required
  scalar id num required
  get name
  get id
  get created_at
  get description
  get account_id
resource cloudflare_zero_trust_risk_behavior CloudflareZeroTrustRiskBehavior zero_trust
  reference account_id CloudflareAccount id required
  helper behaviors ZeroTrustRiskBehaviorBehaviors required keyed
  get account_id
dataSource cloudflare_zero_trust_risk_behavior DataCloudflareZeroTrustRiskBehavior zero_trust
  reference account_id CloudflareAccount id required
  get account_id
resource cloudflare_zero_trust_risk_scoring_integration CloudflareZeroTrustRiskScoringIntegration zero_trust
  reference account_id CloudflareAccount id required
  scalar active bool
  enumValue integration_type ZeroTrustRiskScoringIntegrationType required
  scalar reference_id String
  scalar tenant_url String required
  get id
  get account_tag
  get created_at
  get well_known_url
  get account_id
  get active bool
  get integration_type
  get reference_id
  get tenant_url
dataSource cloudflare_zero_trust_risk_scoring_integration DataCloudflareZeroTrustRiskScoringIntegration zero_trust
  reference account_id CloudflareAccount id
  scalar integration_id String required
  get id
  get account_tag
  get active bool
  get created_at
  get integration_type
  get reference_id
  get tenant_url
  get well_known_url
  get account_id
  get integration_id
dataSource cloudflare_zero_trust_risk_scoring_integrations DataCloudflareZeroTrustRiskScoringIntegrations zero_trust
  reference account_id CloudflareAccount id
  scalar max_items num
  get account_id
  get max_items num
resource cloudflare_zero_trust_tunnel_cloudflared CloudflareZeroTrustTunnelCloudflared zero_trust
  reference account_id CloudflareAccount id required
  enumValue config_src ZeroTrustTunnelCloudflaredConfigSrc
  scalar name String required
  scalar tunnel_secret String
  get name
  get id
  get account_tag
  get conns_active_at
  get conns_inactive_at
  get created_at
  get deleted_at
  get metadata
  get remote_config bool
  get status
  get tun_type
  get account_id
  get config_src
  get tunnel_secret
  sensitive tunnel_secret
dataSource cloudflare_zero_trust_tunnel_cloudflared DataCloudflareZeroTrustTunnelCloudflared zero_trust
  reference account_id CloudflareAccount id
  sealed =lookup required merged
    tunnel_id DataZeroTrustTunnelCloudflaredLookupTunnelId
    filter DataZeroTrustTunnelCloudflaredLookupFilter
  get name
  get id
  get account_tag
  get config_src
  get conns_active_at
  get conns_inactive_at
  get created_at
  get deleted_at
  get metadata
  get remote_config bool
  get status
  get tun_type
  get account_id
  get tunnel_id
resource cloudflare_zero_trust_tunnel_cloudflared_config CloudflareZeroTrustTunnelCloudflaredConfig zero_trust
  reference account_id CloudflareAccount id required
  enumValue source ZeroTrustTunnelCloudflaredConfigSource
  reference tunnel_id CloudflareZeroTrustTunnelCloudflared id required
  helper config ZeroTrustTunnelCloudflaredConfig
  get id
  get created_at
  get version num
  get account_id
  get source
  get tunnel_id
dataSource cloudflare_zero_trust_tunnel_cloudflared_config DataCloudflareZeroTrustTunnelCloudflaredConfig zero_trust
  reference account_id CloudflareAccount id required
  reference tunnel_id CloudflareZeroTrustTunnelCloudflared id required
  get created_at
  get source
  get version num
  get account_id
  get tunnel_id
resource cloudflare_zero_trust_tunnel_cloudflared_route CloudflareZeroTrustTunnelCloudflaredRoute zero_trust
  reference account_id CloudflareAccount id required
  scalar comment String
  scalar network String required
  reference tunnel_id CloudflareZeroTrustTunnelCloudflared id required
  reference virtual_network_id CloudflareZeroTrustTunnelCloudflaredVirtualNetwork id
  get id
  get created_at
  get deleted_at
  get account_id
  get comment
  get network
  get tunnel_id
  get virtual_network_id
dataSource cloudflare_zero_trust_tunnel_cloudflared_route DataCloudflareZeroTrustTunnelCloudflaredRoute zero_trust
  reference account_id CloudflareAccount id
  sealed =lookup required merged
    route_id DataZeroTrustTunnelCloudflaredRouteLookupRouteId
    filter DataZeroTrustTunnelCloudflaredRouteLookupFilter
  get id
  get comment
  get created_at
  get deleted_at
  get network
  get tunnel_id
  get virtual_network_id
  get account_id
  get route_id
dataSource cloudflare_zero_trust_tunnel_cloudflared_routes DataCloudflareZeroTrustTunnelCloudflaredRoutes zero_trust
  reference account_id CloudflareAccount id
  scalar comment String
  scalar existed_at String
  scalar is_deleted bool
  scalar max_items num
  scalar network_subset String
  scalar network_superset String
  scalar route_id String
  enumValue tun_types DataZeroTrustTunnelCloudflaredRoutesTunTypes repeated bare
  scalar tunnel_id String
  reference virtual_network_id CloudflareZeroTrustTunnelCloudflaredVirtualNetwork id
  get account_id
  get comment
  get existed_at
  get is_deleted bool
  get max_items num
  get network_subset
  get network_superset
  get route_id
  get tun_types List<String>
  get tunnel_id
  get virtual_network_id
dataSource cloudflare_zero_trust_tunnel_cloudflared_token DataCloudflareZeroTrustTunnelCloudflaredToken zero_trust
  reference account_id CloudflareAccount id required
  reference tunnel_id CloudflareZeroTrustTunnelCloudflared id required
  get token
  get account_id
  get tunnel_id
  sensitive token
resource cloudflare_zero_trust_tunnel_cloudflared_virtual_network CloudflareZeroTrustTunnelCloudflaredVirtualNetwork zero_trust
  reference account_id CloudflareAccount id required
  scalar comment String
  scalar is_default bool
  scalar is_default_network bool
  scalar name String required
  get name
  get id
  get created_at
  get deleted_at
  get account_id
  get comment
  get is_default bool
  get is_default_network bool
dataSource cloudflare_zero_trust_tunnel_cloudflared_virtual_network DataCloudflareZeroTrustTunnelCloudflaredVirtualNetwork zero_trust
  reference account_id CloudflareAccount id
  sealed =lookup required merged
    virtual_network_id DataZeroTrustTunnelCloudflaredVirtualNetworkLookupVirtualNetworkId
    filter DataZeroTrustTunnelCloudflaredVirtualNetworkLookupFilter
  get name
  get id
  get comment
  get created_at
  get deleted_at
  get is_default_network bool
  get account_id
  get virtual_network_id
dataSource cloudflare_zero_trust_tunnel_cloudflared_virtual_networks DataCloudflareZeroTrustTunnelCloudflaredVirtualNetworks zero_trust
  reference account_id CloudflareAccount id
  scalar id String
  scalar is_default bool
  scalar is_default_network bool
  scalar is_deleted bool
  scalar max_items num
  scalar name String
  get name
  get id
  get account_id
  get is_default bool
  get is_default_network bool
  get is_deleted bool
  get max_items num
dataSource cloudflare_zero_trust_tunnel_cloudflareds DataCloudflareZeroTrustTunnelCloudflareds zero_trust
  reference account_id CloudflareAccount id
  scalar exclude_prefix String
  scalar existed_at String
  scalar include_prefix String
  scalar is_deleted bool
  scalar max_items num
  scalar name String
  enumValue status DataZeroTrustTunnelCloudflaredsStatus
  scalar uuid String
  scalar was_active_at String
  scalar was_inactive_at String
  get name
  get account_id
  get exclude_prefix
  get existed_at
  get include_prefix
  get is_deleted bool
  get max_items num
  get status
  get uuid
  get was_active_at
  get was_inactive_at
resource cloudflare_zero_trust_tunnel_warp_connector CloudflareZeroTrustTunnelWarpConnector zero_trust
  reference account_id CloudflareAccount id required
  scalar ha bool
  scalar name String required
  scalar tunnel_secret String
  get name
  get id
  get account_tag
  get conns_active_at
  get conns_inactive_at
  get created_at
  get deleted_at
  get metadata
  get status
  get tun_type
  get account_id
  get ha bool
  get tunnel_secret
  sensitive tunnel_secret
dataSource cloudflare_zero_trust_tunnel_warp_connector DataCloudflareZeroTrustTunnelWarpConnector zero_trust
  reference account_id CloudflareAccount id
  sealed =lookup required merged
    tunnel_id DataZeroTrustTunnelWarpConnectorLookupTunnelId
    filter DataZeroTrustTunnelWarpConnectorLookupFilter
  get name
  get id
  get account_tag
  get conns_active_at
  get conns_inactive_at
  get created_at
  get deleted_at
  get metadata
  get status
  get tun_type
  get account_id
  get tunnel_id
resource cloudflare_zero_trust_tunnel_warp_connector_config CloudflareZeroTrustTunnelWarpConnectorConfig zero_trust
  reference account_id CloudflareAccount id required
  enumValue ha_mode ZeroTrustTunnelWarpConnectorConfigHaMode required
  scalar tunnel_id String required
  helper config ZeroTrustTunnelWarpConnectorConfig
  get id
  get configuration_version num
  get created_at
  get updated_at
  get account_id
  get ha_mode
  get tunnel_id
dataSource cloudflare_zero_trust_tunnel_warp_connector_config DataCloudflareZeroTrustTunnelWarpConnectorConfig zero_trust
  reference account_id CloudflareAccount id required
  scalar tunnel_id String required
  get configuration_version num
  get created_at
  get ha_mode
  get updated_at
  get account_id
  get tunnel_id
dataSource cloudflare_zero_trust_tunnel_warp_connector_token DataCloudflareZeroTrustTunnelWarpConnectorToken zero_trust
  reference account_id CloudflareAccount id required
  reference tunnel_id CloudflareZeroTrustTunnelWarpConnector id required
  get token
  get account_id
  get tunnel_id
  sensitive token
dataSource cloudflare_zero_trust_tunnel_warp_connectors DataCloudflareZeroTrustTunnelWarpConnectors zero_trust
  reference account_id CloudflareAccount id
  scalar exclude_prefix String
  scalar existed_at String
  scalar include_prefix String
  scalar is_deleted bool
  scalar max_items num
  scalar name String
  enumValue status DataZeroTrustTunnelWarpConnectorsStatus
  scalar uuid String
  scalar was_active_at String
  scalar was_inactive_at String
  get name
  get account_id
  get exclude_prefix
  get existed_at
  get include_prefix
  get is_deleted bool
  get max_items num
  get status
  get uuid
  get was_active_at
  get was_inactive_at
resource cloudflare_zone CloudflareZone zone
  scalar name String required
  helper account ZoneAccount required
  enumValue type ZoneType
  scalar paused bool
  scalar vanity_name_servers List<String>
  get name
  get id
  get activated_on
  get cname_suffix
  get created_on
  get development_mode num
  get modified_on
  get name_servers List<String>
  get original_dnshost
  get original_name_servers List<String>
  get original_registrar
  get permissions List<String>
  get status
  get verification_key
  get paused bool
  get type
  get vanity_name_servers List<String>
dataSource cloudflare_zone DataCloudflareZone zone
  sealed =lookup required merged
    zone_id DataZoneLookupZoneId
    filter DataZoneLookupFilter
  get name
  get id
  get activated_on
  get cname_suffix
  get created_on
  get development_mode num
  get modified_on
  get name_servers List<String>
  get original_dnshost
  get original_name_servers List<String>
  get original_registrar
  get paused bool
  get permissions List<String>
  get status
  get type
  get vanity_name_servers List<String>
  get verification_key
  get zone_id
resource cloudflare_zone_auto_origin_tls_kex CloudflareZoneAutoOriginTlsKex zone
  scalar enabled bool required
  reference zone_id CloudflareZone id required
  get id
  get modified_on
  get enabled bool
  get zone_id
dataSource cloudflare_zone_auto_origin_tls_kex DataCloudflareZoneAutoOriginTlsKex zone
  reference zone_id CloudflareZone id required
  get id
  get enabled bool
  get modified_on
  get zone_id
resource cloudflare_zone_cache_reserve CloudflareZoneCacheReserve zone
  enumValue value ZoneCacheReserveValue
  reference zone_id CloudflareZone id required
  get id
  get editable bool
  get modified_on
  get value
  get zone_id
dataSource cloudflare_zone_cache_reserve DataCloudflareZoneCacheReserve zone
  reference zone_id CloudflareZone id
  get id
  get editable bool
  get modified_on
  get value
  get zone_id
resource cloudflare_zone_cache_variants CloudflareZoneCacheVariants zone
  reference zone_id CloudflareZone id required
  helper value ZoneCacheVariantsValue required
  get id
  get editable bool
  get modified_on
  get zone_id
dataSource cloudflare_zone_cache_variants DataCloudflareZoneCacheVariants zone
  reference zone_id CloudflareZone id
  get id
  get editable bool
  get modified_on
  get zone_id
resource cloudflare_zone_dns_settings CloudflareZoneDnsSettings zone
  scalar flatten_all_cnames bool
  scalar multi_provider bool
  scalar ns_ttl num
  scalar secondary_overrides bool
  reference zone_id CloudflareZone id required
  enumValue zone_mode ZoneDnsSettingsZoneMode
  helper internal_dns ZoneDnsSettingsInternalDns
  helper nameservers ZoneDnsSettingsNameservers
  helper soa ZoneDnsSettingsSoa
  get flatten_all_cnames bool
  get multi_provider bool
  get ns_ttl num
  get secondary_overrides bool
  get zone_id
  get zone_mode
dataSource cloudflare_zone_dns_settings DataCloudflareZoneDnsSettings zone
  reference zone_id CloudflareZone id
  get flatten_all_cnames bool
  get multi_provider bool
  get ns_ttl num
  get secondary_overrides bool
  get zone_mode
  get zone_id
resource cloudflare_zone_dnssec CloudflareZoneDnssec zone
  scalar dnssec_multi_signer bool
  scalar dnssec_presigned bool
  scalar dnssec_use_nsec3 bool
  enumValue status ZoneDnssecStatus
  reference zone_id CloudflareZone id required
  get id
  get algorithm
  get digest
  get digest_algorithm
  get digest_type
  get ds
  get flags num
  get key_tag num
  get key_type
  get modified_on
  get public_key
  get dnssec_multi_signer bool
  get dnssec_presigned bool
  get dnssec_use_nsec3 bool
  get status
  get zone_id
dataSource cloudflare_zone_dnssec DataCloudflareZoneDnssec zone
  reference zone_id CloudflareZone id
  get id
  get algorithm
  get digest
  get digest_algorithm
  get digest_type
  get dnssec_multi_signer bool
  get dnssec_presigned bool
  get dnssec_use_nsec3 bool
  get ds
  get flags num
  get key_tag num
  get key_type
  get modified_on
  get public_key
  get status
  get zone_id
resource cloudflare_zone_hold CloudflareZoneHold zone
  scalar hold_after String
  scalar include_subdomains bool
  reference zone_id CloudflareZone id required
  get id
  get hold bool
  get hold_after
  get include_subdomains bool
  get zone_id
dataSource cloudflare_zone_hold DataCloudflareZoneHold zone
  reference zone_id CloudflareZone id
  get id
  get hold bool
  get hold_after
  get include_subdomains bool
  get zone_id
resource cloudflare_zone_lockdown CloudflareZoneLockdown zone
  scalar description String
  scalar paused bool
  scalar priority num
  scalar urls List<String> required
  reference zone_id CloudflareZone id required
  helper configurations ZoneLockdownConfigurations required repeated
  get id
  get created_on
  get modified_on
  get description
  get paused bool
  get priority num
  get urls List<String>
  get zone_id
dataSource cloudflare_zone_lockdown DataCloudflareZoneLockdown zone
  sealed =lookup required merged
    lock_downs_id DataZoneLockdownLookupLockDownsId
    filter DataZoneLockdownLookupFilter
  reference zone_id CloudflareZone id
  get id
  get created_on
  get description
  get modified_on
  get paused bool
  get urls List<String>
  get lock_downs_id
  get zone_id
dataSource cloudflare_zone_lockdowns DataCloudflareZoneLockdowns zone
  scalar created_on String
  scalar description String
  scalar description_search String
  scalar ip String
  scalar ip_range_search String
  scalar ip_search String
  scalar max_items num
  scalar modified_on String
  scalar priority num
  scalar uri_search String
  reference zone_id CloudflareZone id
  get created_on
  get description
  get description_search
  get ip
  get ip_range_search
  get ip_search
  get max_items num
  get modified_on
  get priority num
  get uri_search
  get zone_id
resource cloudflare_zone_setting CloudflareZoneSetting zone
  scalar enabled bool
  scalar setting_id String required
  scalar value Object required
  reference zone_id CloudflareZone id required
  get id
  get editable bool
  get modified_on
  get time_remaining num
  get enabled bool
  get setting_id
  get value Object?
  get zone_id
dataSource cloudflare_zone_setting DataCloudflareZoneSetting zone
  scalar setting_id String required
  reference zone_id CloudflareZone id
  get id
  get editable bool
  get enabled bool
  get modified_on
  get time_remaining num
  get value Object?
  get setting_id
  get zone_id
resource cloudflare_zone_subscription CloudflareZoneSubscription zone
  enumValue frequency ZoneSubscriptionFrequency
  reference zone_id CloudflareZone id required
  helper rate_plan ZoneSubscriptionRatePlan
  get id
  get currency
  get current_period_end
  get current_period_start
  get price num
  get state
  get frequency
  get zone_id
dataSource cloudflare_zone_subscription DataCloudflareZoneSubscription zone
  reference zone_id CloudflareZone id
  get id
  get currency
  get current_period_end
  get current_period_start
  get frequency
  get price num
  get state
  get zone_id
resource cloudflare_zone_tracing CloudflareZoneTracing zone
  reference zone_id CloudflareZone id required
  scalar enabled bool
  scalar sampling_ratio num
  scalar destinations List<String>
  enumValue propagation_policy ZoneTracingPropagationPolicy
  scalar forward_context bool
  scalar persist bool
  get id
  get destinations List<String>
  get enabled bool
  get forward_context bool
  get persist bool
  get propagation_policy
  get sampling_ratio num
  get zone_id
dataSource cloudflare_zone_tracing DataCloudflareZoneTracing zone
  reference zone_id CloudflareZone id required
  get id
  get destinations List<String>
  get enabled bool
  get forward_context bool
  get persist bool
  get propagation_policy
  get sampling_ratio num
  get zone_id
resource cloudflare_zone_tracing_rules CloudflareZoneTracingRules zone
  reference zone_id CloudflareZone id required
  helper rules ZoneTracingRules required repeated
  get id
  get zone_id
dataSource cloudflare_zone_tracing_rules DataCloudflareZoneTracingRules zone
  reference zone_id CloudflareZone id required
  get id
  get zone_id
dataSource cloudflare_zones DataCloudflareZones data
  enumValue direction DataZonesDirection
  enumValue match DataZonesMatch
  scalar max_items num
  scalar name String
  enumValue order DataZonesOrder
  enumValue status DataZonesStatus
  enumValue type DataZonesType repeated bare
  helper account DataZonesAccount
  get name
  get direction
  get match
  get max_items num
  get order
  get status
  get type List<String>
helper AccessRuleConfiguration
  enumValue target AccessRuleTarget
  scalar value String
helper AccessRuleScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper AccessRuleScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper AccountDnsSettingsInternalDns
  scalar reference_zone_id String
helper AccountDnsSettingsNameservers
  enumValue type AccountDnsSettingsType
helper AccountDnsSettingsSoa
  scalar expire num
  scalar min_ttl num
  scalar mname String
  scalar refresh num
  scalar retry num
  scalar rname String
  scalar ttl num
helper AccountDnsSettingsZoneDefaults
  scalar flatten_all_cnames bool
  scalar multi_provider bool
  scalar ns_ttl num
  scalar secondary_overrides bool
  enumValue zone_mode AccountDnsSettingsZoneMode
  helper internal_dns AccountDnsSettingsInternalDns
  helper nameservers AccountDnsSettingsNameservers
  helper soa AccountDnsSettingsSoa
helper AccountManagedBy
helper AccountMemberAccessPolicies .policies
  helper policies AccountMemberPolicies required repeated positional
helper AccountMemberAccessRoles .roles
  scalar roles List<String> required positional
helper AccountMemberPermissionGroups
  scalar id String required
helper AccountMemberPolicies
  enumValue access AccountMemberPoliciesAccess required
  helper permission_groups AccountMemberPermissionGroups required repeated
  helper resource_groups AccountMemberResourceGroups required repeated
helper AccountMemberResourceGroups
  scalar id String required
helper AccountSettings
  scalar abuse_contact_email String
  scalar enforce_twofactor bool
helper AccountSubscriptionRatePlan
  scalar id String
  scalar scope String
helper AccountTokenCondition
  helper request_ip AccountTokenRequestIp
helper AccountTokenPermissionGroups
  scalar id String required
helper AccountTokenPolicies
  enumValue effect AccountTokenEffect required
  scalar resources String required
  helper permission_groups AccountTokenPermissionGroups required repeated
helper AccountTokenRequestIp
  scalar in=inCase List<String>
  scalar not_in List<String>
helper AccountUnit
  scalar id String
helper AddressMapMemberships
  scalar identifier String
  enumValue kind AddressMapKind
helper AiGatewayDlp
  enumValue action AiGatewayAction
  scalar enabled bool required
  scalar profiles List<String>
  helper policies AiGatewayPolicies repeated
helper AiGatewayDynamicRoutingElements
  scalar id String required
  enumValue type AiGatewayDynamicRoutingType required
  helper outputs AiGatewayDynamicRoutingOutputs required
  helper properties AiGatewayDynamicRoutingProperties
helper AiGatewayDynamicRoutingFallback
  scalar element_id String required
helper AiGatewayDynamicRoutingFalse
  scalar element_id String required
helper AiGatewayDynamicRoutingNext
  scalar element_id String required
helper AiGatewayDynamicRoutingOutputs
  scalar element_id String
  helper fallback AiGatewayDynamicRoutingFallback
  helper false=falseCase AiGatewayDynamicRoutingFalse
  helper next AiGatewayDynamicRoutingNext
  helper success AiGatewayDynamicRoutingOutputsSuccess
  helper true=trueCase AiGatewayDynamicRoutingTrue
helper AiGatewayDynamicRoutingOutputsSuccess
  scalar element_id String required
helper AiGatewayDynamicRoutingProperties
  scalar ai_gateway_dynamic_routing_provider String
  scalar conditions String
  scalar key String
  scalar limit num
  enumValue limit_type AiGatewayDynamicRoutingLimitType
  scalar model String
  scalar retries num
  scalar timeout num
  scalar window num
helper AiGatewayDynamicRoutingTrue
  scalar element_id String required
helper AiGatewayGuardrails
  helper prompt AiGatewayPrompt required
  helper response AiGatewayResponse required
helper AiGatewayMetadata
  enumValue mode AiGatewayMetadataMode required
  scalar values List<String>
helper AiGatewayModel
  enumValue mode AiGatewayProviderMode required
  scalar values List<String> required
helper AiGatewayOtel
  scalar authorization String
  enumValue content_type AiGatewayContentType
  scalar headers Map<String, String> required
  scalar url String required
helper AiGatewayPolicies
  enumValue action AiGatewayPoliciesAction required
  enumValue check AiGatewayCheck required repeated bare
  scalar enabled bool required
  scalar id String required
  scalar profiles List<String> required
helper AiGatewayPrompt
  enumValue p1 AiGatewayP1
  enumValue s1 AiGatewayS1
  enumValue s10 AiGatewayS10
  enumValue s11 AiGatewayS11
  enumValue s12 AiGatewayS12
  enumValue s13 AiGatewayS13
  enumValue s14 AiGatewayS14
  enumValue s2 AiGatewayS2
  enumValue s3 AiGatewayS3
  enumValue s4 AiGatewayS4
  enumValue s5 AiGatewayS5
  enumValue s6 AiGatewayS6
  enumValue s7 AiGatewayS7
  enumValue s8 AiGatewayS8
  enumValue s9 AiGatewayS9
helper AiGatewayProvider
  enumValue mode AiGatewayProviderMode required
  scalar values List<String> required
helper AiGatewayResponse
  enumValue p1 AiGatewayP1
  enumValue s1 AiGatewayS1
  enumValue s10 AiGatewayS10
  enumValue s11 AiGatewayS11
  enumValue s12 AiGatewayS12
  enumValue s13 AiGatewayS13
  enumValue s14 AiGatewayS14
  enumValue s2 AiGatewayS2
  enumValue s3 AiGatewayS3
  enumValue s4 AiGatewayS4
  enumValue s5 AiGatewayS5
  enumValue s6 AiGatewayS6
  enumValue s7 AiGatewayS7
  enumValue s8 AiGatewayS8
  enumValue s9 AiGatewayS9
helper AiGatewayRules
  scalar enabled bool
  scalar id String
  scalar limit num required
  enumValue limit_type AiGatewayLimitType required
  enumValue technique AiGatewayTechnique
  scalar window num required
  helper ai_gateway_provider AiGatewayProvider
  helper metadata AiGatewayMetadata keyed
  helper model AiGatewayModel
helper AiGatewaySpendLimits
  scalar enabled bool
  helper rules AiGatewayRules repeated
helper AiGatewayStripe
  scalar authorization String required
  helper usage_events AiGatewayUsageEvents required repeated
helper AiGatewayUsageEvents
  scalar payload String required
helper AiSearchInstanceBoostBy
  enumValue direction AiSearchInstanceDirection
  scalar field String required
helper AiSearchInstanceChatCompletionsEndpoint
  scalar disabled bool
helper AiSearchInstanceContentSelector
  scalar path String required
  scalar selector String required
helper AiSearchInstanceCreatedFromEmdashPlugin
  enumValue type AiSearchInstanceCreatedFromEmdashPluginType required
  scalar version String required
helper AiSearchInstanceCustomMetadata
  enumValue data_type AiSearchInstanceDataType required
  scalar field_name String required
helper AiSearchInstanceD1
  scalar query String required
  enumValue template AiSearchInstanceTemplate
helper AiSearchInstanceDiscoverOptions
  scalar depth num
  scalar include_external_links bool
  scalar include_subdomains bool
  scalar limit num
  scalar max_age num
  enumValue source AiSearchInstanceDiscoverOptionsSource
helper AiSearchInstanceIndexMethod
  scalar keyword bool
  scalar vector bool
helper AiSearchInstanceIndexingOptions
  scalar file_summary bool
  enumValue keyword_tokenizer AiSearchInstanceKeywordTokenizer
  scalar use_ocr bool
helper AiSearchInstanceMcp
  scalar description String
  scalar disabled bool
helper AiSearchInstanceMetadata
  scalar created_from_aisearch_wizard bool
  scalar worker_domain String
  helper created_from_emdash_plugin AiSearchInstanceCreatedFromEmdashPlugin
helper AiSearchInstanceParseOptions
  enumValue browser_rendering_wait_until AiSearchInstanceBrowserRenderingWaitUntil
  scalar include_headers Map<String, String>
  scalar include_images bool
  scalar specific_sitemaps List<String>
  scalar use_browser_rendering bool
  helper content_selector AiSearchInstanceContentSelector repeated
helper AiSearchInstancePublicEndpointParams
  scalar authorized_hosts List<String>
  scalar custom_domains List<String>
  scalar default_domain_enabled bool
  scalar enabled bool
  helper chat_completions_endpoint AiSearchInstanceChatCompletionsEndpoint
  helper mcp AiSearchInstanceMcp
  helper rate_limit AiSearchInstanceRateLimit
  helper search_endpoint AiSearchInstanceSearchEndpoint
helper AiSearchInstanceRateLimit
  scalar period_ms num
  scalar requests num
  enumValue technique AiSearchInstanceTechnique
helper AiSearchInstanceRetrievalOptions
  enumValue keyword_match_mode AiSearchInstanceKeywordMatchMode
  helper boost_by AiSearchInstanceBoostBy repeated
helper AiSearchInstanceSearchEndpoint
  scalar disabled bool
helper AiSearchInstanceSourceParams
  scalar exclude_items List<String>
  scalar include_items List<String>
  scalar prefix String
  scalar r2_jurisdiction String
  helper d1 AiSearchInstanceD1
  helper web_crawler AiSearchInstanceWebCrawler
helper AiSearchInstanceWebCrawler
  enumValue parse_type AiSearchInstanceParseType
  helper discover_options AiSearchInstanceDiscoverOptions
  helper parse_options AiSearchInstanceParseOptions
helper AiSearchNamespaceChatCompletionsEndpoint
  scalar disabled bool
helper AiSearchNamespaceMcp
  scalar description String
  scalar disabled bool
helper AiSearchNamespacePublicEndpointParams
  scalar authorized_hosts List<String>
  scalar custom_domains List<String>
  scalar default_domain_enabled bool
  scalar enabled bool
  scalar instances_allowed List<String>
  helper chat_completions_endpoint AiSearchNamespaceChatCompletionsEndpoint
  helper mcp AiSearchNamespaceMcp
  helper rate_limit AiSearchNamespaceRateLimit
  helper search_endpoint AiSearchNamespaceSearchEndpoint
helper AiSearchNamespaceRateLimit
  scalar period_ms num
  scalar requests num
  enumValue technique AiSearchNamespaceTechnique
helper AiSearchNamespaceSearchEndpoint
  scalar disabled bool
helper AiSecurityCustomTopics
  scalar label String required
  scalar topic String required
helper ApiShieldAuthIdCharacteristics
  scalar name String required
  enumValue type ApiShieldType required
helper ApiTokenCondition
  helper request_ip ApiTokenRequestIp
helper ApiTokenPermissionGroups
  scalar id String required
helper ApiTokenPolicies
  enumValue effect ApiTokenEffect required
  scalar resources String required
  helper permission_groups ApiTokenPermissionGroups required repeated
helper ApiTokenRequestIp
  scalar in=inCase List<String>
  scalar not_in List<String>
helper AuthenticatedOriginPullsConfig
  reference cert_id CloudflareAuthenticatedOriginPullsHostnameCertificate id
  scalar enabled bool
  scalar hostname String
helper BotManagementAiAgents
  enumValue anthropic_agent BotManagementAnthropicAgent
  enumValue google_agent BotManagementGoogleAgent
  enumValue instinct BotManagementInstinct
  enumValue muse BotManagementMuse
  enumValue openai_agent BotManagementOpenaiAgent
helper CloudConnectorRules
  enumValue cloud_connector_rules_provider CloudConnectorRulesProvider
  scalar description String
  scalar enabled bool
  scalar expression String
  helper parameters CloudConnectorRulesParameters
helper CloudConnectorRulesParameters
  scalar host String
helper ConnectivityDirectoryServiceHost
  scalar hostname String
  scalar ipv4 String
  scalar ipv6 String
  helper network ConnectivityDirectoryServiceNetwork
  helper resolver_network ConnectivityDirectoryServiceResolverNetwork
helper ConnectivityDirectoryServiceNetwork
  scalar tunnel_id String required
helper ConnectivityDirectoryServiceResolverNetwork
  scalar resolver_ips List<String>
  reference tunnel_id CloudflareZeroTrustTunnelCloudflared id required
helper ConnectivityDirectoryServiceTlsSettings
  scalar cert_verification_mode String required
  scalar certificate_authority String
  reference client_certificate CloudflareMtlsCertificate id
helper ContentScanningExpressionBody
  scalar payload String required
helper CustomCsrScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper CustomCsrScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper CustomHostnameCustomCertBundle
  scalar custom_certificate String required
  scalar custom_key String required
helper CustomHostnameSettings
  scalar ciphers List<String>
  enumValue early_hints CustomHostnameEarlyHints
  enumValue http2 CustomHostnameHttp2
  enumValue min_tls_version CustomHostnameMinTlsVersion
  enumValue tls_1_3 CustomHostnameTls13
helper CustomHostnameSsl
  enumValue bundle_method CustomHostnameBundleMethod
  enumValue certificate_authority CustomHostnameCertificateAuthority
  scalar cloudflare_branding bool
  scalar custom_certificate String
  reference custom_csr_id CloudflareCustomCsr id
  scalar custom_key String
  enumValue method CustomHostnameMethod
  enumValue type CustomHostnameType
  scalar wildcard bool
  helper custom_cert_bundle CustomHostnameCustomCertBundle repeated
  helper settings CustomHostnameSettings
helper CustomPageAssetScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper CustomPageAssetScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper CustomPagesScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper CustomPagesScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper CustomSslGeoRestrictions
  enumValue label CustomSslLabel
helper D1DatabaseReadReplication
  enumValue mode D1DatabaseMode required
helper DataAccessRuleConfiguration
  enumValue target DataAccessRuleTarget
  scalar value String
helper DataAccessRuleFilter
  enumValue direction DataAccessRuleDirection
  enumValue match DataAccessRuleMatch
  enumValue mode DataAccessRuleFilterMode
  scalar notes String
  enumValue order DataAccessRuleOrder
  helper configuration DataAccessRuleConfiguration
helper DataAccessRuleLookupFilter .filter
  helper filter DataAccessRuleFilter required positional
helper DataAccessRuleLookupRuleId .ruleId
  scalar rule_id String required positional
helper DataAccessRuleScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper DataAccessRuleScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper DataAccessRulesConfiguration
  enumValue target DataAccessRulesTarget
  scalar value String
helper DataAccessRulesScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper DataAccessRulesScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper DataAccountDnsSettingsInternalViewFilter
  enumValue direction DataAccountDnsSettingsInternalViewDirection
  enumValue match DataAccountDnsSettingsInternalViewMatch
  enumValue order DataAccountDnsSettingsInternalViewOrder
  reference zone_id CloudflareZone id
  reference zone_name CloudflareZone name
  helper name DataAccountDnsSettingsInternalViewFilterName
helper DataAccountDnsSettingsInternalViewFilterName
  scalar contains String
  scalar endswith String
  scalar exact String
  scalar startswith String
helper DataAccountDnsSettingsInternalViewLookupFilter .filter
  helper filter DataAccountDnsSettingsInternalViewFilter required positional
helper DataAccountDnsSettingsInternalViewLookupViewId .viewId
  scalar view_id String required positional
helper DataAccountDnsSettingsInternalViewsName
  scalar contains String
  scalar endswith String
  scalar exact String
  scalar startswith String
helper DataAccountFilter
  enumValue direction DataAccountDirection
  scalar name String
helper DataAccountLookupAccountId .accountId
  scalar account_id String required positional
helper DataAccountLookupFilter .filter
  helper filter DataAccountFilter required positional
helper DataAccountMemberFilter
  enumValue direction DataAccountMemberDirection
  enumValue order DataAccountMemberOrder
  enumValue status DataAccountMemberFilterStatus
helper DataAccountMemberLookupFilter .filter
  helper filter DataAccountMemberFilter required positional
helper DataAccountMemberLookupMemberId .memberId
  scalar member_id String required positional
helper DataAccountSubscriptionScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper DataAccountSubscriptionScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper DataAccountTokenFilter
  enumValue direction DataAccountTokenDirection
  scalar include_expired bool
helper DataAccountTokenLookupFilter .filter
  helper filter DataAccountTokenFilter required positional
helper DataAccountTokenLookupTokenId .tokenId
  scalar token_id String required positional
helper DataAiGatewayFilter
  scalar search String
helper DataAiGatewayLookupFilter .filter
  helper filter DataAiGatewayFilter required positional
helper DataAiGatewayLookupId .id
  scalar id String required positional
helper DataAiSearchInstanceFilter
  scalar hostname String
  enumValue order_by DataAiSearchInstanceOrderBy
  enumValue order_by_direction DataAiSearchInstanceOrderByDirection
  scalar search String
helper DataAiSearchInstanceLookupFilter .filter
  helper filter DataAiSearchInstanceFilter required positional
helper DataAiSearchInstanceLookupId .id
  scalar id String required positional
helper DataAiSearchNamespaceFilter
  scalar search String
helper DataAiSearchNamespaceLookupFilter .filter
  helper filter DataAiSearchNamespaceFilter required positional
helper DataAiSearchNamespaceLookupName .name
  scalar name String required positional
helper DataAiSearchTokenFilter
  scalar search String
helper DataAiSearchTokenLookupFilter .filter
  helper filter DataAiSearchTokenFilter required positional
helper DataAiSearchTokenLookupId .id
  scalar id String required positional
helper DataApiShieldOperationFilter
  enumValue direction DataApiShieldOperationDirection
  scalar endpoint String
  enumValue feature DataApiShieldOperationFilterFeature repeated bare
  scalar host List<String>
  scalar method List<String>
  enumValue order DataApiShieldOperationOrder
helper DataApiShieldOperationLookupFilter .filter
  helper filter DataApiShieldOperationFilter required positional
helper DataApiShieldOperationLookupOperationId .operationId
  scalar operation_id String required positional
helper DataApiTokenFilter
  enumValue direction DataApiTokenDirection
  scalar include_expired bool
helper DataApiTokenLookupFilter .filter
  helper filter DataApiTokenFilter required positional
helper DataApiTokenLookupTokenId .tokenId
  scalar token_id String required positional
helper DataCertificatePackFilter
  enumValue deploy DataCertificatePackDeploy
  enumValue status DataCertificatePackFilterStatus
helper DataCertificatePackLookupCertificatePackId .certificatePackId
  scalar certificate_pack_id String required positional
helper DataCertificatePackLookupFilter .filter
  helper filter DataCertificatePackFilter required positional
helper DataClientCertificateFilter
  scalar limit num
  scalar offset num
  enumValue status DataClientCertificateFilterStatus
helper DataClientCertificateLookupClientCertificateId .clientCertificateId
  scalar client_certificate_id String required positional
helper DataClientCertificateLookupFilter .filter
  helper filter DataClientCertificateFilter required positional
helper DataCloudforceOneRequestFilter
  scalar completed_after String
  scalar completed_before String
  scalar created_after String
  scalar created_before String
  scalar page num required
  scalar per_page num required
  scalar request_type String
  scalar sort_by String
  enumValue sort_order DataCloudforceOneRequestSortOrder
  enumValue status DataCloudforceOneRequestFilterStatus
helper DataCloudforceOneRequestLookupFilter .filter
  helper filter DataCloudforceOneRequestFilter required positional
helper DataCloudforceOneRequestLookupRequestId .requestId
  scalar request_id String required positional
helper DataConnectivityDirectoryServiceFilter
  enumValue type DataConnectivityDirectoryServiceFilterType
helper DataConnectivityDirectoryServiceLookupFilter .filter
  helper filter DataConnectivityDirectoryServiceFilter required positional
helper DataConnectivityDirectoryServiceLookupServiceId .serviceId
  scalar service_id String required positional
helper DataCustomCsrFilter
helper DataCustomCsrLookupCustomCsrId .customCsrId
  scalar custom_csr_id String required positional
helper DataCustomCsrLookupFilter .filter
  helper filter DataCustomCsrFilter positional
helper DataCustomCsrScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper DataCustomCsrScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper DataCustomCsrsScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper DataCustomCsrsScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper DataCustomHostnameFilter
  enumValue certificate_authority DataCustomHostnameCertificateAuthority
  scalar custom_origin_server String
  enumValue direction DataCustomHostnameDirection
  enumValue hostname_status DataCustomHostnameFilterHostnameStatus
  scalar id String
  enumValue order DataCustomHostnameOrder
  scalar ssl num
  enumValue ssl_status DataCustomHostnameSslStatus
  scalar wildcard bool
  helper hostname DataCustomHostnameFilterHostname
helper DataCustomHostnameFilterHostname
  scalar contain String
  scalar exact String
  scalar starts_with String
helper DataCustomHostnameLookupCustomHostnameId .customHostnameId
  scalar custom_hostname_id String required positional
helper DataCustomHostnameLookupFilter .filter
  helper filter DataCustomHostnameFilter required positional
helper DataCustomHostnamesHostname
  scalar contain String
  scalar exact String
  scalar starts_with String
helper DataCustomOriginTrustStoreFilter
  scalar limit num
  scalar offset num
helper DataCustomOriginTrustStoreLookupCustomOriginTrustStoreId .customOriginTrustStoreId
  scalar custom_origin_trust_store_id String required positional
helper DataCustomOriginTrustStoreLookupFilter .filter
  helper filter DataCustomOriginTrustStoreFilter required positional
helper DataCustomPageAssetScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper DataCustomPageAssetScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper DataCustomPageAssetsScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper DataCustomPageAssetsScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper DataCustomPagesListScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper DataCustomPagesListScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper DataCustomPagesScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper DataCustomPagesScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper DataCustomSslFilter
  enumValue match DataCustomSslMatch
  enumValue status DataCustomSslFilterStatus
helper DataCustomSslLookupCustomCertificateId .customCertificateId
  scalar custom_certificate_id String required positional
helper DataCustomSslLookupFilter .filter
  helper filter DataCustomSslFilter required positional
helper DataD1DatabaseFilter
  enumValue fields DataD1DatabaseFilterFields repeated bare
  scalar name String
helper DataD1DatabaseLookupDatabaseId .databaseId
  scalar database_id String required positional
helper DataD1DatabaseLookupFilter .filter
  helper filter DataD1DatabaseFilter required positional
helper DataDnsRecordFilter
  scalar cursor String
  enumValue direction DataDnsRecordDirection
  enumValue match DataDnsRecordMatch
  enumValue order DataDnsRecordOrder
  scalar prev_cursor String
  scalar proxied bool
  scalar search String
  scalar shadowed_by_name String
  scalar shadowing_name String
  enumValue tag_match DataDnsRecordTagMatch
  enumValue type DataDnsRecordFilterType
  helper comment DataDnsRecordFilterComment
  helper content DataDnsRecordFilterContent
  helper name DataDnsRecordFilterName
  helper tag DataDnsRecordTag
helper DataDnsRecordFilterComment
  scalar absent String
  scalar contains String
  scalar endswith String
  scalar exact String
  scalar present String
  scalar startswith String
helper DataDnsRecordFilterContent
  scalar contains String
  scalar endswith String
  scalar exact String
  scalar startswith String
helper DataDnsRecordFilterName
  scalar contains String
  scalar endswith String
  scalar exact String
  scalar startswith String
helper DataDnsRecordLookupDnsRecordId .dnsRecordId
  scalar dns_record_id String required positional
helper DataDnsRecordLookupFilter .filter
  helper filter DataDnsRecordFilter required positional
helper DataDnsRecordTag
  scalar absent String
  scalar contains String
  scalar endswith String
  scalar exact String
  scalar present String
  scalar startswith String
helper DataDnsRecordsComment
  scalar absent String
  scalar contains String
  scalar endswith String
  scalar exact String
  scalar present String
  scalar startswith String
helper DataDnsRecordsContent
  scalar contains String
  scalar endswith String
  scalar exact String
  scalar startswith String
helper DataDnsRecordsName
  scalar contains String
  scalar endswith String
  scalar exact String
  scalar startswith String
helper DataDnsRecordsTag
  scalar absent String
  scalar contains String
  scalar endswith String
  scalar exact String
  scalar present String
  scalar startswith String
helper DataEmailRoutingAddressFilter
  enumValue direction DataEmailRoutingAddressDirection
  scalar verified bool
helper DataEmailRoutingAddressLookupDestinationAddressIdentifier .destinationAddressIdentifier
  scalar destination_address_identifier String required positional
helper DataEmailRoutingAddressLookupFilter .filter
  helper filter DataEmailRoutingAddressFilter required positional
helper DataEmailRoutingRuleFilter
  scalar enabled bool
helper DataEmailRoutingRuleLookupFilter .filter
  helper filter DataEmailRoutingRuleFilter required positional
helper DataEmailRoutingRuleLookupRuleIdentifier .ruleIdentifier
  scalar rule_identifier String required positional
helper DataEmailSecurityAllowPolicyFilter
  enumValue direction DataEmailSecurityAllowPolicyDirection
  scalar expired bool
  scalar is_acceptable_sender bool
  scalar is_exempt_recipient bool
  scalar is_trusted_sender bool
  enumValue order DataEmailSecurityAllowPolicyOrder
  scalar pattern String
  enumValue pattern_type DataEmailSecurityAllowPolicyFilterPatternType
  scalar search String
  scalar verify_sender bool
helper DataEmailSecurityAllowPolicyLookupFilter .filter
  helper filter DataEmailSecurityAllowPolicyFilter required positional
helper DataEmailSecurityAllowPolicyLookupPolicyId .policyId
  scalar policy_id String required positional
helper DataEmailSecurityBlockSenderFilter
  enumValue direction DataEmailSecurityBlockSenderDirection
  scalar expired bool
  enumValue order DataEmailSecurityBlockSenderOrder
  scalar pattern String
  enumValue pattern_type DataEmailSecurityBlockSenderFilterPatternType
  scalar search String
helper DataEmailSecurityBlockSenderLookupFilter .filter
  helper filter DataEmailSecurityBlockSenderFilter required positional
helper DataEmailSecurityBlockSenderLookupPatternId .patternId
  scalar pattern_id String required positional
helper DataEmailSecurityDomainFilter
  enumValue active_delivery_mode DataEmailSecurityDomainActiveDeliveryMode
  enumValue allowed_delivery_mode DataEmailSecurityDomainAllowedDeliveryMode
  enumValue direction DataEmailSecurityDomainDirection
  scalar domain List<String>
  scalar integration_id String
  enumValue order DataEmailSecurityDomainOrder
  scalar search String
  enumValue status DataEmailSecurityDomainFilterStatus
helper DataEmailSecurityDomainLookupDomainId .domainId
  scalar domain_id String required positional
helper DataEmailSecurityDomainLookupFilter .filter
  helper filter DataEmailSecurityDomainFilter required positional
helper DataEmailSecurityImpersonationRegistryFilter
  enumValue direction DataEmailSecurityImpersonationRegistryDirection
  enumValue order DataEmailSecurityImpersonationRegistryOrder
  enumValue provenance DataEmailSecurityImpersonationRegistryFilterProvenance
  scalar search String
helper DataEmailSecurityImpersonationRegistryLookupFilter .filter
  helper filter DataEmailSecurityImpersonationRegistryFilter required positional
helper DataEmailSecurityImpersonationRegistryLookupImpersonationRegistryId .impersonationRegistryId
  scalar impersonation_registry_id String required positional
helper DataEmailSecurityTrustedDomainsFilter
  enumValue direction DataEmailSecurityTrustedDomainsDirection
  scalar is_recent bool
  scalar is_similarity bool
  enumValue order DataEmailSecurityTrustedDomainsOrder
  scalar pattern String
  scalar search String
helper DataEmailSecurityTrustedDomainsLookupFilter .filter
  helper filter DataEmailSecurityTrustedDomainsFilter required positional
helper DataEmailSecurityTrustedDomainsLookupTrustedDomainId .trustedDomainId
  scalar trusted_domain_id String required positional
helper DataFilter
  scalar description String
  scalar expression String
  scalar id String
  scalar paused bool
  scalar ref String
helper DataFilterLookupFilter .filter
  helper filter DataFilter required positional
helper DataFilterLookupFilterId .filterId
  scalar filter_id String required positional
helper DataFlagshipFlagFilter
  scalar limit num
helper DataFlagshipFlagLookupFilter .filter
  helper filter DataFlagshipFlagFilter required positional
helper DataFlagshipFlagLookupFlagKey .flagKey
  scalar flag_key String required positional
helper DataLoadBalancerPoolFilter
  reference monitor CloudflareLoadBalancerMonitor id
helper DataLoadBalancerPoolLookupFilter .filter
  helper filter DataLoadBalancerPoolFilter required positional
helper DataLoadBalancerPoolLookupPoolId .poolId
  scalar pool_id String required positional
helper DataLogExplorerDatasetsScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper DataLogExplorerDatasetsScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper DataLogpushDatasetFieldScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper DataLogpushDatasetFieldScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper DataLogpushDatasetJobScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper DataLogpushDatasetJobScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper DataLogpushJobScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper DataLogpushJobScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper DataLogpushJobsScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper DataLogpushJobsScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper DataMagicTransitConnectorFilter
  enumValue device_type DataMagicTransitConnectorDeviceType
helper DataMagicTransitConnectorLookupConnectorId .connectorId
  scalar connector_id String required positional
helper DataMagicTransitConnectorLookupFilter .filter
  helper filter DataMagicTransitConnectorFilter required positional
helper DataMagicTransitSiteFilter
  scalar connectorid String
helper DataMagicTransitSiteLookupFilter .filter
  helper filter DataMagicTransitSiteFilter required positional
helper DataMagicTransitSiteLookupSiteId .siteId
  scalar site_id String required positional
helper DataMoqRelayFilter
  scalar asc bool
  scalar created_after String
  scalar created_before String
  scalar per_page num
helper DataMoqRelayLookupFilter .filter
  helper filter DataMoqRelayFilter required positional
helper DataMoqRelayLookupRelayId .relayId
  scalar relay_id String required positional
helper DataOrganizationContaining
  scalar account String
  scalar organization String
  scalar user String
helper DataOrganizationFilter
  enumValue direction DataOrganizationDirection
  scalar id List<String>
  enumValue order_by DataOrganizationOrderBy
  scalar page_size num
  scalar page_token String
  helper containing DataOrganizationContaining
  helper member DataOrganizationMember
  helper name DataOrganizationFilterName
  helper parent DataOrganizationParent
helper DataOrganizationFilterName
  scalar contains String
  scalar ends_with String
  scalar starts_with String
helper DataOrganizationLookupFilter .filter
  helper filter DataOrganizationFilter required positional
helper DataOrganizationLookupOrganizationId .organizationId
  scalar organization_id String required positional
helper DataOrganizationMember
  scalar email String
helper DataOrganizationParent
  scalar id String
helper DataOrganizationsContaining
  scalar account String
  scalar organization String
  scalar user String
helper DataOrganizationsMember
  scalar email String
helper DataOrganizationsName
  scalar contains String
  scalar ends_with String
  scalar starts_with String
helper DataOrganizationsParent
  scalar id String
helper DataOriginCaCertificateFilter
  reference zone_id CloudflareZone id required
helper DataOriginCaCertificateLookupCertificateId .certificateId
  scalar certificate_id String required positional
helper DataOriginCaCertificateLookupFilter .filter
  helper filter DataOriginCaCertificateFilter required positional
helper DataPipelineSinkFilter
  enumValue direction DataPipelineSinkDirection
  scalar name String
  enumValue order_by DataPipelineSinkOrderBy
  reference pipeline_id CloudflarePipeline id
helper DataPipelineSinkLookupFilter .filter
  helper filter DataPipelineSinkFilter required positional
helper DataPipelineSinkLookupSinkId .sinkId
  scalar sink_id String required positional
helper DataPipelineStreamFilter
  enumValue direction DataPipelineStreamDirection
  scalar name String
  enumValue order_by DataPipelineStreamOrderBy
  reference pipeline_id CloudflarePipeline id
helper DataPipelineStreamLookupFilter .filter
  helper filter DataPipelineStreamFilter required positional
helper DataPipelineStreamLookupStreamId .streamId
  scalar stream_id String required positional
helper DataRulesetLookupId .id
  scalar id String required positional
helper DataRulesetLookupRulesetId .rulesetId
  scalar ruleset_id String required positional
helper DataRulesetScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper DataRulesetScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper DataRulesetsScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper DataRulesetsScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper DataSchemaValidationSchemasFilter
  scalar validation_enabled bool
helper DataSchemaValidationSchemasLookupFilter .filter
  helper filter DataSchemaValidationSchemasFilter required positional
helper DataSchemaValidationSchemasLookupSchemaId .schemaId
  scalar schema_id String required positional
helper DataSecretsStoreFilter
  enumValue direction DataSecretsStoreDirection
  enumValue order DataSecretsStoreOrder
helper DataSecretsStoreLookupFilter .filter
  helper filter DataSecretsStoreFilter required positional
helper DataSecretsStoreLookupStoreId .storeId
  scalar store_id String required positional
helper DataSecretsStoreSecretFilter
  enumValue direction DataSecretsStoreSecretDirection
  enumValue order DataSecretsStoreSecretOrder
  enumValue scopes DataSecretsStoreSecretFilterScopes repeated bare
  scalar search String
helper DataSecretsStoreSecretLookupFilter .filter
  helper filter DataSecretsStoreSecretFilter required positional
helper DataSecretsStoreSecretLookupSecretId .secretId
  scalar secret_id String required positional
helper DataShareFilter
  enumValue direction DataShareDirection
  enumValue include_tags_from DataShareFilterIncludeTagsFrom
  enumValue kind DataShareFilterKind
  enumValue order DataShareOrder
  enumValue resource_types DataShareResourceTypes repeated bare
  enumValue status DataShareFilterStatus
  scalar tag List<String>
  enumValue target_type DataShareFilterTargetType
helper DataShareLookupFilter .filter
  helper filter DataShareFilter required positional
helper DataShareLookupShareId .shareId
  scalar share_id String required positional
helper DataShareResourceFilter
  enumValue resource_type DataShareResourceFilterResourceType
  enumValue status DataShareResourceFilterStatus
helper DataShareResourceLookupFilter .filter
  helper filter DataShareResourceFilter required positional
helper DataShareResourceLookupShareResourceId .shareResourceId
  scalar share_resource_id String required positional
helper DataSpectrumApplicationFilter
  enumValue direction DataSpectrumApplicationDirection
  enumValue order DataSpectrumApplicationOrder
helper DataSpectrumApplicationLookupAppId .appId
  scalar app_id String required positional
helper DataSpectrumApplicationLookupFilter .filter
  helper filter DataSpectrumApplicationFilter required positional
helper DataTokenValidationRulesFilter
  enumValue action DataTokenValidationRulesFilterAction
  scalar enabled bool
  scalar host String
  scalar hostname String
  scalar id String
  scalar token_configuration List<String>
helper DataTokenValidationRulesLookupFilter .filter
  helper filter DataTokenValidationRulesFilter required positional
helper DataTokenValidationRulesLookupRuleId .ruleId
  scalar rule_id String required positional
helper DataTurnstileWidgetFilter
  enumValue direction DataTurnstileWidgetDirection
  scalar filter String
  enumValue order DataTurnstileWidgetOrder
helper DataTurnstileWidgetLookupFilter .filter
  helper filter DataTurnstileWidgetFilter required positional
helper DataTurnstileWidgetLookupSitekey .sitekey
  scalar sitekey String required positional
helper DataUserAgentBlockingRuleFilter
  scalar description String
  scalar paused bool
  scalar user_agent String
helper DataUserAgentBlockingRuleLookupFilter .filter
  helper filter DataUserAgentBlockingRuleFilter required positional
helper DataUserAgentBlockingRuleLookupUaRuleId .uaRuleId
  scalar ua_rule_id String required positional
helper DataUserGroupFilter
  enumValue direction DataUserGroupDirection
  scalar fuzzy_name String
  scalar id String
  scalar name String
helper DataUserGroupLookupFilter .filter
  helper filter DataUserGroupFilter required positional
helper DataUserGroupLookupUserGroupId .userGroupId
  scalar user_group_id String required positional
helper DataWafPayloadLoggingKeyScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper DataWafPayloadLoggingKeyScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper DataWaitingRoomsScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper DataWaitingRoomsScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper DataWebAnalyticsSiteFilter
  enumValue order_by DataWebAnalyticsSiteOrderBy
helper DataWebAnalyticsSiteLookupFilter .filter
  helper filter DataWebAnalyticsSiteFilter required positional
helper DataWebAnalyticsSiteLookupSiteId .siteId
  scalar site_id String required positional
helper DataWorkerFilter
  enumValue order DataWorkerOrder
  enumValue order_by DataWorkerOrderBy
helper DataWorkerLookupFilter .filter
  helper filter DataWorkerFilter required positional
helper DataWorkerLookupWorkerId .workerId
  scalar worker_id String required positional
helper DataWorkersCustomDomainFilter
  scalar enabled bool
  scalar environment String
  scalar hostname String
  scalar previews_enabled bool
  scalar service String
  reference zone_id CloudflareZone id
  reference zone_name CloudflareZone name
helper DataWorkersCustomDomainLookupDomainId .domainId
  scalar domain_id String required positional
helper DataWorkersCustomDomainLookupFilter .filter
  helper filter DataWorkersCustomDomainFilter required positional
helper DataWorkersKvNamespaceFilter
  enumValue direction DataWorkersKvNamespaceDirection
  enumValue order DataWorkersKvNamespaceOrder
helper DataWorkersKvNamespaceLookupFilter .filter
  helper filter DataWorkersKvNamespaceFilter required positional
helper DataWorkersKvNamespaceLookupNamespaceId .namespaceId
  scalar namespace_id String required positional
helper DataWorkersScriptFilter
  scalar tags String
helper DataWorkersScriptLookupFilter .filter
  helper filter DataWorkersScriptFilter required positional
helper DataWorkersScriptLookupScriptName .scriptName
  scalar script_name String required positional
helper DataWorkflowFilter
  scalar search String
helper DataWorkflowLookupFilter .filter
  helper filter DataWorkflowFilter required positional
helper DataWorkflowLookupWorkflowName .workflowName
  scalar workflow_name String required positional
helper DataZeroTrustAccessAiControlsMcpPortalFilter
  scalar search String
helper DataZeroTrustAccessAiControlsMcpPortalLookupFilter .filter
  helper filter DataZeroTrustAccessAiControlsMcpPortalFilter required positional
helper DataZeroTrustAccessAiControlsMcpPortalLookupId .id
  scalar id String required positional
helper DataZeroTrustAccessAiControlsMcpServerFilter
  scalar search String
helper DataZeroTrustAccessAiControlsMcpServerLookupFilter .filter
  helper filter DataZeroTrustAccessAiControlsMcpServerFilter required positional
helper DataZeroTrustAccessAiControlsMcpServerLookupId .id
  scalar id String required positional
helper DataZeroTrustAccessApplicationFilter
  scalar aud String
  scalar domain String
  scalar exact bool
  scalar name String
  scalar search String
helper DataZeroTrustAccessApplicationLookupAppId .appId
  scalar app_id String required positional
helper DataZeroTrustAccessApplicationLookupFilter .filter
  helper filter DataZeroTrustAccessApplicationFilter required positional
helper DataZeroTrustAccessApplicationScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper DataZeroTrustAccessApplicationScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper DataZeroTrustAccessApplicationsScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper DataZeroTrustAccessApplicationsScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper DataZeroTrustAccessGroupFilter
  scalar name String
  scalar search String
helper DataZeroTrustAccessGroupLookupFilter .filter
  helper filter DataZeroTrustAccessGroupFilter required positional
helper DataZeroTrustAccessGroupLookupGroupId .groupId
  scalar group_id String required positional
helper DataZeroTrustAccessGroupScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper DataZeroTrustAccessGroupScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper DataZeroTrustAccessGroupsScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper DataZeroTrustAccessGroupsScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper DataZeroTrustAccessIdentityProviderFilter
  scalar scim_enabled String
helper DataZeroTrustAccessIdentityProviderLookupFilter .filter
  helper filter DataZeroTrustAccessIdentityProviderFilter required positional
helper DataZeroTrustAccessIdentityProviderLookupIdentityProviderId .identityProviderId
  scalar identity_provider_id String required positional
helper DataZeroTrustAccessIdentityProviderScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper DataZeroTrustAccessIdentityProviderScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper DataZeroTrustAccessIdentityProvidersScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper DataZeroTrustAccessIdentityProvidersScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper DataZeroTrustAccessInfrastructureTargetFilter
  scalar created_after String
  scalar created_before String
  enumValue direction DataZeroTrustAccessInfrastructureTargetDirection
  scalar hostname String
  scalar hostname_contains String
  scalar ip_like String
  scalar ip_v4 String
  scalar ip_v6 String
  scalar ips List<String>
  scalar ipv4_end String
  scalar ipv4_start String
  scalar ipv6_end String
  scalar ipv6_start String
  scalar modified_after String
  scalar modified_before String
  enumValue order DataZeroTrustAccessInfrastructureTargetOrder
  scalar tag List<String>
  scalar target_ids List<String>
  scalar virtual_network_id String
helper DataZeroTrustAccessInfrastructureTargetLookupFilter .filter
  helper filter DataZeroTrustAccessInfrastructureTargetFilter required positional
helper DataZeroTrustAccessInfrastructureTargetLookupTargetId .targetId
  scalar target_id String required positional
helper DataZeroTrustAccessMtlsCertificateScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper DataZeroTrustAccessMtlsCertificateScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper DataZeroTrustAccessMtlsCertificatesScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper DataZeroTrustAccessMtlsCertificatesScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper DataZeroTrustAccessMtlsHostnameSettingsScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper DataZeroTrustAccessMtlsHostnameSettingsScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper DataZeroTrustAccessServiceTokenFilter
  scalar name String
  scalar search String
helper DataZeroTrustAccessServiceTokenLookupFilter .filter
  helper filter DataZeroTrustAccessServiceTokenFilter required positional
helper DataZeroTrustAccessServiceTokenLookupServiceTokenId .serviceTokenId
  scalar service_token_id String required positional
helper DataZeroTrustAccessServiceTokenScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper DataZeroTrustAccessServiceTokenScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper DataZeroTrustAccessServiceTokensScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper DataZeroTrustAccessServiceTokensScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper DataZeroTrustAccessShortLivedCertificateScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper DataZeroTrustAccessShortLivedCertificateScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper DataZeroTrustAccessShortLivedCertificatesScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper DataZeroTrustAccessShortLivedCertificatesScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper DataZeroTrustCasbFindingTypeFilter
  enumValue direction DataZeroTrustCasbFindingTypeDirection
  scalar max_updated_at String
  scalar min_updated_at String
  enumValue order DataZeroTrustCasbFindingTypeOrder
  enumValue origins DataZeroTrustCasbFindingTypeOrigins repeated bare
  scalar quarantined bool
  scalar search String
  enumValue severities DataZeroTrustCasbFindingTypeSeverities repeated bare
  enumValue types DataZeroTrustCasbFindingTypeTypes repeated bare
  enumValue vendors DataZeroTrustCasbFindingTypeVendors repeated bare
helper DataZeroTrustCasbFindingTypeLookupFilter .filter
  helper filter DataZeroTrustCasbFindingTypeFilter required positional
helper DataZeroTrustCasbFindingTypeLookupFindingTypeId .findingTypeId
  scalar finding_type_id String required positional
helper DataZeroTrustCasbIntegrationFilter
  scalar application String
  enumValue direction DataZeroTrustCasbIntegrationDirection
  scalar dlp_enabled bool
  enumValue order DataZeroTrustCasbIntegrationOrder
  scalar page num
  scalar page_size num
  scalar search String
  enumValue status DataZeroTrustCasbIntegrationFilterStatus
  scalar use_cases String
helper DataZeroTrustCasbIntegrationLookupFilter .filter
  helper filter DataZeroTrustCasbIntegrationFilter required positional
helper DataZeroTrustCasbIntegrationLookupId .id
  scalar id String required positional
helper DataZeroTrustCwsBasicAuthCredentialFilter
  reference deployment_id CloudflareZeroTrustCwsDeployment id
  enumValue direction DataZeroTrustCwsBasicAuthCredentialDirection
  enumValue order DataZeroTrustCwsBasicAuthCredentialOrder
  scalar username String
helper DataZeroTrustCwsBasicAuthCredentialLookupCredentialId .credentialId
  scalar credential_id String required positional
helper DataZeroTrustCwsBasicAuthCredentialLookupFilter .filter
  helper filter DataZeroTrustCwsBasicAuthCredentialFilter required positional
helper DataZeroTrustCwsBasicAuthSecretFilter
  enumValue direction DataZeroTrustCwsBasicAuthSecretDirection
  enumValue order DataZeroTrustCwsBasicAuthSecretOrder
helper DataZeroTrustCwsBasicAuthSecretLookupFilter .filter
  helper filter DataZeroTrustCwsBasicAuthSecretFilter required positional
helper DataZeroTrustCwsBasicAuthSecretLookupSecretId .secretId
  scalar secret_id String required positional
helper DataZeroTrustCwsDeploymentFilter
  enumValue direction DataZeroTrustCwsDeploymentDirection
  scalar name String
  enumValue order DataZeroTrustCwsDeploymentOrder
helper DataZeroTrustCwsDeploymentLookupDeploymentId .deploymentId
  scalar deployment_id String required positional
helper DataZeroTrustCwsDeploymentLookupFilter .filter
  helper filter DataZeroTrustCwsDeploymentFilter required positional
helper DataZeroTrustCwsDomainAclFilter
  reference deployment_id CloudflareZeroTrustCwsDeployment id
  enumValue direction DataZeroTrustCwsDomainAclDirection
  scalar name String
  enumValue order DataZeroTrustCwsDomainAclOrder
helper DataZeroTrustCwsDomainAclLookupDomainAclId .domainAclId
  scalar domain_acl_id String required positional
helper DataZeroTrustCwsDomainAclLookupFilter .filter
  helper filter DataZeroTrustCwsDomainAclFilter required positional
helper DataZeroTrustCwsPolicyFindOneBy
  enumValue direction DataZeroTrustCwsPolicyDirection
  scalar name String
  enumValue order DataZeroTrustCwsPolicyOrder
  scalar package_path String
  reference policy_set_id CloudflareZeroTrustCwsPolicySet id
helper DataZeroTrustCwsPolicyLookupFindOneBy .findOneBy
  helper find_one_by DataZeroTrustCwsPolicyFindOneBy required positional
helper DataZeroTrustCwsPolicyLookupPolicyId .policyId
  scalar policy_id String required positional
helper DataZeroTrustCwsPolicySetFilter
  reference deployment_id CloudflareZeroTrustCwsDeployment id
  enumValue direction DataZeroTrustCwsPolicySetDirection
  scalar name String
  enumValue order DataZeroTrustCwsPolicySetOrder
helper DataZeroTrustCwsPolicySetLookupFilter .filter
  helper filter DataZeroTrustCwsPolicySetFilter required positional
helper DataZeroTrustCwsPolicySetLookupPolicySetId .policySetId
  scalar policy_set_id String required positional
helper DataZeroTrustCwsRegoMetadataFilter
  enumValue direction DataZeroTrustCwsRegoMetadataDirection
  scalar import_path String
  scalar name String
  enumValue order DataZeroTrustCwsRegoMetadataOrder
helper DataZeroTrustCwsRegoMetadataLookupFilter .filter
  helper filter DataZeroTrustCwsRegoMetadataFilter required positional
helper DataZeroTrustCwsRegoMetadataLookupRegoMetadataId .regoMetadataId
  scalar rego_metadata_id String required positional
helper DataZeroTrustCwsRegoModuleFilter
  enumValue direction DataZeroTrustCwsRegoModuleDirection
  scalar name String
  enumValue order DataZeroTrustCwsRegoModuleOrder
  scalar package_path String
helper DataZeroTrustCwsRegoModuleLookupFilter .filter
  helper filter DataZeroTrustCwsRegoModuleFilter required positional
helper DataZeroTrustCwsRegoModuleLookupRegoModuleId .regoModuleId
  scalar rego_module_id String required positional
helper DataZeroTrustCwsTenantStructureFilter
  enumValue direction DataZeroTrustCwsTenantStructureDirection
  scalar import_path String
  scalar name String
  enumValue order DataZeroTrustCwsTenantStructureOrder
helper DataZeroTrustCwsTenantStructureLookupFilter .filter
  helper filter DataZeroTrustCwsTenantStructureFilter required positional
helper DataZeroTrustCwsTenantStructureLookupStructureId .structureId
  scalar structure_id String required positional
helper DataZeroTrustCwsTenantStructureNodeFilter
  enumValue direction DataZeroTrustCwsTenantStructureNodeDirection
  scalar name String
  scalar native_id String
  scalar node_kind String
  enumValue order DataZeroTrustCwsTenantStructureNodeOrder
  scalar parent String
helper DataZeroTrustCwsTenantStructureNodeLookupFilter .filter
  helper filter DataZeroTrustCwsTenantStructureNodeFilter required positional
helper DataZeroTrustCwsTenantStructureNodeLookupNodeId .nodeId
  scalar node_id String required positional
helper DataZeroTrustCwsWorkloadFindOneBy
  enumValue direction DataZeroTrustCwsWorkloadDirection
  scalar name String
  enumValue order DataZeroTrustCwsWorkloadOrder
  reference policy_set_id CloudflareZeroTrustCwsPolicySet id
helper DataZeroTrustCwsWorkloadLookupFindOneBy .findOneBy
  helper find_one_by DataZeroTrustCwsWorkloadFindOneBy required positional
helper DataZeroTrustCwsWorkloadLookupWorkloadId .workloadId
  scalar workload_id String required positional
helper DataZeroTrustDeviceCustomProfileFilter
  enumValue profile_type DataZeroTrustDeviceCustomProfileFilterProfileType
helper DataZeroTrustDeviceCustomProfileLookupFilter .filter
  helper filter DataZeroTrustDeviceCustomProfileFilter required positional
helper DataZeroTrustDeviceCustomProfileLookupPolicyId .policyId
  scalar policy_id String required positional
helper DataZeroTrustDeviceIpProfileFilter
  scalar per_page num
helper DataZeroTrustDeviceIpProfileLookupFilter .filter
  helper filter DataZeroTrustDeviceIpProfileFilter required positional
helper DataZeroTrustDeviceIpProfileLookupProfileId .profileId
  scalar profile_id String required positional
helper DataZeroTrustDexTestFilter
  enumValue kind DataZeroTrustDexTestKind
  scalar test_name String
helper DataZeroTrustDexTestLookupDexTestId .dexTestId
  scalar dex_test_id String required positional
helper DataZeroTrustDexTestLookupFilter .filter
  helper filter DataZeroTrustDexTestFilter required positional
helper DataZeroTrustDexTestTargetPolicies
helper DataZeroTrustDnsLocationFilter
  enumValue direction DataZeroTrustDnsLocationDirection
  scalar filter List<String>
  enumValue order_by DataZeroTrustDnsLocationOrderBy
  scalar search String
helper DataZeroTrustDnsLocationLookupFilter .filter
  helper filter DataZeroTrustDnsLocationFilter required positional
helper DataZeroTrustDnsLocationLookupLocationId .locationId
  scalar location_id String required positional
helper DataZeroTrustGatewayPolicyFilter
  enumValue direction DataZeroTrustGatewayPolicyDirection
  scalar filter List<String>
  enumValue order_by DataZeroTrustGatewayPolicyOrderBy
  scalar search String
helper DataZeroTrustGatewayPolicyLookupFilter .filter
  helper filter DataZeroTrustGatewayPolicyFilter required positional
helper DataZeroTrustGatewayPolicyLookupRuleId .ruleId
  scalar rule_id String required positional
helper DataZeroTrustGatewayProxyEndpointFilter
  enumValue direction DataZeroTrustGatewayProxyEndpointDirection
  scalar filter List<String>
  enumValue order_by DataZeroTrustGatewayProxyEndpointOrderBy
  scalar search String
helper DataZeroTrustGatewayProxyEndpointLookupFilter .filter
  helper filter DataZeroTrustGatewayProxyEndpointFilter required positional
helper DataZeroTrustGatewayProxyEndpointLookupProxyEndpointId .proxyEndpointId
  scalar proxy_endpoint_id String required positional
helper DataZeroTrustListFilter
  enumValue direction DataZeroTrustListDirection
  scalar filter List<String>
  enumValue order_by DataZeroTrustListOrderBy
  scalar search String
  enumValue type DataZeroTrustListFilterType
helper DataZeroTrustListLookupFilter .filter
  helper filter DataZeroTrustListFilter required positional
helper DataZeroTrustListLookupListId .listId
  scalar list_id String required positional
helper DataZeroTrustNetworkHostnameRouteFilter
  scalar comment String
  scalar existed_at String
  scalar hostname String
  scalar id String
  scalar is_deleted bool
  scalar tunnel_id String
helper DataZeroTrustNetworkHostnameRouteLookupFilter .filter
  helper filter DataZeroTrustNetworkHostnameRouteFilter required positional
helper DataZeroTrustNetworkHostnameRouteLookupHostnameRouteId .hostnameRouteId
  scalar hostname_route_id String required positional
helper DataZeroTrustOrganizationScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper DataZeroTrustOrganizationScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper DataZeroTrustResourceLibraryApplicationFilter
  scalar fields String
  scalar filter String
  scalar limit num
  scalar lookup String
  scalar offset num
  scalar order_by String
  scalar search String
helper DataZeroTrustResourceLibraryApplicationLookupFilter .filter
  helper filter DataZeroTrustResourceLibraryApplicationFilter required positional
helper DataZeroTrustResourceLibraryApplicationLookupId .id
  scalar id num required positional
helper DataZeroTrustTunnelCloudflaredFilter
  scalar exclude_prefix String
  scalar existed_at String
  scalar include_prefix String
  scalar is_deleted bool
  scalar name String
  enumValue status DataZeroTrustTunnelCloudflaredFilterStatus
  scalar uuid String
  scalar was_active_at String
  scalar was_inactive_at String
helper DataZeroTrustTunnelCloudflaredLookupFilter .filter
  helper filter DataZeroTrustTunnelCloudflaredFilter required positional
helper DataZeroTrustTunnelCloudflaredLookupTunnelId .tunnelId
  scalar tunnel_id String required positional
helper DataZeroTrustTunnelCloudflaredRouteFilter
  scalar comment String
  scalar existed_at String
  scalar is_deleted bool
  scalar network_subset String
  scalar network_superset String
  enumValue tun_types DataZeroTrustTunnelCloudflaredRouteTunTypes repeated bare
  scalar tunnel_id String
  reference virtual_network_id CloudflareZeroTrustTunnelCloudflaredVirtualNetwork id
helper DataZeroTrustTunnelCloudflaredRouteLookupFilter .filter
  helper filter DataZeroTrustTunnelCloudflaredRouteFilter required positional
helper DataZeroTrustTunnelCloudflaredRouteLookupRouteId .routeId
  scalar route_id String required positional
helper DataZeroTrustTunnelCloudflaredVirtualNetworkFilter
  scalar id String
  scalar is_default bool
  scalar is_default_network bool
  scalar is_deleted bool
  scalar name String
helper DataZeroTrustTunnelCloudflaredVirtualNetworkLookupFilter .filter
  helper filter DataZeroTrustTunnelCloudflaredVirtualNetworkFilter required positional
helper DataZeroTrustTunnelCloudflaredVirtualNetworkLookupVirtualNetworkId .virtualNetworkId
  scalar virtual_network_id String required positional
helper DataZeroTrustTunnelWarpConnectorFilter
  scalar exclude_prefix String
  scalar existed_at String
  scalar include_prefix String
  scalar is_deleted bool
  scalar name String
  enumValue status DataZeroTrustTunnelWarpConnectorFilterStatus
  scalar uuid String
  scalar was_active_at String
  scalar was_inactive_at String
helper DataZeroTrustTunnelWarpConnectorLookupFilter .filter
  helper filter DataZeroTrustTunnelWarpConnectorFilter required positional
helper DataZeroTrustTunnelWarpConnectorLookupTunnelId .tunnelId
  scalar tunnel_id String required positional
helper DataZoneAccount
  scalar id String
  scalar name String
helper DataZoneFilter
  enumValue direction DataZoneDirection
  enumValue match DataZoneMatch
  scalar name String
  enumValue order DataZoneOrder
  enumValue status DataZoneFilterStatus
  enumValue type DataZoneFilterType repeated bare
  helper account DataZoneAccount
helper DataZoneLockdownFilter
  scalar created_on String
  scalar description String
  scalar description_search String
  scalar ip String
  scalar ip_range_search String
  scalar ip_search String
  scalar modified_on String
  scalar priority num
  scalar uri_search String
helper DataZoneLockdownLookupFilter .filter
  helper filter DataZoneLockdownFilter required positional
helper DataZoneLockdownLookupLockDownsId .lockDownsId
  scalar lock_downs_id String required positional
helper DataZoneLookupFilter .filter
  helper filter DataZoneFilter required positional
helper DataZoneLookupZoneId .zoneId
  scalar zone_id String required positional
helper DataZonesAccount
  scalar id String
  scalar name String
helper DnsFirewallAttackMitigation
  scalar enabled bool
  scalar only_when_upstream_unhealthy bool
helper DnsRecordContentChoice .content
  scalar content String required positional
helper DnsRecordContentData .data
  helper data DnsRecordData required positional
helper DnsRecordData
  scalar algorithm num
  scalar altitude num
  scalar certificate String
  scalar digest String
  scalar digest_type num
  scalar fingerprint String
  scalar flags Object
  scalar key_tag num
  scalar lat_degrees num
  enumValue lat_direction DnsRecordLatDirection
  scalar lat_minutes num
  scalar lat_seconds num
  scalar long_degrees num
  enumValue long_direction DnsRecordLongDirection
  scalar long_minutes num
  scalar long_seconds num
  scalar matching_type num
  scalar order num
  scalar port num
  scalar precision_horz num
  scalar precision_vert num
  scalar preference num
  scalar priority num
  scalar protocol num
  scalar public_key String
  scalar regex String
  scalar replacement String
  scalar selector num
  scalar service String
  scalar size num
  scalar tag String
  scalar target String
  scalar type num
  scalar usage num
  scalar value String
  scalar weight num
helper DnsRecordSettings
  scalar flatten_cname bool
  scalar ipv4_only bool
  scalar ipv6_only bool
helper EmailRoutingCatchAllActions
  enumValue type EmailRoutingCatchAllActionsType required
  scalar value List<String>
helper EmailRoutingCatchAllMatchers
  enumValue type EmailRoutingCatchAllMatchersType required
helper EmailRoutingRuleActions
  enumValue type EmailRoutingRuleActionsType required
  scalar value List<String>
helper EmailRoutingRuleMatchers
  enumValue field EmailRoutingRuleField
  enumValue type EmailRoutingRuleMatchersType required
  scalar value String
helper FieldExtractorFields
  scalar expression String required
  scalar name String required
helper FieldExtractorRules
  scalar description String
  scalar ref String required
  helper fields FieldExtractorFields required repeated
helper FilterBody
  scalar description String
  scalar expression String
  scalar paused bool
  scalar ref String
helper FirewallRuleAction
  enumValue mode FirewallRuleMode
  scalar timeout num
  helper response FirewallRuleResponse
helper FirewallRuleFilter
  scalar description String
  scalar expression String
  scalar paused bool
  scalar ref String
helper FirewallRuleResponse
  scalar body String
  scalar content_type String
helper FlagshipFlagClauses
  scalar attribute String
  enumValue logical_operator FlagshipFlagLogicalOperator
  enumValue operator FlagshipFlagOperator
  scalar value String
  helper clauses FlagshipFlagClausesClauses repeated
helper FlagshipFlagClausesClauses
  scalar attribute String
  enumValue logical_operator FlagshipFlagLogicalOperator
  enumValue operator FlagshipFlagOperator
  scalar value String
  helper clauses FlagshipFlagConditionsClauses repeated
helper FlagshipFlagClausesClausesClauses
  scalar attribute String required
  enumValue operator FlagshipFlagOperator required
  scalar value String required
helper FlagshipFlagConditions
  scalar attribute String
  enumValue logical_operator FlagshipFlagLogicalOperator
  enumValue operator FlagshipFlagOperator
  scalar value String
  helper clauses FlagshipFlagClauses repeated
helper FlagshipFlagConditionsClauses
  scalar attribute String
  enumValue logical_operator FlagshipFlagLogicalOperator
  enumValue operator FlagshipFlagOperator
  scalar value String
  helper clauses FlagshipFlagRulesClauses repeated
helper FlagshipFlagRollout
  scalar attribute String
  scalar percentage num required
helper FlagshipFlagRules
  scalar priority num required
  scalar serve_variation String required
  helper conditions FlagshipFlagConditions required repeated
  helper rollout FlagshipFlagRollout
helper FlagshipFlagRulesClauses
  scalar attribute String
  enumValue logical_operator FlagshipFlagLogicalOperator
  enumValue operator FlagshipFlagOperator
  scalar value String
  helper clauses FlagshipFlagClausesClausesClauses repeated
helper HealthcheckHttpConfig
  scalar allow_insecure bool
  scalar expected_body String
  scalar expected_codes List<String>
  scalar follow_redirects bool
  passthrough header Map<String, dynamic>
  enumValue method HealthcheckHttpConfigMethod
  scalar path String
  scalar port num
helper HealthcheckTcpConfig
  enumValue method HealthcheckTcpConfigMethod
  scalar port num
helper HyperdriveConfigCaching
  scalar disabled bool
  scalar max_age num
  scalar stale_while_revalidate num
helper HyperdriveConfigMtls
  scalar ca_certificate_id String
  reference mtls_certificate_id CloudflareMtlsCertificate id
  scalar sslmode String
helper HyperdriveConfigOrigin
  scalar access_client_id String
  scalar access_client_secret String
  scalar database String required
  scalar host String
  scalar password String required
  scalar port num
  enumValue scheme HyperdriveConfigScheme required
  scalar service_id String
  scalar user String required
helper ImageVariantOptions
  enumValue fit ImageVariantFit required
  scalar height num required
  enumValue metadata ImageVariantMetadata required
  scalar width num required
helper KeylessCertificateTunnel
  scalar private_ip String required
  scalar vnet_id String required
helper ListHostname
  scalar exclude_exact_hostname bool
  scalar url_hostname String required
helper ListItemHostname
  scalar exclude_exact_hostname bool
  scalar url_hostname String required
helper ListItemRedirect
  scalar include_subdomains bool
  scalar preserve_path_suffix bool
  scalar preserve_query_string bool
  scalar source_url String required
  scalar status_code num
  scalar subpath_matching bool
  scalar target_url String required
helper ListItems
  scalar asn num
  scalar comment String
  scalar ip String
  helper hostname ListHostname
  helper redirect ListRedirect
helper ListRedirect
  scalar include_subdomains bool
  scalar preserve_path_suffix bool
  scalar preserve_query_string bool
  scalar source_url String required
  scalar status_code num
  scalar subpath_matching bool
  scalar target_url String required
helper LoadBalancerAdaptiveRouting
  scalar failover_across_pools bool
helper LoadBalancerFixedResponse
  scalar content_type String
  scalar location String
  scalar message_body String
  scalar status_code num
helper LoadBalancerLocationStrategy
  enumValue mode LoadBalancerMode
  enumValue prefer_ecs LoadBalancerPreferEcs
helper LoadBalancerMatch
  scalar default=defaultCase bool
  helper topology LoadBalancerTopology
helper LoadBalancerMonitorGroupMembers
  scalar enabled bool required
  reference monitor_id CloudflareLoadBalancerMonitor id required
  scalar monitoring_only bool required
  scalar must_be_healthy bool required
helper LoadBalancerPool
  scalar disable bool
  scalar healthy bool
helper LoadBalancerPoolHeader
  scalar host List<String>
helper LoadBalancerPoolLoadShedding
  scalar default_percent num
  enumValue default_policy LoadBalancerPoolDefaultPolicy
  scalar session_percent num
  enumValue session_policy LoadBalancerPoolSessionPolicy
helper LoadBalancerPoolNotificationFilter
  helper origin LoadBalancerPoolOrigin
  helper pool LoadBalancerPool
helper LoadBalancerPoolOrigin
  scalar disable bool
  scalar healthy bool
helper LoadBalancerPoolOriginSteering
  enumValue policy LoadBalancerPoolPolicy
helper LoadBalancerPoolOrigins
  scalar address String
  scalar enabled bool
  scalar flatten_cname bool
  scalar name String
  scalar port num
  reference virtual_network_id CloudflareZeroTrustTunnelCloudflaredVirtualNetwork id
  scalar weight num
  helper header LoadBalancerPoolHeader
helper LoadBalancerPoolSets
  scalar disabled bool
  scalar name String
  helper fixed_response LoadBalancerFixedResponse
  helper match LoadBalancerMatch
  helper overrides LoadBalancerPoolSetsOverrides
helper LoadBalancerPoolSetsOverrides
  scalar fallback_pool String
  scalar pool_default_weight num
  scalar pool_weights Map<String, num>
  scalar pools List<String>
  enumValue steering_policy LoadBalancerOverridesSteeringPolicy
helper LoadBalancerRandomSteering
  scalar default_weight num
  scalar pool_weights Map<String, num>
helper LoadBalancerRules
  scalar condition String
  scalar disabled bool
  scalar name String
  scalar priority num
  scalar terminates bool
  helper fixed_response LoadBalancerFixedResponse
  helper overrides LoadBalancerRulesOverrides
helper LoadBalancerRulesOverrides
  passthrough country_pools Map<String, dynamic>
  scalar default_pools List<String>
  scalar fallback_pool String
  passthrough pop_pools Map<String, dynamic>
  passthrough region_pools Map<String, dynamic>
  enumValue session_affinity LoadBalancerOverridesSessionAffinity
  scalar session_affinity_ttl num
  enumValue steering_policy LoadBalancerOverridesSteeringPolicy
  scalar ttl num
  helper adaptive_routing LoadBalancerAdaptiveRouting
  helper location_strategy LoadBalancerLocationStrategy
  helper random_steering LoadBalancerRandomSteering
  helper session_affinity_attributes LoadBalancerSessionAffinityAttributes
helper LoadBalancerSessionAffinityAttributes
  scalar drain_duration num
  scalar headers List<String>
  scalar require_all_headers bool
  enumValue samesite LoadBalancerSamesite
  enumValue secure LoadBalancerSecure
  enumValue zero_downtime_failover LoadBalancerZeroDowntimeFailover
helper LoadBalancerTopology
  scalar countries List<String>
  scalar pops List<String>
  scalar regions List<String>
helper LogExplorerDatasetFields
  scalar enabled bool required
  scalar name String required
helper LogExplorerDatasetScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper LogExplorerDatasetScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper LogpushJobOutputOptions
  scalar batch_prefix String
  scalar batch_suffix String
  scalar cve_2021_44228 bool
  scalar field_delimiter String
  scalar field_names List<String>
  scalar merge_subrequests bool
  enumValue output_type LogpushJobOutputType
  scalar record_delimiter String
  scalar record_prefix String
  scalar record_suffix String
  scalar record_template String
  scalar sample_rate num
  enumValue timestamp_format LogpushJobTimestampFormat
helper LogpushJobScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper LogpushJobScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper LogpushOwnershipChallengeScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper LogpushOwnershipChallengeScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper MagicNetworkMonitoringConfigurationWarpDevices
  scalar id String required
  scalar name String required
  scalar router_ip String required
helper MagicTransitCf1SiteBody
  scalar description String
  scalar name String required
  helper location MagicTransitCf1SiteLocation
helper MagicTransitCf1SiteLocation
  scalar lat num
  scalar long num
  scalar name String
helper MagicTransitConnectorDevice
  scalar id String
  scalar provision_license bool
  scalar serial_number String
helper MagicTransitSiteAclLan1
  reference lan_id CloudflareMagicTransitSiteLan id required
  reference lan_name CloudflareMagicTransitSiteLan name
  scalar port_ranges List<String>
  scalar ports List<num>
  scalar subnets List<String>
helper MagicTransitSiteAclLan2
  reference lan_id CloudflareMagicTransitSiteLan id required
  reference lan_name CloudflareMagicTransitSiteLan name
  scalar port_ranges List<String>
  scalar ports List<num>
  scalar subnets List<String>
helper MagicTransitSiteLanDhcpOptions
  scalar code num required
  enumValue type MagicTransitSiteLanType required
  scalar value String required
helper MagicTransitSiteLanDhcpRelay
  scalar server_addresses List<String>
helper MagicTransitSiteLanDhcpServer
  scalar dhcp_pool_end String
  scalar dhcp_pool_start String
  scalar dns_server String
  scalar dns_servers List<String>
  scalar reservations Map<String, String>
  helper dhcp_options MagicTransitSiteLanDhcpOptions repeated
helper MagicTransitSiteLanNat
  scalar static_prefix String
helper MagicTransitSiteLanRemoteSubnets
  scalar local_alias_prefix String required
  scalar remote_prefix String required
helper MagicTransitSiteLanRoutedSubnets
  scalar next_hop String required
  scalar prefix String required
  helper nat MagicTransitSiteLanNat
helper MagicTransitSiteLanStaticAddressing
  scalar address String required
  scalar secondary_address String
  scalar virtual_address String
  helper dhcp_relay MagicTransitSiteLanDhcpRelay
  helper dhcp_server MagicTransitSiteLanDhcpServer
helper MagicTransitSiteLocation
  scalar lat String
  scalar lon String
helper MagicTransitSiteWanStaticAddressing
  scalar address String required
  scalar gateway_address String required
  scalar secondary_address String
  scalar secondary_gateway_address String
helper MagicWanGreTunnelBgp
  scalar customer_asn num required
  scalar export_filter_id String
  scalar extra_prefixes List<String>
  scalar import_filter_id String
  scalar md5_key String
helper MagicWanGreTunnelHealthCheck
  enumValue direction MagicWanGreTunnelDirection
  scalar enabled bool
  enumValue rate MagicWanGreTunnelRate
  enumValue type MagicWanGreTunnelType
  helper target MagicWanGreTunnelTarget
helper MagicWanGreTunnelTarget
  scalar saved String
helper MagicWanIpsecTunnelBgp
  scalar customer_asn num required
  scalar export_filter_id String
  scalar extra_prefixes List<String>
  scalar import_filter_id String
  scalar md5_key String
helper MagicWanIpsecTunnelCustomRemoteIdentities
  scalar fqdn_id String
helper MagicWanIpsecTunnelHealthCheck
  enumValue direction MagicWanIpsecTunnelDirection
  scalar enabled bool
  enumValue rate MagicWanIpsecTunnelRate
  enumValue type MagicWanIpsecTunnelType
  helper target MagicWanIpsecTunnelTarget
helper MagicWanIpsecTunnelTarget
  scalar saved String
helper MagicWanStaticRouteScope
  scalar colo_names List<String>
  scalar colo_regions List<String>
helper ManagedTransformsManagedRequestHeaders
  scalar enabled bool required
  scalar id String required
helper ManagedTransformsManagedResponseHeaders
  scalar enabled bool required
  scalar id String required
helper MonetizationRules
  scalar address String required
  scalar description String
  scalar enabled bool
  scalar expression String required
  scalar id String
  scalar price String
  enumValue scheme MonetizationRulesScheme required
helper MoqRelayConfig
  helper lingering_subscribe MoqRelayLingeringSubscribe
  helper upstreams MoqRelayUpstreams
helper MoqRelayLingeringSubscribe
  scalar enabled bool
  scalar max_timeout_ms num
helper MoqRelayUpstreams
  scalar enabled bool
  helper upstreams MoqRelayUpstreamsUpstreams repeated
helper MoqRelayUpstreamsUpstreams
  scalar url String
helper NelSettingValue
  scalar enabled bool required
helper NotificationPolicyEmail
  scalar id String
helper NotificationPolicyFilters
  scalar actions List<String>
  scalar affected_asns List<String>
  scalar affected_components List<String>
  scalar affected_locations List<String>
  scalar airport_code List<String>
  scalar alert_trigger_preferences List<String>
  scalar alert_trigger_preferences_long_window List<String>
  scalar alert_trigger_preferences_minimum_threshold List<String>
  enumValue alert_trigger_preferences_operator NotificationPolicyAlertTriggerPreferencesOperator repeated bare
  scalar alert_trigger_preferences_short_window List<String>
  scalar alert_trigger_preferences_value List<String>
  scalar check_id List<String>
  scalar enabled List<String>
  scalar environment List<String>
  scalar event List<String>
  scalar event_source List<String>
  scalar event_type List<String>
  scalar execution_interval List<String>
  scalar group_by List<String>
  scalar health_check_id List<String>
  enumValue incident_impact NotificationPolicyIncidentImpact repeated bare
  scalar input_id List<String>
  scalar insight_class List<String>
  scalar limit List<String>
  scalar logo_tag List<String>
  scalar megabits_per_second List<String>
  scalar new_health List<String>
  scalar new_status List<String>
  scalar packets_per_second List<String>
  scalar pool_id List<String>
  scalar pop_names List<String>
  scalar product List<String>
  scalar project_id List<String>
  scalar protocol List<String>
  scalar query_id List<String>
  scalar query_tag List<String>
  scalar requests_per_second List<String>
  scalar selectors List<String>
  scalar services List<String>
  scalar slo List<String>
  enumValue source NotificationPolicySource repeated bare
  scalar status List<String>
  scalar target_hostname List<String>
  scalar target_ip List<String>
  scalar target_zone_name List<String>
  scalar token_id List<String>
  scalar total_spend_dollars List<String>
  enumValue traffic_exclusions NotificationPolicyTrafficExclusions repeated bare
  scalar tunnel_id List<String>
  scalar tunnel_name List<String>
  scalar type List<String>
  scalar where List<String>
  scalar zones List<String>
helper NotificationPolicyMechanisms
  helper email NotificationPolicyEmail repeated
  helper pagerduty NotificationPolicyPagerduty repeated
  helper webhooks NotificationPolicyWebhooks repeated
helper NotificationPolicyPagerduty
  scalar id String
helper NotificationPolicyWebhooks
  reference id CloudflareNotificationPolicyWebhooks id
helper OrganizationParent
  scalar id String required
helper OrganizationProfile
  scalar business_address String
  scalar business_email String
  scalar business_name String
  scalar business_phone String
  scalar external_metadata String
helper PageRuleActions
  scalar always_use_https bool
  enumValue automatic_https_rewrites PageRuleAutomaticHttpsRewrites
  scalar browser_cache_ttl num
  enumValue browser_check PageRuleBrowserCheck
  scalar bypass_cache_on_cookie String
  enumValue cache_by_device_type PageRuleCacheByDeviceType
  enumValue cache_deception_armor PageRuleCacheDeceptionArmor
  enumValue cache_level PageRuleCacheLevel
  scalar cache_on_cookie String
  scalar cache_ttl_by_status Map<String, String>
  scalar disable_apps bool
  scalar disable_performance bool
  scalar disable_security bool
  scalar disable_zaraz bool
  scalar edge_cache_ttl num
  enumValue email_obfuscation PageRuleEmailObfuscation
  enumValue explicit_cache_control PageRuleExplicitCacheControl
  scalar host_header_override String
  enumValue ip_geolocation PageRuleIpGeolocation
  enumValue mirage PageRuleMirage
  enumValue opportunistic_encryption PageRuleOpportunisticEncryption
  enumValue origin_error_page_pass_thru PageRuleOriginErrorPagePassThru
  enumValue polish PageRulePolish
  scalar resolve_override String
  enumValue respect_strong_etag PageRuleRespectStrongEtag
  enumValue response_buffering PageRuleResponseBuffering
  enumValue rocket_loader PageRuleRocketLoader
  enumValue security_level PageRuleSecurityLevel
  enumValue sort_query_string_for_cache PageRuleSortQueryStringForCache
  enumValue ssl PageRuleSsl
  enumValue true_client_ip_header PageRuleTrueClientIpHeader
  enumValue waf PageRuleWaf
  helper cache_key_fields PageRuleCacheKeyFields
  helper forwarding_url PageRuleForwardingUrl
helper PageRuleCacheKeyFields
  helper cookie PageRuleCookie
  helper header PageRuleHeader
  helper host PageRuleHost
  helper query_string PageRuleQueryString
  helper user PageRuleUser
helper PageRuleCookie
  scalar check_presence List<String>
  scalar include List<String>
helper PageRuleForwardingUrl
  scalar status_code num required
  scalar url String required
helper PageRuleHeader
  scalar check_presence List<String>
  scalar exclude List<String>
  scalar include List<String>
helper PageRuleHost
  scalar resolved bool
helper PageRuleQueryString
  scalar exclude List<String>
  scalar include List<String>
helper PageRuleUser
  scalar device_type bool
  scalar geo bool
  scalar lang bool
helper PagesProjectAiBindings
  scalar project_id String required
helper PagesProjectAnalyticsEngineDatasets
  scalar dataset String required
helper PagesProjectBrowsers
helper PagesProjectBuildConfig
  scalar build_caching bool
  scalar build_command String
  scalar destination_dir String
  scalar root_dir String
  scalar web_analytics_tag String
  scalar web_analytics_token String
helper PagesProjectConfig
  scalar deployments_enabled bool
  scalar owner String
  scalar owner_id String
  scalar path_excludes List<String>
  scalar path_includes List<String>
  scalar pr_comments_enabled bool
  scalar preview_branch_excludes List<String>
  scalar preview_branch_includes List<String>
  enumValue preview_deployment_setting PagesProjectPreviewDeploymentSetting
  scalar production_branch String
  scalar production_deployments_enabled bool
  scalar repo_id String
  scalar repo_name String
helper PagesProjectD1Databases
  scalar id String required
helper PagesProjectDeploymentConfigs
  helper preview PagesProjectPreview
  helper production PagesProjectProduction
helper PagesProjectDurableObjectNamespaces
  scalar namespace_id String required
helper PagesProjectEnvVars
  enumValue type PagesProjectEnvVarsType required
  scalar value String required
helper PagesProjectHyperdriveBindings
  scalar id String required
helper PagesProjectKvNamespaces
  reference namespace_id CloudflareWorkersKvNamespace id required
helper PagesProjectLimits
  scalar cpu_ms num required
helper PagesProjectMtlsCertificates
  scalar certificate_id String required
helper PagesProjectPlacement
  scalar mode String
helper PagesProjectPreview
  scalar always_use_latest_compatibility_date bool
  scalar build_image_major_version num
  scalar compatibility_date String
  scalar compatibility_flags List<String>
  scalar fail_open bool
  enumValue usage_model PagesProjectUsageModel
  scalar wrangler_config_hash String
  helper ai_bindings PagesProjectAiBindings keyed
  helper analytics_engine_datasets PagesProjectAnalyticsEngineDatasets keyed
  helper browsers PagesProjectBrowsers keyed
  helper d1_databases PagesProjectD1Databases keyed
  helper durable_object_namespaces PagesProjectDurableObjectNamespaces keyed
  helper env_vars PagesProjectEnvVars keyed
  helper hyperdrive_bindings PagesProjectHyperdriveBindings keyed
  helper kv_namespaces PagesProjectKvNamespaces keyed
  helper limits PagesProjectLimits
  helper mtls_certificates PagesProjectMtlsCertificates keyed
  helper placement PagesProjectPlacement
  helper queue_producers PagesProjectQueueProducers keyed
  helper r2_buckets PagesProjectR2Buckets keyed
  helper services PagesProjectServices keyed
  helper vectorize_bindings PagesProjectVectorizeBindings keyed
helper PagesProjectProduction
  scalar always_use_latest_compatibility_date bool
  scalar build_image_major_version num
  scalar compatibility_date String
  scalar compatibility_flags List<String>
  scalar fail_open bool
  enumValue usage_model PagesProjectUsageModel
  scalar wrangler_config_hash String
  helper ai_bindings PagesProjectAiBindings keyed
  helper analytics_engine_datasets PagesProjectAnalyticsEngineDatasets keyed
  helper browsers PagesProjectBrowsers keyed
  helper d1_databases PagesProjectD1Databases keyed
  helper durable_object_namespaces PagesProjectDurableObjectNamespaces keyed
  helper env_vars PagesProjectEnvVars keyed
  helper hyperdrive_bindings PagesProjectHyperdriveBindings keyed
  helper kv_namespaces PagesProjectKvNamespaces keyed
  helper limits PagesProjectLimits
  helper mtls_certificates PagesProjectMtlsCertificates keyed
  helper placement PagesProjectPlacement
  helper queue_producers PagesProjectQueueProducers keyed
  helper r2_buckets PagesProjectR2Buckets keyed
  helper services PagesProjectServices keyed
  helper vectorize_bindings PagesProjectVectorizeBindings keyed
helper PagesProjectQueueProducers
  scalar name String required
helper PagesProjectR2Buckets
  scalar jurisdiction String
  scalar name String required
helper PagesProjectServices
  scalar entrypoint String
  scalar environment String
  scalar service String required
helper PagesProjectSource
  enumValue type PagesProjectType required
  helper config PagesProjectConfig required
helper PagesProjectVectorizeBindings
  scalar index_name String required
helper PipelineSinkConfig
  reference account_id CloudflareAccount id required
  reference bucket CloudflareR2Bucket name required
  scalar jurisdiction String
  scalar namespace String
  scalar path String
  scalar table_name String
  scalar token String
  helper credentials PipelineSinkCredentials
  helper file_naming PipelineSinkFileNaming
  helper partitioning PipelineSinkPartitioning
  helper rolling_policy PipelineSinkRollingPolicy
helper PipelineSinkCredentials
  scalar access_key_id String required
  scalar secret_access_key String required
helper PipelineSinkFields
  scalar metadata_key String
  scalar name String
  scalar required bool
  scalar sql_name String
  enumValue type PipelineSinkFieldsType required
  enumValue unit PipelineSinkUnit
helper PipelineSinkFileNaming
  scalar prefix String
  enumValue strategy PipelineSinkStrategy
  scalar suffix String
helper PipelineSinkFormat
  enumValue compression PipelineSinkCompression
  enumValue decimal_encoding PipelineSinkDecimalEncoding
  scalar row_group_bytes num
  enumValue timestamp_format PipelineSinkTimestampFormat
  enumValue type PipelineSinkFormatType required
  scalar unstructured bool
helper PipelineSinkPartitioning
  scalar time_pattern String
helper PipelineSinkRollingPolicy
  scalar file_size_bytes num
  scalar inactivity_seconds num
  scalar interval_seconds num
helper PipelineSinkSchema
  scalar inferred bool
  helper fields PipelineSinkFields repeated
helper PipelineStreamCors
  scalar origins List<String>
helper PipelineStreamFields
  scalar metadata_key String
  scalar name String
  scalar required bool
  scalar sql_name String
  enumValue type PipelineStreamFieldsType required
  enumValue unit PipelineStreamUnit
helper PipelineStreamFormat
  enumValue compression PipelineStreamCompression
  enumValue decimal_encoding PipelineStreamDecimalEncoding
  scalar row_group_bytes num
  enumValue timestamp_format PipelineStreamTimestampFormat
  enumValue type PipelineStreamType required
  scalar unstructured bool
helper PipelineStreamHttp
  scalar authentication bool required
  scalar enabled bool required
  helper cors PipelineStreamCors
helper PipelineStreamSchema
  scalar inferred bool
  helper fields PipelineStreamFields repeated
helper PipelineStreamWorkerBinding
  scalar enabled bool required
helper PrecursorRules
  scalar description String
  scalar enabled bool
  scalar expression String required
  scalar show_interstitial bool required
helper QueueConsumerEmail
  scalar id String required
helper QueueConsumerPagerduty
  scalar id String required
helper QueueConsumerSettings
  scalar batch_size num
  scalar max_concurrency num
  scalar max_retries num
  scalar max_wait_time_ms num
  scalar retry_delay num
  scalar visibility_timeout_ms num
  helper email QueueConsumerEmail repeated
  helper pagerduty QueueConsumerPagerduty repeated
  helper webhooks QueueConsumerWebhooks repeated
helper QueueConsumerWebhooks
  scalar id String required
helper QueueSettings
  scalar delivery_delay num
  scalar delivery_paused bool
  scalar message_retention_period num
helper R2BucketCorsAllowed
  scalar headers List<String>
  enumValue methods R2BucketCorsMethods required repeated bare
  scalar origins List<String> required
helper R2BucketCorsRules
  scalar expose_headers List<String>
  scalar id String
  scalar max_age_seconds num
  helper allowed R2BucketCorsAllowed required
helper R2BucketEventNotificationRules
  enumValue actions R2BucketEventNotificationActions required repeated bare
  scalar description String
  scalar prefix String
  scalar suffix String
helper R2BucketLifecycleAbortMultipartUploadsTransition
  helper condition R2BucketLifecycleAbortMultipartUploadsTransitionCondition
helper R2BucketLifecycleAbortMultipartUploadsTransitionCondition
  scalar max_age num required
  enumValue type R2BucketLifecycleAbortMultipartUploadsTransitionType required
helper R2BucketLifecycleConditions
  scalar prefix String required
helper R2BucketLifecycleDeleteObjectsTransition
  helper condition R2BucketLifecycleDeleteObjectsTransitionCondition
helper R2BucketLifecycleDeleteObjectsTransitionCondition
  scalar date String
  scalar max_age num
  enumValue type R2BucketLifecycleDeleteObjectsTransitionType required
helper R2BucketLifecycleRules
  scalar enabled bool required
  scalar id String required
  helper abort_multipart_uploads_transition R2BucketLifecycleAbortMultipartUploadsTransition
  helper conditions R2BucketLifecycleConditions required
  helper delete_objects_transition R2BucketLifecycleDeleteObjectsTransition
  helper storage_class_transitions R2BucketLifecycleStorageClassTransitions repeated
helper R2BucketLifecycleStorageClassTransitions
  enumValue storage_class R2BucketLifecycleStorageClass required
  helper condition R2BucketLifecycleDeleteObjectsTransitionCondition required
helper R2BucketLockCondition
  scalar date String
  scalar max_age_seconds num
  enumValue type R2BucketLockType required
helper R2BucketLockRules
  scalar enabled bool required
  scalar id String required
  scalar prefix String
  helper condition R2BucketLockCondition required
helper R2BucketSippyDestination
  scalar access_key_id String
  enumValue cloud_provider R2BucketSippyDestinationCloudProvider
  scalar secret_access_key String
helper R2BucketSippySource
  scalar access_key_id String
  scalar account_key String
  scalar account_name String
  scalar bucket String
  scalar bucket_url String
  scalar client_email String
  enumValue cloud_provider R2BucketSippySourceCloudProvider
  scalar container String
  scalar private_key String
  scalar region String
  scalar sas_token String
  scalar secret_access_key String
helper R2DataCatalogCredential
  scalar token String required
helper RateLimitAction
  enumValue mode RateLimitMode
  scalar timeout num
  helper response RateLimitActionResponse
helper RateLimitActionResponse
  scalar body String
  scalar content_type String
helper RateLimitHeaders
  scalar name String
  enumValue op RateLimitOp
  scalar value String
helper RateLimitMatch
  helper headers RateLimitHeaders repeated
  helper request RateLimitRequest
  helper response RateLimitMatchResponse
helper RateLimitMatchResponse
  scalar origin_traffic bool
helper RateLimitRequest
  enumValue methods RateLimitMethods repeated bare
  scalar schemes List<String>
  scalar url String
helper RulesetActionParameters
  scalar additional_cacheable_ports List<num>
  sealed =body merged
    asset_name RulesetBodyAssetName
    content RulesetBodyContent
  scalar automatic_https_rewrites bool
  scalar bic bool
  scalar cache bool
  scalar content_converter bool
  enumValue content_type RulesetContentType
  scalar disable_apps bool
  scalar disable_rum bool
  scalar disable_zaraz bool
  scalar email_obfuscation bool
  sealed =value merged
    values RulesetValueValues
    expression RulesetValueExpression
  scalar fonts bool
  scalar host_header String
  scalar hotlink_protection bool
  reference id CloudflareRuleset id
  scalar increment num
  scalar mirage bool
  enumValue operation RulesetOperation
  scalar opportunistic_encryption bool
  scalar origin_cache_control bool
  scalar origin_error_page_passthru bool
  enumValue phases RulesetPhases repeated bare
  enumValue polish RulesetPolish
  enumValue products RulesetProducts repeated bare
  scalar read_timeout num
  scalar redirects_for_ai_training bool
  enumValue request_body_buffering RulesetRequestBodyBuffering
  scalar respect_strong_etags bool
  enumValue response_body_buffering RulesetResponseBodyBuffering
  scalar rocket_loader bool
  passthrough rules Map<String, dynamic>
  enumValue ruleset Ruleset
  reference rulesets CloudflareRuleset id repeated bare
  enumValue security_level RulesetSecurityLevel
  scalar server_side_excludes bool
  enumValue ssl RulesetSsl
  scalar status_code num
  scalar strip_etags bool
  scalar strip_last_modified bool
  scalar strip_set_cookie bool
  scalar sxg bool
  scalar webmcp_enabled bool
  scalar webmcp_packs List<String>
  helper algorithms RulesetAlgorithms repeated
  helper autominify RulesetAutominify
  helper browser_ttl RulesetBrowserTtl
  helper cache_key RulesetCacheKey
  helper cache_reserve RulesetCacheReserve
  helper cookie_fields RulesetCookieFields repeated
  helper edge_ttl RulesetEdgeTtl
  sealed =source merged
    from_list RulesetSourceFromList
    from_value RulesetSourceFromValue
  helper headers RulesetHeaders keyed
  helper immutable RulesetImmutable
  helper matched_data RulesetMatchedData
  helper max_age RulesetMaxAge
  helper must_revalidate RulesetMustRevalidate
  helper must_understand RulesetMustUnderstand
  helper no_cache RulesetNoCache
  helper no_store RulesetNoStore
  helper no_transform RulesetNoTransform
  helper origin RulesetOrigin
  helper origin_range_requests RulesetOriginRangeRequests
  helper overrides RulesetOverrides
  helper private RulesetPrivate
  helper proxy_revalidate RulesetProxyRevalidate
  helper public RulesetPublic
  helper raw_response_fields RulesetRawResponseFields repeated
  helper request_fields RulesetRequestFields repeated
  helper response RulesetResponse
  helper response_fields RulesetResponseFields repeated
  helper s_maxage RulesetSMaxage
  helper serve_stale RulesetServeStale
  helper sni RulesetSni
  helper stale_if_error RulesetStaleIfError
  helper stale_while_revalidate RulesetStaleWhileRevalidate
  helper transformed_request_fields RulesetTransformedRequestFields repeated
  helper uri RulesetUri
  helper vary RulesetVary
helper RulesetAlgorithms
  enumValue name RulesetAlgorithmsName
helper RulesetAutominify
  scalar css bool
  scalar html bool
  scalar js bool
helper RulesetBodyAssetName .assetName
  scalar asset_name String required positional
helper RulesetBodyContent .content
  scalar content String required positional
helper RulesetBrowserTtl
  scalar default=defaultCase num
  enumValue mode RulesetBrowserTtlMode required
helper RulesetCacheKey
  scalar cache_by_device_type bool
  scalar cache_deception_armor bool
  scalar ignore_query_strings_order bool
  helper custom_key RulesetCustomKey
helper RulesetCacheReserve
  scalar eligible bool required
  scalar minimum_file_size num
helper RulesetCategories
  scalar action String
  scalar category String required
  scalar enabled bool
  enumValue sensitivity_level RulesetSensitivityLevel
helper RulesetCookie
  scalar check_presence List<String>
  scalar include List<String>
helper RulesetCookieFields
  scalar name String required
helper RulesetCustomKey
  helper cookie RulesetCookie
  helper header RulesetHeader
  helper host RulesetHost
  sealed query_string
    include RulesetQueryStringInclude
    exclude RulesetQueryStringExclude
  helper user RulesetUser
helper RulesetDefault
  enumValue action RulesetDefaultAction required
helper RulesetEdgeTtl
  scalar default=defaultCase num
  enumValue mode RulesetEdgeTtlMode required
  helper status_code_ttl RulesetStatusCodeTtl repeated
helper RulesetExcludeAll .all
  scalar all bool required positional
helper RulesetExcludeList .list
  scalar list List<String> required positional
helper RulesetExposedCredentialCheck
  scalar password_expression String required
  scalar username_expression String required
helper RulesetFromList
  scalar key String required
  reference name CloudflareList name required
helper RulesetFromValue
  scalar preserve_query_string bool
  scalar status_code num
  sealed target_url required
    value RulesetTargetUrlValue
    expression RulesetTargetUrlExpression
helper RulesetHeader
  scalar check_presence List<String>
  passthrough contains Map<String, dynamic>
  scalar exclude_origin bool
  scalar include List<String>
helper RulesetHeaders
  sealed =value merged
    value RulesetHeadersValueChoice
    expression RulesetHeadersValueExpression
  enumValue operation RulesetHeadersOperation required
helper RulesetHeadersValueChoice .value
  scalar value String required positional
helper RulesetHeadersValueExpression .expression
  scalar expression String required positional
helper RulesetHost
  scalar resolved bool
helper RulesetImmutable
  scalar cloudflare_only bool
  enumValue operation RulesetImmutableOperation required
helper RulesetIncludeAll .all
  scalar all bool required positional
helper RulesetIncludeList .list
  scalar list List<String> required positional
helper RulesetLogging
  scalar enabled bool
helper RulesetMatchStatusCode .statusCode
  scalar status_code num required positional
helper RulesetMatchStatusCodeRange .statusCodeRange
  helper status_code_range RulesetStatusCodeRange required positional
helper RulesetMatchedData
  scalar public_key String required
helper RulesetMaxAge
  scalar cloudflare_only bool
  enumValue operation RulesetImmutableOperation required
  scalar value num
helper RulesetMustRevalidate
  scalar cloudflare_only bool
  enumValue operation RulesetImmutableOperation required
helper RulesetMustUnderstand
  scalar cloudflare_only bool
  enumValue operation RulesetImmutableOperation required
helper RulesetNoCache
  scalar cloudflare_only bool
  enumValue operation RulesetImmutableOperation required
  scalar qualifiers List<String>
helper RulesetNoStore
  scalar cloudflare_only bool
  enumValue operation RulesetImmutableOperation required
helper RulesetNoTransform
  scalar cloudflare_only bool
  enumValue operation RulesetImmutableOperation required
helper RulesetOrigin
  scalar host String
  scalar port num
helper RulesetOriginRangeRequests
  enumValue mode RulesetOriginRangeRequestsMode required
helper RulesetOverrides
  scalar action String
  scalar enabled bool
  enumValue sensitivity_level RulesetSensitivityLevel
  helper categories RulesetCategories repeated
  helper rules RulesetOverridesRules repeated
helper RulesetOverridesRules
  scalar action String
  scalar enabled bool
  scalar id String required
  scalar score_threshold num
  enumValue sensitivity_level RulesetSensitivityLevel
helper RulesetPathExpression .expression
  scalar expression String required positional
helper RulesetPathValue .value
  scalar value String required positional
helper RulesetPrivate
  scalar cloudflare_only bool
  enumValue operation RulesetImmutableOperation required
  scalar qualifiers List<String>
helper RulesetProxyRevalidate
  scalar cloudflare_only bool
  enumValue operation RulesetImmutableOperation required
helper RulesetPublic
  scalar cloudflare_only bool
  enumValue operation RulesetImmutableOperation required
helper RulesetQueryExpression .expression
  scalar expression String required positional
helper RulesetQueryStringExclude .exclude
  sealed exclude required positional
    list RulesetExcludeList
    all RulesetExcludeAll
helper RulesetQueryStringInclude .include
  sealed include required positional
    list RulesetIncludeList
    all RulesetIncludeAll
helper RulesetQueryValue .value
  scalar value String required positional
helper RulesetRatelimit
  scalar characteristics List<String> required
  scalar counting_expression String
  scalar mitigation_timeout num
  scalar period num required
  scalar requests_per_period num
  scalar requests_to_origin bool
  scalar score_per_period num
  scalar score_response_header_name String
helper RulesetRawResponseFields
  scalar name String required
  scalar preserve_duplicates bool
helper RulesetRequestFields
  scalar name String required
helper RulesetResponse
  scalar content String required
  scalar content_type String required
  scalar status_code num required
helper RulesetResponseFields
  scalar name String required
  scalar preserve_duplicates bool
helper RulesetRules
  enumValue action RulesetAction required
  scalar description String
  scalar enabled bool
  scalar expression String required
  scalar ref String
  helper action_parameters RulesetActionParameters
  helper exposed_credential_check RulesetExposedCredentialCheck
  helper logging RulesetLogging
  helper ratelimit RulesetRatelimit
helper RulesetSMaxage
  scalar cloudflare_only bool
  enumValue operation RulesetImmutableOperation required
  scalar value num
helper RulesetScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper RulesetScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper RulesetServeStale
  scalar disable_stale_while_updating bool
helper RulesetSni
  scalar value String required
helper RulesetSourceFromList .fromList
  helper from_list RulesetFromList required positional
helper RulesetSourceFromValue .fromValue
  helper from_value RulesetFromValue required positional
helper RulesetStaleIfError
  scalar cloudflare_only bool
  enumValue operation RulesetImmutableOperation required
  scalar value num
helper RulesetStaleWhileRevalidate
  scalar cloudflare_only bool
  enumValue operation RulesetImmutableOperation required
  scalar value num
helper RulesetStatusCodeRange
  scalar from num
  scalar to num
helper RulesetStatusCodeTtl
  sealed =match required merged
    status_code_range RulesetMatchStatusCodeRange
    status_code RulesetMatchStatusCode
  scalar value num required
helper RulesetTargetUrlExpression .expression
  scalar expression String required positional
helper RulesetTargetUrlValue .value
  scalar value String required positional
helper RulesetTransformedRequestFields
  scalar name String required
helper RulesetUri
  sealed path
    value RulesetPathValue
    expression RulesetPathExpression
  sealed query
    value RulesetQueryValue
    expression RulesetQueryExpression
helper RulesetUser
  scalar device_type bool
  scalar geo bool
  scalar lang bool
helper RulesetValueExpression .expression
  scalar expression String required positional
helper RulesetValueValues .values
  scalar values List<String> required positional
helper RulesetVary
  helper default=defaultCase RulesetDefault required
  helper headers RulesetVaryHeaders keyed
helper RulesetVaryHeaders
  enumValue action RulesetDefaultAction required
  scalar languages List<String>
  scalar media_types List<String>
helper ShareExcludedRecipients
  reference account_id CloudflareAccount id required
helper ShareRecipients
  reference organization_id CloudflareOrganization id
  scalar recipient_account_id String
helper ShareResources
  scalar meta String required
  scalar resource_account_id String required
  scalar resource_id String required
  enumValue resource_type ShareResourceType required
helper SnippetMetadata
  scalar main_module String required
helper SnippetRules
  scalar description String
  scalar enabled bool
  scalar expression String required
  reference snippet_name CloudflareSnippet snippet_name required
helper SnippetsMetadata
  scalar main_module String required
helper SpectrumApplicationDns
  scalar name String
  enumValue type SpectrumApplicationDnsType
helper SpectrumApplicationEdgeIps
  enumValue connectivity SpectrumApplicationConnectivity
  scalar ips List<String>
  enumValue type SpectrumApplicationEdgeIpsType
helper SpectrumApplicationOriginDns
  scalar name String
  scalar ttl num
  enumValue type SpectrumApplicationOriginDnsType
helper StreamLiveInputRecording
  scalar allowed_origins List<String>
  scalar hide_live_viewer_count bool
  enumValue mode StreamLiveInputMode
  scalar require_signed_urls bool
  scalar timeout_seconds num
helper StreamPublicDetails
  scalar channel_link String
  scalar logo String
  scalar share_link String
  scalar title String
helper TokenValidationConfigCredentials
  helper keys TokenValidationConfigKeys required repeated
helper TokenValidationConfigKeys
  enumValue alg TokenValidationConfigAlg required
  enumValue crv TokenValidationConfigCrv
  scalar e String
  scalar k String
  scalar kid String required
  enumValue kty TokenValidationConfigKty required
  scalar n String
  scalar x String
  scalar y String
helper TokenValidationRulesExclude
  reference operation_ids CloudflareApiShieldOperation id repeated bare
helper TokenValidationRulesInclude
  scalar host List<String>
helper TokenValidationRulesPosition
  scalar after String
  scalar before String
  scalar index num
helper TokenValidationRulesSelector
  helper exclude TokenValidationRulesExclude repeated
  helper include TokenValidationRulesInclude repeated
helper UserAgentBlockingRuleConfiguration
  enumValue target UserAgentBlockingRuleTarget
  scalar value String
helper UserGroupMembers
  reference id CloudflareAccountMember id required
helper UserGroupPermissionGroups
  scalar id String required
helper UserGroupPolicies
  enumValue access UserGroupAccess required
  helper permission_groups UserGroupPermissionGroups required repeated
  helper resource_groups UserGroupResourceGroups required repeated
helper UserGroupResourceGroups
  scalar id String required
helper VulnerabilityScannerTargetEnvironmentTarget
  enumValue type VulnerabilityScannerTargetEnvironmentType required
  scalar zone_tag String required
helper WafPayloadLoggingKeyScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper WafPayloadLoggingKeyScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper WaitingRoomAdditionalRoutes
  scalar host String
  scalar path String
helper WaitingRoomCookieAttributes
  enumValue samesite WaitingRoomSamesite
  enumValue secure WaitingRoomSecure
helper WaitingRoomRules
  enumValue action WaitingRoomRulesAction required
  scalar description String
  scalar enabled bool
  scalar expression String required
helper WorkerAgents
  scalar enabled bool
  scalar head_sampling_rate num
  scalar persist bool
helper WorkerCacheOptions
  scalar cross_version_cache bool
  scalar enabled bool
helper WorkerEnv
  scalar type String required
helper WorkerIssues
  scalar enabled bool
helper WorkerLimits
  scalar cpu_ms num
  scalar subrequests num
helper WorkerLogs
  scalar destinations List<String>
  scalar enabled bool
  scalar head_sampling_rate num
  scalar invocation_logs bool
  scalar persist bool
helper WorkerObservability
  scalar enabled bool
  scalar head_sampling_rate num
  scalar redact_query_string bool
  helper agents WorkerAgents
  helper issues WorkerIssues
  helper logs WorkerLogs
  helper traces WorkerTraces
helper WorkerPlacement
  scalar host String
  scalar hostname String
  enumValue mode WorkerMode
  scalar region String
  helper target WorkerTarget repeated
helper WorkerPreviewsBaseConfig
  scalar logpush bool
  helper cache_options WorkerCacheOptions
  helper env WorkerEnv keyed
  helper limits WorkerLimits
  helper observability WorkerObservability
  helper placement WorkerPlacement
  helper tail_consumers WorkerTailConsumers repeated
helper WorkerSubdomain
  scalar enabled bool
  scalar previews_enabled bool
helper WorkerTailConsumers
  scalar name String required
helper WorkerTarget
  scalar host String
  scalar hostname String
  scalar region String
helper WorkerTraces
  scalar destinations List<String>
  scalar enabled bool
  scalar head_sampling_rate num
  scalar persist bool
  enumValue propagation_policy WorkerPropagationPolicy
helper WorkerVersionAnnotations
  scalar workers_message String
  scalar workers_tag String
helper WorkerVersionAssets
  sealed =source merged
    directory WorkerVersionAssetsSourceDirectory
    jwt WorkerVersionAssetsSourceJwt
  helper config WorkerVersionConfig
helper WorkerVersionAssetsSourceDirectory .directory
  scalar directory String required positional
helper WorkerVersionAssetsSourceJwt .jwt
  scalar jwt String required positional
helper WorkerVersionBindings
  scalar algorithm String
  scalar allowed_destination_addresses List<String>
  scalar allowed_sender_addresses List<String>
  scalar app_id String
  scalar bucket_name String
  scalar certificate_id String
  scalar class_name String
  scalar database_id String
  scalar dataset String
  scalar destination_address String
  scalar dispatch_namespace String
  scalar entrypoint String
  scalar environment String
  enumValue format WorkerVersionFormat
  scalar id String
  enumValue identity WorkerVersionIdentity
  scalar index_name String
  scalar instance_name String
  scalar json String
  enumValue jurisdiction WorkerVersionJurisdiction
  scalar key_base64 String
  scalar key_jwk String
  scalar name String required
  scalar namespace String
  scalar namespace_id String
  scalar network_id String
  scalar old_name String
  scalar part String
  scalar pipeline String
  reference queue_name CloudflareQueue queue_name
  scalar script_name String
  scalar secret_name String
  scalar service String
  scalar service_id String
  scalar store_id String
  scalar stream String
  scalar text String
  scalar tunnel_id String
  enumValue type WorkerVersionBindingsType required
  scalar usages List<String>
  scalar version_id String
  reference workflow_name CloudflareWorkflow name
  helper outbound WorkerVersionOutbound
  helper simple WorkerVersionSimple
helper WorkerVersionCache
  scalar enabled bool required
helper WorkerVersionCacheOptions
  scalar cross_version_cache bool
  scalar enabled bool
helper WorkerVersionConfig
  scalar base_path String
  enumValue html_handling WorkerVersionHtmlHandling
  enumValue not_found_handling WorkerVersionNotFoundHandling
  scalar run_worker_first Object
helper WorkerVersionContainers
  scalar class_name String required
helper WorkerVersionContentBase64 .contentBase64
  scalar content_base64 String required positional
helper WorkerVersionContentFile .contentFile
  scalar content_file String required positional
helper WorkerVersionExports
  scalar container String
  scalar renamed_to String
  enumValue state WorkerVersionState
  enumValue storage WorkerVersionStorage
  scalar transfer_from String
  scalar transferred_to String
  enumValue type WorkerVersionExportsType required
  helper cache WorkerVersionCache
helper WorkerVersionLimits
  scalar cpu_ms num
  scalar subrequests num
helper WorkerVersionMigrations
  scalar deleted_classes List<String>
  scalar new_classes List<String>
  scalar new_sqlite_classes List<String>
  scalar new_tag String
  scalar old_tag String
  helper renamed_classes WorkerVersionRenamedClasses repeated
  helper steps WorkerVersionSteps repeated
  helper transferred_classes WorkerVersionTransferredClasses repeated
helper WorkerVersionModules
  sealed =content required merged
    content_base64 WorkerVersionContentBase64
    content_file WorkerVersionContentFile
  scalar content_type String required
  scalar name String required
helper WorkerVersionOutbound
  helper params WorkerVersionParams repeated
  helper worker WorkerVersionWorker
helper WorkerVersionPackageDependencies
  scalar installed_version String required
  scalar name String required
  scalar package_json_version String required
helper WorkerVersionParams
  scalar name String required
helper WorkerVersionPlacement
  scalar host String
  scalar hostname String
  enumValue mode WorkerVersionMode
  scalar region String
  helper target WorkerVersionTarget repeated
helper WorkerVersionRenamedClasses
  scalar from String
  scalar to String
helper WorkerVersionSimple
  scalar limit num required
  scalar mitigation_timeout num
  scalar period num required
helper WorkerVersionSteps
  scalar deleted_classes List<String>
  scalar new_classes List<String>
  scalar new_sqlite_classes List<String>
  helper renamed_classes WorkerVersionRenamedClasses repeated
  helper transferred_classes WorkerVersionTransferredClasses repeated
helper WorkerVersionTarget
  scalar host String
  scalar hostname String
  scalar region String
helper WorkerVersionTransferredClasses
  scalar from String
  scalar from_script String
  scalar to String
helper WorkerVersionWorker
  scalar entrypoint String
  scalar environment String
  scalar service String
helper WorkersCronTriggerSchedules
  scalar cron String required
helper WorkersDeploymentAnnotations
  scalar workers_message String
helper WorkersDeploymentCodeUpdateStrategy
  scalar max_delay num
  enumValue mode WorkersDeploymentMode required
helper WorkersDeploymentVersions
  scalar percentage num required
  reference version_id CloudflareWorkerVersion id required
helper WorkersScriptAgents
  scalar enabled bool
  scalar head_sampling_rate num
  scalar persist bool
helper WorkersScriptAnnotations
  scalar workers_message String
  scalar workers_tag String
helper WorkersScriptAssets
  sealed =source merged
    directory WorkersScriptSourceDirectory
    jwt WorkersScriptSourceJwt
  helper config WorkersScriptConfig
helper WorkersScriptBindings
  scalar algorithm String
  scalar allowed_destination_addresses List<String>
  scalar allowed_sender_addresses List<String>
  scalar app_id String
  scalar bucket_name String
  scalar certificate_id String
  scalar class_name String
  scalar database_id String
  scalar dataset String
  scalar destination_address String
  scalar dispatch_namespace String
  scalar entrypoint String
  scalar environment String
  enumValue format WorkersScriptFormat
  scalar id String
  scalar index_name String
  scalar instance_name String
  scalar json String
  enumValue jurisdiction WorkersScriptJurisdiction
  scalar key_base64 String
  scalar key_jwk String
  scalar name String required
  scalar namespace String
  scalar namespace_id String
  scalar network_id String
  scalar old_name String
  scalar part String
  scalar pipeline String
  reference queue_name CloudflareQueue queue_name
  scalar script_name String
  scalar secret_name String
  scalar service String
  scalar service_id String
  scalar store_id String
  scalar stream String
  scalar text String
  scalar tunnel_id String
  enumValue type WorkersScriptType required
  enumValue usages WorkersScriptUsages repeated bare
  scalar version_id String
  reference workflow_name CloudflareWorkflow name
  helper outbound WorkersScriptOutbound
  helper retry WorkersScriptRetry
  helper simple WorkersScriptSimple
helper WorkersScriptCache
  scalar enabled bool required
helper WorkersScriptCacheOptions
  scalar cross_version_cache bool
  scalar enabled bool
helper WorkersScriptCodeUpdateStrategy
  scalar max_delay num
  enumValue mode WorkersScriptCodeUpdateStrategyMode required
helper WorkersScriptConfig
  scalar base_path String
  scalar headers String
  enumValue html_handling WorkersScriptHtmlHandling
  enumValue not_found_handling WorkersScriptNotFoundHandling
  scalar redirects String
  scalar run_worker_first Object
  scalar serve_directly bool
helper WorkersScriptContentChoice .content
  scalar content String required positional
helper WorkersScriptContentFile .contentFile
  scalar content_file String required positional
helper WorkersScriptExports
  scalar type String required
  helper cache WorkersScriptCache
helper WorkersScriptFiles
  sealed =content required merged
    content_base64 WorkersScriptFilesContentBase64
    content_file WorkersScriptFilesContentFile
  scalar content_type String required
helper WorkersScriptFilesContentBase64 .contentBase64
  scalar content_base64 String required positional
helper WorkersScriptFilesContentFile .contentFile
  scalar content_file String required positional
helper WorkersScriptIssues
  scalar enabled bool
helper WorkersScriptLimits
  scalar cpu_ms num
  scalar subrequests num
helper WorkersScriptLogs
  scalar destinations List<String>
  scalar enabled bool required
  scalar head_sampling_rate num
  scalar invocation_logs bool required
  scalar persist bool
helper WorkersScriptMigrations
  scalar deleted_classes List<String>
  scalar new_classes List<String>
  scalar new_sqlite_classes List<String>
  scalar new_tag String
  scalar old_tag String
  helper renamed_classes WorkersScriptRenamedClasses repeated
  helper steps WorkersScriptSteps repeated
  helper transferred_classes WorkersScriptTransferredClasses repeated
helper WorkersScriptObservability
  scalar enabled bool required
  scalar head_sampling_rate num
  scalar redact_query_string bool
  helper agents WorkersScriptAgents
  helper issues WorkersScriptIssues
  helper logs WorkersScriptLogs
  helper traces WorkersScriptTraces
helper WorkersScriptOutbound
  helper params WorkersScriptParams repeated
  helper worker WorkersScriptWorker
helper WorkersScriptPackageDependencies
  scalar installed_version String required
  scalar name String required
  scalar package_json_version String required
helper WorkersScriptParams
  scalar name String required
helper WorkersScriptPlacement
  scalar host String
  scalar hostname String
  enumValue mode WorkersScriptPlacementMode
  scalar region String
  helper target WorkersScriptTarget repeated
helper WorkersScriptRenamedClasses
  scalar from String
  scalar to String
helper WorkersScriptRetry
  scalar max_attempts num
  scalar timeout_ms num
helper WorkersScriptSimple
  scalar limit num required
  scalar mitigation_timeout num
  scalar period num required
helper WorkersScriptSourceDirectory .directory
  scalar directory String required positional
helper WorkersScriptSourceJwt .jwt
  scalar jwt String required positional
helper WorkersScriptSteps
  scalar deleted_classes List<String>
  scalar new_classes List<String>
  scalar new_sqlite_classes List<String>
  helper renamed_classes WorkersScriptRenamedClasses repeated
  helper transferred_classes WorkersScriptTransferredClasses repeated
helper WorkersScriptTailConsumers
  scalar environment String
  scalar namespace String
  scalar service String required
helper WorkersScriptTarget
  scalar host String
  scalar hostname String
  scalar region String
helper WorkersScriptTraces
  scalar destinations List<String>
  scalar enabled bool
  scalar head_sampling_rate num
  scalar persist bool
  enumValue propagation_policy WorkersScriptPropagationPolicy
helper WorkersScriptTransferredClasses
  scalar from String
  scalar from_script String
  scalar to String
helper WorkersScriptWorker
  scalar entrypoint String
  scalar environment String
  scalar service String
helper WorkflowConcurrency
  scalar limit num
helper WorkflowDefaultRetention
  scalar error_retention Object
  scalar success_retention Object
helper WorkflowLimits
  scalar steps num
helper WorkflowSchedules
  scalar cron String required
helper ZeroTrustAccessAiControlsMcpPortalServers
  scalar default_disabled bool
  scalar on_behalf bool
  reference server_id CloudflareZeroTrustAccessAiControlsMcpServer id required
  helper updated_prompts ZeroTrustAccessAiControlsMcpPortalUpdatedPrompts repeated
  helper updated_tools ZeroTrustAccessAiControlsMcpPortalUpdatedTools repeated
helper ZeroTrustAccessAiControlsMcpPortalUpdatedPrompts
  scalar alias String
  scalar description String
  scalar enabled bool
  scalar name String required
helper ZeroTrustAccessAiControlsMcpPortalUpdatedTools
  scalar alias String
  scalar description String
  scalar enabled bool
  scalar name String required
helper ZeroTrustAccessAiControlsMcpServerUpdatedPrompts
  scalar alias String
  scalar description String
  scalar enabled bool
  scalar name String required
helper ZeroTrustAccessAiControlsMcpServerUpdatedTools
  scalar alias String
  scalar description String
  scalar enabled bool
  scalar name String required
helper ZeroTrustAccessApplicationAllowAllMethods .allowAllMethods
  scalar allow_all_methods bool required positional
helper ZeroTrustAccessApplicationAllowAllOrigins .allowAllOrigins
  scalar allow_all_origins bool required positional
helper ZeroTrustAccessApplicationAllowedMethodsChoice .allowedMethods
  enumValue allowed_methods ZeroTrustAccessApplicationAllowedMethods required repeated positional bare
helper ZeroTrustAccessApplicationAllowedOrigins .allowedOrigins
  scalar allowed_origins List<String> required positional
helper ZeroTrustAccessApplicationAnyValidServiceToken
helper ZeroTrustAccessApplicationAuthContext
  scalar ac_id String required
  scalar id String required
  reference identity_provider_id CloudflareZeroTrustAccessIdentityProvider id required
helper ZeroTrustAccessApplicationAuthMethod
  scalar auth_method String required
helper ZeroTrustAccessApplicationAuthentication
  scalar authorization_url String
  scalar client_id String
  scalar client_secret String
  scalar password String
  enumValue scheme ZeroTrustAccessApplicationScheme required
  scalar scopes List<String>
  scalar token String
  scalar token_url String
  scalar user String
helper ZeroTrustAccessApplicationAzureAd
  scalar id String required
  reference identity_provider_id CloudflareZeroTrustAccessIdentityProvider id required
helper ZeroTrustAccessApplicationCertificate
helper ZeroTrustAccessApplicationCommonName
  scalar common_name String required
helper ZeroTrustAccessApplicationConnectionRules
  helper rdp ZeroTrustAccessApplicationRdp
  helper ssh ZeroTrustAccessApplicationSsh
helper ZeroTrustAccessApplicationCorsHeaders
  sealed =requestHeaders merged
    allow_all_headers ZeroTrustAccessApplicationRequestHeadersAllowAllHeaders
    allowed_headers ZeroTrustAccessApplicationRequestHeadersAllowedHeaders
  sealed =methods required merged
    allow_all_methods ZeroTrustAccessApplicationAllowAllMethods
    allowed_methods ZeroTrustAccessApplicationAllowedMethodsChoice
  sealed =origins required merged
    allow_all_origins ZeroTrustAccessApplicationAllowAllOrigins
    allowed_origins ZeroTrustAccessApplicationAllowedOrigins
  scalar allow_credentials bool
  scalar max_age num
helper ZeroTrustAccessApplicationCustomAttributes
  scalar friendly_name String
  scalar name String
  enumValue name_format ZeroTrustAccessApplicationNameFormat
  scalar required bool
  helper source ZeroTrustAccessApplicationCustomAttributesSource
helper ZeroTrustAccessApplicationCustomAttributesSource
  scalar name String
  helper name_by_idp ZeroTrustAccessApplicationNameByIdp repeated
helper ZeroTrustAccessApplicationCustomClaims
  scalar name String
  scalar required bool
  enumValue scope ZeroTrustAccessApplicationCustomClaimsScope
  helper source ZeroTrustAccessApplicationCustomClaimsSource
helper ZeroTrustAccessApplicationCustomClaimsSource
  scalar name String
  scalar name_by_idp Map<String, String>
helper ZeroTrustAccessApplicationDestinations
  scalar cidr String
  scalar hostname String
  enumValue l4_protocol ZeroTrustAccessApplicationL4Protocol
  scalar mcp_server_id String
  scalar port_range String
  enumValue type ZeroTrustAccessApplicationDestinationsType
  scalar uri String
  scalar vnet_id String
  reference worker_id CloudflareWorker id
  helper overrides ZeroTrustAccessApplicationOverrides repeated
helper ZeroTrustAccessApplicationDevicePosture
  scalar integration_uid String required
helper ZeroTrustAccessApplicationDynamicClientRegistration
  scalar allow_any_on_localhost bool
  scalar allow_any_on_loopback bool
  scalar allowed_uris List<String>
  scalar enabled bool
helper ZeroTrustAccessApplicationEmail
  scalar email String required
helper ZeroTrustAccessApplicationEmailDomain
  scalar domain String required
helper ZeroTrustAccessApplicationEmailList
  scalar id String required
helper ZeroTrustAccessApplicationEveryone
helper ZeroTrustAccessApplicationExternalEvaluation
  scalar evaluate_url String required
  scalar keys_url String required
helper ZeroTrustAccessApplicationFooterLinks
  scalar name String required
  scalar url String required
helper ZeroTrustAccessApplicationGeo
  scalar country_code String required
helper ZeroTrustAccessApplicationGithubOrganization
  reference identity_provider_id CloudflareZeroTrustAccessIdentityProvider id required
  scalar name String required
  scalar team String
helper ZeroTrustAccessApplicationGrant
  scalar access_token_lifetime String
  scalar session_duration String
helper ZeroTrustAccessApplicationGroup
  scalar id String required
helper ZeroTrustAccessApplicationGsuite
  scalar email String required
  reference identity_provider_id CloudflareZeroTrustAccessIdentityProvider id required
helper ZeroTrustAccessApplicationHybridAndImplicitOptions
  scalar return_access_token_from_authorization_endpoint bool
  scalar return_id_token_from_authorization_endpoint bool
helper ZeroTrustAccessApplicationIp
  scalar ip String required
helper ZeroTrustAccessApplicationIpList
  scalar id String required
helper ZeroTrustAccessApplicationLandingPageDesign
  scalar button_color String
  scalar button_text_color String
  scalar image_url String
  scalar message String
  scalar title String
helper ZeroTrustAccessApplicationLinkedAppToken
  scalar app_uid String required
helper ZeroTrustAccessApplicationLoginMethod
  scalar id String required
helper ZeroTrustAccessApplicationMappings
  scalar enabled bool
  scalar filter String
  scalar schema String required
  enumValue strictness ZeroTrustAccessApplicationStrictness
  scalar transform_jsonata String
  helper operations ZeroTrustAccessApplicationOperations
helper ZeroTrustAccessApplicationMfaConfig
  enumValue allowed_authenticators ZeroTrustAccessApplicationAllowedAuthenticators repeated bare
  scalar mfa_disabled bool
  scalar session_duration String
helper ZeroTrustAccessApplicationNameByIdp
  scalar idp_id String
  scalar source_name String
helper ZeroTrustAccessApplicationOauthConfiguration
  scalar enabled bool
  helper dynamic_client_registration ZeroTrustAccessApplicationDynamicClientRegistration
  helper grant ZeroTrustAccessApplicationGrant
helper ZeroTrustAccessApplicationOidc
  scalar claim_name String required
  scalar claim_value String required
  reference identity_provider_id CloudflareZeroTrustAccessIdentityProvider id required
helper ZeroTrustAccessApplicationOkta
  reference identity_provider_id CloudflareZeroTrustAccessIdentityProvider id required
  scalar name String required
helper ZeroTrustAccessApplicationOperations
  scalar create bool
  scalar delete bool
  scalar update bool
helper ZeroTrustAccessApplicationOverrides
  enumValue behavior ZeroTrustAccessApplicationBehavior required
  scalar path_pattern String required
helper ZeroTrustAccessApplicationPolicies
  enumValue decision ZeroTrustAccessApplicationDecision
  sealed =policy required merged
    id ZeroTrustAccessApplicationPolicyId
    include ZeroTrustAccessApplicationPolicyInclude
  scalar name String
  scalar precedence num
  scalar session_duration String
  helper connection_rules ZeroTrustAccessApplicationConnectionRules
  helper exclude ZeroTrustAccessApplicationPoliciesExclude repeated
  helper mfa_config ZeroTrustAccessApplicationMfaConfig
  helper require ZeroTrustAccessApplicationPoliciesRequire repeated
helper ZeroTrustAccessApplicationPoliciesExclude
  helper any_valid_service_token ZeroTrustAccessApplicationAnyValidServiceToken
  helper auth_context ZeroTrustAccessApplicationAuthContext
  helper auth_method ZeroTrustAccessApplicationAuthMethod
  helper azure_ad ZeroTrustAccessApplicationAzureAd
  helper certificate ZeroTrustAccessApplicationCertificate
  helper common_name ZeroTrustAccessApplicationCommonName
  helper device_posture ZeroTrustAccessApplicationDevicePosture
  helper email ZeroTrustAccessApplicationEmail
  helper email_domain ZeroTrustAccessApplicationEmailDomain
  helper email_list ZeroTrustAccessApplicationEmailList
  helper everyone ZeroTrustAccessApplicationEveryone
  helper external_evaluation ZeroTrustAccessApplicationExternalEvaluation
  helper geo ZeroTrustAccessApplicationGeo
  helper github_organization ZeroTrustAccessApplicationGithubOrganization
  helper group ZeroTrustAccessApplicationGroup
  helper gsuite ZeroTrustAccessApplicationGsuite
  helper ip ZeroTrustAccessApplicationIp
  helper ip_list ZeroTrustAccessApplicationIpList
  helper linked_app_token ZeroTrustAccessApplicationLinkedAppToken
  helper login_method ZeroTrustAccessApplicationLoginMethod
  helper oidc ZeroTrustAccessApplicationOidc
  helper okta ZeroTrustAccessApplicationOkta
  helper saml ZeroTrustAccessApplicationSaml
  helper service_token ZeroTrustAccessApplicationServiceToken
helper ZeroTrustAccessApplicationPoliciesInclude
  helper any_valid_service_token ZeroTrustAccessApplicationAnyValidServiceToken
  helper auth_context ZeroTrustAccessApplicationAuthContext
  helper auth_method ZeroTrustAccessApplicationAuthMethod
  helper azure_ad ZeroTrustAccessApplicationAzureAd
  helper certificate ZeroTrustAccessApplicationCertificate
  helper common_name ZeroTrustAccessApplicationCommonName
  helper device_posture ZeroTrustAccessApplicationDevicePosture
  helper email ZeroTrustAccessApplicationEmail
  helper email_domain ZeroTrustAccessApplicationEmailDomain
  helper email_list ZeroTrustAccessApplicationEmailList
  helper everyone ZeroTrustAccessApplicationEveryone
  helper external_evaluation ZeroTrustAccessApplicationExternalEvaluation
  helper geo ZeroTrustAccessApplicationGeo
  helper github_organization ZeroTrustAccessApplicationGithubOrganization
  helper group ZeroTrustAccessApplicationGroup
  helper gsuite ZeroTrustAccessApplicationGsuite
  helper ip ZeroTrustAccessApplicationIp
  helper ip_list ZeroTrustAccessApplicationIpList
  helper linked_app_token ZeroTrustAccessApplicationLinkedAppToken
  helper login_method ZeroTrustAccessApplicationLoginMethod
  helper oidc ZeroTrustAccessApplicationOidc
  helper okta ZeroTrustAccessApplicationOkta
  helper saml ZeroTrustAccessApplicationSaml
  helper service_token ZeroTrustAccessApplicationServiceToken
helper ZeroTrustAccessApplicationPoliciesRequire
  helper any_valid_service_token ZeroTrustAccessApplicationAnyValidServiceToken
  helper auth_context ZeroTrustAccessApplicationAuthContext
  helper auth_method ZeroTrustAccessApplicationAuthMethod
  helper azure_ad ZeroTrustAccessApplicationAzureAd
  helper certificate ZeroTrustAccessApplicationCertificate
  helper common_name ZeroTrustAccessApplicationCommonName
  helper device_posture ZeroTrustAccessApplicationDevicePosture
  helper email ZeroTrustAccessApplicationEmail
  helper email_domain ZeroTrustAccessApplicationEmailDomain
  helper email_list ZeroTrustAccessApplicationEmailList
  helper everyone ZeroTrustAccessApplicationEveryone
  helper external_evaluation ZeroTrustAccessApplicationExternalEvaluation
  helper geo ZeroTrustAccessApplicationGeo
  helper github_organization ZeroTrustAccessApplicationGithubOrganization
  helper group ZeroTrustAccessApplicationGroup
  helper gsuite ZeroTrustAccessApplicationGsuite
  helper ip ZeroTrustAccessApplicationIp
  helper ip_list ZeroTrustAccessApplicationIpList
  helper linked_app_token ZeroTrustAccessApplicationLinkedAppToken
  helper login_method ZeroTrustAccessApplicationLoginMethod
  helper oidc ZeroTrustAccessApplicationOidc
  helper okta ZeroTrustAccessApplicationOkta
  helper saml ZeroTrustAccessApplicationSaml
  helper service_token ZeroTrustAccessApplicationServiceToken
helper ZeroTrustAccessApplicationPolicyId .id
  reference id CloudflareZeroTrustAccessPolicy id required positional
helper ZeroTrustAccessApplicationPolicyInclude .include
  helper include ZeroTrustAccessApplicationPoliciesInclude required repeated positional
helper ZeroTrustAccessApplicationRdp
  enumValue allowed_clipboard_local_to_remote_formats ZeroTrustAccessApplicationAllowedClipboardLocalToRemoteFormats repeated bare
  enumValue allowed_clipboard_remote_to_local_formats ZeroTrustAccessApplicationAllowedClipboardRemoteToLocalFormats repeated bare
helper ZeroTrustAccessApplicationRefreshTokenOptions
  scalar lifetime String
helper ZeroTrustAccessApplicationRequestHeadersAllowAllHeaders .allowAllHeaders
  scalar allow_all_headers bool required positional
helper ZeroTrustAccessApplicationRequestHeadersAllowedHeaders .allowedHeaders
  scalar allowed_headers List<String> required positional
helper ZeroTrustAccessApplicationSaasApp
  scalar access_token_lifetime String
  scalar allow_pkce_without_client_secret bool
  scalar app_launcher_url String
  enumValue auth_type ZeroTrustAccessApplicationAuthType
  scalar consumer_service_url String
  scalar default_relay_state String
  enumValue grant_types ZeroTrustAccessApplicationGrantTypes repeated bare
  scalar group_filter_regex String
  scalar idp_entity_id String
  enumValue name_id_format ZeroTrustAccessApplicationNameIdFormat
  scalar name_id_transform_jsonata String
  scalar redirect_uris List<String>
  scalar saml_attribute_transform_jsonata String
  enumValue scopes ZeroTrustAccessApplicationScopes repeated bare
  scalar sp_entity_id String
  scalar sso_endpoint String
  helper custom_attributes ZeroTrustAccessApplicationCustomAttributes repeated
  helper custom_claims ZeroTrustAccessApplicationCustomClaims repeated
  helper hybrid_and_implicit_options ZeroTrustAccessApplicationHybridAndImplicitOptions
  helper refresh_token_options ZeroTrustAccessApplicationRefreshTokenOptions
helper ZeroTrustAccessApplicationSaml
  scalar attribute_name String required
  scalar attribute_value String required
  reference identity_provider_id CloudflareZeroTrustAccessIdentityProvider id required
helper ZeroTrustAccessApplicationScimConfig
  scalar deactivate_on_delete bool
  scalar enabled bool
  reference idp_uid CloudflareZeroTrustAccessIdentityProvider id required
  scalar remote_uri String required
  helper authentication ZeroTrustAccessApplicationAuthentication
  helper mappings ZeroTrustAccessApplicationMappings repeated
helper ZeroTrustAccessApplicationScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper ZeroTrustAccessApplicationScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper ZeroTrustAccessApplicationServiceToken
  scalar token_id String required
helper ZeroTrustAccessApplicationSsh
  scalar allow_email_alias bool
  scalar usernames List<String> required
helper ZeroTrustAccessApplicationTargetAttributes
  scalar hostname List<String> required
helper ZeroTrustAccessApplicationTargetCriteria
  scalar port num required
  enumValue protocol ZeroTrustAccessApplicationProtocol required
  passthrough target_attributes Map<String, dynamic>
  helper exclude ZeroTrustAccessApplicationTargetCriteriaExclude
  helper include ZeroTrustAccessApplicationTargetCriteriaInclude
  helper require ZeroTrustAccessApplicationTargetCriteriaRequire
helper ZeroTrustAccessApplicationTargetCriteriaExclude
  passthrough tags Map<String, dynamic>
  helper target_attributes ZeroTrustAccessApplicationTargetAttributes
helper ZeroTrustAccessApplicationTargetCriteriaInclude
  passthrough tags Map<String, dynamic>
  helper target_attributes ZeroTrustAccessApplicationTargetAttributes
helper ZeroTrustAccessApplicationTargetCriteriaRequire
  passthrough tags Map<String, dynamic>
  helper target_attributes ZeroTrustAccessApplicationTargetAttributes
helper ZeroTrustAccessApplicationTargetsDestinations .destinations
  helper destinations ZeroTrustAccessApplicationDestinations required repeated positional
helper ZeroTrustAccessApplicationTargetsSelfHostedDomains .selfHostedDomains
  scalar self_hosted_domains List<String> required positional
helper ZeroTrustAccessGroup
  scalar id String required
helper ZeroTrustAccessGroupAnyValidServiceToken
helper ZeroTrustAccessGroupAuthContext
  scalar ac_id String required
  scalar id String required
  reference identity_provider_id CloudflareZeroTrustAccessIdentityProvider id required
helper ZeroTrustAccessGroupAuthMethod
  scalar auth_method String required
helper ZeroTrustAccessGroupAzureAd
  scalar id String required
  reference identity_provider_id CloudflareZeroTrustAccessIdentityProvider id required
helper ZeroTrustAccessGroupCertificate
helper ZeroTrustAccessGroupCloudflareAccountMember
  reference account_id CloudflareAccount id
helper ZeroTrustAccessGroupCommonName
  scalar common_name String required
helper ZeroTrustAccessGroupDevicePosture
  reference account_id CloudflareAccount id
  scalar integration_uid String required
helper ZeroTrustAccessGroupEmail
  scalar email String required
helper ZeroTrustAccessGroupEmailDomain
  scalar domain String required
helper ZeroTrustAccessGroupEmailList
  reference id CloudflareZeroTrustList id required
helper ZeroTrustAccessGroupEveryone
helper ZeroTrustAccessGroupExclude
  helper any_valid_service_token ZeroTrustAccessGroupAnyValidServiceToken
  helper auth_context ZeroTrustAccessGroupAuthContext
  helper auth_method ZeroTrustAccessGroupAuthMethod
  helper azure_ad ZeroTrustAccessGroupAzureAd
  helper certificate ZeroTrustAccessGroupCertificate
  helper cloudflare_account_member ZeroTrustAccessGroupCloudflareAccountMember
  helper common_name ZeroTrustAccessGroupCommonName
  helper device_posture ZeroTrustAccessGroupDevicePosture
  helper email ZeroTrustAccessGroupEmail
  helper email_domain ZeroTrustAccessGroupEmailDomain
  helper email_list ZeroTrustAccessGroupEmailList
  helper everyone ZeroTrustAccessGroupEveryone
  helper external_evaluation ZeroTrustAccessGroupExternalEvaluation
  helper geo ZeroTrustAccessGroupGeo
  helper github_organization ZeroTrustAccessGroupGithubOrganization
  helper group ZeroTrustAccessGroup
  helper gsuite ZeroTrustAccessGroupGsuite
  helper ip ZeroTrustAccessGroupIp
  helper ip_list ZeroTrustAccessGroupIpList
  helper linked_app_token ZeroTrustAccessGroupLinkedAppToken
  helper login_method ZeroTrustAccessGroupLoginMethod
  helper oidc ZeroTrustAccessGroupOidc
  helper okta ZeroTrustAccessGroupOkta
  helper saml ZeroTrustAccessGroupSaml
  helper service_token ZeroTrustAccessGroupServiceToken
  helper service_token_tag ZeroTrustAccessGroupServiceTokenTag
  helper user_risk_score ZeroTrustAccessGroupUserRiskScore
helper ZeroTrustAccessGroupExternalEvaluation
  scalar evaluate_url String required
  scalar keys_url String required
helper ZeroTrustAccessGroupGeo
  scalar country_code String required
helper ZeroTrustAccessGroupGithubOrganization
  reference identity_provider_id CloudflareZeroTrustAccessIdentityProvider id required
  scalar name String required
  scalar team String
helper ZeroTrustAccessGroupGsuite
  scalar email String required
  reference identity_provider_id CloudflareZeroTrustAccessIdentityProvider id required
helper ZeroTrustAccessGroupInclude
  helper any_valid_service_token ZeroTrustAccessGroupAnyValidServiceToken
  helper auth_context ZeroTrustAccessGroupAuthContext
  helper auth_method ZeroTrustAccessGroupAuthMethod
  helper azure_ad ZeroTrustAccessGroupAzureAd
  helper certificate ZeroTrustAccessGroupCertificate
  helper cloudflare_account_member ZeroTrustAccessGroupCloudflareAccountMember
  helper common_name ZeroTrustAccessGroupCommonName
  helper device_posture ZeroTrustAccessGroupDevicePosture
  helper email ZeroTrustAccessGroupEmail
  helper email_domain ZeroTrustAccessGroupEmailDomain
  helper email_list ZeroTrustAccessGroupEmailList
  helper everyone ZeroTrustAccessGroupEveryone
  helper external_evaluation ZeroTrustAccessGroupExternalEvaluation
  helper geo ZeroTrustAccessGroupGeo
  helper github_organization ZeroTrustAccessGroupGithubOrganization
  helper group ZeroTrustAccessGroup
  helper gsuite ZeroTrustAccessGroupGsuite
  helper ip ZeroTrustAccessGroupIp
  helper ip_list ZeroTrustAccessGroupIpList
  helper linked_app_token ZeroTrustAccessGroupLinkedAppToken
  helper login_method ZeroTrustAccessGroupLoginMethod
  helper oidc ZeroTrustAccessGroupOidc
  helper okta ZeroTrustAccessGroupOkta
  helper saml ZeroTrustAccessGroupSaml
  helper service_token ZeroTrustAccessGroupServiceToken
  helper service_token_tag ZeroTrustAccessGroupServiceTokenTag
  helper user_risk_score ZeroTrustAccessGroupUserRiskScore
helper ZeroTrustAccessGroupIp
  scalar ip String required
helper ZeroTrustAccessGroupIpList
  scalar id String required
helper ZeroTrustAccessGroupLinkedAppToken
  scalar app_uid String required
helper ZeroTrustAccessGroupLoginMethod
  scalar id String required
helper ZeroTrustAccessGroupOidc
  scalar claim_name String required
  scalar claim_value String required
  reference identity_provider_id CloudflareZeroTrustAccessIdentityProvider id required
helper ZeroTrustAccessGroupOkta
  reference identity_provider_id CloudflareZeroTrustAccessIdentityProvider id required
  scalar name String required
helper ZeroTrustAccessGroupRequire
  helper any_valid_service_token ZeroTrustAccessGroupAnyValidServiceToken
  helper auth_context ZeroTrustAccessGroupAuthContext
  helper auth_method ZeroTrustAccessGroupAuthMethod
  helper azure_ad ZeroTrustAccessGroupAzureAd
  helper certificate ZeroTrustAccessGroupCertificate
  helper cloudflare_account_member ZeroTrustAccessGroupCloudflareAccountMember
  helper common_name ZeroTrustAccessGroupCommonName
  helper device_posture ZeroTrustAccessGroupDevicePosture
  helper email ZeroTrustAccessGroupEmail
  helper email_domain ZeroTrustAccessGroupEmailDomain
  helper email_list ZeroTrustAccessGroupEmailList
  helper everyone ZeroTrustAccessGroupEveryone
  helper external_evaluation ZeroTrustAccessGroupExternalEvaluation
  helper geo ZeroTrustAccessGroupGeo
  helper github_organization ZeroTrustAccessGroupGithubOrganization
  helper group ZeroTrustAccessGroup
  helper gsuite ZeroTrustAccessGroupGsuite
  helper ip ZeroTrustAccessGroupIp
  helper ip_list ZeroTrustAccessGroupIpList
  helper linked_app_token ZeroTrustAccessGroupLinkedAppToken
  helper login_method ZeroTrustAccessGroupLoginMethod
  helper oidc ZeroTrustAccessGroupOidc
  helper okta ZeroTrustAccessGroupOkta
  helper saml ZeroTrustAccessGroupSaml
  helper service_token ZeroTrustAccessGroupServiceToken
  helper service_token_tag ZeroTrustAccessGroupServiceTokenTag
  helper user_risk_score ZeroTrustAccessGroupUserRiskScore
helper ZeroTrustAccessGroupSaml
  scalar attribute_name String required
  scalar attribute_value String required
  reference identity_provider_id CloudflareZeroTrustAccessIdentityProvider id required
helper ZeroTrustAccessGroupScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper ZeroTrustAccessGroupScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper ZeroTrustAccessGroupServiceToken
  scalar token_id String required
helper ZeroTrustAccessGroupServiceTokenTag
  scalar key String required
  scalar value String required
helper ZeroTrustAccessGroupUserRiskScore
  enumValue user_risk_score ZeroTrustAccessGroupUserRiskScoreUserRiskScore required repeated bare
helper ZeroTrustAccessIdentityProviderConfig
  scalar apps_domain String
  scalar attributes List<String>
  scalar auth_url String
  scalar authorization_server_id String
  scalar centrify_account String
  scalar centrify_app_id String
  scalar certs_url String
  scalar claims List<String>
  scalar client_id String
  scalar client_secret String
  scalar conditional_access_enabled bool
  scalar directory_id String
  scalar email_attribute_name String
  scalar email_claim_name String
  scalar enable_encryption bool
  scalar force_authn bool
  scalar idp_public_certs List<String>
  scalar issuer_url String
  scalar login_page_auto_prompt bool
  scalar max_sso_url_length num
  scalar metadata_url String
  scalar okta_account String
  scalar onelogin_account String
  scalar ping_env_id String
  scalar pkce_enabled bool
  enumValue prompt ZeroTrustAccessIdentityProviderPrompt
  scalar restrict_to_account_members bool
  scalar scopes List<String>
  scalar sign_request bool
  scalar sso_target_url String
  scalar support_groups bool
  scalar token_url String
  scalar use_login_hint bool
  helper header_attributes ZeroTrustAccessIdentityProviderHeaderAttributes repeated
helper ZeroTrustAccessIdentityProviderHeaderAttributes
  scalar attribute_name String
  scalar header_name String
helper ZeroTrustAccessIdentityProviderScimConfig
  scalar enabled bool
  enumValue identity_update_behavior ZeroTrustAccessIdentityProviderIdentityUpdateBehavior
  scalar seat_deprovision bool
  scalar user_deprovision bool
helper ZeroTrustAccessIdentityProviderScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper ZeroTrustAccessIdentityProviderScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper ZeroTrustAccessInfrastructureTargetIp
  helper ipv4 ZeroTrustAccessInfrastructureTargetIpv4
  helper ipv6 ZeroTrustAccessInfrastructureTargetIpv6
helper ZeroTrustAccessInfrastructureTargetIpv4
  scalar ip_addr String
  reference virtual_network_id CloudflareZeroTrustTunnelCloudflaredVirtualNetwork id
helper ZeroTrustAccessInfrastructureTargetIpv6
  scalar ip_addr String
  scalar virtual_network_id String
helper ZeroTrustAccessMtlsCertificateScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper ZeroTrustAccessMtlsCertificateScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper ZeroTrustAccessMtlsHostnameSettings
  scalar china_network bool required
  scalar client_certificate_forwarding bool required
  scalar hostname String required
helper ZeroTrustAccessMtlsHostnameSettingsScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper ZeroTrustAccessMtlsHostnameSettingsScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper ZeroTrustAccessPolicyAnyValidServiceToken
helper ZeroTrustAccessPolicyApprovalGroups
  scalar approvals_needed num required
  scalar email_addresses List<String>
  scalar email_list_uuid String
helper ZeroTrustAccessPolicyAuthContext
  scalar ac_id String required
  scalar id String required
  reference identity_provider_id CloudflareZeroTrustAccessIdentityProvider id required
helper ZeroTrustAccessPolicyAuthMethod
  scalar auth_method String required
helper ZeroTrustAccessPolicyAzureAd
  scalar id String required
  reference identity_provider_id CloudflareZeroTrustAccessIdentityProvider id required
helper ZeroTrustAccessPolicyCertificate
helper ZeroTrustAccessPolicyCloudflareAccountMember
  reference account_id CloudflareAccount id
helper ZeroTrustAccessPolicyCommonName
  scalar common_name String required
helper ZeroTrustAccessPolicyConnectionRules
  helper rdp ZeroTrustAccessPolicyRdp
helper ZeroTrustAccessPolicyDevicePosture
  reference account_id CloudflareAccount id
  scalar integration_uid String required
helper ZeroTrustAccessPolicyEmail
  scalar email String required
helper ZeroTrustAccessPolicyEmailDomain
  scalar domain String required
helper ZeroTrustAccessPolicyEmailList
  scalar id String required
helper ZeroTrustAccessPolicyEveryone
helper ZeroTrustAccessPolicyExclude
  helper any_valid_service_token ZeroTrustAccessPolicyAnyValidServiceToken
  helper auth_context ZeroTrustAccessPolicyAuthContext
  helper auth_method ZeroTrustAccessPolicyAuthMethod
  helper azure_ad ZeroTrustAccessPolicyAzureAd
  helper certificate ZeroTrustAccessPolicyCertificate
  helper cloudflare_account_member ZeroTrustAccessPolicyCloudflareAccountMember
  helper common_name ZeroTrustAccessPolicyCommonName
  helper device_posture ZeroTrustAccessPolicyDevicePosture
  helper email ZeroTrustAccessPolicyEmail
  helper email_domain ZeroTrustAccessPolicyEmailDomain
  helper email_list ZeroTrustAccessPolicyEmailList
  helper everyone ZeroTrustAccessPolicyEveryone
  helper external_evaluation ZeroTrustAccessPolicyExternalEvaluation
  helper geo ZeroTrustAccessPolicyGeo
  helper github_organization ZeroTrustAccessPolicyGithubOrganization
  helper group ZeroTrustAccessPolicyGroup
  helper gsuite ZeroTrustAccessPolicyGsuite
  helper ip ZeroTrustAccessPolicyIp
  helper ip_list ZeroTrustAccessPolicyIpList
  helper linked_app_token ZeroTrustAccessPolicyLinkedAppToken
  helper login_method ZeroTrustAccessPolicyLoginMethod
  helper oidc ZeroTrustAccessPolicyOidc
  helper okta ZeroTrustAccessPolicyOkta
  helper saml ZeroTrustAccessPolicySaml
  helper service_token ZeroTrustAccessPolicyServiceToken
  helper service_token_tag ZeroTrustAccessPolicyServiceTokenTag
  helper user_risk_score ZeroTrustAccessPolicyUserRiskScore
helper ZeroTrustAccessPolicyExternalEvaluation
  scalar evaluate_url String required
  scalar keys_url String required
helper ZeroTrustAccessPolicyGeo
  scalar country_code String required
helper ZeroTrustAccessPolicyGithubOrganization
  reference identity_provider_id CloudflareZeroTrustAccessIdentityProvider id required
  scalar name String required
  scalar team String
helper ZeroTrustAccessPolicyGroup
  reference id CloudflareZeroTrustAccessGroup id required
helper ZeroTrustAccessPolicyGsuite
  scalar email String required
  reference identity_provider_id CloudflareZeroTrustAccessIdentityProvider id required
helper ZeroTrustAccessPolicyInclude
  helper any_valid_service_token ZeroTrustAccessPolicyAnyValidServiceToken
  helper auth_context ZeroTrustAccessPolicyAuthContext
  helper auth_method ZeroTrustAccessPolicyAuthMethod
  helper azure_ad ZeroTrustAccessPolicyAzureAd
  helper certificate ZeroTrustAccessPolicyCertificate
  helper cloudflare_account_member ZeroTrustAccessPolicyCloudflareAccountMember
  helper common_name ZeroTrustAccessPolicyCommonName
  helper device_posture ZeroTrustAccessPolicyDevicePosture
  helper email ZeroTrustAccessPolicyEmail
  helper email_domain ZeroTrustAccessPolicyEmailDomain
  helper email_list ZeroTrustAccessPolicyEmailList
  helper everyone ZeroTrustAccessPolicyEveryone
  helper external_evaluation ZeroTrustAccessPolicyExternalEvaluation
  helper geo ZeroTrustAccessPolicyGeo
  helper github_organization ZeroTrustAccessPolicyGithubOrganization
  helper group ZeroTrustAccessPolicyGroup
  helper gsuite ZeroTrustAccessPolicyGsuite
  helper ip ZeroTrustAccessPolicyIp
  helper ip_list ZeroTrustAccessPolicyIpList
  helper linked_app_token ZeroTrustAccessPolicyLinkedAppToken
  helper login_method ZeroTrustAccessPolicyLoginMethod
  helper oidc ZeroTrustAccessPolicyOidc
  helper okta ZeroTrustAccessPolicyOkta
  helper saml ZeroTrustAccessPolicySaml
  helper service_token ZeroTrustAccessPolicyServiceToken
  helper service_token_tag ZeroTrustAccessPolicyServiceTokenTag
  helper user_risk_score ZeroTrustAccessPolicyUserRiskScore
helper ZeroTrustAccessPolicyIp
  scalar ip String required
helper ZeroTrustAccessPolicyIpList
  scalar id String required
helper ZeroTrustAccessPolicyLinkedAppToken
  scalar app_uid String required
helper ZeroTrustAccessPolicyLoginMethod
  scalar id String required
helper ZeroTrustAccessPolicyMfaConfig
  enumValue allowed_authenticators ZeroTrustAccessPolicyAllowedAuthenticators repeated bare
  scalar mfa_disabled bool
  scalar session_duration String
helper ZeroTrustAccessPolicyOidc
  scalar claim_name String required
  scalar claim_value String required
  reference identity_provider_id CloudflareZeroTrustAccessIdentityProvider id required
helper ZeroTrustAccessPolicyOkta
  reference identity_provider_id CloudflareZeroTrustAccessIdentityProvider id required
  scalar name String required
helper ZeroTrustAccessPolicyRdp
  enumValue allowed_clipboard_local_to_remote_formats ZeroTrustAccessPolicyAllowedClipboardLocalToRemoteFormats repeated bare
  enumValue allowed_clipboard_remote_to_local_formats ZeroTrustAccessPolicyAllowedClipboardRemoteToLocalFormats repeated bare
helper ZeroTrustAccessPolicyRequire
  helper any_valid_service_token ZeroTrustAccessPolicyAnyValidServiceToken
  helper auth_context ZeroTrustAccessPolicyAuthContext
  helper auth_method ZeroTrustAccessPolicyAuthMethod
  helper azure_ad ZeroTrustAccessPolicyAzureAd
  helper certificate ZeroTrustAccessPolicyCertificate
  helper cloudflare_account_member ZeroTrustAccessPolicyCloudflareAccountMember
  helper common_name ZeroTrustAccessPolicyCommonName
  helper device_posture ZeroTrustAccessPolicyDevicePosture
  helper email ZeroTrustAccessPolicyEmail
  helper email_domain ZeroTrustAccessPolicyEmailDomain
  helper email_list ZeroTrustAccessPolicyEmailList
  helper everyone ZeroTrustAccessPolicyEveryone
  helper external_evaluation ZeroTrustAccessPolicyExternalEvaluation
  helper geo ZeroTrustAccessPolicyGeo
  helper github_organization ZeroTrustAccessPolicyGithubOrganization
  helper group ZeroTrustAccessPolicyGroup
  helper gsuite ZeroTrustAccessPolicyGsuite
  helper ip ZeroTrustAccessPolicyIp
  helper ip_list ZeroTrustAccessPolicyIpList
  helper linked_app_token ZeroTrustAccessPolicyLinkedAppToken
  helper login_method ZeroTrustAccessPolicyLoginMethod
  helper oidc ZeroTrustAccessPolicyOidc
  helper okta ZeroTrustAccessPolicyOkta
  helper saml ZeroTrustAccessPolicySaml
  helper service_token ZeroTrustAccessPolicyServiceToken
  helper service_token_tag ZeroTrustAccessPolicyServiceTokenTag
  helper user_risk_score ZeroTrustAccessPolicyUserRiskScore
helper ZeroTrustAccessPolicySaml
  scalar attribute_name String required
  scalar attribute_value String required
  reference identity_provider_id CloudflareZeroTrustAccessIdentityProvider id required
helper ZeroTrustAccessPolicyServiceToken
  reference token_id CloudflareZeroTrustAccessServiceToken id required
helper ZeroTrustAccessPolicyServiceTokenTag
  scalar key String required
  scalar value String required
helper ZeroTrustAccessPolicyUserRiskScore
  enumValue user_risk_score ZeroTrustAccessPolicyUserRiskScoreUserRiskScore required repeated bare
helper ZeroTrustAccessServiceTokenScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper ZeroTrustAccessServiceTokenScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper ZeroTrustAccessShortLivedCertificateScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper ZeroTrustAccessShortLivedCertificateScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper ZeroTrustCasbIntegrationAnthropicAdminApiKey
  scalar api_key String required
  scalar tenant_id String
helper ZeroTrustCasbIntegrationAnthropicAdminApiKeyChoice .anthropicAdminApiKey
  helper anthropic_admin_api_key ZeroTrustCasbIntegrationAnthropicAdminApiKey required positional
helper ZeroTrustCasbIntegrationAnthropicComplianceApiKey
  scalar compliance_api_key String required
  scalar tenant_id String
helper ZeroTrustCasbIntegrationAnthropicComplianceApiKeyChoice .anthropicComplianceApiKey
  helper anthropic_compliance_api_key ZeroTrustCasbIntegrationAnthropicComplianceApiKey required positional
helper ZeroTrustCasbIntegrationAnthropicWorkspaceApiKey
  scalar api_key String required
  scalar tenant_id String required
helper ZeroTrustCasbIntegrationAnthropicWorkspaceApiKeyChoice .anthropicWorkspaceApiKey
  helper anthropic_workspace_api_key ZeroTrustCasbIntegrationAnthropicWorkspaceApiKey required positional
helper ZeroTrustCasbIntegrationAws
  helper aws_iam_role ZeroTrustCasbIntegrationAwsIamRole
helper ZeroTrustCasbIntegrationAwsIamRole
  scalar external_id String required
  scalar role_arn String required
helper ZeroTrustCasbIntegrationBox
  helper box_server_authentication ZeroTrustCasbIntegrationBoxServerAuthentication
helper ZeroTrustCasbIntegrationBoxServerAuthentication
  scalar enterprise_id String required
helper ZeroTrustCasbIntegrationChatgptComplianceApiKey
  scalar admin_api_key String required
  scalar compliance_api_key String required
  scalar organization_id String required
  scalar project_api_key String
  scalar project_id String
  scalar workspace_id String required
helper ZeroTrustCasbIntegrationChatgptStandardApiKey
  scalar admin_api_key String required
  scalar organization_id String required
  scalar project_api_key String
  scalar project_id String
helper ZeroTrustCasbIntegrationGoogleCloudPlatform
  helper google_cloud_platform_service_account ZeroTrustCasbIntegrationGoogleCloudPlatformServiceAccount
helper ZeroTrustCasbIntegrationGoogleCloudPlatformServiceAccount
  scalar service_account_key_json String required
helper ZeroTrustCasbIntegrationGoogleDomainWideDelegationServiceAccount
  scalar administrator_email String required
  scalar service_account_key_json String required
helper ZeroTrustCasbIntegrationGoogleWorkspace
  helper google_domain_wide_delegation_service_account ZeroTrustCasbIntegrationGoogleDomainWideDelegationServiceAccount
helper ZeroTrustCasbIntegrationOpenaiChatgptComplianceApiKey .chatgptComplianceApiKey
  helper chatgpt_compliance_api_key ZeroTrustCasbIntegrationChatgptComplianceApiKey required positional
helper ZeroTrustCasbIntegrationOpenaiChatgptStandardApiKey .chatgptStandardApiKey
  helper chatgpt_standard_api_key ZeroTrustCasbIntegrationChatgptStandardApiKey required positional
helper ZeroTrustCasbIntegrationVendorAnthropic .anthropic
  sealed anthropic required positional
    anthropic_admin_api_key ZeroTrustCasbIntegrationAnthropicAdminApiKeyChoice
    anthropic_compliance_api_key ZeroTrustCasbIntegrationAnthropicComplianceApiKeyChoice
    anthropic_workspace_api_key ZeroTrustCasbIntegrationAnthropicWorkspaceApiKeyChoice
helper ZeroTrustCasbIntegrationVendorAws .aws
  helper aws ZeroTrustCasbIntegrationAws required positional
helper ZeroTrustCasbIntegrationVendorBox .box
  helper box ZeroTrustCasbIntegrationBox required positional
helper ZeroTrustCasbIntegrationVendorGoogleCloudPlatform .googleCloudPlatform
  helper google_cloud_platform ZeroTrustCasbIntegrationGoogleCloudPlatform required positional
helper ZeroTrustCasbIntegrationVendorGoogleWorkspace .googleWorkspace
  helper google_workspace ZeroTrustCasbIntegrationGoogleWorkspace required positional
helper ZeroTrustCasbIntegrationVendorOpenai .openai
  sealed openai required positional
    chatgpt_compliance_api_key ZeroTrustCasbIntegrationOpenaiChatgptComplianceApiKey
    chatgpt_standard_api_key ZeroTrustCasbIntegrationOpenaiChatgptStandardApiKey
helper ZeroTrustCasbPolicyActions
  helper remediation_types ZeroTrustCasbPolicyRemediationTypes repeated
  helper webhook_configs ZeroTrustCasbPolicyWebhookConfigs repeated
helper ZeroTrustCasbPolicyRemediationTypes
  scalar remediation_type_id String required
helper ZeroTrustCasbPolicyWebhookConfigs
  scalar webhook_config_id String required
helper ZeroTrustCasbWebhookHeaders
  scalar key String required
  scalar value String
helper ZeroTrustCwsDomainAclEntries
  enumValue action ZeroTrustCwsDomainAclAction required
  scalar domain String required
helper ZeroTrustCwsPolicySetPolicies
  scalar enforce bool
  reference policy_id CloudflareZeroTrustCwsPolicy id required
helper ZeroTrustDeviceCustomProfileBrowserExtensionConfig
  enumValue proxy_control ZeroTrustDeviceCustomProfileProxyControl required
  scalar proxy_enabled bool required
helper ZeroTrustDeviceCustomProfileDnsSearchSuffixes
  scalar description String
  scalar suffix String required
helper ZeroTrustDeviceCustomProfileExclude
  scalar address String
  scalar description String
  scalar host String
helper ZeroTrustDeviceCustomProfileGlobalAcceleration
  scalar allow_manual_override bool
  scalar api_endpoints List<String> required
  scalar autoswitch bool
  scalar enabled bool required
  scalar masque_endpoints List<String> required
  scalar wireguard_endpoints List<String> required
helper ZeroTrustDeviceCustomProfileInclude
  scalar address String
  scalar description String
  scalar host String
helper ZeroTrustDeviceCustomProfileLocalDomainFallbackDomains
  scalar description String
  scalar dns_server List<String>
  scalar suffix String required
helper ZeroTrustDeviceCustomProfileServiceModeV2
  scalar mode String
  scalar port num
helper ZeroTrustDeviceCustomProfileSplitTunnelExclude .exclude
  helper exclude ZeroTrustDeviceCustomProfileExclude required repeated positional
helper ZeroTrustDeviceCustomProfileSplitTunnelInclude .include
  helper include ZeroTrustDeviceCustomProfileInclude required repeated positional
helper ZeroTrustDeviceCustomProfileVirtualNetworks
  reference allowed CloudflareZeroTrustTunnelCloudflaredVirtualNetwork id required repeated bare
  reference default=defaultCase CloudflareZeroTrustTunnelCloudflaredVirtualNetwork id required
helper ZeroTrustDeviceDefaultProfileDnsSearchSuffixes
  scalar description String
  scalar suffix String required
helper ZeroTrustDeviceDefaultProfileExclude
  scalar address String
  scalar description String
  scalar host String
helper ZeroTrustDeviceDefaultProfileGlobalAcceleration
  scalar allow_manual_override bool
  scalar api_endpoints List<String> required
  scalar autoswitch bool
  scalar enabled bool required
  scalar masque_endpoints List<String> required
  scalar wireguard_endpoints List<String> required
helper ZeroTrustDeviceDefaultProfileInclude
  scalar address String
  scalar description String
  scalar host String
helper ZeroTrustDeviceDefaultProfileLocalDomainFallbackDomains
  scalar description String
  scalar dns_server List<String>
  scalar suffix String required
helper ZeroTrustDeviceDefaultProfileServiceModeV2
  scalar mode String
  scalar port num
helper ZeroTrustDeviceDefaultProfileSplitTunnelExclude .exclude
  helper exclude ZeroTrustDeviceDefaultProfileExclude required repeated positional
helper ZeroTrustDeviceDefaultProfileSplitTunnelInclude .include
  helper include ZeroTrustDeviceDefaultProfileInclude required repeated positional
helper ZeroTrustDeviceDefaultProfileVirtualNetworks
  scalar allowed List<String>
  scalar default=defaultCase String
helper ZeroTrustDeviceDeploymentGroupsVersionConfig
  scalar target_environment String required
  scalar version String required
helper ZeroTrustDeviceManagedNetworksConfig
  scalar sha256 String
  scalar tls_sockaddr String required
helper ZeroTrustDevicePostureIntegrationConfig
  scalar access_client_id String
  scalar access_client_secret String
  scalar api_url String
  scalar auth_url String
  scalar client_id String
  scalar client_key String
  scalar client_secret String
  scalar customer_id String
helper ZeroTrustDevicePostureRuleInput
  scalar active_threats num
  enumValue auth_state ZeroTrustDevicePostureRuleAuthState repeated bare
  scalar certificate_id String
  scalar check_disks List<String>
  scalar check_private_key bool
  scalar cn String
  enumValue compliance_status ZeroTrustDevicePostureRuleComplianceStatus
  scalar connection_id String
  enumValue count_operator ZeroTrustDevicePostureRuleCountOperator
  scalar domain String
  scalar eid_last_seen String
  scalar enabled bool
  scalar exists bool
  enumValue extended_key_usage ZeroTrustDevicePostureRuleExtendedKeyUsage repeated bare
  scalar id String
  scalar infected bool
  scalar is_active bool
  scalar issue_count String
  scalar last_seen String
  enumValue network_status ZeroTrustDevicePostureRuleNetworkStatus
  enumValue operating_system ZeroTrustDevicePostureRuleOperatingSystem
  enumValue operational_state ZeroTrustDevicePostureRuleOperationalState
  enumValue operator ZeroTrustDevicePostureRuleOperator
  scalar os String
  scalar os_distro_name String
  scalar os_distro_revision String
  scalar os_version_extra String
  scalar overall String
  scalar path String
  scalar require_all bool
  enumValue risk_level ZeroTrustDevicePostureRuleRiskLevel
  scalar score num
  enumValue score_operator ZeroTrustDevicePostureRuleScoreOperator
  scalar sensor_config String
  scalar sha256 String
  enumValue state ZeroTrustDevicePostureRuleState
  scalar subject_alternative_names List<String>
  scalar thumbprint String
  scalar total_score num
  scalar update_window_days num
  scalar version String
  enumValue version_operator ZeroTrustDevicePostureRuleVersionOperator
  helper locations ZeroTrustDevicePostureRuleLocations
helper ZeroTrustDevicePostureRuleLocations
  scalar paths List<String>
  enumValue trust_stores ZeroTrustDevicePostureRuleTrustStores repeated bare
helper ZeroTrustDevicePostureRuleMatch
  enumValue platform ZeroTrustDevicePostureRulePlatform
helper ZeroTrustDexTestData
  scalar host String
  scalar kind String
  scalar method String
helper ZeroTrustDexTestTargetPolicies
  reference id CloudflareZeroTrustDexRule id required
helper ZeroTrustDlpCustomEntryPattern
  scalar regex String required
  enumValue validation ZeroTrustDlpCustomEntryValidation
helper ZeroTrustDlpCustomProfileContextAwareness
  scalar enabled bool
  helper skip ZeroTrustDlpCustomProfileSkip
helper ZeroTrustDlpCustomProfileEntries
  scalar description String
  scalar enabled bool required
  scalar entry_id String
  scalar name String required
  helper pattern ZeroTrustDlpCustomProfilePattern required
helper ZeroTrustDlpCustomProfilePattern
  scalar regex String required
  enumValue validation ZeroTrustDlpCustomProfileValidation
helper ZeroTrustDlpCustomProfileSensitivityLevels
  scalar group_id String required
  scalar level_id String required
helper ZeroTrustDlpCustomProfileSharedEntries
  scalar enabled bool required
  scalar entry_id String required
  enumValue entry_type ZeroTrustDlpCustomProfileEntryType required
helper ZeroTrustDlpCustomProfileSkip
  scalar files bool
helper ZeroTrustDlpDataClassSensitivityLevels
  reference group_id CloudflareZeroTrustDlpSensitivityGroup id required
  reference level_id CloudflareZeroTrustDlpSensitivityLevel id required
helper ZeroTrustDlpEntryPattern
  scalar regex String required
  enumValue validation ZeroTrustDlpEntryValidation
helper ZeroTrustDlpPredefinedProfileEntries
  scalar enabled bool required
  scalar id String required
helper ZeroTrustDlpProximityValidatorWords
  enumValue weight ZeroTrustDlpProximityValidatorWeight required
  scalar word String required
helper ZeroTrustDlpSettingsPayloadLogging
  enumValue masking_level ZeroTrustDlpSettingsMaskingLevel
  scalar public_key String
helper ZeroTrustDnsLocationDoh
  scalar enabled bool
  scalar require_token bool
  helper networks ZeroTrustDnsLocationNetworks repeated
helper ZeroTrustDnsLocationDot
  scalar enabled bool
  helper networks ZeroTrustDnsLocationNetworks repeated
helper ZeroTrustDnsLocationEndpoints
  helper doh ZeroTrustDnsLocationDoh required
  helper dot ZeroTrustDnsLocationDot required
  helper ipv4 ZeroTrustDnsLocationIpv4 required
  helper ipv6 ZeroTrustDnsLocationIpv6 required
helper ZeroTrustDnsLocationIpv4
  scalar enabled bool
helper ZeroTrustDnsLocationIpv6
  scalar enabled bool
  helper networks ZeroTrustDnsLocationNetworks repeated
helper ZeroTrustDnsLocationMaxTtl
  enumValue mode ZeroTrustDnsLocationMode required
  scalar ttl_secs num
helper ZeroTrustDnsLocationNetworks
  scalar network String required
helper ZeroTrustGatewayLoggingDns
  scalar log_all bool
  scalar log_blocks bool
helper ZeroTrustGatewayLoggingHttp
  scalar log_all bool
  scalar log_blocks bool
helper ZeroTrustGatewayLoggingL4
  scalar log_all bool
  scalar log_blocks bool
helper ZeroTrustGatewayLoggingSettingsByRuleType
  helper dns ZeroTrustGatewayLoggingDns
  helper http ZeroTrustGatewayLoggingHttp
  helper l4 ZeroTrustGatewayLoggingL4
helper ZeroTrustGatewayPolicyBisoAdminControls
  enumValue copy ZeroTrustGatewayPolicyCopy
  scalar dcp bool
  scalar dd bool
  scalar dk bool
  enumValue download ZeroTrustGatewayPolicyDownload
  scalar dp bool
  scalar du bool
  enumValue keyboard ZeroTrustGatewayPolicyKeyboard
  enumValue paste ZeroTrustGatewayPolicyPaste
  enumValue printing ZeroTrustGatewayPolicyPrinting
  enumValue upload ZeroTrustGatewayPolicyUpload
  enumValue version ZeroTrustGatewayPolicyBisoAdminControlsVersion
  scalar wm_id String
helper ZeroTrustGatewayPolicyBlockPage
  scalar include_context bool
  scalar target_uri String required
helper ZeroTrustGatewayPolicyCheckSession
  scalar duration String
  scalar enforce bool
helper ZeroTrustGatewayPolicyDnsResolvers
  helper ipv4 ZeroTrustGatewayPolicyIpv4 repeated
  helper ipv6 ZeroTrustGatewayPolicyIpv6 repeated
helper ZeroTrustGatewayPolicyEgress
  scalar ipv4 String
  scalar ipv4_fallback String
  scalar ipv6 String
helper ZeroTrustGatewayPolicyExpiration
  scalar duration num
  scalar expires_at String required
helper ZeroTrustGatewayPolicyForensicCopy
  scalar enabled bool
helper ZeroTrustGatewayPolicyForward
  reference worker_id CloudflareWorker id required
helper ZeroTrustGatewayPolicyIpv4
  scalar ip String required
  scalar port num
  scalar route_through_private_network bool
  scalar vnet_id String
helper ZeroTrustGatewayPolicyIpv6
  scalar ip String required
  scalar port num
  scalar route_through_private_network bool
  scalar vnet_id String
helper ZeroTrustGatewayPolicyL4override
  scalar ip String
  scalar port num
helper ZeroTrustGatewayPolicyNotificationSettings
  scalar enabled bool
  scalar include_context bool
  scalar msg String
  scalar support_url String
helper ZeroTrustGatewayPolicyPayloadLog
  scalar enabled bool
helper ZeroTrustGatewayPolicyQuarantine
  enumValue file_types ZeroTrustGatewayPolicyFileTypes repeated bare
helper ZeroTrustGatewayPolicyRedirect
  scalar include_context bool
  scalar preserve_path_and_query bool
  scalar target_uri String required
helper ZeroTrustGatewayPolicyResolveDnsInternally
  enumValue fallback ZeroTrustGatewayPolicyFallback
  reference view_id CloudflareAccountDnsSettingsInternalView id
helper ZeroTrustGatewayPolicyRuleSettings
  passthrough add_headers Map<String, dynamic>
  scalar allow_child_bypass bool
  scalar block_page_enabled bool
  scalar block_reason String
  scalar bypass_parent_rule bool
  scalar delete_headers List<String>
  scalar ignore_cname_category_matches bool
  scalar insecure_disable_dnssec_validation bool
  scalar ip_categories bool
  scalar ip_indicator_feeds bool
  scalar override_host String
  scalar override_ips List<String>
  scalar resolve_dns_through_cloudflare bool
  passthrough set_headers Map<String, dynamic>
  helper biso_admin_controls ZeroTrustGatewayPolicyBisoAdminControls
  helper block_page ZeroTrustGatewayPolicyBlockPage
  helper check_session ZeroTrustGatewayPolicyCheckSession
  helper dns_resolvers ZeroTrustGatewayPolicyDnsResolvers
  helper egress ZeroTrustGatewayPolicyEgress
  helper forensic_copy ZeroTrustGatewayPolicyForensicCopy
  helper forward ZeroTrustGatewayPolicyForward
  helper l4override ZeroTrustGatewayPolicyL4override
  helper notification_settings ZeroTrustGatewayPolicyNotificationSettings
  helper payload_log ZeroTrustGatewayPolicyPayloadLog
  helper quarantine ZeroTrustGatewayPolicyQuarantine
  helper redirect ZeroTrustGatewayPolicyRedirect
  helper resolve_dns_internally ZeroTrustGatewayPolicyResolveDnsInternally
  helper untrusted_cert ZeroTrustGatewayPolicyUntrustedCert
helper ZeroTrustGatewayPolicySchedule
  scalar fri String
  scalar mon String
  scalar sat String
  scalar sun String
  scalar thu String
  scalar time_zone String
  scalar tue String
  scalar wed String
helper ZeroTrustGatewayPolicyUntrustedCert
  enumValue action ZeroTrustGatewayPolicyUntrustedCertAction
helper ZeroTrustGatewaySettings
  scalar max_ttl_secs num
  helper activity_log ZeroTrustGatewaySettingsActivityLog
  helper antivirus ZeroTrustGatewaySettingsAntivirus
  helper block_page ZeroTrustGatewaySettingsBlockPage
  helper body_scanning ZeroTrustGatewaySettingsBodyScanning
  helper browser_isolation ZeroTrustGatewaySettingsBrowserIsolation
  helper certificate ZeroTrustGatewaySettingsCertificate
  helper custom_certificate ZeroTrustGatewaySettingsCustomCertificate
  helper extended_email_matching ZeroTrustGatewaySettingsExtendedEmailMatching
  helper fips ZeroTrustGatewaySettingsFips
  helper host_selector ZeroTrustGatewaySettingsHostSelector
  helper inspection ZeroTrustGatewaySettingsInspection
  helper protocol_detection ZeroTrustGatewaySettingsProtocolDetection
  helper regions ZeroTrustGatewaySettingsRegions keyed
  helper sandbox ZeroTrustGatewaySettingsSandbox
  helper tls_decrypt ZeroTrustGatewaySettingsTlsDecrypt
helper ZeroTrustGatewaySettingsActivityLog
  scalar enabled bool
helper ZeroTrustGatewaySettingsAntivirus
  scalar enabled_download_phase bool
  scalar enabled_upload_phase bool
  scalar fail_closed bool
  helper notification_settings ZeroTrustGatewaySettingsNotificationSettings
helper ZeroTrustGatewaySettingsBlockPage
  scalar background_color String
  scalar enabled bool
  scalar footer_text String
  scalar header_text String
  scalar include_context bool
  scalar logo_path String
  scalar mailto_address String
  scalar mailto_subject String
  enumValue mode ZeroTrustGatewaySettingsBlockPageMode
  scalar name String
  scalar read_only bool
  scalar source_account String
  scalar suppress_footer bool
  scalar target_uri String
  scalar version num
helper ZeroTrustGatewaySettingsBodyScanning
  enumValue inspection_mode ZeroTrustGatewaySettingsBodyScanningInspectionMode
helper ZeroTrustGatewaySettingsBrowserIsolation
  scalar non_identity_enabled bool
  scalar url_browser_isolation_enabled bool
helper ZeroTrustGatewaySettingsCertificate
  scalar id String required
helper ZeroTrustGatewaySettingsCustomCertificate
  scalar binding_status String
  scalar enabled bool required
  scalar id String
  scalar updated_at String
helper ZeroTrustGatewaySettingsExtendedEmailMatching
  scalar enabled bool
helper ZeroTrustGatewaySettingsFips
  scalar tls bool
helper ZeroTrustGatewaySettingsHostSelector
  scalar enabled bool
helper ZeroTrustGatewaySettingsInspection
  enumValue mode ZeroTrustGatewaySettingsProxyInspectionMode
helper ZeroTrustGatewaySettingsNotificationSettings
  scalar enabled bool
  scalar include_context bool
  scalar msg String
  scalar support_url String
helper ZeroTrustGatewaySettingsProtocolDetection
  scalar enabled bool
helper ZeroTrustGatewaySettingsRegions
  helper certificate ZeroTrustGatewaySettingsCertificate
  helper tls_decrypt ZeroTrustGatewaySettingsTlsDecrypt
helper ZeroTrustGatewaySettingsSandbox
  scalar enabled bool
  enumValue fallback_action ZeroTrustGatewaySettingsFallbackAction
helper ZeroTrustGatewaySettingsTlsDecrypt
  scalar enabled bool
helper ZeroTrustListItems
  scalar description String
  scalar value String
helper ZeroTrustOrganizationCustomPages
  scalar forbidden String
  scalar identity_denied String
helper ZeroTrustOrganizationLoginDesign
  scalar background_color String
  scalar footer_text String
  scalar header_text String
  scalar logo_path String
  scalar text_color String
helper ZeroTrustOrganizationMfaConfig
  enumValue allowed_authenticators ZeroTrustOrganizationAllowedAuthenticators repeated bare
  scalar amr_matching_session_duration String
  scalar required_aaguids String
  scalar session_duration String
helper ZeroTrustOrganizationMfaPivKeyRequirements
  enumValue pin_policy ZeroTrustOrganizationPinPolicy
  scalar require_fips_device bool
  scalar ssh_key_size List<num>
  enumValue ssh_key_type ZeroTrustOrganizationSshKeyType repeated bare
  enumValue touch_policy ZeroTrustOrganizationTouchPolicy
helper ZeroTrustOrganizationScopeAccountId .accountId
  reference account_id CloudflareAccount id required positional
helper ZeroTrustOrganizationScopeZoneId .zoneId
  reference zone_id CloudflareZone id required positional
helper ZeroTrustOrganizationServiceTokenInactivity
  enumValue action ZeroTrustOrganizationAction required
  scalar enabled bool required
  scalar inactivity_threshold_days num required
helper ZeroTrustRiskBehaviorBehaviors
  scalar enabled bool required
  scalar points num
  enumValue risk_level ZeroTrustRiskBehaviorRiskLevel
helper ZeroTrustTunnelCloudflaredConfig
  helper ingress ZeroTrustTunnelCloudflaredConfigIngress repeated
  helper origin_request ZeroTrustTunnelCloudflaredConfigOriginRequest
helper ZeroTrustTunnelCloudflaredConfigAccess
  scalar aud_tag List<String> required
  scalar required bool
  scalar team_name String required
helper ZeroTrustTunnelCloudflaredConfigIngress
  scalar hostname String
  scalar path String
  scalar service String required
  helper origin_request ZeroTrustTunnelCloudflaredConfigOriginRequest
helper ZeroTrustTunnelCloudflaredConfigOriginRequest
  scalar ca_pool String
  scalar connect_timeout num
  scalar disable_chunked_encoding bool
  scalar http2_origin bool
  scalar http_host_header String
  scalar keep_alive_connections num
  scalar keep_alive_timeout num
  scalar match_sn_ito_host bool
  scalar no_happy_eyeballs bool
  scalar no_tls_verify bool
  scalar origin_server_name String
  scalar proxy_type String
  scalar tcp_keep_alive num
  scalar tls_timeout num
  helper access ZeroTrustTunnelCloudflaredConfigAccess
helper ZeroTrustTunnelWarpConnectorConfig
  scalar fnr_id String
  helper vips ZeroTrustTunnelWarpConnectorConfigVips repeated
  helper vips_previous ZeroTrustTunnelWarpConnectorConfigVipsPrevious repeated
helper ZeroTrustTunnelWarpConnectorConfigVips
  scalar address String required
helper ZeroTrustTunnelWarpConnectorConfigVipsPrevious
  scalar address String required
helper ZoneAccount
  scalar id String
helper ZoneCacheVariantsValue
  scalar avif List<String>
  scalar bmp List<String>
  scalar gif List<String>
  scalar jp2 List<String>
  scalar jpeg List<String>
  scalar jpg List<String>
  scalar jpg2 List<String>
  scalar png List<String>
  scalar tif List<String>
  scalar tiff List<String>
  scalar webp List<String>
helper ZoneDnsSettingsInternalDns
  scalar reference_zone_id String
helper ZoneDnsSettingsNameservers
  scalar nameserver_set_id String
  scalar ns_set num
  enumValue type ZoneDnsSettingsType required
helper ZoneDnsSettingsSoa
  scalar expire num
  scalar min_ttl num
  scalar mname String
  scalar refresh num
  scalar retry num
  scalar rname String
  scalar ttl num
helper ZoneLockdownConfigurations
  enumValue target ZoneLockdownTarget
  scalar value String
helper ZoneSubscriptionRatePlan
  enumValue id ZoneSubscriptionRatePlanId
  scalar scope String
helper ZoneTracingRules
  enumValue action ZoneTracingRulesAction required
  scalar description String required
  scalar enabled bool required
  scalar expression String required
  helper action_parameters ZoneTracingRulesActionParameters required
helper ZoneTracingRulesActionParameters
  scalar sampling_ratio num required
enum AccessRuleMode
  block block
  challenge challenge
  whitelist whitelist
  js_challenge jsChallenge
  managed_challenge managedChallenge
enum AccessRuleTarget
  ip ip
  ip6 ip6
  ip_range ipRange
  asn asn
  country country
enum AccountDnsSettingsType
  cloudflare.standard cloudflareStandard
  cloudflare.advanced cloudflareAdvanced
  cloudflare.standard.random cloudflareStandardRandom
  custom.account customAccount
  custom.tenant customTenant
enum AccountDnsSettingsZoneMode
  standard standard
  cdn_only cdnOnly
  dns_only dnsOnly
enum AccountMemberPoliciesAccess
  allow allow
  deny deny
enum AccountMemberStatus
  accepted accepted
  pending pending
enum AccountSubscriptionFrequency
  weekly weekly
  monthly monthly
  quarterly quarterly
  yearly yearly
  not-applicable notApplicable
enum AccountTokenEffect
  allow allow
  deny deny
enum AccountTokenStatus
  active active
  disabled disabled
  expired expired
enum AccountType
  standard standard
  enterprise enterprise
enum AddressMapKind
  zone zone
  account account
enum AiGatewayAction
  BLOCK block
  FLAG flag
enum AiGatewayCheck
  REQUEST request
  RESPONSE response
enum AiGatewayContentType
  json json
  protobuf protobuf
enum AiGatewayDynamicRoutingLimitType
  count count
  cost cost
enum AiGatewayDynamicRoutingType
  start start
  conditional conditional
  percentage percentage
  rate rate
  model model
  end end
enum AiGatewayLimitType
  cost cost
enum AiGatewayLogManagementStrategy
  STOP_INSERTING stopInserting
  DELETE_OLDEST deleteOldest
enum AiGatewayMetadataMode
  partition partition
  filter filter
enum AiGatewayP1
  FLAG flag
  BLOCK block
enum AiGatewayPoliciesAction
  FLAG flag
  BLOCK block
enum AiGatewayProviderMode
  filter filter
enum AiGatewayRateLimitingTechnique
  fixed fixed
  sliding sliding
enum AiGatewayRetryBackoff
  constant constant
  linear linear
  exponential exponential
enum AiGatewayS1
  FLAG flag
  BLOCK block
enum AiGatewayS10
  FLAG flag
  BLOCK block
enum AiGatewayS11
  FLAG flag
  BLOCK block
enum AiGatewayS12
  FLAG flag
  BLOCK block
enum AiGatewayS13
  FLAG flag
  BLOCK block
enum AiGatewayS14
  FLAG flag
  BLOCK block
enum AiGatewayS2
  FLAG flag
  BLOCK block
enum AiGatewayS3
  FLAG flag
  BLOCK block
enum AiGatewayS4
  FLAG flag
  BLOCK block
enum AiGatewayS5
  FLAG flag
  BLOCK block
enum AiGatewayS6
  FLAG flag
  BLOCK block
enum AiGatewayS7
  FLAG flag
  BLOCK block
enum AiGatewayS8
  FLAG flag
  BLOCK block
enum AiGatewayS9
  FLAG flag
  BLOCK block
enum AiGatewayTechnique
  fixed fixed
  sliding sliding
enum AiGatewayWorkersAiBillingMode
  postpaid postpaid
  unified unified
enum AiSearchInstanceBrowserRenderingWaitUntil
  load load
  domcontentloaded domcontentloaded
  networkidle0 networkidle0
  networkidle2 networkidle2
enum AiSearchInstanceCacheThreshold
  super_strict_match superStrictMatch
  close_enough closeEnough
  flexible_friend flexibleFriend
  anything_goes anythingGoes
enum AiSearchInstanceCreatedFromEmdashPluginType
  native native
  rest rest
enum AiSearchInstanceDataType
  text text
  number number
  boolean boolean
  datetime datetime
enum AiSearchInstanceDirection
  asc asc
  desc desc
  exists exists
  not_exists notExists
enum AiSearchInstanceDiscoverOptionsSource
  all all
  sitemaps sitemaps
  links links
enum AiSearchInstanceFusionMethod
  max max
  rrf rrf
enum AiSearchInstanceKeywordMatchMode
  and and
  or or
enum AiSearchInstanceKeywordTokenizer
  porter porter
  trigram trigram
enum AiSearchInstanceParseType
  sitemap sitemap
  discover discover
enum AiSearchInstanceTechnique
  fixed fixed
  sliding sliding
enum AiSearchInstanceTemplate
  labelled labelled
  content_only contentOnly
  key_value keyValue
  json json
enum AiSearchInstanceType
  r2 r2
  web-crawler webCrawler
  d1 d1
enum AiSearchNamespaceTechnique
  fixed fixed
  sliding sliding
enum ApiShieldDiscoveryOperationState
  review review
  ignored ignored
enum ApiShieldOperationMethod
  GET get
  POST post
  HEAD head
  OPTIONS options
  PUT put
  DELETE delete
  CONNECT connect
  PATCH patch
  TRACE trace
enum ApiShieldOperationSchemaValidationSettingsMitigationAction
  log log
  block block
  none none
enum ApiShieldSchemaKind
  openapi_v3 openapiV3
enum ApiShieldSchemaValidationEnabled
  true trueCase
  false falseCase
enum ApiShieldSchemaValidationSettingsValidationDefaultMitigationAction
  none none
  log log
  block block
enum ApiShieldSchemaValidationSettingsValidationOverrideMitigationAction
  none none
  disable_override disableOverride
enum ApiShieldType
  header header
  cookie cookie
  jwt jwt
enum ApiTokenEffect
  allow allow
  deny deny
enum ApiTokenStatus
  active active
  disabled disabled
  expired expired
enum ArgoSmartRoutingValue
  on on
  off off
enum ArgoTieredCachingValue
  on on
  off off
enum BotManagementAiBotsProtection
  block block
  disabled disabled
  only_on_ad_pages onlyOnAdPages
enum BotManagementAiTraining
  disabled disabled
  disallow disallow
  block block
  only_on_ad_pages onlyOnAdPages
enum BotManagementAiUser
  disabled disabled
  block block
  only_on_ad_pages onlyOnAdPages
enum BotManagementAisearch
  disabled disabled
  block block
  only_on_ad_pages onlyOnAdPages
enum BotManagementAnthropicAgent
  disabled disabled
  block block
  only_on_ad_pages onlyOnAdPages
enum BotManagementCfRobotsVariant
  off off
  policy_only policyOnly
enum BotManagementContentBotsProtection
  block block
  disabled disabled
enum BotManagementCrawlerProtection
  enabled enabled
  disabled disabled
enum BotManagementGoogleAgent
  disabled disabled
  block block
  only_on_ad_pages onlyOnAdPages
enum BotManagementInstinct
  disabled disabled
  block block
  only_on_ad_pages onlyOnAdPages
enum BotManagementMuse
  disabled disabled
  block block
  only_on_ad_pages onlyOnAdPages
enum BotManagementOpenaiAgent
  disabled disabled
  block block
  only_on_ad_pages onlyOnAdPages
enum BotManagementSbfmDefinitelyAutomated
  allow allow
  block block
  managed_challenge managedChallenge
enum BotManagementSbfmLikelyAutomated
  allow allow
  block block
  managed_challenge managedChallenge
enum BotManagementSbfmVerifiedBots
  allow allow
  block block
enum CertificatePackCertificateAuthority
  google google
  lets_encrypt letsEncrypt
  ssl_com sslCom
enum CertificatePackType
  advanced advanced
enum CertificatePackValidationMethod
  txt txt
  http http
  email email
enum CloudConnectorRulesProvider
  aws_s3 awsS3
  cloudflare_r2 cloudflareR2
  gcp_storage gcpStorage
  azure_storage azureStorage
  oci_storage ociStorage
enum CloudforceOneRequestPriorityTlp
  clear clear
  amber amber
  amber-strict amberStrict
  green green
  red red
enum CloudforceOneRequestTlp
  clear clear
  amber amber
  amber-strict amberStrict
  green green
  red red
enum ConnectivityDirectoryServiceAppProtocol
  postgresql postgresql
  mysql mysql
enum ConnectivityDirectoryServiceType
  tcp tcp
  http http
enum ContentScanningValue
  enabled enabled
  disabled disabled
enum CustomCsrKeyType
  rsa2048 rsa2048
  p256v1 p256v1
enum CustomHostnameBundleMethod
  ubiquitous ubiquitous
  optimal optimal
  force force
enum CustomHostnameCertificateAuthority
  digicert digicert
  google google
  lets_encrypt letsEncrypt
  ssl_com sslCom
enum CustomHostnameEarlyHints
  on on
  off off
enum CustomHostnameHttp2
  on on
  off off
enum CustomHostnameMethod
  http http
  txt txt
  email email
enum CustomHostnameMinTlsVersion
  1.0 v1p0
  1.1 v1p1
  1.2 v1p2
  1.3 v1p3
enum CustomHostnameTls13
  on on
  off off
enum CustomHostnameType
  dv dv
enum CustomPagesIdentifier
  1000_errors v1000Errors
  500_errors v500Errors
  basic_challenge basicChallenge
  country_challenge countryChallenge
  ip_block ipBlock
  managed_challenge managedChallenge
  ratelimit_block ratelimitBlock
  under_attack underAttack
  waf_block wafBlock
  waf_challenge wafChallenge
enum CustomPagesState
  default defaultCase
  customized customized
enum CustomSslBundleMethod
  ubiquitous ubiquitous
  optimal optimal
  force force
enum CustomSslDeploy
  staging staging
  production production
enum CustomSslLabel
  us us
  eu eu
  highest_security highestSecurity
enum CustomSslType
  legacy_custom legacyCustom
  sni_custom sniCustom
enum D1DatabaseFields
  uuid uuid
  name name
  created_at createdAt
  version version
  jurisdiction jurisdiction
  num_tables numTables
  file_size fileSize
  running_in_region runningInRegion
  read_replication readReplication
enum D1DatabaseJurisdiction
  eu eu
  fedramp fedramp
  us us
enum D1DatabaseMode
  auto auto
  disabled disabled
enum D1DatabasePrimaryLocationHint
  wnam wnam
  enam enam
  weur weur
  eeur eeur
  apac apac
  oc oc
enum DataAccessRuleDirection
  asc asc
  desc desc
enum DataAccessRuleFilterMode
  block block
  challenge challenge
  whitelist whitelist
  js_challenge jsChallenge
  managed_challenge managedChallenge
enum DataAccessRuleMatch
  any any
  all all
enum DataAccessRuleOrder
  configuration.target configurationTarget
  configuration.value configurationValue
  mode mode
enum DataAccessRuleTarget
  ip ip
  ip_range ipRange
  asn asn
  country country
enum DataAccessRulesDirection
  asc asc
  desc desc
enum DataAccessRulesMatch
  any any
  all all
enum DataAccessRulesMode
  block block
  challenge challenge
  whitelist whitelist
  js_challenge jsChallenge
  managed_challenge managedChallenge
enum DataAccessRulesOrder
  configuration.target configurationTarget
  configuration.value configurationValue
  mode mode
enum DataAccessRulesTarget
  ip ip
  ip_range ipRange
  asn asn
  country country
enum DataAccountDirection
  asc asc
  desc desc
enum DataAccountDnsSettingsInternalViewDirection
  asc asc
  desc desc
enum DataAccountDnsSettingsInternalViewMatch
  any any
  all all
enum DataAccountDnsSettingsInternalViewOrder
  name name
  created_on createdOn
  modified_on modifiedOn
enum DataAccountDnsSettingsInternalViewsDirection
  asc asc
  desc desc
enum DataAccountDnsSettingsInternalViewsMatch
  any any
  all all
enum DataAccountDnsSettingsInternalViewsOrder
  name name
  created_on createdOn
  modified_on modifiedOn
enum DataAccountMemberDirection
  asc asc
  desc desc
enum DataAccountMemberFilterStatus
  accepted accepted
  pending pending
  rejected rejected
enum DataAccountMemberOrder
  user.first_name userFirstName
  user.last_name userLastName
  user.email userEmail
  status status
enum DataAccountMembersDirection
  asc asc
  desc desc
enum DataAccountMembersOrder
  user.first_name userFirstName
  user.last_name userLastName
  user.email userEmail
  status status
enum DataAccountMembersStatus
  accepted accepted
  pending pending
  rejected rejected
enum DataAccountTokenDirection
  asc asc
  desc desc
enum DataAccountTokensDirection
  asc asc
  desc desc
enum DataAccountsDirection
  asc asc
  desc desc
enum DataAiSearchInstanceOrderBy
  created_at createdAt
enum DataAiSearchInstanceOrderByDirection
  asc asc
  desc desc
enum DataAiSearchInstancesOrderBy
  created_at createdAt
enum DataAiSearchInstancesOrderByDirection
  asc asc
  desc desc
enum DataApiShieldDiscoveryOperationsDirection
  asc asc
  desc desc
enum DataApiShieldDiscoveryOperationsOrder
  host host
  method method
  endpoint endpoint
  traffic_stats.requests trafficStatsRequests
  traffic_stats.last_updated trafficStatsLastUpdated
enum DataApiShieldDiscoveryOperationsOrigin
  ML ml
  SessionIdentifier sessionIdentifier
  LabelDiscovery labelDiscovery
enum DataApiShieldDiscoveryOperationsState
  review review
  saved saved
  ignored ignored
enum DataApiShieldOperationDirection
  asc asc
  desc desc
enum DataApiShieldOperationFeature
  thresholds thresholds
  parameter_schemas parameterSchemas
  schema_info schemaInfo
  confidence_intervals confidenceIntervals
enum DataApiShieldOperationFilterFeature
  thresholds thresholds
  parameter_schemas parameterSchemas
  schema_info schemaInfo
  confidence_intervals confidenceIntervals
enum DataApiShieldOperationOrder
  method method
  host host
  endpoint endpoint
  thresholds.$key thresholdsKey
enum DataApiShieldOperationsDirection
  asc asc
  desc desc
enum DataApiShieldOperationsFeature
  thresholds thresholds
  parameter_schemas parameterSchemas
  schema_info schemaInfo
  confidence_intervals confidenceIntervals
enum DataApiShieldOperationsOrder
  method method
  host host
  endpoint endpoint
  thresholds.$key thresholdsKey
enum DataApiTokenDirection
  asc asc
  desc desc
enum DataApiTokensDirection
  asc asc
  desc desc
enum DataCertificatePackDeploy
  staging staging
  production production
enum DataCertificatePackFilterStatus
  all all
enum DataCertificatePacksDeploy
  staging staging
  production production
enum DataCertificatePacksStatus
  all all
enum DataClientCertificateFilterStatus
  all all
  active active
  pending_reactivation pendingReactivation
  pending_revocation pendingRevocation
  revoked revoked
enum DataClientCertificatesStatus
  all all
  active active
  pending_reactivation pendingReactivation
  pending_revocation pendingRevocation
  revoked revoked
enum DataCloudforceOneRequestFilterStatus
  open open
  accepted accepted
  reported reported
  approved approved
  completed completed
  declined declined
enum DataCloudforceOneRequestMessageSortOrder
  asc asc
  desc desc
enum DataCloudforceOneRequestSortOrder
  asc asc
  desc desc
enum DataCloudforceOneRequestsSortOrder
  asc asc
  desc desc
enum DataCloudforceOneRequestsStatus
  open open
  accepted accepted
  reported reported
  approved approved
  completed completed
  declined declined
enum DataConnectivityDirectoryServiceFilterType
  tcp tcp
  http http
enum DataConnectivityDirectoryServicesType
  tcp tcp
  http http
enum DataCustomHostnameCertificateAuthority
  google google
  lets_encrypt letsEncrypt
  ssl_com sslCom
enum DataCustomHostnameDirection
  asc asc
  desc desc
enum DataCustomHostnameFilterHostnameStatus
  active active
  pending pending
  active_redeploying activeRedeploying
  moved moved
  pending_deletion pendingDeletion
  deleted deleted
  pending_blocked pendingBlocked
  pending_migration pendingMigration
  pending_provisioned pendingProvisioned
  test_pending testPending
  test_active testActive
  test_active_apex testActiveApex
  test_blocked testBlocked
  test_failed testFailed
  provisioned provisioned
  blocked blocked
enum DataCustomHostnameOrder
  ssl ssl
  ssl_status sslStatus
enum DataCustomHostnameSslStatus
  initializing initializing
  pending_validation pendingValidation
  deleted deleted
  pending_issuance pendingIssuance
  pending_deployment pendingDeployment
  pending_deletion pendingDeletion
  pending_expiration pendingExpiration
  expired expired
  active active
  initializing_timed_out initializingTimedOut
  validation_timed_out validationTimedOut
  issuance_timed_out issuanceTimedOut
  deployment_timed_out deploymentTimedOut
  deletion_timed_out deletionTimedOut
  pending_cleanup pendingCleanup
  staging_deployment stagingDeployment
  staging_active stagingActive
  deactivating deactivating
  inactive inactive
  backup_issued backupIssued
  holding_deployment holdingDeployment
enum DataCustomHostnamesCertificateAuthority
  google google
  lets_encrypt letsEncrypt
  ssl_com sslCom
enum DataCustomHostnamesDirection
  asc asc
  desc desc
enum DataCustomHostnamesHostnameStatus
  active active
  pending pending
  active_redeploying activeRedeploying
  moved moved
  pending_deletion pendingDeletion
  deleted deleted
  pending_blocked pendingBlocked
  pending_migration pendingMigration
  pending_provisioned pendingProvisioned
  test_pending testPending
  test_active testActive
  test_active_apex testActiveApex
  test_blocked testBlocked
  test_failed testFailed
  provisioned provisioned
  blocked blocked
enum DataCustomHostnamesOrder
  ssl ssl
  ssl_status sslStatus
enum DataCustomHostnamesSslStatus
  initializing initializing
  pending_validation pendingValidation
  deleted deleted
  pending_issuance pendingIssuance
  pending_deployment pendingDeployment
  pending_deletion pendingDeletion
  pending_expiration pendingExpiration
  expired expired
  active active
  initializing_timed_out initializingTimedOut
  validation_timed_out validationTimedOut
  issuance_timed_out issuanceTimedOut
  deployment_timed_out deploymentTimedOut
  deletion_timed_out deletionTimedOut
  pending_cleanup pendingCleanup
  staging_deployment stagingDeployment
  staging_active stagingActive
  deactivating deactivating
  inactive inactive
  backup_issued backupIssued
  holding_deployment holdingDeployment
enum DataCustomPagesIdentifier
  1000_errors v1000Errors
  500_errors v500Errors
  basic_challenge basicChallenge
  country_challenge countryChallenge
  ip_block ipBlock
  managed_challenge managedChallenge
  ratelimit_block ratelimitBlock
  under_attack underAttack
  waf_block wafBlock
  waf_challenge wafChallenge
enum DataCustomSslFilterStatus
  active active
  expired expired
  deleted deleted
  pending pending
  initializing initializing
enum DataCustomSslMatch
  any any
  all all
enum DataCustomSslsMatch
  any any
  all all
enum DataCustomSslsStatus
  active active
  expired expired
  deleted deleted
  pending pending
  initializing initializing
enum DataD1DatabaseFields
  uuid uuid
  name name
  created_at createdAt
  version version
  jurisdiction jurisdiction
  num_tables numTables
  file_size fileSize
  running_in_region runningInRegion
  read_replication readReplication
enum DataD1DatabaseFilterFields
  uuid uuid
  name name
  created_at createdAt
  version version
  jurisdiction jurisdiction
  num_tables numTables
  file_size fileSize
  recommendation_count recommendationCount
enum DataD1DatabasesFields
  uuid uuid
  name name
  created_at createdAt
  version version
  jurisdiction jurisdiction
  num_tables numTables
  file_size fileSize
  recommendation_count recommendationCount
enum DataDnsRecordDirection
  asc asc
  desc desc
enum DataDnsRecordFilterType
  A a
  AAAA aaaa
  CAA caa
  CERT cert
  CNAME cname
  DNSKEY dnskey
  DS ds
  HTTPS https
  LOC loc
  MX mx
  NAPTR naptr
  NS ns
  OPENPGPKEY openpgpkey
  PTR ptr
  SMIMEA smimea
  SRV srv
  SSHFP sshfp
  SVCB svcb
  TLSA tlsa
  TXT txt
  URI uri
enum DataDnsRecordMatch
  any any
  all all
enum DataDnsRecordOrder
  type type
  name name
  content content
  ttl ttl
  proxied proxied
  created_on createdOn
  modified_on modifiedOn
enum DataDnsRecordTagMatch
  any any
  all all
enum DataDnsRecordsDirection
  asc asc
  desc desc
enum DataDnsRecordsMatch
  any any
  all all
enum DataDnsRecordsOrder
  type type
  name name
  content content
  ttl ttl
  proxied proxied
  created_on createdOn
  modified_on modifiedOn
enum DataDnsRecordsTagMatch
  any any
  all all
enum DataDnsRecordsType
  A a
  AAAA aaaa
  CAA caa
  CERT cert
  CNAME cname
  DNSKEY dnskey
  DS ds
  HTTPS https
  LOC loc
  MX mx
  NAPTR naptr
  NS ns
  OPENPGPKEY openpgpkey
  PTR ptr
  SMIMEA smimea
  SRV srv
  SSHFP sshfp
  SVCB svcb
  TLSA tlsa
  TXT txt
  URI uri
enum DataEmailRoutingAddressDirection
  asc asc
  desc desc
enum DataEmailRoutingAddressesDirection
  asc asc
  desc desc
enum DataEmailSecurityAllowPoliciesDirection
  asc asc
  desc desc
enum DataEmailSecurityAllowPoliciesOrder
  pattern pattern
  created_at createdAt
enum DataEmailSecurityAllowPoliciesPatternType
  EMAIL email
  DOMAIN domain
  IP ip
  UNKNOWN unknown
enum DataEmailSecurityAllowPolicyDirection
  asc asc
  desc desc
enum DataEmailSecurityAllowPolicyFilterPatternType
  EMAIL email
  DOMAIN domain
  IP ip
  UNKNOWN unknown
enum DataEmailSecurityAllowPolicyOrder
  pattern pattern
  created_at createdAt
enum DataEmailSecurityBlockSenderDirection
  asc asc
  desc desc
enum DataEmailSecurityBlockSenderFilterPatternType
  EMAIL email
  DOMAIN domain
  IP ip
  UNKNOWN unknown
enum DataEmailSecurityBlockSenderOrder
  pattern pattern
  created_at createdAt
enum DataEmailSecurityBlockSendersDirection
  asc asc
  desc desc
enum DataEmailSecurityBlockSendersOrder
  pattern pattern
  created_at createdAt
enum DataEmailSecurityBlockSendersPatternType
  EMAIL email
  DOMAIN domain
  IP ip
  UNKNOWN unknown
enum DataEmailSecurityDomainActiveDeliveryMode
  DIRECT direct
  BCC bcc
  JOURNAL journal
  API api
  RETRO_SCAN retroScan
enum DataEmailSecurityDomainAllowedDeliveryMode
  DIRECT direct
  BCC bcc
  JOURNAL journal
  API api
  RETRO_SCAN retroScan
enum DataEmailSecurityDomainDirection
  asc asc
  desc desc
enum DataEmailSecurityDomainFilterStatus
  PENDING pending
  ACTIVE active
  FAILED failed
  TIMEOUT timeout
enum DataEmailSecurityDomainOrder
  domain domain
  created_at createdAt
enum DataEmailSecurityDomainsActiveDeliveryMode
  DIRECT direct
  BCC bcc
  JOURNAL journal
  API api
  RETRO_SCAN retroScan
enum DataEmailSecurityDomainsAllowedDeliveryMode
  DIRECT direct
  BCC bcc
  JOURNAL journal
  API api
  RETRO_SCAN retroScan
enum DataEmailSecurityDomainsDirection
  asc asc
  desc desc
enum DataEmailSecurityDomainsOrder
  domain domain
  created_at createdAt
enum DataEmailSecurityDomainsStatus
  PENDING pending
  ACTIVE active
  FAILED failed
  TIMEOUT timeout
enum DataEmailSecurityImpersonationRegistriesDirection
  asc asc
  desc desc
enum DataEmailSecurityImpersonationRegistriesOrder
  name name
  email email
  created_at createdAt
enum DataEmailSecurityImpersonationRegistriesProvenance
  A1S_INTERNAL a1sInternal
  SNOOPY-CASB_OFFICE_365 snoopyCasbOffice365
  SNOOPY-OFFICE_365 snoopyOffice365
  SNOOPY-GOOGLE_DIRECTORY snoopyGoogleDirectory
enum DataEmailSecurityImpersonationRegistryDirection
  asc asc
  desc desc
enum DataEmailSecurityImpersonationRegistryFilterProvenance
  A1S_INTERNAL a1sInternal
  SNOOPY-CASB_OFFICE_365 snoopyCasbOffice365
  SNOOPY-OFFICE_365 snoopyOffice365
  SNOOPY-GOOGLE_DIRECTORY snoopyGoogleDirectory
enum DataEmailSecurityImpersonationRegistryOrder
  name name
  email email
  created_at createdAt
enum DataEmailSecurityTrustedDomainsDirection
  asc asc
  desc desc
enum DataEmailSecurityTrustedDomainsListDirection
  asc asc
  desc desc
enum DataEmailSecurityTrustedDomainsListOrder
  pattern pattern
  created_at createdAt
enum DataEmailSecurityTrustedDomainsOrder
  pattern pattern
  created_at createdAt
enum DataHostnameTlsSettingName
  ciphers ciphers
  min_tls_version minTlsVersion
  http2 http2
enum DataHostnameTlsSettingsName
  ciphers ciphers
  min_tls_version minTlsVersion
  http2 http2
enum DataLogpushDatasetFieldDatasetId
  access_requests accessRequests
  account_abuse_protection_events accountAbuseProtectionEvents
  ai_gateway_events aiGatewayEvents
  audit_logs auditLogs
  audit_logs_v2 auditLogsV2
  biso_user_actions bisoUserActions
  casb_findings casbFindings
  device_posture_results devicePostureResults
  dex_application_tests dexApplicationTests
  dex_device_state_events dexDeviceStateEvents
  dlp_forensic_copies dlpForensicCopies
  dns_firewall_logs dnsFirewallLogs
  dns_logs dnsLogs
  email_security_alerts emailSecurityAlerts
  email_security_post_delivery_events emailSecurityPostDeliveryEvents
  firewall_events firewallEvents
  gateway_dns gatewayDns
  gateway_http gatewayHttp
  gateway_network gatewayNetwork
  http_requests httpRequests
  ipsec_logs ipsecLogs
  magic_bgp_logs magicBgpLogs
  magic_ids_detections magicIdsDetections
  mcp_portal_logs mcpPortalLogs
  mnm_flow_logs mnmFlowLogs
  nel_reports nelReports
  network_analytics_logs networkAnalyticsLogs
  page_shield_events pageShieldEvents
  sinkhole_http_logs sinkholeHttpLogs
  spectrum_events spectrumEvents
  ssh_logs sshLogs
  turnstile_events turnstileEvents
  warp_config_changes warpConfigChanges
  warp_toggle_changes warpToggleChanges
  websocket_analytics websocketAnalytics
  workers_trace_events workersTraceEvents
  zaraz_events zarazEvents
  zero_trust_network_sessions zeroTrustNetworkSessions
enum DataLogpushDatasetJobDatasetId
  access_requests accessRequests
  account_abuse_protection_events accountAbuseProtectionEvents
  ai_gateway_events aiGatewayEvents
  audit_logs auditLogs
  audit_logs_v2 auditLogsV2
  biso_user_actions bisoUserActions
  casb_findings casbFindings
  device_posture_results devicePostureResults
  dex_application_tests dexApplicationTests
  dex_device_state_events dexDeviceStateEvents
  dlp_forensic_copies dlpForensicCopies
  dns_firewall_logs dnsFirewallLogs
  dns_logs dnsLogs
  email_security_alerts emailSecurityAlerts
  email_security_post_delivery_events emailSecurityPostDeliveryEvents
  firewall_events firewallEvents
  gateway_dns gatewayDns
  gateway_http gatewayHttp
  gateway_network gatewayNetwork
  http_requests httpRequests
  ipsec_logs ipsecLogs
  magic_bgp_logs magicBgpLogs
  magic_ids_detections magicIdsDetections
  mcp_portal_logs mcpPortalLogs
  mnm_flow_logs mnmFlowLogs
  nel_reports nelReports
  network_analytics_logs networkAnalyticsLogs
  page_shield_events pageShieldEvents
  sinkhole_http_logs sinkholeHttpLogs
  spectrum_events spectrumEvents
  ssh_logs sshLogs
  turnstile_events turnstileEvents
  warp_config_changes warpConfigChanges
  warp_toggle_changes warpToggleChanges
  websocket_analytics websocketAnalytics
  workers_trace_events workersTraceEvents
  zaraz_events zarazEvents
  zero_trust_network_sessions zeroTrustNetworkSessions
enum DataMagicTransitConnectorDeviceType
  MANAGED managed
  LICENSED licensed
enum DataMagicTransitConnectorsDeviceType
  MANAGED managed
  LICENSED licensed
enum DataObservatoryScheduledTestRegion
  asia-east1 asiaEast1
  asia-northeast1 asiaNortheast1
  asia-northeast2 asiaNortheast2
  asia-south1 asiaSouth1
  asia-southeast1 asiaSoutheast1
  australia-southeast1 australiaSoutheast1
  europe-north1 europeNorth1
  europe-southwest1 europeSouthwest1
  europe-west1 europeWest1
  europe-west2 europeWest2
  europe-west3 europeWest3
  europe-west4 europeWest4
  europe-west8 europeWest8
  europe-west9 europeWest9
  me-west1 meWest1
  southamerica-east1 southamericaEast1
  us-central1 usCentral1
  us-east1 usEast1
  us-east4 usEast4
  us-south1 usSouth1
  us-west1 usWest1
enum DataOrganizationDirection
  asc asc
  desc desc
enum DataOrganizationOrderBy
  name name
enum DataOrganizationsDirection
  asc asc
  desc desc
enum DataOrganizationsOrderBy
  name name
enum DataPageShieldConnectionsListDirection
  asc asc
  desc desc
enum DataPageShieldConnectionsListExport
  csv csv
enum DataPageShieldConnectionsListOrderBy
  first_seen_at firstSeenAt
  last_seen_at lastSeenAt
enum DataPageShieldConnectionsListStatus
  active active
  infrequent infrequent
  inactive inactive
enum DataPageShieldCookiesListDirection
  asc asc
  desc desc
enum DataPageShieldCookiesListExport
  csv csv
enum DataPageShieldCookiesListOrderBy
  first_seen_at firstSeenAt
  last_seen_at lastSeenAt
enum DataPageShieldCookiesListSameSite
  lax lax
  strict strict
  none none
enum DataPageShieldCookiesListType
  first_party firstParty
  unknown unknown
enum DataPageShieldScriptsListDirection
  asc asc
  desc desc
enum DataPageShieldScriptsListExport
  csv csv
enum DataPageShieldScriptsListOrderBy
  first_seen_at firstSeenAt
  last_seen_at lastSeenAt
enum DataPageShieldScriptsListStatus
  active active
  infrequent infrequent
  inactive inactive
enum DataPipelineSinkDirection
  asc asc
  desc desc
enum DataPipelineSinkOrderBy
  name name
  created_at createdAt
enum DataPipelineSinksDirection
  asc asc
  desc desc
enum DataPipelineSinksOrderBy
  name name
  created_at createdAt
enum DataPipelineStreamDirection
  asc asc
  desc desc
enum DataPipelineStreamOrderBy
  name name
  created_at createdAt
enum DataPipelineStreamsDirection
  asc asc
  desc desc
enum DataPipelineStreamsOrderBy
  name name
  created_at createdAt
enum DataSecretsStoreDirection
  asc asc
  desc desc
enum DataSecretsStoreOrder
  name name
  created created
  modified modified
enum DataSecretsStoreSecretDirection
  asc asc
  desc desc
enum DataSecretsStoreSecretFilterScopes
  workers workers
  ai_gateway aiGateway
  dex dex
  access access
  containers containers
  websearch websearch
  agents agents
enum DataSecretsStoreSecretOrder
  name name
  comment comment
  created created
  modified modified
  status status
enum DataSecretsStoreSecretsDirection
  asc asc
  desc desc
enum DataSecretsStoreSecretsOrder
  name name
  comment comment
  created created
  modified modified
  status status
enum DataSecretsStoreSecretsScopes
  workers workers
  ai_gateway aiGateway
  dex dex
  access access
  containers containers
  websearch websearch
  agents agents
enum DataSecretsStoresDirection
  asc asc
  desc desc
enum DataSecretsStoresOrder
  name name
  created created
  modified modified
enum DataShareDirection
  asc asc
  desc desc
enum DataShareFilterIncludeTagsFrom
  api api
  mirror mirror
enum DataShareFilterKind
  sent sent
  received received
enum DataShareFilterStatus
  active active
  deleting deleting
  deleted deleted
enum DataShareFilterTargetType
  account account
  organization organization
enum DataShareIncludeTagsFrom
  api api
  mirror mirror
enum DataShareOrder
  name name
  created created
enum DataShareResourceFilterResourceType
  custom-ruleset customRuleset
  gateway-policy gatewayPolicy
  gateway-destination-ip gatewayDestinationIp
  gateway-block-page-settings gatewayBlockPageSettings
  gateway-extended-email-matching gatewayExtendedEmailMatching
  idp-federation-grant idpFederationGrant
  trust-grant trustGrant
enum DataShareResourceFilterStatus
  active active
  deleting deleting
  deleted deleted
enum DataShareResourceTypes
  custom-ruleset customRuleset
  gateway-policy gatewayPolicy
  gateway-destination-ip gatewayDestinationIp
  gateway-block-page-settings gatewayBlockPageSettings
  gateway-extended-email-matching gatewayExtendedEmailMatching
  idp-federation-grant idpFederationGrant
  trust-grant trustGrant
enum DataShareResourcesResourceType
  custom-ruleset customRuleset
  gateway-policy gatewayPolicy
  gateway-destination-ip gatewayDestinationIp
  gateway-block-page-settings gatewayBlockPageSettings
  gateway-extended-email-matching gatewayExtendedEmailMatching
  idp-federation-grant idpFederationGrant
  trust-grant trustGrant
enum DataShareResourcesStatus
  active active
  deleting deleting
  deleted deleted
enum DataSharesDirection
  asc asc
  desc desc
enum DataSharesIncludeTagsFrom
  api api
  mirror mirror
enum DataSharesKind
  sent sent
  received received
enum DataSharesOrder
  name name
  created created
enum DataSharesResourceTypes
  custom-ruleset customRuleset
  gateway-policy gatewayPolicy
  gateway-destination-ip gatewayDestinationIp
  gateway-block-page-settings gatewayBlockPageSettings
  gateway-extended-email-matching gatewayExtendedEmailMatching
  idp-federation-grant idpFederationGrant
  trust-grant trustGrant
enum DataSharesStatus
  active active
  deleting deleting
  deleted deleted
enum DataSharesTargetType
  account account
  organization organization
enum DataSpectrumApplicationDirection
  asc asc
  desc desc
enum DataSpectrumApplicationOrder
  protocol protocol
  app_id appId
  created_on createdOn
  modified_on modifiedOn
  dns dns
enum DataSpectrumApplicationsDirection
  asc asc
  desc desc
enum DataSpectrumApplicationsOrder
  protocol protocol
  app_id appId
  created_on createdOn
  modified_on modifiedOn
  dns dns
enum DataStreamsStatus
  pendingupload pendingupload
  downloading downloading
  queued queued
  inprogress inprogress
  ready ready
  error error
  live-inprogress liveInprogress
enum DataTokenValidationRulesFilterAction
  log log
  block block
enum DataTokenValidationRulesListAction
  log log
  block block
enum DataTurnstileWidgetDirection
  asc asc
  desc desc
enum DataTurnstileWidgetOrder
  id id
  sitekey sitekey
  name name
  created_on createdOn
  modified_on modifiedOn
enum DataTurnstileWidgetsDirection
  asc asc
  desc desc
enum DataTurnstileWidgetsOrder
  id id
  sitekey sitekey
  name name
  created_on createdOn
  modified_on modifiedOn
enum DataUserGroupDirection
  asc asc
  desc desc
enum DataUserGroupMembersDirection
  asc asc
  desc desc
enum DataUserGroupsDirection
  asc asc
  desc desc
enum DataWebAnalyticsSiteOrderBy
  host host
  created created
enum DataWebAnalyticsSitesOrderBy
  host host
  created created
enum DataWorkerOrder
  asc asc
  desc desc
enum DataWorkerOrderBy
  deployed_on deployedOn
  updated_on updatedOn
  created_on createdOn
  name name
enum DataWorkerVersionInclude
  modules modules
enum DataWorkersKvNamespaceDirection
  asc asc
  desc desc
enum DataWorkersKvNamespaceOrder
  id id
  title title
enum DataWorkersKvNamespacesDirection
  asc asc
  desc desc
enum DataWorkersKvNamespacesOrder
  id id
  title title
enum DataWorkersOrder
  asc asc
  desc desc
enum DataWorkersOrderBy
  deployed_on deployedOn
  updated_on updatedOn
  created_on createdOn
  name name
enum DataZeroTrustAccessInfrastructureTargetDirection
  asc asc
  desc desc
enum DataZeroTrustAccessInfrastructureTargetOrder
  hostname hostname
  created_at createdAt
enum DataZeroTrustAccessInfrastructureTargetsDirection
  asc asc
  desc desc
enum DataZeroTrustAccessInfrastructureTargetsOrder
  hostname hostname
  created_at createdAt
enum DataZeroTrustCasbFindingTypeDirection
  asc asc
  desc desc
enum DataZeroTrustCasbFindingTypeOrder
  created created
  updated updated
  match_count matchCount
  name name
  vendor vendor
  type type
  origin origin
  severity severity
enum DataZeroTrustCasbFindingTypeOrigins
  custom custom
  system system
enum DataZeroTrustCasbFindingTypeSeverities
  critical critical
  high high
  medium medium
  low low
enum DataZeroTrustCasbFindingTypeTypes
  Content content
  Posture posture
enum DataZeroTrustCasbFindingTypeVendors
  ANTHROPIC anthropic
  AWS aws
  BITBUCKET bitbucket
  BOX box
  CONFLUENCE confluence
  DROPBOX dropbox
  GITHUB github
  GOOGLE_CLOUD_PLATFORM googleCloudPlatform
  GOOGLE_WORKSPACE googleWorkspace
  JIRA jira
  MICROSOFT microsoft
  OPENAI openai
  SALESFORCE salesforce
  SERVICENOW servicenow
  SLACK slack
  ZOOM zoom
enum DataZeroTrustCasbFindingTypes
  Content content
  Posture posture
enum DataZeroTrustCasbFindingTypesDirection
  asc asc
  desc desc
enum DataZeroTrustCasbFindingTypesOrder
  created created
  updated updated
  match_count matchCount
  name name
  vendor vendor
  type type
  origin origin
  severity severity
enum DataZeroTrustCasbFindingTypesOrigins
  custom custom
  system system
enum DataZeroTrustCasbFindingTypesSeverities
  critical critical
  high high
  medium medium
  low low
enum DataZeroTrustCasbFindingTypesVendors
  ANTHROPIC anthropic
  AWS aws
  BITBUCKET bitbucket
  BOX box
  CONFLUENCE confluence
  DROPBOX dropbox
  GITHUB github
  GOOGLE_CLOUD_PLATFORM googleCloudPlatform
  GOOGLE_WORKSPACE googleWorkspace
  JIRA jira
  MICROSOFT microsoft
  OPENAI openai
  SALESFORCE salesforce
  SERVICENOW servicenow
  SLACK slack
  ZOOM zoom
enum DataZeroTrustCasbIntegrationDirection
  asc asc
  desc desc
enum DataZeroTrustCasbIntegrationFilterStatus
  Healthy healthy
  Initializing initializing
  Offline offline
  Unhealthy unhealthy
enum DataZeroTrustCasbIntegrationOrder
  application application
  created created
  name name
  status status
enum DataZeroTrustCasbIntegrationsDirection
  asc asc
  desc desc
enum DataZeroTrustCasbIntegrationsOrder
  application application
  created created
  name name
  status status
enum DataZeroTrustCasbIntegrationsStatus
  Healthy healthy
  Initializing initializing
  Offline offline
  Unhealthy unhealthy
enum DataZeroTrustCwsBasicAuthCredentialDirection
  asc asc
  desc desc
enum DataZeroTrustCwsBasicAuthCredentialOrder
  username username
  created_at createdAt
  updated_at updatedAt
enum DataZeroTrustCwsBasicAuthCredentialsDirection
  asc asc
  desc desc
enum DataZeroTrustCwsBasicAuthCredentialsOrder
  username username
  created_at createdAt
  updated_at updatedAt
enum DataZeroTrustCwsBasicAuthSecretDirection
  asc asc
  desc desc
enum DataZeroTrustCwsBasicAuthSecretOrder
  created_at createdAt
enum DataZeroTrustCwsBasicAuthSecretsDirection
  asc asc
  desc desc
enum DataZeroTrustCwsBasicAuthSecretsOrder
  created_at createdAt
enum DataZeroTrustCwsDeploymentDirection
  asc asc
  desc desc
enum DataZeroTrustCwsDeploymentOrder
  name name
  created_at createdAt
  updated_at updatedAt
enum DataZeroTrustCwsDeploymentsDirection
  asc asc
  desc desc
enum DataZeroTrustCwsDeploymentsOrder
  name name
  created_at createdAt
  updated_at updatedAt
enum DataZeroTrustCwsDomainAclDirection
  asc asc
  desc desc
enum DataZeroTrustCwsDomainAclOrder
  name name
  created_at createdAt
  updated_at updatedAt
enum DataZeroTrustCwsDomainAclsDirection
  asc asc
  desc desc
enum DataZeroTrustCwsDomainAclsOrder
  name name
  created_at createdAt
  updated_at updatedAt
enum DataZeroTrustCwsPoliciesDirection
  asc asc
  desc desc
enum DataZeroTrustCwsPoliciesOrder
  name name
  created_at createdAt
  updated_at updatedAt
enum DataZeroTrustCwsPolicyDirection
  asc asc
  desc desc
enum DataZeroTrustCwsPolicyOrder
  name name
  created_at createdAt
  updated_at updatedAt
enum DataZeroTrustCwsPolicySetDirection
  asc asc
  desc desc
enum DataZeroTrustCwsPolicySetOrder
  name name
  created_at createdAt
  updated_at updatedAt
enum DataZeroTrustCwsPolicySetsDirection
  asc asc
  desc desc
enum DataZeroTrustCwsPolicySetsOrder
  name name
  created_at createdAt
  updated_at updatedAt
enum DataZeroTrustCwsRegoMetadataDirection
  asc asc
  desc desc
enum DataZeroTrustCwsRegoMetadataListDirection
  asc asc
  desc desc
enum DataZeroTrustCwsRegoMetadataListOrder
  name name
  created_at createdAt
  updated_at updatedAt
enum DataZeroTrustCwsRegoMetadataOrder
  name name
  created_at createdAt
  updated_at updatedAt
enum DataZeroTrustCwsRegoModuleDirection
  asc asc
  desc desc
enum DataZeroTrustCwsRegoModuleOrder
  name name
  created_at createdAt
  updated_at updatedAt
enum DataZeroTrustCwsRegoModulesDirection
  asc asc
  desc desc
enum DataZeroTrustCwsRegoModulesOrder
  name name
  created_at createdAt
  updated_at updatedAt
enum DataZeroTrustCwsTenantStructureDirection
  asc asc
  desc desc
enum DataZeroTrustCwsTenantStructureNodeDirection
  asc asc
  desc desc
enum DataZeroTrustCwsTenantStructureNodeOrder
  name name
  created_at createdAt
  updated_at updatedAt
enum DataZeroTrustCwsTenantStructureNodesDirection
  asc asc
  desc desc
enum DataZeroTrustCwsTenantStructureNodesOrder
  name name
  created_at createdAt
  updated_at updatedAt
enum DataZeroTrustCwsTenantStructureOrder
  name name
  created_at createdAt
  updated_at updatedAt
enum DataZeroTrustCwsTenantStructuresDirection
  asc asc
  desc desc
enum DataZeroTrustCwsTenantStructuresOrder
  name name
  created_at createdAt
  updated_at updatedAt
enum DataZeroTrustCwsWorkloadDirection
  asc asc
  desc desc
enum DataZeroTrustCwsWorkloadOrder
  name name
  created_at createdAt
  updated_at updatedAt
enum DataZeroTrustCwsWorkloadsDirection
  asc asc
  desc desc
enum DataZeroTrustCwsWorkloadsOrder
  name name
  created_at createdAt
  updated_at updatedAt
enum DataZeroTrustDeviceCustomProfileFilterProfileType
  warp warp
  browser_extension browserExtension
enum DataZeroTrustDeviceCustomProfilesProfileType
  warp warp
  browser_extension browserExtension
enum DataZeroTrustDexRulesSortBy
  name name
  created_at createdAt
  updated_at updatedAt
enum DataZeroTrustDexRulesSortOrder
  ASC asc
  DESC desc
enum DataZeroTrustDexTestKind
  http http
  traceroute traceroute
enum DataZeroTrustDexTestsKind
  http http
  traceroute traceroute
enum DataZeroTrustDnsLocationDirection
  asc asc
  desc desc
enum DataZeroTrustDnsLocationOrderBy
  name name
  created_at createdAt
  updated_at updatedAt
enum DataZeroTrustDnsLocationsDirection
  asc asc
  desc desc
enum DataZeroTrustDnsLocationsOrderBy
  name name
  created_at createdAt
  updated_at updatedAt
enum DataZeroTrustGatewayPoliciesDirection
  asc asc
  desc desc
enum DataZeroTrustGatewayPoliciesOrderBy
  name name
  created_at createdAt
  updated_at updatedAt
  precedence precedence
enum DataZeroTrustGatewayPolicyDirection
  asc asc
  desc desc
enum DataZeroTrustGatewayPolicyOrderBy
  name name
  created_at createdAt
  updated_at updatedAt
  precedence precedence
enum DataZeroTrustGatewayProxyEndpointDirection
  asc asc
  desc desc
enum DataZeroTrustGatewayProxyEndpointOrderBy
  name name
  created_at createdAt
  updated_at updatedAt
enum DataZeroTrustGatewayProxyEndpointsDirection
  asc asc
  desc desc
enum DataZeroTrustGatewayProxyEndpointsOrderBy
  name name
  created_at createdAt
  updated_at updatedAt
enum DataZeroTrustListDirection
  asc asc
  desc desc
enum DataZeroTrustListFilterType
  SERIAL serial
  URL url
  DOMAIN domain
  EMAIL email
  IP ip
  CATEGORY category
  LOCATION location
  DEVICE device
  AAGUID aaguid
enum DataZeroTrustListOrderBy
  name name
  created_at createdAt
  updated_at updatedAt
  item_count itemCount
enum DataZeroTrustListsDirection
  asc asc
  desc desc
enum DataZeroTrustListsOrderBy
  name name
  created_at createdAt
  updated_at updatedAt
  item_count itemCount
enum DataZeroTrustListsType
  SERIAL serial
  URL url
  DOMAIN domain
  EMAIL email
  IP ip
  CATEGORY category
  LOCATION location
  DEVICE device
  AAGUID aaguid
enum DataZeroTrustTunnelCloudflaredFilterStatus
  inactive inactive
  degraded degraded
  healthy healthy
  down down
enum DataZeroTrustTunnelCloudflaredRouteTunTypes
  cfd_tunnel cfdTunnel
  warp_connector warpConnector
  warp warp
  magic magic
  ip_sec ipSec
  gre gre
  cni cni
enum DataZeroTrustTunnelCloudflaredRoutesTunTypes
  cfd_tunnel cfdTunnel
  warp_connector warpConnector
  warp warp
  magic magic
  ip_sec ipSec
  gre gre
  cni cni
enum DataZeroTrustTunnelCloudflaredsStatus
  inactive inactive
  degraded degraded
  healthy healthy
  down down
enum DataZeroTrustTunnelWarpConnectorFilterStatus
  inactive inactive
  degraded degraded
  healthy healthy
  down down
enum DataZeroTrustTunnelWarpConnectorsStatus
  inactive inactive
  degraded degraded
  healthy healthy
  down down
enum DataZoneDirection
  asc asc
  desc desc
enum DataZoneFilterStatus
  initializing initializing
  pending pending
  active active
  moved moved
enum DataZoneFilterType
  full full
  partial partial
  secondary secondary
  internal internal
enum DataZoneMatch
  any any
  all all
enum DataZoneOrder
  name name
  status status
  account.id accountId
  account.name accountName
  plan.id planId
enum DataZonesDirection
  asc asc
  desc desc
enum DataZonesMatch
  any any
  all all
enum DataZonesOrder
  name name
  status status
  account.id accountId
  account.name accountName
  plan.id planId
enum DataZonesStatus
  initializing initializing
  pending pending
  active active
  moved moved
enum DataZonesType
  full full
  partial partial
  secondary secondary
  internal internal
enum DnsRecordLatDirection
  N n
  S s
enum DnsRecordLongDirection
  E e
  W w
enum DnsRecordType
  A a
  AAAA aaaa
  CNAME cname
  MX mx
  NS ns
  OPENPGPKEY openpgpkey
  PTR ptr
  TXT txt
  CAA caa
  CERT cert
  DNSKEY dnskey
  DS ds
  HTTPS https
  LOC loc
  NAPTR naptr
  SMIMEA smimea
  SRV srv
  SSHFP sshfp
  SVCB svcb
  TLSA tlsa
  URI uri
enum EmailRoutingAddressStatus
  unverified unverified
  verified verified
enum EmailRoutingCatchAllActionsType
  drop drop
  forward forward
  worker worker
enum EmailRoutingCatchAllMatchersType
  all all
enum EmailRoutingCatchAllSource
  api api
  wrangler wrangler
enum EmailRoutingRuleActionsType
  drop drop
  forward forward
  worker worker
enum EmailRoutingRuleField
  to to
enum EmailRoutingRuleMatchersType
  all all
  literal literal
enum EmailRoutingRuleSource
  api api
  wrangler wrangler
enum EmailSecurityAllowPolicyPatternType
  EMAIL email
  DOMAIN domain
  IP ip
  UNKNOWN unknown
enum EmailSecurityBlockSenderPatternType
  EMAIL email
  DOMAIN domain
  IP ip
  UNKNOWN unknown
enum EmailSecurityDomainFolder
  AllItems allItems
  Inbox inbox
enum EmailSecurityImpersonationRegistryProvenance
  A1S_INTERNAL a1sInternal
  SNOOPY-CASB_OFFICE_365 snoopyCasbOffice365
  SNOOPY-OFFICE_365 snoopyOffice365
  SNOOPY-GOOGLE_DIRECTORY snoopyGoogleDirectory
enum FirewallRuleMode
  simulate simulate
  ban ban
  challenge challenge
  js_challenge jsChallenge
  managed_challenge managedChallenge
enum FlagshipFlagLogicalOperator
  AND and
  OR or
enum FlagshipFlagOperator
  equals equals
  not_equals notEquals
  greater_than greaterThan
  less_than lessThan
  greater_than_or_equals greaterThanOrEquals
  less_than_or_equals lessThanOrEquals
  contains contains
  starts_with startsWith
  ends_with endsWith
  in inCase
  not_in notIn
  has has
  not_has notHas
enum FlagshipFlagType
  boolean boolean
  string string
  number number
  json json
enum HealthcheckCheckRegions
  WNAM wnam
  ENAM enam
  WEU weu
  EEU eeu
  NSAM nsam
  SSAM ssam
  OC oc
  ME me
  NAF naf
  SAF saf
  IN inCase
  SEAS seas
  NEAS neas
  ALL_REGIONS allRegions
enum HealthcheckHttpConfigMethod
  GET get
  HEAD head
enum HealthcheckTcpConfigMethod
  connection_established connectionEstablished
enum HostnameTlsSettingName
  ciphers ciphers
  min_tls_version minTlsVersion
  http2 http2
enum HyperdriveConfigScheme
  postgres postgres
  postgresql postgresql
  mysql mysql
enum ImageVariantFit
  scale-down scaleDown
  contain contain
  cover cover
  crop crop
  pad pad
enum ImageVariantMetadata
  keep keep
  copyright copyright
  none none
enum KeylessCertificateBundleMethod
  ubiquitous ubiquitous
  optimal optimal
  force force
enum ListKind
  ip ip
  redirect redirect
  hostname hostname
  asn asn
enum LoadBalancerMode
  pop pop
  resolver_ip resolverIp
enum LoadBalancerMonitorType
  http http
  https https
  tcp tcp
  udp_icmp udpIcmp
  icmp_ping icmpPing
  smtp smtp
enum LoadBalancerOverridesSessionAffinity
  none none
  cookie cookie
  ip_cookie ipCookie
  header header
enum LoadBalancerOverridesSteeringPolicy
  off off
  geo geo
  random random
  dynamic_latency dynamicLatency
  proximity proximity
  least_outstanding_requests leastOutstandingRequests
  least_connections leastConnections
  "" empty
enum LoadBalancerPoolCheckRegions
  WNAM wnam
  ENAM enam
  WEU weu
  EEU eeu
  NSAM nsam
  SSAM ssam
  OC oc
  ME me
  NAF naf
  SAF saf
  SAS sas
  SEAS seas
  NEAS neas
  CHINA china
  ALL_REGIONS allRegions
enum LoadBalancerPoolDefaultPolicy
  random random
  hash hash
enum LoadBalancerPoolHealthSources
  local local
  regional regional
  global global
enum LoadBalancerPoolPolicy
  random random
  hash hash
  least_outstanding_requests leastOutstandingRequests
  least_connections leastConnections
enum LoadBalancerPoolSessionPolicy
  hash hash
enum LoadBalancerPreferEcs
  always always
  never never
  proximity proximity
  geo geo
enum LoadBalancerSamesite
  Auto auto
  Lax lax
  None none
  Strict strict
enum LoadBalancerSecure
  Auto auto
  Always always
  Never never
enum LoadBalancerSessionAffinity
  none none
  cookie cookie
  ip_cookie ipCookie
  header header
enum LoadBalancerSteeringPolicy
  off off
  geo geo
  random random
  dynamic_latency dynamicLatency
  proximity proximity
  least_outstanding_requests leastOutstandingRequests
  least_connections leastConnections
  "" empty
enum LoadBalancerZeroDowntimeFailover
  none none
  temporary temporary
  sticky sticky
enum LogpushJobDataset
  access_requests accessRequests
  account_abuse_protection_events accountAbuseProtectionEvents
  ai_gateway_events aiGatewayEvents
  audit_logs auditLogs
  audit_logs_v2 auditLogsV2
  biso_user_actions bisoUserActions
  casb_findings casbFindings
  device_posture_results devicePostureResults
  dex_application_tests dexApplicationTests
  dex_device_state_events dexDeviceStateEvents
  dlp_forensic_copies dlpForensicCopies
  dns_firewall_logs dnsFirewallLogs
  dns_logs dnsLogs
  email_security_alerts emailSecurityAlerts
  email_security_post_delivery_events emailSecurityPostDeliveryEvents
  firewall_events firewallEvents
  gateway_dns gatewayDns
  gateway_http gatewayHttp
  gateway_network gatewayNetwork
  http_requests httpRequests
  ipsec_logs ipsecLogs
  magic_bgp_logs magicBgpLogs
  magic_ids_detections magicIdsDetections
  mcp_portal_logs mcpPortalLogs
  mnm_flow_logs mnmFlowLogs
  nel_reports nelReports
  network_analytics_logs networkAnalyticsLogs
  page_shield_events pageShieldEvents
  sinkhole_http_logs sinkholeHttpLogs
  spectrum_events spectrumEvents
  ssh_logs sshLogs
  turnstile_events turnstileEvents
  warp_config_changes warpConfigChanges
  warp_toggle_changes warpToggleChanges
  websocket_analytics websocketAnalytics
  workers_trace_events workersTraceEvents
  zaraz_events zarazEvents
  zero_trust_network_sessions zeroTrustNetworkSessions
enum LogpushJobFrequency
  high high
  low low
enum LogpushJobKind
  "" empty
  edge edge
enum LogpushJobOutputType
  ndjson ndjson
  csv csv
enum LogpushJobTimestampFormat
  unixnano unixnano
  unix unix
  rfc3339 rfc3339
  rfc3339ms rfc3339ms
  rfc3339ns rfc3339ns
enum MagicNetworkMonitoringRuleDuration
  1m v1m
  5m v5m
  10m v10m
  15m v15m
  20m v20m
  30m v30m
  45m v45m
  60m v60m
enum MagicNetworkMonitoringRulePrefixMatch
  exact exact
  subnet subnet
  supernet supernet
enum MagicNetworkMonitoringRuleType
  threshold threshold
  zscore zscore
  advanced_ddos advancedDdos
enum MagicNetworkMonitoringRuleZscoreSensitivity
  low low
  medium medium
  high high
enum MagicNetworkMonitoringRuleZscoreTarget
  bits bits
  packets packets
enum MagicTransitSiteAclProtocols
  tcp tcp
  udp udp
  icmp icmp
enum MagicTransitSiteLanType
  text text
  hex hex
  ip ip
  byte byte
  short short
  integer integer
enum MagicTransitSiteWanHealthCheckRate
  low low
  mid mid
  high high
enum MagicWanBgpFilterProfileMatchAction
  allow allow
  deny deny
enum MagicWanGreTunnelDirection
  unidirectional unidirectional
  bidirectional bidirectional
enum MagicWanGreTunnelRate
  low low
  mid mid
  high high
enum MagicWanGreTunnelType
  reply reply
  request request
enum MagicWanIpsecTunnelDirection
  unidirectional unidirectional
  bidirectional bidirectional
enum MagicWanIpsecTunnelRate
  low low
  mid mid
  high high
enum MagicWanIpsecTunnelType
  reply reply
  request request
enum MonetizationRulesScheme
  exact exact
  upto upto
  origin_controlled originControlled
enum NotificationPolicyAlertTriggerPreferencesOperator
  < lt
  > gt
  "<=" lte
  ">=" gte
  "==" eq
  "!=" ne
enum NotificationPolicyAlertType
  abuse_report_alert abuseReportAlert
  access_custom_certificate_expiration_type accessCustomCertificateExpirationType
  advanced_ddos_attack_l4_alert advancedDdosAttackL4Alert
  advanced_ddos_attack_l7_alert advancedDdosAttackL7Alert
  advanced_http_alert_error advancedHttpAlertError
  attack_lifecycle attackLifecycle
  bgp_advertisement_change bgpAdvertisementChange
  bgp_hijack_notification bgpHijackNotification
  billing_budget_alert billingBudgetAlert
  billing_usage_alert billingUsageAlert
  block_notification_block_removed blockNotificationBlockRemoved
  block_notification_new_block blockNotificationNewBlock
  block_notification_review_rejected blockNotificationReviewRejected
  bot_traffic_basic_alert botTrafficBasicAlert
  brand_protection_alert brandProtectionAlert
  brand_protection_digest brandProtectionDigest
  casb_weekly_digest casbWeeklyDigest
  clickhouse_alert_fw_anomaly clickhouseAlertFwAnomaly
  clickhouse_alert_fw_ent_anomaly clickhouseAlertFwEntAnomaly
  closed_port_scan_alert closedPortScanAlert
  cloudforce_one_request_notification cloudforceOneRequestNotification
  cmd_managed_defense_notification cmdManagedDefenseNotification
  cni_maintenance_notification cniMaintenanceNotification
  containers_security_alert containersSecurityAlert
  custom_analytics customAnalytics
  custom_bot_detection_alert customBotDetectionAlert
  custom_ssl_certificate_event_type customSslCertificateEventType
  dedicated_ssl_certificate_event_type dedicatedSslCertificateEventType
  device_connectivity_anomaly_alert deviceConnectivityAnomalyAlert
  dex_device_connectivity_alert dexDeviceConnectivityAlert
  dex_synthetic_test_availability_alert dexSyntheticTestAvailabilityAlert
  dex_synthetic_test_latency_alert dexSyntheticTestLatencyAlert
  dos_attack_l4 dosAttackL4
  dos_attack_l7 dosAttackL7
  executive_communications executiveCommunications
  expiring_service_token_alert expiringServiceTokenAlert
  failing_logpush_job_disabled_alert failingLogpushJobDisabledAlert
  fbm_auto_advertisement fbmAutoAdvertisement
  fbm_dosd_attack fbmDosdAttack
  fbm_volumetric_attack fbmVolumetricAttack
  health_check_status_notification healthCheckStatusNotification
  hostname_aop_custom_certificate_expiration_type hostnameAopCustomCertificateExpirationType
  http_alert_edge_error httpAlertEdgeError
  http_alert_origin_error httpAlertOriginError
  image_notification imageNotification
  image_resizing_notification imageResizingNotification
  incident_alert incidentAlert
  leaked_service_token_alert leakedServiceTokenAlert
  load_balancing_health_alert loadBalancingHealthAlert
  load_balancing_pool_enablement_alert loadBalancingPoolEnablementAlert
  log_explorer_ingest_rate_limit logExplorerIngestRateLimit
  log_explorer_scheduled_query_results_alert logExplorerScheduledQueryResultsAlert
  logo_match_alert logoMatchAlert
  magic_endpoint_healthcheck_alert magicEndpointHealthcheckAlert
  magic_tunnel_health_check_event magicTunnelHealthCheckEvent
  magic_wan_tunnel_health magicWanTunnelHealth
  maintenance_event_notification maintenanceEventNotification
  mtls_certificate_store_certificate_expiration_type mtlsCertificateStoreCertificateExpirationType
  open_port_scan_alert openPortScanAlert
  pages_event_alert pagesEventAlert
  radar_notification radarNotification
  real_origin_monitoring realOriginMonitoring
  scriptmonitor_alert_new_code_change_detections scriptmonitorAlertNewCodeChangeDetections
  scriptmonitor_alert_new_hosts scriptmonitorAlertNewHosts
  scriptmonitor_alert_new_malicious_hosts scriptmonitorAlertNewMaliciousHosts
  scriptmonitor_alert_new_malicious_scripts scriptmonitorAlertNewMaliciousScripts
  scriptmonitor_alert_new_malicious_url scriptmonitorAlertNewMaliciousUrl
  scriptmonitor_alert_new_max_length_resource_url scriptmonitorAlertNewMaxLengthResourceUrl
  scriptmonitor_alert_new_resources scriptmonitorAlertNewResources
  secondary_dns_all_primaries_failing secondaryDnsAllPrimariesFailing
  secondary_dns_primaries_failing secondaryDnsPrimariesFailing
  secondary_dns_warning secondaryDnsWarning
  secondary_dns_zone_successfully_updated secondaryDnsZoneSuccessfullyUpdated
  secondary_dns_zone_validation_warning secondaryDnsZoneValidationWarning
  security_insights_alert securityInsightsAlert
  sentinel_alert sentinelAlert
  stakeout_credential_leak_alert stakeoutCredentialLeakAlert
  stakeout_saved_query_daily_digest_alert stakeoutSavedQueryDailyDigestAlert
  stakeout_saved_query_immediate_alert stakeoutSavedQueryImmediateAlert
  stream_live_notifications streamLiveNotifications
  synthetic_test_latency_alert syntheticTestLatencyAlert
  synthetic_test_low_availability_alert syntheticTestLowAvailabilityAlert
  traffic_anomalies_alert trafficAnomaliesAlert
  tunnel_health_event tunnelHealthEvent
  tunnel_update_event tunnelUpdateEvent
  universal_ssl_event_type universalSslEventType
  web_analytics_metrics_update webAnalyticsMetricsUpdate
  workers_for_platforms_security_alert workersForPlatformsSecurityAlert
  workers_observability_alert workersObservabilityAlert
  workers_observability_real_time_issue workersObservabilityRealTimeIssue
  zone_aop_custom_certificate_expiration_type zoneAopCustomCertificateExpirationType
enum NotificationPolicyIncidentImpact
  INCIDENT_IMPACT_NONE incidentImpactNone
  INCIDENT_IMPACT_MINOR incidentImpactMinor
  INCIDENT_IMPACT_MAJOR incidentImpactMajor
  INCIDENT_IMPACT_CRITICAL incidentImpactCritical
enum NotificationPolicySource
  workers_analytics_engine workersAnalyticsEngine
  sql_api sqlApi
enum NotificationPolicyTrafficExclusions
  security_events securityEvents
enum OauthClientGrantTypes
  authorization_code authorizationCode
  refresh_token refreshToken
enum OauthClientResponseTypes
  token token
  id_token idToken
  code code
enum OauthClientTokenEndpointAuthMethod
  none none
  client_secret_basic clientSecretBasic
  client_secret_post clientSecretPost
enum OauthClientVisibility
  public public
enum ObservatoryScheduledTestFrequency
  DAILY daily
  WEEKLY weekly
enum ObservatoryScheduledTestRegion
  asia-east1 asiaEast1
  asia-northeast1 asiaNortheast1
  asia-northeast2 asiaNortheast2
  asia-south1 asiaSouth1
  asia-southeast1 asiaSoutheast1
  australia-southeast1 australiaSoutheast1
  europe-north1 europeNorth1
  europe-southwest1 europeSouthwest1
  europe-west1 europeWest1
  europe-west2 europeWest2
  europe-west3 europeWest3
  europe-west4 europeWest4
  europe-west8 europeWest8
  europe-west9 europeWest9
  me-west1 meWest1
  southamerica-east1 southamericaEast1
  us-central1 usCentral1
  us-east1 usEast1
  us-east4 usEast4
  us-south1 usSouth1
  us-west1 usWest1
enum OriginCaCertificateRequestType
  origin-rsa originRsa
  origin-ecc originEcc
  keyless-certificate keylessCertificate
enum OriginCloudRegionVendor
  aws aws
  azure azure
  gcp gcp
  oci oci
enum PageRuleAutomaticHttpsRewrites
  on on
  off off
enum PageRuleBrowserCheck
  on on
  off off
enum PageRuleCacheByDeviceType
  on on
  off off
enum PageRuleCacheDeceptionArmor
  on on
  off off
enum PageRuleCacheLevel
  bypass bypass
  basic basic
  simplified simplified
  aggressive aggressive
  cache_everything cacheEverything
enum PageRuleEmailObfuscation
  on on
  off off
enum PageRuleExplicitCacheControl
  on on
  off off
enum PageRuleIpGeolocation
  on on
  off off
enum PageRuleMirage
  on on
  off off
enum PageRuleOpportunisticEncryption
  on on
  off off
enum PageRuleOriginErrorPagePassThru
  on on
  off off
enum PageRulePolish
  off off
  lossless lossless
  lossy lossy
enum PageRuleRespectStrongEtag
  on on
  off off
enum PageRuleResponseBuffering
  on on
  off off
enum PageRuleRocketLoader
  on on
  off off
enum PageRuleSecurityLevel
  off off
  essentially_off essentiallyOff
  low low
  medium medium
  high high
  under_attack underAttack
enum PageRuleSortQueryStringForCache
  on on
  off off
enum PageRuleSsl
  off off
  flexible flexible
  full full
  strict strict
  origin_pull originPull
enum PageRuleStatus
  active active
  disabled disabled
enum PageRuleTrueClientIpHeader
  on on
  off off
enum PageRuleWaf
  on on
  off off
enum PageShieldPolicyAction
  allow allow
  log log
  add_reporting_directives addReportingDirectives
enum PagesProjectEnvVarsType
  plain_text plainText
  secret_text secretText
enum PagesProjectPreviewDeploymentSetting
  all all
  none none
  custom custom
enum PagesProjectType
  github github
  gitlab gitlab
enum PagesProjectUsageModel
  standard standard
  bundled bundled
  unbound unbound
enum PipelineSinkCompression
  uncompressed uncompressed
  gzip gzip
  snappy snappy
  zstd zstd
  lz4 lz4
enum PipelineSinkDecimalEncoding
  number number
  string string
  bytes bytes
enum PipelineSinkFieldsType
  int32 int32
  int64 int64
  float32 float32
  float64 float64
  bool bool
  string string
  binary binary
  timestamp timestamp
  json json
enum PipelineSinkFormatType
  json json
  parquet parquet
enum PipelineSinkStrategy
  serial serial
  uuid uuid
  uuid_v7 uuidV7
  ulid ulid
enum PipelineSinkTimestampFormat
  rfc3339 rfc3339
  unix_millis unixMillis
enum PipelineSinkType
  r2 r2
  r2_data_catalog r2DataCatalog
  basin_catalog basinCatalog
enum PipelineSinkUnit
  second second
  millisecond millisecond
  microsecond microsecond
  nanosecond nanosecond
enum PipelineStreamCompression
  uncompressed uncompressed
  snappy snappy
  gzip gzip
  zstd zstd
  lz4 lz4
enum PipelineStreamDecimalEncoding
  number number
  string string
  bytes bytes
enum PipelineStreamFieldsType
  int32 int32
  int64 int64
  float32 float32
  float64 float64
  bool bool
  string string
  binary binary
  timestamp timestamp
  json json
enum PipelineStreamTimestampFormat
  rfc3339 rfc3339
  unix_millis unixMillis
enum PipelineStreamType
  json json
  parquet parquet
enum PipelineStreamUnit
  second second
  millisecond millisecond
  microsecond microsecond
  nanosecond nanosecond
enum PrecursorMode
  off off
  monitor monitor
  arm arm
enum QueueConsumerType
  worker worker
  http_pull httpPull
  notification notification
enum QueueJurisdiction
  eu eu
  us us
  fedramp fedramp
enum R2BucketCorsJurisdiction
  default defaultCase
  eu eu
  fedramp fedramp
enum R2BucketCorsMethods
  GET get
  PUT put
  POST post
  DELETE delete
  HEAD head
enum R2BucketEventNotificationActions
  PutObject putObject
  CopyObject copyObject
  DeleteObject deleteObject
  CompleteMultipartUpload completeMultipartUpload
  LifecycleDeletion lifecycleDeletion
enum R2BucketEventNotificationJurisdiction
  default defaultCase
  eu eu
  fedramp fedramp
enum R2BucketJurisdiction
  default defaultCase
  eu eu
  fedramp fedramp
  us us
  fedramp-high fedrampHigh
enum R2BucketLifecycleAbortMultipartUploadsTransitionType
  Age age
enum R2BucketLifecycleDeleteObjectsTransitionType
  Age age
  Date date
enum R2BucketLifecycleJurisdiction
  default defaultCase
  eu eu
  fedramp fedramp
enum R2BucketLifecycleStorageClass
  InfrequentAccess infrequentAccess
enum R2BucketLocation
  apac apac
  eeur eeur
  enam enam
  weur weur
  wnam wnam
  oc oc
enum R2BucketLockJurisdiction
  default defaultCase
  eu eu
  fedramp fedramp
enum R2BucketLockType
  Age age
  Date date
  Indefinite indefinite
enum R2BucketSippyDestinationCloudProvider
  r2 r2
enum R2BucketSippyJurisdiction
  default defaultCase
  eu eu
  fedramp fedramp
enum R2BucketSippySourceCloudProvider
  aws aws
  gcs gcs
  s3 s3
  azure azure
enum R2BucketStorageClass
  Standard standard
  InfrequentAccess infrequentAccess
enum R2CustomDomainJurisdiction
  default defaultCase
  eu eu
  fedramp fedramp
enum R2CustomDomainMinTls
  1.0 v1p0
  1.1 v1p1
  1.2 v1p2
  1.3 v1p3
enum R2ManagedDomainJurisdiction
  default defaultCase
  eu eu
  fedramp fedramp
enum RateLimitMethods
  GET get
  POST post
  PUT put
  DELETE delete
  PATCH patch
  HEAD head
  _ALL_ all
enum RateLimitMode
  simulate simulate
  ban ban
  challenge challenge
  js_challenge jsChallenge
  managed_challenge managedChallenge
enum RateLimitOp
  eq eq
  ne ne
enum RegionalTieredCacheValue
  on on
  off off
enum Ruleset
  current current
enum RulesetAction
  block block
  challenge challenge
  compress_response compressResponse
  ddos_dynamic ddosDynamic
  execute execute
  force_connection_close forceConnectionClose
  js_challenge jsChallenge
  log log
  log_custom_field logCustomField
  managed_challenge managedChallenge
  redirect redirect
  rewrite rewrite
  route route
  score score
  serve_error serveError
  set_cache_control setCacheControl
  set_cache_settings setCacheSettings
  set_cache_tags setCacheTags
  set_config setConfig
  skip skip
enum RulesetAlgorithmsName
  none none
  auto auto
  default defaultCase
  gzip gzip
  brotli brotli
  zstd zstd
enum RulesetBrowserTtlMode
  respect_origin respectOrigin
  bypass_by_default bypassByDefault
  override_origin overrideOrigin
  bypass bypass
enum RulesetContentType
  application/json applicationJson
  text/html textHtml
  text/plain textPlain
  text/xml textXml
enum RulesetDefaultAction
  bypass bypass
  passthrough passthrough
  normalize normalize
enum RulesetEdgeTtlMode
  respect_origin respectOrigin
  bypass_by_default bypassByDefault
  override_origin overrideOrigin
enum RulesetHeadersOperation
  add add
  set set
  remove remove
enum RulesetImmutableOperation
  set set
  remove remove
enum RulesetKind
  managed managed
  custom custom
  root root
  zone zone
enum RulesetOperation
  set set
  add add
  remove remove
enum RulesetOriginRangeRequestsMode
  on on
  off off
  default defaultCase
enum RulesetPhase
  ddos_l4 ddosL4
  ddos_l7 ddosL7
  http_config_settings httpConfigSettings
  http_custom_errors httpCustomErrors
  http_log_custom_fields httpLogCustomFields
  http_ratelimit httpRatelimit
  http_request_cache_settings httpRequestCacheSettings
  http_request_dynamic_redirect httpRequestDynamicRedirect
  http_request_firewall_custom httpRequestFirewallCustom
  http_request_firewall_managed httpRequestFirewallManaged
  http_request_late_transform httpRequestLateTransform
  http_request_origin httpRequestOrigin
  http_request_redirect httpRequestRedirect
  http_request_sanitize httpRequestSanitize
  http_request_sbfm httpRequestSbfm
  http_request_transform httpRequestTransform
  http_response_cache_settings httpResponseCacheSettings
  http_response_compression httpResponseCompression
  http_response_firewall_managed httpResponseFirewallManaged
  http_response_headers_transform httpResponseHeadersTransform
  magic_transit magicTransit
  magic_transit_ids_managed magicTransitIdsManaged
  magic_transit_managed magicTransitManaged
  magic_transit_ratelimit magicTransitRatelimit
enum RulesetPhases
  ddos_l4 ddosL4
  ddos_l7 ddosL7
  http_config_settings httpConfigSettings
  http_custom_errors httpCustomErrors
  http_log_custom_fields httpLogCustomFields
  http_ratelimit httpRatelimit
  http_request_cache_settings httpRequestCacheSettings
  http_request_dynamic_redirect httpRequestDynamicRedirect
  http_request_firewall_custom httpRequestFirewallCustom
  http_request_firewall_managed httpRequestFirewallManaged
  http_request_late_transform httpRequestLateTransform
  http_request_origin httpRequestOrigin
  http_request_redirect httpRequestRedirect
  http_request_sanitize httpRequestSanitize
  http_request_sbfm httpRequestSbfm
  http_request_transform httpRequestTransform
  http_response_cache_settings httpResponseCacheSettings
  http_response_compression httpResponseCompression
  http_response_firewall_managed httpResponseFirewallManaged
  http_response_headers_transform httpResponseHeadersTransform
  magic_transit magicTransit
  magic_transit_ids_managed magicTransitIdsManaged
  magic_transit_managed magicTransitManaged
  magic_transit_ratelimit magicTransitRatelimit
enum RulesetPolish
  off off
  lossless lossless
  lossy lossy
  webp webp
enum RulesetProducts
  bic bic
  hot hot
  rateLimit rateLimit
  securityLevel securityLevel
  uaBlock uaBlock
  waf waf
  zoneLockdown zoneLockdown
enum RulesetRequestBodyBuffering
  none none
  standard standard
  full full
enum RulesetResponseBodyBuffering
  none none
  standard standard
enum RulesetSecurityLevel
  off off
  essentially_off essentiallyOff
  low low
  medium medium
  high high
  under_attack underAttack
enum RulesetSensitivityLevel
  default defaultCase
  medium medium
  low low
  eoff eoff
enum RulesetSsl
  off off
  flexible flexible
  full full
  strict strict
  origin_pull originPull
enum SchemaValidationOperationSettingsMitigationAction
  log log
  block block
  none none
enum SchemaValidationSchemasKind
  openapi_v3 openapiV3
enum SchemaValidationSettingsValidationDefaultMitigationAction
  none none
  log log
  block block
enum SchemaValidationSettingsValidationOverrideMitigationAction
  none none
enum SecretsStoreSecretScopes
  workers workers
  ai_gateway aiGateway
  dex dex
  access access
  containers containers
  websearch websearch
  agents agents
enum ShareIncludeTagsFrom
  api api
  mirror mirror
enum ShareResourceResourceType
  custom-ruleset customRuleset
  gateway-policy gatewayPolicy
  gateway-destination-ip gatewayDestinationIp
  gateway-block-page-settings gatewayBlockPageSettings
  gateway-extended-email-matching gatewayExtendedEmailMatching
  idp-federation-grant idpFederationGrant
  trust-grant trustGrant
enum ShareResourceType
  custom-ruleset customRuleset
  gateway-policy gatewayPolicy
  gateway-destination-ip gatewayDestinationIp
  gateway-block-page-settings gatewayBlockPageSettings
  gateway-extended-email-matching gatewayExtendedEmailMatching
  idp-federation-grant idpFederationGrant
  trust-grant trustGrant
enum SpectrumApplicationConnectivity
  all all
  ipv4 ipv4
  ipv6 ipv6
enum SpectrumApplicationDnsType
  CNAME cname
  ADDRESS address
enum SpectrumApplicationEdgeIpsType
  dynamic dynamic
  static static
enum SpectrumApplicationOriginDnsType
  "" empty
  A a
  AAAA aaaa
  SRV srv
enum SpectrumApplicationProxyProtocol
  off off
  v1 v1
  v2 v2
  simple simple
enum SpectrumApplicationTls
  off off
  flexible flexible
  full full
  strict strict
enum SpectrumApplicationTrafficType
  direct direct
  http http
  https https
  worker worker
enum StreamLiveInputMode
  off off
  automatic automatic
enum TieredCacheValue
  on on
  off off
enum TokenValidationConfigAlg
  RS256 rs256
  RS384 rs384
  RS512 rs512
  PS256 ps256
  PS384 ps384
  PS512 ps512
  ES256 es256
  ES384 es384
  HS256 hs256
  HS384 hs384
  HS512 hs512
enum TokenValidationConfigCrv
  P-256 p256
  P-384 p384
enum TokenValidationConfigKty
  RSA rsa
  EC ec
  oct oct
enum TokenValidationConfigTokenType
  JWT jwt
enum TokenValidationRulesAction
  log log
  block block
enum TotalTlsCertificateAuthority
  google google
  lets_encrypt letsEncrypt
  ssl_com sslCom
enum TurnstileWidgetClearanceLevel
  no_clearance noClearance
  jschallenge jschallenge
  managed managed
  interactive interactive
enum TurnstileWidgetMode
  non-interactive nonInteractive
  invisible invisible
  managed managed
enum TurnstileWidgetRegion
  world world
  china china
enum UrlNormalizationSettingsScope
  incoming incoming
  both both
  none none
enum UrlNormalizationSettingsType
  cloudflare cloudflare
  rfc3986 rfc3986
enum UserAgentBlockingRuleMode
  block block
  challenge challenge
  whitelist whitelist
  js_challenge jsChallenge
  managed_challenge managedChallenge
enum UserAgentBlockingRuleTarget
  ua ua
enum UserGroupAccess
  allow allow
  deny deny
enum UserGroupMembersDirection
  asc asc
  desc desc
enum VulnerabilityScannerCredentialLocation
  header header
  cookie cookie
enum VulnerabilityScannerTargetEnvironmentType
  zone zone
enum WaitingRoomDefaultTemplateLanguage
  en-US enUs
  es-ES esEs
  de-DE deDe
  fr-FR frFr
  it-IT itIt
  ja-JP jaJp
  ko-KR koKr
  pt-BR ptBr
  zh-CN zhCn
  zh-TW zhTw
  nl-NL nlNl
  pl-PL plPl
  id-ID idId
  tr-TR trTr
  ar-EG arEg
  ru-RU ruRu
  fa-IR faIr
  bg-BG bgBg
  hr-HR hrHr
  cs-CZ csCz
  da-DK daDk
  fi-FI fiFi
  lt-LT ltLt
  lv-LV lvLv
  ms-MY msMy
  nb-NO nbNo
  ro-RO roRo
  el-GR elGr
  he-IL heIl
  hi-IN hiIn
  hu-HU huHu
  sr-BA srBa
  sk-SK skSk
  sl-SI slSi
  sv-SE svSe
  tl-PH tlPh
  th-TH thTh
  uk-UA ukUa
  vi-VN viVn
enum WaitingRoomEnabledOriginCommands
  revoke revoke
enum WaitingRoomEventTurnstileAction
  log log
  infinite_queue infiniteQueue
enum WaitingRoomEventTurnstileMode
  off off
  invisible invisible
  visible_non_interactive visibleNonInteractive
  visible_managed visibleManaged
enum WaitingRoomQueueingMethod
  fifo fifo
  random random
  passthrough passthrough
  reject reject
enum WaitingRoomRulesAction
  bypass_waiting_room bypassWaitingRoom
enum WaitingRoomSamesite
  auto auto
  lax lax
  none none
  strict strict
enum WaitingRoomSecure
  auto auto
  always always
  never never
enum WaitingRoomTurnstileAction
  log log
  infinite_queue infiniteQueue
enum WaitingRoomTurnstileMode
  off off
  invisible invisible
  visible_non_interactive visibleNonInteractive
  visible_managed visibleManaged
enum Web3HostnameTarget
  ethereum ethereum
  ipfs ipfs
  ipfs_universal_path ipfsUniversalPath
enum WorkerMode
  smart smart
  targeted targeted
enum WorkerPropagationPolicy
  authenticated authenticated
  accept accept
enum WorkerVersionBindingsType
  ai ai
  ai_search aiSearch
  ai_search_namespace aiSearchNamespace
  messaging messaging
  analytics_engine analyticsEngine
  artifacts artifacts
  assets assets
  browser browser
  d1 d1
  data_blob dataBlob
  dispatch_namespace dispatchNamespace
  durable_object_namespace durableObjectNamespace
  hyperdrive hyperdrive
  inherit inherit
  images images
  json json
  kv_namespace kvNamespace
  media media
  mtls_certificate mtlsCertificate
  plain_text plainText
  pipelines pipelines
  k2 k2
  queue queue
  ratelimit ratelimit
  r2_bucket r2Bucket
  secret_text secretText
  send_email sendEmail
  service service
  text_blob textBlob
  vectorize vectorize
  version_metadata versionMetadata
  secrets_store_secret secretsStoreSecret
  flagship flagship
  secret_key secretKey
  workflow workflow
  wasm_module wasmModule
  vpc_service vpcService
  vpc_network vpcNetwork
  worker_loader workerLoader
enum WorkerVersionExportsType
  worker worker
  durable-object durableObject
enum WorkerVersionFormat
  raw raw
  pkcs8 pkcs8
  spki spki
  jwk jwk
enum WorkerVersionHtmlHandling
  auto-trailing-slash autoTrailingSlash
  force-trailing-slash forceTrailingSlash
  drop-trailing-slash dropTrailingSlash
  none none
enum WorkerVersionIdentity
  runtime-email-alpha runtimeEmailAlpha
enum WorkerVersionInclude
  modules modules
  modules,sourcemaps modulesSourcemaps
enum WorkerVersionJurisdiction
  eu eu
  fedramp fedramp
  fedramp-high fedrampHigh
  us us
enum WorkerVersionMode
  smart smart
  targeted targeted
enum WorkerVersionNotFoundHandling
  none none
  404-page v404Page
  single-page-application singlePageApplication
enum WorkerVersionState
  created created
  deleted deleted
  renamed renamed
  transferred transferred
  expecting-transfer expectingTransfer
enum WorkerVersionStorage
  sqlite sqlite
  legacy-kv legacyKv
enum WorkerVersionUsageModel
  standard standard
  bundled bundled
  unbound unbound
enum WorkersDeploymentMode
  immediate immediate
  deferred deferred
enum WorkersDeploymentStrategy
  percentage percentage
enum WorkersKvNamespaceJurisdiction
  eu eu
  fedramp fedramp
  us us
enum WorkersKvNamespaceMode
  instant instant
enum WorkersScriptBindingsInherit
  strict strict
enum WorkersScriptCodeUpdateStrategyMode
  immediate immediate
  deferred deferred
enum WorkersScriptContentType
  application/javascript+module applicationJavascriptModule
  application/javascript applicationJavascript
  text/javascript+module textJavascriptModule
  text/javascript textJavascript
  text/x-python textXPython
enum WorkersScriptFormat
  raw raw
  pkcs8 pkcs8
  spki spki
  jwk jwk
enum WorkersScriptHtmlHandling
  auto-trailing-slash autoTrailingSlash
  force-trailing-slash forceTrailingSlash
  drop-trailing-slash dropTrailingSlash
  none none
enum WorkersScriptJurisdiction
  eu eu
  fedramp fedramp
  fedramp-high fedrampHigh
  us us
enum WorkersScriptNotFoundHandling
  none none
  404-page v404Page
  single-page-application singlePageApplication
enum WorkersScriptPlacementMode
  smart smart
  targeted targeted
enum WorkersScriptPropagationPolicy
  authenticated authenticated
  accept accept
enum WorkersScriptType
  ai ai
  ai_search aiSearch
  ai_search_namespace aiSearchNamespace
  messaging messaging
  analytics_engine analyticsEngine
  artifacts artifacts
  assets assets
  browser browser
  d1 d1
  data_blob dataBlob
  dispatch_namespace dispatchNamespace
  durable_object_namespace durableObjectNamespace
  hyperdrive hyperdrive
  inherit inherit
  images images
  json json
  kv_namespace kvNamespace
  media media
  mtls_certificate mtlsCertificate
  plain_text plainText
  pipelines pipelines
  k2 k2
  queue queue
  ratelimit ratelimit
  r2_bucket r2Bucket
  secret_text secretText
  send_email sendEmail
  service service
  tail_consumer tailConsumer
  text_blob textBlob
  vectorize vectorize
  version_metadata versionMetadata
  secrets_store_secret secretsStoreSecret
  flagship flagship
  secret_key secretKey
  workflow workflow
  wasm_module wasmModule
  vpc_service vpcService
  vpc_network vpcNetwork
  worker_loader workerLoader
enum WorkersScriptUsageModel
  standard standard
  bundled bundled
  unbound unbound
enum WorkersScriptUsages
  encrypt encrypt
  decrypt decrypt
  sign sign
  verify verify
  deriveKey deriveKey
  deriveBits deriveBits
  wrapKey wrapKey
  unwrapKey unwrapKey
enum WorkflowJurisdiction
  eu eu
  fedramp fedramp
  us us
enum ZeroTrustAccessAiControlsMcpPortalCodeMode
  off off
  opt_in optIn
  default_on defaultOn
  enforced enforced
enum ZeroTrustAccessAiControlsMcpServerAuthType
  oauth oauth
  bearer bearer
  unauthenticated unauthenticated
enum ZeroTrustAccessApplicationAllowedAuthenticators
  totp totp
  biometrics biometrics
  security_key securityKey
  piv_key pivKey
  ssh_fido2_key sshFido2Key
enum ZeroTrustAccessApplicationAllowedClipboardLocalToRemoteFormats
  text text
  file file
enum ZeroTrustAccessApplicationAllowedClipboardRemoteToLocalFormats
  text text
  file file
enum ZeroTrustAccessApplicationAllowedMethods
  GET get
  POST post
  HEAD head
  PUT put
  DELETE delete
  CONNECT connect
  OPTIONS options
  TRACE trace
  PATCH patch
enum ZeroTrustAccessApplicationAuthType
  saml saml
  oidc oidc
enum ZeroTrustAccessApplicationBehavior
  public public
enum ZeroTrustAccessApplicationCustomClaimsScope
  groups groups
  profile profile
  email email
  openid openid
enum ZeroTrustAccessApplicationDecision
  allow allow
  deny deny
  non_identity nonIdentity
  bypass bypass
enum ZeroTrustAccessApplicationDestinationsType
  public public
  private private
  via_mcp_server_portal viaMcpServerPortal
  worker worker
  preview_worker previewWorker
  all_workers allWorkers
  all_preview_workers allPreviewWorkers
enum ZeroTrustAccessApplicationGrantTypes
  authorization_code authorizationCode
  authorization_code_with_pkce authorizationCodeWithPkce
  refresh_tokens refreshTokens
  hybrid hybrid
  implicit implicit
enum ZeroTrustAccessApplicationL4Protocol
  tcp tcp
  udp udp
enum ZeroTrustAccessApplicationNameFormat
  urn:oasis:names:tc:SAML:2.0:attrname-format:unspecified urnOasisNamesTcSaml2p0AttrnameFormatUnspecified
  urn:oasis:names:tc:SAML:2.0:attrname-format:basic urnOasisNamesTcSaml2p0AttrnameFormatBasic
  urn:oasis:names:tc:SAML:2.0:attrname-format:uri urnOasisNamesTcSaml2p0AttrnameFormatUri
enum ZeroTrustAccessApplicationNameIdFormat
  id id
  email email
enum ZeroTrustAccessApplicationProtocol
  SSH ssh
  RDP rdp
enum ZeroTrustAccessApplicationScheme
  httpbasic httpbasic
  oauthbearertoken oauthbearertoken
  oauth2 oauth2
  access_service_token accessServiceToken
enum ZeroTrustAccessApplicationScopes
  openid openid
  groups groups
  email email
  profile profile
enum ZeroTrustAccessApplicationStrictness
  strict strict
  passthrough passthrough
enum ZeroTrustAccessApplicationType
  self_hosted selfHosted
  saas saas
  ssh ssh
  vnc vnc
  app_launcher appLauncher
  warp warp
  biso biso
  bookmark bookmark
  dash_sso dashSso
  infrastructure infrastructure
  rdp rdp
  mcp mcp
  mcp_portal mcpPortal
  proxy_endpoint proxyEndpoint
enum ZeroTrustAccessCustomPageType
  identity_denied identityDenied
  forbidden forbidden
  login login
  interstitial interstitial
enum ZeroTrustAccessGroupUserRiskScoreUserRiskScore
  low low
  medium medium
  high high
  unscored unscored
enum ZeroTrustAccessIdentityProviderIdentityUpdateBehavior
  automatic automatic
  reauth reauth
  no_action noAction
enum ZeroTrustAccessIdentityProviderPrompt
  login login
  select_account selectAccount
  none none
  consent consent
enum ZeroTrustAccessIdentityProviderType
  onetimepin onetimepin
  azureAD azureAd
  saml saml
  centrify centrify
  facebook facebook
  github github
  google-apps googleApps
  google google
  linkedin linkedin
  oidc oidc
  duo duo
  okta okta
  onelogin onelogin
  pingone pingone
  yandex yandex
  cloudflare cloudflare
  passkeys passkeys
enum ZeroTrustAccessPolicyAllowedAuthenticators
  totp totp
  biometrics biometrics
  security_key securityKey
enum ZeroTrustAccessPolicyAllowedClipboardLocalToRemoteFormats
  text text
  file file
enum ZeroTrustAccessPolicyAllowedClipboardRemoteToLocalFormats
  text text
  file file
enum ZeroTrustAccessPolicyDecision
  allow allow
  deny deny
  non_identity nonIdentity
  bypass bypass
enum ZeroTrustAccessPolicyUserRiskScoreUserRiskScore
  low low
  medium medium
  high high
  unscored unscored
enum ZeroTrustCasbFindingTypeAssetVendor
  ANTHROPIC anthropic
  AWS aws
  BITBUCKET bitbucket
  BOX box
  CONFLUENCE confluence
  DROPBOX dropbox
  GITHUB github
  GOOGLE_CLOUD_PLATFORM googleCloudPlatform
  GOOGLE_WORKSPACE googleWorkspace
  JIRA jira
  MICROSOFT microsoft
  OPENAI openai
  SALESFORCE salesforce
  SERVICENOW servicenow
  SLACK slack
  ZOOM zoom
enum ZeroTrustCasbFindingTypeSeverity
  Critical critical
  High high
  Medium medium
  Low low
enum ZeroTrustCasbIntegrationUseCases
  casb casb
  ces ces
  auto_remediation autoRemediation
enum ZeroTrustCasbWebhookAuthenticationType
  "Basic Auth" basicAuth
  None none
  "Bearer Auth" bearerAuth
  "Static Headers" staticHeaders
  HMAC-Signing hmacSigning
enum ZeroTrustCasbWebhookStatus
  enabled enabled
  disabled disabled
enum ZeroTrustCwsDeploymentDefaultMode
  ALLOW allow
  BLOCK block
enum ZeroTrustCwsDeploymentOnErrorAction
  BLOCK block
  SKIP skip
enum ZeroTrustCwsDomainAclAction
  ALLOW allow
  BLOCK block
enum ZeroTrustCwsDomainAclDefaultAction
  ALLOW allow
  BLOCK block
enum ZeroTrustCwsTenantStructureApplication
  aws aws
  cloudflare cloudflare
enum ZeroTrustDeviceCustomProfileProxyControl
  unlocked unlocked
  locked locked
enum ZeroTrustDeviceCustomProfileType
  warp warp
  browser_extension browserExtension
enum ZeroTrustDeviceManagedNetworksType
  tls tls
enum ZeroTrustDevicePostureIntegrationType
  workspace_one workspaceOne
  crowdstrike_s2s crowdstrikeS2s
  uptycs uptycs
  intune intune
  kolide kolide
  tanium_s2s taniumS2s
  sentinelone_s2s sentineloneS2s
  custom_s2s customS2s
enum ZeroTrustDevicePostureRuleAuthState
  Good good
  Notified notified
  "Will Block" willBlock
  Blocked blocked
enum ZeroTrustDevicePostureRuleComplianceStatus
  compliant compliant
  noncompliant noncompliant
  unknown unknown
  notapplicable notapplicable
  ingraceperiod ingraceperiod
  error error
  conflict conflict
  configmanager configmanager
enum ZeroTrustDevicePostureRuleCountOperator
  < lt
  "<=" lte
  > gt
  ">=" gte
  "==" eq
enum ZeroTrustDevicePostureRuleExtendedKeyUsage
  clientAuth clientAuth
  emailProtection emailProtection
enum ZeroTrustDevicePostureRuleNetworkStatus
  connected connected
  disconnected disconnected
  disconnecting disconnecting
  connecting connecting
enum ZeroTrustDevicePostureRuleOperatingSystem
  windows windows
  linux linux
  mac mac
  android android
  ios ios
  chromeos chromeos
enum ZeroTrustDevicePostureRuleOperationalState
  na na
  partially_disabled partiallyDisabled
  auto_fully_disabled autoFullyDisabled
  fully_disabled fullyDisabled
  auto_partially_disabled autoPartiallyDisabled
  disabled_error disabledError
  db_corruption dbCorruption
enum ZeroTrustDevicePostureRuleOperator
  < lt
  "<=" lte
  > gt
  ">=" gte
  "==" eq
enum ZeroTrustDevicePostureRulePlatform
  windows windows
  mac mac
  linux linux
  android android
  ios ios
  chromeos chromeos
enum ZeroTrustDevicePostureRuleRiskLevel
  low low
  medium medium
  high high
  critical critical
enum ZeroTrustDevicePostureRuleScoreOperator
  < lt
  "<=" lte
  > gt
  ">=" gte
  "==" eq
enum ZeroTrustDevicePostureRuleState
  online online
  offline offline
  unknown unknown
enum ZeroTrustDevicePostureRuleTrustStores
  system system
  user user
enum ZeroTrustDevicePostureRuleType
  file file
  application application
  tanium tanium
  gateway gateway
  warp warp
  disk_encryption diskEncryption
  serial_number serialNumber
  sentinelone sentinelone
  carbonblack carbonblack
  firewall firewall
  os_version osVersion
  domain_joined domainJoined
  client_certificate clientCertificate
  client_certificate_v2 clientCertificateV2
  antivirus antivirus
  unique_client_id uniqueClientId
  kolide kolide
  tanium_s2s taniumS2s
  crowdstrike_s2s crowdstrikeS2s
  intune intune
  workspace_one workspaceOne
  sentinelone_s2s sentineloneS2s
  custom_s2s customS2s
enum ZeroTrustDevicePostureRuleVersionOperator
  < lt
  "<=" lte
  > gt
  ">=" gte
  "==" eq
enum ZeroTrustDlpCustomEntryValidation
  luhn luhn
enum ZeroTrustDlpCustomProfileEntryType
  custom custom
  predefined predefined
  integration integration
  exact_data exactData
  document_fingerprint documentFingerprint
enum ZeroTrustDlpCustomProfileValidation
  luhn luhn
enum ZeroTrustDlpEntryType
  custom custom
  predefined predefined
  integration integration
enum ZeroTrustDlpEntryValidation
  luhn luhn
enum ZeroTrustDlpProximityValidatorWeight
  strong strong
  moderate moderate
  weak weak
enum ZeroTrustDlpSettingsMaskingLevel
  full full
  partial partial
  clear clear
  default defaultCase
enum ZeroTrustDnsLocationMode
  inherit inherit
  override overrideCase
  disabled disabled
enum ZeroTrustGatewayPolicyAction
  on on
  off off
  allow allow
  block block
  scan scan
  noscan noscan
  safesearch safesearch
  ytrestricted ytrestricted
  isolate isolate
  noisolate noisolate
  override overrideCase
  l4_override l4Override
  egress egress
  resolve resolve
  quarantine quarantine
  redirect redirect
  forward forward
enum ZeroTrustGatewayPolicyBisoAdminControlsVersion
  v1 v1
  v2 v2
enum ZeroTrustGatewayPolicyCopy
  enabled enabled
  disabled disabled
  remote_only remoteOnly
enum ZeroTrustGatewayPolicyDownload
  enabled enabled
  disabled disabled
  remote_only remoteOnly
enum ZeroTrustGatewayPolicyFallback
  none none
  public_dns publicDns
enum ZeroTrustGatewayPolicyFileTypes
  exe exe
  pdf pdf
  doc doc
  docm docm
  docx docx
  rtf rtf
  ppt ppt
  pptx pptx
  xls xls
  xlsm xlsm
  xlsx xlsx
  zip zip
  rar rar
enum ZeroTrustGatewayPolicyFilters
  http http
  dns dns
  l4 l4
  egress egress
  dns_resolver dnsResolver
enum ZeroTrustGatewayPolicyKeyboard
  enabled enabled
  disabled disabled
  enable_read_only_actions enableReadOnlyActions
enum ZeroTrustGatewayPolicyPaste
  enabled enabled
  disabled disabled
  remote_only remoteOnly
enum ZeroTrustGatewayPolicyPrinting
  enabled enabled
  disabled disabled
enum ZeroTrustGatewayPolicyUntrustedCertAction
  pass_through passThrough
  block block
  error error
enum ZeroTrustGatewayPolicyUpload
  enabled enabled
  disabled disabled
enum ZeroTrustGatewayProxyEndpointKind
  ip ip
  identity identity
enum ZeroTrustGatewaySettingsBlockPageMode
  "" empty
  customized_block_page customizedBlockPage
  redirect_uri redirectUri
enum ZeroTrustGatewaySettingsBodyScanningInspectionMode
  deep deep
  shallow shallow
enum ZeroTrustGatewaySettingsFallbackAction
  allow allow
  block block
enum ZeroTrustGatewaySettingsProxyInspectionMode
  static static
  dynamic dynamic
enum ZeroTrustListType
  SERIAL serial
  URL url
  DOMAIN domain
  EMAIL email
  IP ip
  CATEGORY category
  LOCATION location
  DEVICE device
  AAGUID aaguid
enum ZeroTrustOrganizationAction
  disable disable
  delete delete
enum ZeroTrustOrganizationAllowedAuthenticators
  totp totp
  biometrics biometrics
  security_key securityKey
  piv_key pivKey
  ssh_fido2_key sshFido2Key
enum ZeroTrustOrganizationPinPolicy
  never never
  once once
  always always
enum ZeroTrustOrganizationSshKeyType
  ecdsa ecdsa
  ed25519 ed25519
  rsa rsa
enum ZeroTrustOrganizationTouchPolicy
  never never
  always always
  cached cached
enum ZeroTrustRiskBehaviorRiskLevel
  info info
  low low
  medium medium
  high high
enum ZeroTrustRiskScoringIntegrationType
  Okta okta
enum ZeroTrustTunnelCloudflaredConfigSource
  local local
  cloudflare cloudflare
enum ZeroTrustTunnelCloudflaredConfigSrc
  local local
  cloudflare cloudflare
enum ZeroTrustTunnelWarpConnectorConfigHaMode
  none none
  disabled disabled
  aws aws
  local local
enum ZoneCacheReserveValue
  on on
  off off
enum ZoneDnsSettingsType
  cloudflare.standard cloudflareStandard
  cloudflare.advanced cloudflareAdvanced
  custom.account customAccount
  custom.tenant customTenant
  custom.zone customZone
  custom custom
enum ZoneDnsSettingsZoneMode
  standard standard
  cdn_only cdnOnly
  dns_only dnsOnly
enum ZoneDnssecStatus
  active active
  disabled disabled
enum ZoneLockdownTarget
  ip ip
  ip_range ipRange
enum ZoneSubscriptionFrequency
  weekly weekly
  monthly monthly
  quarterly quarterly
  yearly yearly
  not-applicable notApplicable
enum ZoneSubscriptionRatePlanId
  free free
  lite lite
  pro pro
  pro_plus proPlus
  business business
  enterprise enterprise
  partners_free partnersFree
  partners_pro partnersPro
  partners_business partnersBusiness
  partners_enterprise partnersEnterprise
  partners_ent partnersEnt
enum ZoneTracingPropagationPolicy
  accept accept
  authenticated authenticated
  reject reject
enum ZoneTracingRulesAction
  set_trace_settings setTraceSettings
enum ZoneType
  full full
  partial partial
  secondary secondary
  internal internal
end
''');
