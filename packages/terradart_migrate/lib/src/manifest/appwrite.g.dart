// GENERATED FILE - DO NOT EDIT
// Regenerate with `terradart wrap --migrate-manifest <this file>` (lanes: tool/providers.yaml).
// The imported decoder library describes the payload format.
import '../migrate_manifest_decoder.dart';

/// The migration manifest of `terradart_appwrite`: one [MigrateEntry] per curated factory.
final MigrateManifest appwriteMigrateManifest = lazyMigrateManifest(r'''
migrate-manifest 1 terradart_appwrite caseInsensitiveEnums
resource appwrite_analytics_annotation AppwriteAnalyticsAnnotation analytics
  reference property_id AppwriteAnalyticsProperty id required
  scalar content String required
  scalar date String required
  reference project_id AppwriteProject id
  get id
  get created_at
  get updated_at
  get user_id
  get content
  get date
  get project_id
  get property_id
resource appwrite_analytics_property AppwriteAnalyticsProperty analytics
  scalar name String required
  enumValue type AnalyticsPropertyType
  scalar domain String
  scalar allowed_origins List<String>
  scalar enabled bool
  scalar identify_users bool
  reference project_id AppwriteProject id
  get name
  get id
  get created_at
  get updated_at
  get allowed_origins List<String>
  get domain
  get enabled bool
  get identify_users bool
  get project_id
  get type
dataSource appwrite_analytics_property DataAppwriteAnalyticsProperty analytics
  scalar id String required
  reference project_id AppwriteProject id
  get name
  get id
  get allowed_origins List<String>
  get created_at
  get domain
  get enabled bool
  get identify_users bool
  get type
  get updated_at
  get project_id
resource appwrite_app AppwriteApp app
  scalar name String required
  scalar redirect_uris List<String> required
  enumValue type AppType
  scalar description String
  scalar enabled bool
  scalar device_flow bool
  scalar installation_scopes List<String>
  scalar installation_redirect_url String
  scalar post_logout_redirect_uris List<String>
  scalar client_uri String
  scalar logo_uri String
  scalar images List<String>
  scalar tagline String
  scalar tags List<String>
  scalar labels List<String>
  scalar contacts List<String>
  scalar support_url String
  scalar privacy_policy_url String
  scalar terms_url String
  scalar data_deletion_url String
  reference team_id AppwriteAuthTeam id
  reference project_id AppwriteProject id
  get name
  get id
  get created_at
  get updated_at
  get client_uri
  get contacts List<String>
  get data_deletion_url
  get description
  get device_flow bool
  get enabled bool
  get images List<String>
  get installation_redirect_url
  get installation_scopes List<String>
  get labels List<String>
  get logo_uri
  get post_logout_redirect_uris List<String>
  get privacy_policy_url
  get project_id
  get redirect_uris List<String>
  get support_url
  get tagline
  get tags List<String>
  get team_id
  get terms_url
  get type
resource appwrite_app_key AppwriteAppKey app
  reference app_id AppwriteApp id required
  reference project_id AppwriteProject id
  get id
  get created_at
  get hint
  get secret
  get app_id
  get project_id
  sensitive secret
resource appwrite_app_secret AppwriteAppSecret app
  reference app_id AppwriteApp id required
  reference project_id AppwriteProject id
  get id
  get created_at
  get hint
  get secret
  get app_id
  get project_id
  sensitive secret
resource appwrite_auth_team AppwriteAuthTeam auth
  scalar name String required
  scalar prefs String
  reference project_id AppwriteProject id
  scalar roles List<String>
  get name
  get id
  get created_at
  get updated_at
  get prefs
  get project_id
  get roles List<String>
dataSource appwrite_auth_team DataAppwriteAuthTeam auth
  scalar id String required
  reference project_id AppwriteProject id
  get name
  get id
  get created_at
  get prefs
  get updated_at
  get project_id
resource appwrite_auth_team_installation AppwriteAuthTeamInstallation auth
  reference team_id AppwriteAuthTeam id required
  reference app_id AppwriteApp id required
  scalar authorization_details String
  reference project_id AppwriteProject id
  get id
  get created_at
  get scopes List<String>
  get updated_at
  get app_id
  get authorization_details
  get project_id
  get team_id
resource appwrite_auth_team_membership AppwriteAuthTeamMembership auth
  reference team_id AppwriteAuthTeam id required
  sealed =member required merged
    user_id AuthTeamMembershipMemberUserId
    email AuthTeamMembershipMemberEmail
    phone AuthTeamMembershipMemberPhone
  scalar roles List<String> required
  scalar name String
  reference project_id AppwriteProject id
  get name
  get id
  get confirm bool
  get created_at
  get joined_at
  get updated_at
  get user_email
  get user_name
  get user_phone
  get email
  get phone
  get project_id
  get roles List<String>
  get team_id
  get user_id
resource appwrite_auth_user AppwriteAuthUser auth
  scalar email String
  scalar email_verification bool
  scalar labels List<String>
  scalar mfa bool
  scalar name String
  sealed =password merged
    password AuthUserPasswordChoice
    password_wo AuthUserPasswordWo
  scalar password_wo_version num
  scalar phone String
  scalar phone_verification bool
  scalar prefs String
  reference project_id AppwriteProject id
  scalar status bool
  helper password_hash AuthUserPasswordHash
  get name
  get id
  get created_at
  get updated_at
  get email
  get email_verification bool
  get labels List<String>
  get mfa bool
  get password
  get password_wo_version num
  get phone
  get phone_verification bool
  get prefs
  get project_id
  get status bool
  sensitive password
  sensitive password_hash.hash
  sensitive password_hash.salt
  sensitive password_hash.salt_separator
  sensitive password_hash.signer_key
  sensitive password_wo
dataSource appwrite_auth_user DataAppwriteAuthUser auth
  scalar id String required
  reference project_id AppwriteProject id
  get name
  get id
  get created_at
  get email
  get email_verification bool
  get labels List<String>
  get phone
  get phone_verification bool
  get status bool
  get updated_at
  get project_id
resource appwrite_auth_user_target AppwriteAuthUserTarget auth
  reference user_id AppwriteAuthUser id required
  enumValue provider_type AuthUserTargetProviderType required
  scalar identifier String required
  scalar name String
  reference provider_id AppwriteMessagingProvider id
  reference project_id AppwriteProject id
  get name
  get id
  get created_at
  get expired bool
  get updated_at
  get identifier
  get project_id
  get provider_id
  get provider_type
  get user_id
resource appwrite_backup_policy AppwriteBackupPolicy backups
  scalar enabled bool
  scalar name String
  reference project_id AppwriteProject id
  scalar resource_id String
  scalar retention num required
  scalar schedule String required
  scalar services List<String> required
  get name
  get id
  get created_at
  get updated_at
  get enabled bool
  get project_id
  get resource_id
  get retention num
  get schedule
  get services List<String>
resource appwrite_documentsdb AppwriteDocumentsdb documentsdb
  scalar name String required
  scalar enabled bool
  scalar specification String
  scalar replicas num
  enumValue sync_mode DocumentsdbSyncMode
  reference project_id AppwriteProject id
  get name
  get id
  get created_at
  get engine
  get status
  get type
  get updated_at
  get enabled bool
  get project_id
  get replicas num
  get specification
  get sync_mode
dataSource appwrite_documentsdb DataAppwriteDocumentsdb documentsdb
  scalar id String required
  reference project_id AppwriteProject id
  get name
  get id
  get created_at
  get enabled bool
  get engine
  get replicas num
  get specification
  get status
  get type
  get updated_at
  get project_id
resource appwrite_documentsdb_collection AppwriteDocumentsdbCollection documentsdb
  reference database_id AppwriteDocumentsdb id required
  scalar name String required
  scalar attributes String
  principal permissions AppwritePermission repeated bare
  scalar document_security bool
  scalar enabled bool
  reference project_id AppwriteProject id
  get name
  get id
  get created_at
  get dimension num
  get updated_at
  get attributes
  get database_id
  get document_security bool
  get enabled bool
  get permissions List<String>
  get project_id
resource appwrite_documentsdb_document AppwriteDocumentsdbDocument documentsdb
  reference database_id AppwriteDocumentsdb id required
  reference collection_id AppwriteDocumentsdbCollection id required
  scalar data String required
  principal permissions AppwritePermission repeated bare
  reference project_id AppwriteProject id
  get id
  get created_at
  get updated_at
  get collection_id
  get data
  get database_id
  get permissions List<String>
  get project_id
resource appwrite_documentsdb_index AppwriteDocumentsdbIndex documentsdb
  reference database_id AppwriteDocumentsdb id required
  reference collection_id AppwriteDocumentsdbCollection id required
  scalar key String required
  scalar type String required
  scalar attributes List<String> required
  scalar orders List<String>
  scalar lengths List<num>
  reference project_id AppwriteProject id
  get id
  get created_at
  get error
  get status
  get updated_at
  get attributes List<String>
  get collection_id
  get database_id
  get key
  get lengths List<num>
  get orders List<String>
  get project_id
  get type
dataSource appwrite_documentsdb_specifications DataAppwriteDocumentsdbSpecifications documentsdb
  reference project_id AppwriteProject id
  get project_id
resource appwrite_domain AppwriteDomain domain
  scalar domain String required
  scalar organization_id String
  get id
  get appwrite_nameservers List<String>
  get auto_renewal bool
  get created_at
  get expires_at
  get nameservers_verified bool
  get registrar
  get updated_at
  get domain
  get organization_id
dataSource appwrite_domain DataAppwriteDomain domain
  sealed =identifier required merged
    id DataDomainIdentifierId
    domain DataDomainIdentifierDomain
  scalar organization_id String
  get id
  get appwrite_nameservers List<String>
  get auto_renewal bool
  get created_at
  get expires_at
  get nameservers_verified bool
  get registrar
  get updated_at
  get domain
  get organization_id
resource appwrite_domain_nameservers AppwriteDomainNameservers domain
  reference domain_id AppwriteDomain id required
  scalar nameservers List<String>
  scalar organization_id String
  get id
  get domain_id
  get nameservers List<String>
  get organization_id
resource appwrite_domain_nameservers_verification AppwriteDomainNameserversVerification domain
  reference domain_id AppwriteDomain id required
  scalar organization_id String
  get id
  get domain_id
  get organization_id
resource appwrite_domain_record AppwriteDomainRecord domain
  reference domain_id AppwriteDomain id required
  scalar name String required
  enumValue type DomainRecordType required
  scalar value String required
  scalar ttl num
  scalar priority num
  scalar weight num
  scalar port num
  scalar comment String
  scalar organization_id String
  get name
  get id
  get created_at
  get domain
  get locked bool
  get updated_at
  get comment
  get domain_id
  get organization_id
  get port num
  get priority num
  get ttl num
  get type
  get value
  get weight num
resource appwrite_escalation AppwriteEscalation escalation
  scalar name String required
  helper steps EscalationSteps required repeated
  scalar repeat num
  scalar organization_id String
  get name
  get id
  get created_at
  get updated_at
  get organization_id
  get repeat num
dataSource appwrite_escalation DataAppwriteEscalation escalation
  scalar id String required
  scalar organization_id String
  get name
  get id
  get created_at
  get repeat num
  get updated_at
  get organization_id
resource appwrite_function AppwriteFunction functions
  scalar build_specification String
  scalar commands String
  scalar deployment_retention num
  scalar enabled bool
  scalar entrypoint String
  scalar events List<String>
  scalar execute List<String>
  scalar installation_id String
  sealed =schedule merged
    interval FunctionScheduleInterval
    schedule FunctionScheduleChoice
  scalar logging bool
  scalar name String required
  reference project_id AppwriteProject id
  scalar provider_branch String
  scalar provider_repository_id String
  scalar provider_root_directory String
  scalar provider_silent_mode bool
  scalar runtime String required
  scalar runtime_specification String
  scalar scopes List<String>
  scalar timeout num
  get name
  get id
  get created_at
  get deployment_id
  get updated_at
  get build_specification
  get commands
  get deployment_retention num
  get enabled bool
  get entrypoint
  get events List<String>
  get execute List<String>
  get installation_id
  get interval num
  get logging bool
  get project_id
  get provider_branch
  get provider_repository_id
  get provider_root_directory
  get provider_silent_mode bool
  get runtime
  get runtime_specification
  get schedule
  get scopes List<String>
  get timeout num
dataSource appwrite_function DataAppwriteFunction functions
  scalar id String required
  reference project_id AppwriteProject id
  get name
  get id
  get commands
  get created_at
  get deployment_id
  get enabled bool
  get entrypoint
  get events List<String>
  get execute List<String>
  get interval num
  get logging bool
  get runtime
  get schedule
  get scopes List<String>
  get timeout num
  get updated_at
  get project_id
resource appwrite_function_deployment AppwriteFunctionDeployment functions
  scalar activate bool
  scalar code_hash String
  scalar code_path String
  scalar commands String
  scalar entrypoint String
  reference function_id AppwriteFunction id required
  scalar owner String
  reference project_id AppwriteProject id
  scalar reference String
  scalar repository String
  scalar root_directory String
  enumValue source_type FunctionDeploymentSourceType required
  scalar type String
  scalar wait_for_ready bool
  get id
  get build_duration num
  get build_logs
  get build_size num
  get created_at
  get source_size num
  get status
  get total_size num
  get updated_at
  get activate bool
  get code_hash
  get code_path
  get commands
  get entrypoint
  get function_id
  get owner
  get project_id
  get reference
  get repository
  get root_directory
  get source_type
  get type
  get wait_for_ready bool
resource appwrite_function_variable AppwriteFunctionVariable functions
  reference function_id AppwriteFunction id required
  scalar key String required
  reference project_id AppwriteProject id
  scalar secret bool
  sealed =value required merged
    value FunctionVariableValueChoice
    value_wo FunctionVariableValueWo
  scalar value_wo_version num
  get id
  get created_at
  get updated_at
  get function_id
  get key
  get project_id
  get secret bool
  get value
  get value_wo_version num
  sensitive value
  sensitive value_wo
resource appwrite_messaging_provider AppwriteMessagingProvider messaging
  scalar access_key String
  scalar account_sid String
  scalar api_key String
  scalar api_secret String
  scalar auth_key String
  scalar auth_key_id String
  scalar auth_token String
  scalar auto_tls bool
  scalar bundle_id String
  scalar customer_id String
  scalar domain String
  scalar enabled bool
  scalar encryption String
  scalar expiry num
  scalar from String
  scalar from_email String
  scalar from_name String
  scalar host String
  scalar is_eu_region bool
  scalar name String required
  scalar password String
  scalar port num
  reference project_id AppwriteProject id
  scalar qos num
  scalar region String
  scalar reply_to_email String
  scalar reply_to_name String
  scalar sandbox bool
  scalar secret_key String
  scalar sender_id String
  scalar service_account_json String
  scalar team_id String
  scalar template_id String
  enumValue type MessagingProviderType required
  scalar username String
  get name
  get id
  get created_at
  get updated_at
  get access_key
  get account_sid
  get api_key
  get api_secret
  get auth_key
  get auth_key_id
  get auth_token
  get auto_tls bool
  get bundle_id
  get customer_id
  get domain
  get enabled bool
  get encryption
  get expiry num
  get from
  get from_email
  get from_name
  get host
  get is_eu_region bool
  get password
  get port num
  get project_id
  get qos num
  get region
  get reply_to_email
  get reply_to_name
  get sandbox bool
  get secret_key
  get sender_id
  get service_account_json
  get team_id
  get template_id
  get type
  get username
  sensitive access_key
  sensitive api_key
  sensitive api_secret
  sensitive auth_key
  sensitive auth_token
  sensitive password
  sensitive secret_key
  sensitive service_account_json
resource appwrite_messaging_subscriber AppwriteMessagingSubscriber messaging
  reference project_id AppwriteProject id
  reference target_id AppwriteAuthUserTarget id required
  reference topic_id AppwriteMessagingTopic id required
  get id
  get created_at
  get updated_at
  get project_id
  get target_id
  get topic_id
resource appwrite_messaging_topic AppwriteMessagingTopic messaging
  scalar name String required
  reference project_id AppwriteProject id
  scalar subscribe List<String>
  get name
  get id
  get created_at
  get updated_at
  get project_id
  get subscribe List<String>
dataSource appwrite_messaging_topic DataAppwriteMessagingTopic messaging
  scalar id String required
  reference project_id AppwriteProject id
  get name
  get id
  get created_at
  get subscribe List<String>
  get updated_at
  get project_id
resource appwrite_mongo_backup_policy AppwriteMongoBackupPolicy mongo
  reference database_id AppwriteMongoDatabase id required
  scalar enabled bool
  scalar name String required
  reference project_id AppwriteProject id
  scalar retention num required
  scalar schedule String required
  enumValue type MongoBackupPolicyType
  get name
  get id
  get created_at
  get resource_id
  get resource_type
  get resources List<String>
  get services List<String>
  get updated_at
  get database_id
  get enabled bool
  get project_id
  get retention num
  get schedule
  get type
resource appwrite_mongo_backup_storage AppwriteMongoBackupStorage mongo
  scalar access_key String required
  scalar bucket String required
  reference database_id AppwriteMongoDatabase id required
  scalar endpoint String
  scalar prefix String
  reference project_id AppwriteProject id
  scalar region String
  scalar secret_key String required
  enumValue storage_provider MongoBackupStorageProvider required
  get id
  get access_key
  get bucket
  get database_id
  get endpoint
  get prefix
  get project_id
  get region
  get secret_key
  get storage_provider
  sensitive access_key
  sensitive secret_key
dataSource appwrite_mongo_backups DataAppwriteMongoBackups mongo
  reference database_id AppwriteMongoDatabase id required
  reference project_id AppwriteProject id
  scalar queries List<String>
  get total num
  get database_id
  get project_id
  get queries List<String>
resource appwrite_mongo_branch AppwriteMongoBranch mongo
  scalar branch_id String
  reference database_id AppwriteMongoDatabase id required
  reference project_id AppwriteProject id
  scalar ttl num
  get id
  get branch_name
  get connection_string
  get database
  get engine
  get expires_at num
  get host
  get namespace
  get password
  get port num
  get ssl bool
  get username
  get branch_id
  get database_id
  get project_id
  get ttl num
  sensitive connection_string
  sensitive password
resource appwrite_mongo_database AppwriteMongoDatabase mongo
  scalar idle_timeout_minutes num
  enumValue maintenance_window_day MongoDatabaseMaintenanceWindowDay
  scalar maintenance_window_hour_utc num
  scalar name String required
  scalar network_idle_timeout_seconds num
  scalar network_ip_allowlist List<String>
  scalar pitr bool
  scalar pitr_retention_days num
  reference project_id AppwriteProject id
  scalar replicas num
  scalar specification String
  scalar sql_api_allowed_statements List<String>
  scalar sql_api_enabled bool
  scalar sql_api_max_bytes num
  scalar sql_api_max_rows num
  scalar sql_api_timeout_seconds num
  enumValue status MongoDatabaseStatus
  scalar storage_autoscaling bool
  scalar storage_autoscaling_max_gb num
  scalar storage_autoscaling_threshold_percent num
  enumValue sync_mode MongoDatabaseSyncMode
  scalar version String
  get name
  get id
  get api
  get backend
  get backup_enabled bool
  get connection_password
  get connection_port num
  get connection_string
  get connection_user
  get container_status
  get cpu num
  get created_at
  get engine
  get error
  get hostname
  get idle_until
  get last_accessed_at
  get lifecycle_state
  get memory num
  get metrics_enabled bool
  get network_max_connections num
  get node_pool
  get ssl bool
  get storage num
  get storage_class
  get storage_max_gb num
  get updated_at
  get idle_timeout_minutes num
  get maintenance_window_day
  get maintenance_window_hour_utc num
  get network_idle_timeout_seconds num
  get network_ip_allowlist List<String>
  get pitr bool
  get pitr_retention_days num
  get project_id
  get replicas num
  get specification
  get sql_api_allowed_statements List<String>
  get sql_api_enabled bool
  get sql_api_max_bytes num
  get sql_api_max_rows num
  get sql_api_timeout_seconds num
  get status
  get storage_autoscaling bool
  get storage_autoscaling_max_gb num
  get storage_autoscaling_threshold_percent num
  get sync_mode
  get version
  sensitive connection_password
  sensitive connection_string
dataSource appwrite_mongo_database DataAppwriteMongoDatabase mongo
  scalar id String required
  reference project_id AppwriteProject id
  get name
  get id
  get api
  get backend
  get backup_enabled bool
  get connection_password
  get connection_port num
  get connection_string
  get connection_user
  get container_status
  get cpu num
  get created_at
  get engine
  get error
  get hostname
  get idle_timeout_minutes num
  get idle_until
  get last_accessed_at
  get lifecycle_state
  get maintenance_window_day
  get maintenance_window_hour_utc num
  get memory num
  get metrics_enabled bool
  get network_idle_timeout_seconds num
  get network_ip_allowlist List<String>
  get network_max_connections num
  get node_pool
  get pitr bool
  get pitr_retention_days num
  get replicas num
  get specification
  get sql_api_allowed_statements List<String>
  get sql_api_enabled bool
  get sql_api_max_bytes num
  get sql_api_max_rows num
  get sql_api_timeout_seconds num
  get ssl bool
  get status
  get storage num
  get storage_autoscaling bool
  get storage_autoscaling_max_gb num
  get storage_autoscaling_threshold_percent num
  get storage_class
  get storage_max_gb num
  get sync_mode
  get updated_at
  get version
  get project_id
  sensitive connection_password
  sensitive connection_string
dataSource appwrite_mongo_database_status DataAppwriteMongoDatabaseStatus mongo
  reference database_id AppwriteMongoDatabase id required
  reference project_id AppwriteProject id
  get connections_current num
  get connections_max num
  get effective_sync_mode
  get engine
  get health
  get ready bool
  get sync_acknowledgements num
  get sync_degraded bool
  get sync_mode
  get sync_standby_count num
  get sync_state_confirmed bool
  get uptime num
  get version
  get database_id
  get project_id
dataSource appwrite_mongo_databases DataAppwriteMongoDatabases mongo
  reference project_id AppwriteProject id
  scalar queries List<String>
  get total num
  get project_id
  get queries List<String>
dataSource appwrite_mongo_specifications DataAppwriteMongoSpecifications mongo
  reference project_id AppwriteProject id
  get project_id
resource appwrite_monitor AppwriteMonitor monitor
  scalar name String required
  enumValue type MonitorType required
  sealed =target merged
    domain MonitorTargetDomain
    host MonitorTargetHost
    url MonitorTargetUrl
  scalar port num
  enumValue method MonitorMethod
  scalar headers Map<String, String>
  scalar body String
  enumValue record MonitorRecord
  scalar resolver String
  enumValue tls_mode MonitorTlsMode
  scalar window num
  scalar rules List<String>
  enumValue severity MonitorSeverity
  scalar interval num
  scalar timeout num
  scalar cooldown num
  scalar enabled bool
  reference escalation_id AppwriteEscalation id
  scalar notify List<String>
  reference project_id AppwriteProject id
  get name
  get id
  get created_at
  get status
  get updated_at
  get body
  get cooldown num
  get domain
  get enabled bool
  get escalation_id
  get headers Map<String, String>
  get host
  get interval num
  get method
  get notify List<String>
  get port num
  get project_id
  get record
  get resolver
  get rules List<String>
  get severity
  get timeout num
  get tls_mode
  get type
  get url
  get window num
  sensitive headers
dataSource appwrite_monitor DataAppwriteMonitor monitor
  scalar id String required
  reference project_id AppwriteProject id
  get name
  get id
  get body
  get cooldown num
  get created_at
  get domain
  get enabled bool
  get escalation_id
  get host
  get interval num
  get method
  get notify List<String>
  get port num
  get record
  get resolver
  get rules List<String>
  get severity
  get status
  get timeout num
  get tls_mode
  get type
  get updated_at
  get url
  get window num
  get project_id
resource appwrite_mysql_backup_policy AppwriteMysqlBackupPolicy mysql
  reference database_id AppwriteMysqlDatabase id required
  scalar enabled bool
  scalar name String required
  reference project_id AppwriteProject id
  scalar retention num required
  scalar schedule String required
  enumValue type MysqlBackupPolicyType
  get name
  get id
  get created_at
  get resource_id
  get resource_type
  get resources List<String>
  get services List<String>
  get updated_at
  get database_id
  get enabled bool
  get project_id
  get retention num
  get schedule
  get type
resource appwrite_mysql_backup_storage AppwriteMysqlBackupStorage mysql
  scalar access_key String required
  scalar bucket String required
  reference database_id AppwriteMysqlDatabase id required
  scalar endpoint String
  scalar prefix String
  reference project_id AppwriteProject id
  scalar region String
  scalar secret_key String required
  enumValue storage_provider MysqlBackupStorageProvider required
  get id
  get access_key
  get bucket
  get database_id
  get endpoint
  get prefix
  get project_id
  get region
  get secret_key
  get storage_provider
  sensitive access_key
  sensitive secret_key
dataSource appwrite_mysql_backups DataAppwriteMysqlBackups mysql
  reference database_id AppwriteMysqlDatabase id required
  reference project_id AppwriteProject id
  scalar queries List<String>
  get total num
  get database_id
  get project_id
  get queries List<String>
resource appwrite_mysql_branch AppwriteMysqlBranch mysql
  scalar branch_id String
  reference database_id AppwriteMysqlDatabase id required
  reference project_id AppwriteProject id
  scalar ttl num
  get id
  get branch_name
  get connection_string
  get database
  get engine
  get expires_at num
  get host
  get namespace
  get password
  get port num
  get ssl bool
  get username
  get branch_id
  get database_id
  get project_id
  get ttl num
  sensitive connection_string
  sensitive password
resource appwrite_mysql_database AppwriteMysqlDatabase mysql
  scalar idle_timeout_minutes num
  enumValue maintenance_window_day MysqlDatabaseMaintenanceWindowDay
  scalar maintenance_window_hour_utc num
  scalar name String required
  scalar network_idle_timeout_seconds num
  scalar network_ip_allowlist List<String>
  scalar pitr bool
  scalar pitr_retention_days num
  reference project_id AppwriteProject id
  scalar replicas num
  scalar specification String
  scalar sql_api_allowed_statements List<String>
  scalar sql_api_enabled bool
  scalar sql_api_max_bytes num
  scalar sql_api_max_rows num
  scalar sql_api_timeout_seconds num
  enumValue status MysqlDatabaseStatus
  scalar storage_autoscaling bool
  scalar storage_autoscaling_max_gb num
  scalar storage_autoscaling_threshold_percent num
  enumValue sync_mode MysqlDatabaseSyncMode
  scalar version String
  get name
  get id
  get api
  get backend
  get backup_enabled bool
  get connection_password
  get connection_port num
  get connection_string
  get connection_user
  get container_status
  get cpu num
  get created_at
  get engine
  get error
  get hostname
  get idle_until
  get last_accessed_at
  get lifecycle_state
  get memory num
  get metrics_enabled bool
  get network_max_connections num
  get node_pool
  get ssl bool
  get storage num
  get storage_class
  get storage_max_gb num
  get updated_at
  get idle_timeout_minutes num
  get maintenance_window_day
  get maintenance_window_hour_utc num
  get network_idle_timeout_seconds num
  get network_ip_allowlist List<String>
  get pitr bool
  get pitr_retention_days num
  get project_id
  get replicas num
  get specification
  get sql_api_allowed_statements List<String>
  get sql_api_enabled bool
  get sql_api_max_bytes num
  get sql_api_max_rows num
  get sql_api_timeout_seconds num
  get status
  get storage_autoscaling bool
  get storage_autoscaling_max_gb num
  get storage_autoscaling_threshold_percent num
  get sync_mode
  get version
  sensitive connection_password
  sensitive connection_string
dataSource appwrite_mysql_database DataAppwriteMysqlDatabase mysql
  scalar id String required
  reference project_id AppwriteProject id
  get name
  get id
  get api
  get backend
  get backup_enabled bool
  get connection_password
  get connection_port num
  get connection_string
  get connection_user
  get container_status
  get cpu num
  get created_at
  get engine
  get error
  get hostname
  get idle_timeout_minutes num
  get idle_until
  get last_accessed_at
  get lifecycle_state
  get maintenance_window_day
  get maintenance_window_hour_utc num
  get memory num
  get metrics_enabled bool
  get network_idle_timeout_seconds num
  get network_ip_allowlist List<String>
  get network_max_connections num
  get node_pool
  get pitr bool
  get pitr_retention_days num
  get replicas num
  get specification
  get sql_api_allowed_statements List<String>
  get sql_api_enabled bool
  get sql_api_max_bytes num
  get sql_api_max_rows num
  get sql_api_timeout_seconds num
  get ssl bool
  get status
  get storage num
  get storage_autoscaling bool
  get storage_autoscaling_max_gb num
  get storage_autoscaling_threshold_percent num
  get storage_class
  get storage_max_gb num
  get sync_mode
  get updated_at
  get version
  get project_id
  sensitive connection_password
  sensitive connection_string
dataSource appwrite_mysql_database_status DataAppwriteMysqlDatabaseStatus mysql
  reference database_id AppwriteMysqlDatabase id required
  reference project_id AppwriteProject id
  get connections_current num
  get connections_max num
  get effective_sync_mode
  get engine
  get health
  get ready bool
  get sync_acknowledgements num
  get sync_degraded bool
  get sync_mode
  get sync_standby_count num
  get sync_state_confirmed bool
  get uptime num
  get version
  get database_id
  get project_id
dataSource appwrite_mysql_databases DataAppwriteMysqlDatabases mysql
  reference project_id AppwriteProject id
  scalar queries List<String>
  get total num
  get project_id
  get queries List<String>
resource appwrite_mysql_pooler AppwriteMysqlPooler mysql
  reference database_id AppwriteMysqlDatabase id required
  scalar default_pool_size num
  scalar max_connections num
  enumValue mode MysqlPoolerMode
  scalar pooler_cpu_limit String
  scalar pooler_cpu_request String
  scalar pooler_memory_limit String
  scalar pooler_memory_request String
  reference project_id AppwriteProject id
  scalar read_write_splitting bool
  get id
  get enabled bool
  get port num
  get database_id
  get default_pool_size num
  get max_connections num
  get mode
  get pooler_cpu_limit
  get pooler_cpu_request
  get pooler_memory_limit
  get pooler_memory_request
  get project_id
  get read_write_splitting bool
dataSource appwrite_mysql_specifications DataAppwriteMysqlSpecifications mysql
  reference project_id AppwriteProject id
  get project_id
resource appwrite_organization_installation AppwriteOrganizationInstallation organization
  scalar app_id String required
  scalar authorization_details String
  scalar organization_id String
  get id
  get created_at
  get scopes List<String>
  get updated_at
  get app_id
  get authorization_details
  get organization_id
resource appwrite_organization_membership AppwriteOrganizationMembership organization
  sealed =member required merged
    user_id OrganizationMembershipMemberUserId
    email OrganizationMembershipMemberEmail
  scalar roles List<String> required
  scalar name String
  scalar organization_id String
  get name
  get id
  get confirm bool
  get created_at
  get joined_at
  get updated_at
  get user_email
  get user_name
  get email
  get organization_id
  get roles List<String>
  get user_id
resource appwrite_postgresql_backup_policy AppwritePostgresqlBackupPolicy postgresql
  reference database_id AppwritePostgresqlDatabase id required
  scalar enabled bool
  scalar name String required
  reference project_id AppwriteProject id
  scalar retention num required
  scalar schedule String required
  enumValue type PostgresqlBackupPolicyType
  get name
  get id
  get created_at
  get resource_id
  get resource_type
  get resources List<String>
  get services List<String>
  get updated_at
  get database_id
  get enabled bool
  get project_id
  get retention num
  get schedule
  get type
resource appwrite_postgresql_backup_storage AppwritePostgresqlBackupStorage postgresql
  scalar access_key String required
  scalar bucket String required
  reference database_id AppwritePostgresqlDatabase id required
  scalar endpoint String
  scalar prefix String
  reference project_id AppwriteProject id
  scalar region String
  scalar secret_key String required
  enumValue storage_provider PostgresqlBackupStorageProvider required
  get id
  get access_key
  get bucket
  get database_id
  get endpoint
  get prefix
  get project_id
  get region
  get secret_key
  get storage_provider
  sensitive access_key
  sensitive secret_key
dataSource appwrite_postgresql_backups DataAppwritePostgresqlBackups postgresql
  reference database_id AppwritePostgresqlDatabase id required
  reference project_id AppwriteProject id
  scalar queries List<String>
  get total num
  get database_id
  get project_id
  get queries List<String>
resource appwrite_postgresql_branch AppwritePostgresqlBranch postgresql
  scalar branch_id String
  reference database_id AppwritePostgresqlDatabase id required
  reference project_id AppwriteProject id
  scalar ttl num
  get id
  get branch_name
  get connection_string
  get database
  get engine
  get expires_at num
  get host
  get namespace
  get password
  get port num
  get ssl bool
  get username
  get branch_id
  get database_id
  get project_id
  get ttl num
  sensitive connection_string
  sensitive password
resource appwrite_postgresql_database AppwritePostgresqlDatabase postgresql
  scalar idle_timeout_minutes num
  enumValue maintenance_window_day PostgresqlDatabaseMaintenanceWindowDay
  scalar maintenance_window_hour_utc num
  scalar name String required
  scalar network_idle_timeout_seconds num
  scalar network_ip_allowlist List<String>
  scalar pitr bool
  scalar pitr_retention_days num
  reference project_id AppwriteProject id
  scalar replicas num
  scalar specification String
  scalar sql_api_allowed_statements List<String>
  scalar sql_api_enabled bool
  scalar sql_api_max_bytes num
  scalar sql_api_max_rows num
  scalar sql_api_timeout_seconds num
  enumValue status PostgresqlDatabaseStatus
  scalar storage_autoscaling bool
  scalar storage_autoscaling_max_gb num
  scalar storage_autoscaling_threshold_percent num
  enumValue sync_mode PostgresqlDatabaseSyncMode
  scalar version String
  get name
  get id
  get api
  get backend
  get backup_enabled bool
  get connection_password
  get connection_port num
  get connection_string
  get connection_user
  get container_status
  get cpu num
  get created_at
  get engine
  get error
  get hostname
  get idle_until
  get last_accessed_at
  get lifecycle_state
  get memory num
  get metrics_enabled bool
  get network_max_connections num
  get node_pool
  get ssl bool
  get storage num
  get storage_class
  get storage_max_gb num
  get updated_at
  get idle_timeout_minutes num
  get maintenance_window_day
  get maintenance_window_hour_utc num
  get network_idle_timeout_seconds num
  get network_ip_allowlist List<String>
  get pitr bool
  get pitr_retention_days num
  get project_id
  get replicas num
  get specification
  get sql_api_allowed_statements List<String>
  get sql_api_enabled bool
  get sql_api_max_bytes num
  get sql_api_max_rows num
  get sql_api_timeout_seconds num
  get status
  get storage_autoscaling bool
  get storage_autoscaling_max_gb num
  get storage_autoscaling_threshold_percent num
  get sync_mode
  get version
  sensitive connection_password
  sensitive connection_string
dataSource appwrite_postgresql_database DataAppwritePostgresqlDatabase postgresql
  scalar id String required
  reference project_id AppwriteProject id
  get name
  get id
  get api
  get backend
  get backup_enabled bool
  get connection_password
  get connection_port num
  get connection_string
  get connection_user
  get container_status
  get cpu num
  get created_at
  get engine
  get error
  get hostname
  get idle_timeout_minutes num
  get idle_until
  get last_accessed_at
  get lifecycle_state
  get maintenance_window_day
  get maintenance_window_hour_utc num
  get memory num
  get metrics_enabled bool
  get network_idle_timeout_seconds num
  get network_ip_allowlist List<String>
  get network_max_connections num
  get node_pool
  get pitr bool
  get pitr_retention_days num
  get replicas num
  get specification
  get sql_api_allowed_statements List<String>
  get sql_api_enabled bool
  get sql_api_max_bytes num
  get sql_api_max_rows num
  get sql_api_timeout_seconds num
  get ssl bool
  get status
  get storage num
  get storage_autoscaling bool
  get storage_autoscaling_max_gb num
  get storage_autoscaling_threshold_percent num
  get storage_class
  get storage_max_gb num
  get sync_mode
  get updated_at
  get version
  get project_id
  sensitive connection_password
  sensitive connection_string
dataSource appwrite_postgresql_database_status DataAppwritePostgresqlDatabaseStatus postgresql
  reference database_id AppwritePostgresqlDatabase id required
  reference project_id AppwriteProject id
  get connections_current num
  get connections_max num
  get effective_sync_mode
  get engine
  get health
  get ready bool
  get sync_acknowledgements num
  get sync_degraded bool
  get sync_mode
  get sync_standby_count num
  get sync_state_confirmed bool
  get uptime num
  get version
  get database_id
  get project_id
dataSource appwrite_postgresql_databases DataAppwritePostgresqlDatabases postgresql
  reference project_id AppwriteProject id
  scalar queries List<String>
  get total num
  get project_id
  get queries List<String>
resource appwrite_postgresql_extension AppwritePostgresqlExtension postgresql
  reference database_id AppwritePostgresqlDatabase id required
  scalar name String required
  reference project_id AppwriteProject id
  get name
  get id
  get database_id
  get project_id
dataSource appwrite_postgresql_extensions DataAppwritePostgresqlExtensions postgresql
  reference database_id AppwritePostgresqlDatabase id required
  reference project_id AppwriteProject id
  get available List<String>
  get installed List<String>
  get database_id
  get project_id
resource appwrite_postgresql_pooler AppwritePostgresqlPooler postgresql
  reference database_id AppwritePostgresqlDatabase id required
  scalar default_pool_size num
  enumValue mode PostgresqlPoolerMode
  scalar pooler_cpu_limit String
  scalar pooler_cpu_request String
  scalar pooler_memory_limit String
  scalar pooler_memory_request String
  reference project_id AppwriteProject id
  scalar read_write_splitting bool
  get id
  get enabled bool
  get max_connections num
  get port num
  get database_id
  get default_pool_size num
  get mode
  get pooler_cpu_limit
  get pooler_cpu_request
  get pooler_memory_limit
  get pooler_memory_request
  get project_id
  get read_write_splitting bool
dataSource appwrite_postgresql_specifications DataAppwritePostgresqlSpecifications postgresql
  reference project_id AppwriteProject id
  get project_id
resource appwrite_project AppwriteProject project
  scalar name String required
  scalar organization_id String
  scalar region String
  get name
  get id
  get created_at
  get status
  get team_id
  get updated_at
  get organization_id
  get region
dataSource appwrite_project DataAppwriteProject project
  scalar id String required
  scalar organization_id String
  get name
  get id
  get created_at
  get region
  get status
  get team_id
  get updated_at
  get organization_id
resource appwrite_project_auth_methods AppwriteProjectAuthMethods project
  scalar anonymous bool
  scalar email_otp bool
  scalar email_password bool
  scalar invites bool
  scalar jwt bool
  scalar magic_url bool
  scalar phone bool
  reference project_id AppwriteProject id
  get id
  get anonymous bool
  get email_otp bool
  get email_password bool
  get invites bool
  get jwt bool
  get magic_url bool
  get phone bool
  get project_id
resource appwrite_project_auth_policies AppwriteProjectAuthPolicies project
  scalar password_history num
  scalar password_dictionary bool
  scalar password_personal_data bool
  helper password_pwned ProjectAuthPoliciesPasswordPwned
  helper password_rotation ProjectAuthPoliciesPasswordRotation
  helper password_strength ProjectAuthPoliciesPasswordStrength
  scalar session_duration num
  scalar session_limit num
  scalar session_invalidation bool
  scalar session_alert bool
  scalar user_limit num
  helper membership_privacy ProjectAuthPoliciesMembershipPrivacy
  helper mfa_factors ProjectAuthPoliciesMfaFactors
  scalar passkey_rp_id String
  scalar deny_aliased_email bool
  scalar deny_disposable_email bool
  scalar deny_free_email bool
  scalar deny_corporate_email bool
  scalar deny_realtime_guests bool
  reference project_id AppwriteProject id
  get id
  get deny_aliased_email bool
  get deny_corporate_email bool
  get deny_disposable_email bool
  get deny_free_email bool
  get deny_realtime_guests bool
  get passkey_rp_id
  get password_dictionary bool
  get password_history num
  get password_personal_data bool
  get project_id
  get session_alert bool
  get session_duration num
  get session_invalidation bool
  get session_limit num
  get user_limit num
resource appwrite_project_email_template AppwriteProjectEmailTemplate project
  enumValue type ProjectEmailTemplateType required
  enumValue locale ProjectEmailTemplateLocale required
  scalar subject String required
  scalar message String required
  scalar sender_name String
  scalar sender_email String
  scalar reply_to_name String
  scalar reply_to_email String
  reference project_id AppwriteProject id
  get id
  get locale
  get message
  get project_id
  get reply_to_email
  get reply_to_name
  get sender_email
  get sender_name
  get subject
  get type
resource appwrite_project_environment AppwriteProjectEnvironment project
  scalar name String required
  reference project_id AppwriteProject id
  enumValue resources ProjectEnvironmentResources repeated bare
  get name
  get id
  get created_at
  get updated_at
  get project_id
  get resources List<String>
resource appwrite_project_key AppwriteProjectKey project
  scalar expire String
  scalar name String required
  scalar organization_id String
  reference project_id AppwriteProject id
  scalar scopes List<String> required
  get name
  get id
  get accessed_at
  get created_at
  get sdks List<String>
  get secret
  get updated_at
  get expire
  get organization_id
  get project_id
  get scopes List<String>
  sensitive secret
resource appwrite_project_labels AppwriteProjectLabels project
  scalar labels List<String> required
  reference project_id AppwriteProject id
  get id
  get labels List<String>
  get project_id
resource appwrite_project_ldap AppwriteProjectLdap project
  scalar hosts List<String> required
  scalar port num
  enumValue encryption ProjectLdapEncryption
  scalar certificate String
  scalar verification bool
  scalar base_dn String required
  scalar bind_dn String
  scalar bind_password_wo String
  scalar bind_password_wo_version num
  scalar user_filter String
  scalar required_group_dn String
  scalar id_attribute String
  scalar email_attribute String
  scalar name_attribute String
  scalar phone_attribute String
  scalar timeout num
  scalar enabled bool
  reference project_id AppwriteProject id
  get id
  get base_dn
  get bind_dn
  get bind_password_wo_version num
  get certificate
  get email_attribute
  get enabled bool
  get encryption
  get hosts List<String>
  get id_attribute
  get name_attribute
  get phone_attribute
  get port num
  get project_id
  get required_group_dn
  get timeout num
  get user_filter
  get verification bool
  sensitive bind_password_wo
resource appwrite_project_mock_phone AppwriteProjectMockPhone project
  scalar number String required
  scalar otp String required
  reference project_id AppwriteProject id
  get id
  get created_at
  get updated_at
  get number
  get otp
  get project_id
  sensitive otp
resource appwrite_project_oauth_provider AppwriteProjectOauthProvider project
  enumValue provider_id ProjectOauthProviderName required
  scalar client_id String
  sealed =clientSecret merged
    client_secret ProjectOauthProviderClientSecretChoice
    client_secret_wo ProjectOauthProviderClientSecretWo
  scalar client_secret_wo_version num
  scalar enabled bool
  scalar prompt List<String>
  scalar max_age num
  scalar key_id String
  scalar team_id String
  scalar tenant String
  scalar domain String
  scalar endpoint String
  scalar realm_name String
  scalar authorization_server_id String
  scalar well_known_url String
  scalar authorization_url String
  scalar token_url String
  scalar user_info_url String
  scalar native_enabled bool
  scalar native_client_ids List<String>
  reference project_id AppwriteProject id
  get id
  get authorization_server_id
  get authorization_url
  get client_id
  get client_secret
  get client_secret_wo_version num
  get domain
  get enabled bool
  get endpoint
  get key_id
  get max_age num
  get native_client_ids List<String>
  get native_enabled bool
  get project_id
  get prompt List<String>
  get provider_id
  get realm_name
  get team_id
  get tenant
  get token_url
  get user_info_url
  get well_known_url
  sensitive client_secret
  sensitive client_secret_wo
resource appwrite_project_platform AppwriteProjectPlatform project
  scalar name String required
  enumValue type ProjectPlatformType required
  sealed =identifier required merged
    application_id ProjectPlatformIdentifierApplicationId
    bundle_identifier ProjectPlatformBundleIdentifier
    hostname ProjectPlatformIdentifierHostname
    package_identifier_name ProjectPlatformIdentifierPackageIdentifierName
    package_name ProjectPlatformIdentifierPackageName
  reference project_id AppwriteProject id
  get name
  get id
  get created_at
  get updated_at
  get application_id
  get bundle_identifier
  get hostname
  get package_identifier_name
  get package_name
  get project_id
  get type
resource appwrite_project_prefs AppwriteProjectPrefs project
  scalar prefs String required
  reference project_id AppwriteProject id
  get id
  get prefs
  get project_id
resource appwrite_project_protocols AppwriteProjectProtocols project
  scalar graphql bool
  reference project_id AppwriteProject id
  scalar rest bool
  scalar websocket bool
  get id
  get graphql bool
  get project_id
  get rest bool
  get websocket bool
resource appwrite_project_services AppwriteProjectServices project
  scalar account bool
  scalar advisor bool
  scalar avatars bool
  scalar databases bool
  scalar functions bool
  scalar graphql bool
  scalar health bool
  scalar locale bool
  scalar messaging bool
  scalar migrations bool
  scalar project bool
  reference project_id AppwriteProject id
  scalar proxy bool
  scalar sites bool
  scalar storage bool
  scalar tablesdb bool
  scalar teams bool
  scalar users bool
  scalar vcs bool
  get id
  get account bool
  get advisor bool
  get avatars bool
  get databases bool
  get functions bool
  get graphql bool
  get health bool
  get locale bool
  get messaging bool
  get migrations bool
  get project bool
  get project_id
  get proxy bool
  get sites bool
  get storage bool
  get tablesdb bool
  get teams bool
  get users bool
  get vcs bool
resource appwrite_project_smtp AppwriteProjectSmtp project
  scalar host String required
  scalar port num required
  enumValue secure ProjectSmtpSecure
  scalar username String
  sealed =password merged
    password ProjectSmtpPasswordChoice
    password_wo ProjectSmtpPasswordWo
  scalar password_wo_version num
  scalar sender_email String required
  scalar sender_name String
  scalar reply_to_email String
  scalar reply_to_name String
  scalar enabled bool
  reference project_id AppwriteProject id
  get id
  get enabled bool
  get host
  get password
  get password_wo_version num
  get port num
  get project_id
  get reply_to_email
  get reply_to_name
  get secure
  get sender_email
  get sender_name
  get username
  sensitive password
  sensitive password_wo
resource appwrite_project_variable AppwriteProjectVariable project
  scalar key String required
  sealed =value required merged
    value ProjectVariableValueChoice
    value_wo ProjectVariableValueWo
  scalar value_wo_version num
  scalar secret bool
  reference project_id AppwriteProject id
  get id
  get created_at
  get updated_at
  get key
  get project_id
  get secret bool
  get value
  get value_wo_version num
  sensitive value
  sensitive value_wo
resource appwrite_proxy_rule AppwriteProxyRule proxy
  scalar branch String
  scalar domain String required
  reference project_id AppwriteProject id
  enumValue redirect_resource_type ProxyRuleRedirectResourceType
  scalar redirect_status_code num
  scalar redirect_url String
  scalar resource_id String
  enumValue type ProxyRuleType required
  get id
  get created_at
  get logs
  get renew_at
  get status
  get updated_at
  get branch
  get domain
  get project_id
  get redirect_resource_type
  get redirect_status_code num
  get redirect_url
  get resource_id
  get type
dataSource appwrite_proxy_rule DataAppwriteProxyRule proxy
  sealed =identifier required merged
    id DataProxyRuleIdentifierId
    domain DataProxyRuleIdentifierDomain
  reference project_id AppwriteProject id
  get id
  get branch
  get created_at
  get logs
  get redirect_resource_type
  get redirect_status_code num
  get redirect_url
  get renew_at
  get resource_id
  get status
  get type
  get updated_at
  get domain
  get project_id
resource appwrite_site AppwriteSite sites
  scalar adapter String
  scalar analytics bool
  scalar build_command String
  scalar build_runtime String required
  scalar build_specification String
  scalar deployment_retention num
  scalar enabled bool
  scalar fallback_file String
  scalar framework String required
  scalar install_command String
  scalar installation_id String
  scalar logging bool
  scalar name String required
  scalar output_directory String
  reference project_id AppwriteProject id
  scalar provider_branch String
  scalar provider_repository_id String
  scalar provider_root_directory String
  scalar provider_silent_mode bool
  scalar runtime_specification String
  scalar start_command String
  scalar timeout num
  get name
  get id
  get created_at
  get deployment_id
  get updated_at
  get adapter
  get analytics bool
  get build_command
  get build_runtime
  get build_specification
  get deployment_retention num
  get enabled bool
  get fallback_file
  get framework
  get install_command
  get installation_id
  get logging bool
  get output_directory
  get project_id
  get provider_branch
  get provider_repository_id
  get provider_root_directory
  get provider_silent_mode bool
  get runtime_specification
  get start_command
  get timeout num
dataSource appwrite_site DataAppwriteSite sites
  scalar id String required
  reference project_id AppwriteProject id
  get name
  get id
  get analytics bool
  get build_command
  get build_runtime
  get created_at
  get deployment_id
  get enabled bool
  get framework
  get install_command
  get logging bool
  get output_directory
  get timeout num
  get updated_at
  get project_id
resource appwrite_site_deployment AppwriteSiteDeployment sites
  scalar activate bool
  scalar build_command String
  scalar code_hash String
  scalar code_path String
  scalar install_command String
  scalar output_directory String
  scalar owner String
  reference project_id AppwriteProject id
  scalar reference String
  scalar repository String
  scalar root_directory String
  reference site_id AppwriteSite id required
  enumValue source_type SiteDeploymentSourceType required
  scalar type String
  scalar wait_for_ready bool
  get id
  get build_duration num
  get build_logs
  get build_size num
  get created_at
  get source_size num
  get status
  get total_size num
  get updated_at
  get activate bool
  get build_command
  get code_hash
  get code_path
  get install_command
  get output_directory
  get owner
  get project_id
  get reference
  get repository
  get root_directory
  get site_id
  get source_type
  get type
  get wait_for_ready bool
resource appwrite_site_variable AppwriteSiteVariable sites
  scalar key String required
  reference project_id AppwriteProject id
  scalar secret bool
  reference site_id AppwriteSite id required
  sealed =value required merged
    value SiteVariableValueChoice
    value_wo SiteVariableValueWo
  scalar value_wo_version num
  get id
  get created_at
  get updated_at
  get key
  get project_id
  get secret bool
  get site_id
  get value
  get value_wo_version num
  sensitive value
  sensitive value_wo
resource appwrite_storage_bucket AppwriteStorageBucket storage
  scalar name String required
  scalar enabled bool
  scalar file_security bool
  scalar maximum_file_size num
  scalar allowed_file_extensions List<String>
  enumValue compression StorageBucketCompression
  scalar encryption bool
  scalar antivirus bool
  principal permissions AppwritePermission repeated bare
  reference project_id AppwriteProject id
  get name
  get id
  get created_at
  get updated_at
  get allowed_file_extensions List<String>
  get antivirus bool
  get compression
  get enabled bool
  get encryption bool
  get file_security bool
  get maximum_file_size num
  get permissions List<String>
  get project_id
  get transformations bool
dataSource appwrite_storage_bucket DataAppwriteStorageBucket storage
  scalar id String required
  reference project_id AppwriteProject id
  get name
  get id
  get allowed_file_extensions List<String>
  get antivirus bool
  get compression
  get created_at
  get enabled bool
  get encryption bool
  get file_security bool
  get maximum_file_size num
  get updated_at
  get project_id
resource appwrite_storage_file AppwriteStorageFile storage
  reference bucket_id AppwriteStorageBucket id required
  scalar file_path String required
  scalar name String
  principal permissions AppwritePermission repeated bare
  reference project_id AppwriteProject id
  get name
  get id
  get created_at
  get mime_type
  get size_original num
  get updated_at
  get bucket_id
  get file_path
  get permissions List<String>
  get project_id
resource appwrite_storage_file_token AppwriteStorageFileToken storage
  reference bucket_id AppwriteStorageBucket id required
  reference file_id AppwriteStorageFile id required
  scalar expire String
  reference project_id AppwriteProject id
  get id
  get accessed_at
  get created_at
  get secret
  get bucket_id
  get expire
  get file_id
  get project_id
  sensitive secret
resource appwrite_tablesdb AppwriteTablesdb tablesdb
  scalar enabled bool
  scalar name String required
  reference project_id AppwriteProject id
  get name
  get id
  get created_at
  get updated_at
  get enabled bool
  get project_id
dataSource appwrite_tablesdb DataAppwriteTablesdb tablesdb
  scalar id String required
  reference project_id AppwriteProject id
  get name
  get id
  get created_at
  get enabled bool
  get updated_at
  get project_id
resource appwrite_tablesdb_column AppwriteTablesdbColumn tablesdb
  reference database_id AppwriteTablesdb id required
  reference table_id AppwriteTablesdbTable id required
  enumValue type TablesdbColumnType required
  scalar key String
  scalar required=columnRequired bool
  scalar default=defaultValue String
  scalar size num
  scalar array bool
  scalar elements List<String>
  scalar encrypt bool
  scalar float_max num
  scalar float_min num
  scalar max num
  scalar min num
  scalar on_delete String
  reference related_table_id AppwriteTablesdbTable id
  scalar relationship_type String
  scalar two_way bool
  scalar two_way_key String
  reference project_id AppwriteProject id
  get created_at
  get updated_at
  get array bool
  get database_id
  get default=defaultAttr
  get elements List<String>
  get encrypt bool
  get float_max num
  get float_min num
  get key
  get max num
  get min num
  get on_delete
  get project_id
  get related_table_id
  get relationship_type
  get required bool
  get size num
  get table_id
  get two_way bool
  get two_way_key
  get type
resource appwrite_tablesdb_index AppwriteTablesdbIndex tablesdb
  reference columns AppwriteTablesdbColumn key required repeated bare
  reference database_id AppwriteTablesdb id required
  scalar key String
  scalar orders List<String>
  reference project_id AppwriteProject id
  reference table_id AppwriteTablesdbTable id required
  scalar type String required
  get created_at
  get updated_at
  get columns List<String>
  get database_id
  get key
  get orders List<String>
  get project_id
  get table_id
  get type
resource appwrite_tablesdb_row AppwriteTablesdbRow tablesdb
  scalar data String required
  reference database_id AppwriteTablesdb id required
  principal permissions AppwritePermission repeated bare
  reference project_id AppwriteProject id
  reference table_id AppwriteTablesdbTable id required
  get id
  get created_at
  get updated_at
  get data
  get database_id
  get permissions List<String>
  get project_id
  get table_id
resource appwrite_tablesdb_table AppwriteTablesdbTable tablesdb
  reference database_id AppwriteTablesdb id required
  scalar enabled bool
  scalar name String required
  principal permissions AppwritePermission repeated bare
  reference project_id AppwriteProject id
  scalar row_security bool
  get name
  get id
  get created_at
  get updated_at
  get database_id
  get enabled bool
  get permissions List<String>
  get project_id
  get row_security bool
resource appwrite_vectorsdb AppwriteVectorsdb vectorsdb
  scalar name String required
  scalar enabled bool
  scalar specification String
  scalar replicas num
  enumValue sync_mode VectorsdbSyncMode
  reference project_id AppwriteProject id
  get name
  get id
  get created_at
  get engine
  get status
  get type
  get updated_at
  get enabled bool
  get project_id
  get replicas num
  get specification
  get sync_mode
dataSource appwrite_vectorsdb DataAppwriteVectorsdb vectorsdb
  scalar id String required
  reference project_id AppwriteProject id
  get name
  get id
  get created_at
  get enabled bool
  get engine
  get replicas num
  get specification
  get status
  get type
  get updated_at
  get project_id
resource appwrite_vectorsdb_collection AppwriteVectorsdbCollection vectorsdb
  reference database_id AppwriteVectorsdb id required
  scalar name String required
  scalar dimension num required
  principal permissions AppwritePermission repeated bare
  scalar document_security bool
  scalar enabled bool
  reference project_id AppwriteProject id
  get name
  get id
  get attributes
  get created_at
  get updated_at
  get database_id
  get dimension num
  get document_security bool
  get enabled bool
  get permissions List<String>
  get project_id
resource appwrite_vectorsdb_document AppwriteVectorsdbDocument vectorsdb
  reference database_id AppwriteVectorsdb id required
  reference collection_id AppwriteVectorsdbCollection id required
  scalar data String required
  principal permissions AppwritePermission repeated bare
  reference project_id AppwriteProject id
  get id
  get created_at
  get updated_at
  get collection_id
  get data
  get database_id
  get permissions List<String>
  get project_id
resource appwrite_vectorsdb_index AppwriteVectorsdbIndex vectorsdb
  reference database_id AppwriteVectorsdb id required
  reference collection_id AppwriteVectorsdbCollection id required
  scalar key String required
  scalar type String required
  scalar attributes List<String> required
  scalar orders List<String>
  scalar lengths List<num>
  reference project_id AppwriteProject id
  get id
  get created_at
  get error
  get status
  get updated_at
  get attributes List<String>
  get collection_id
  get database_id
  get key
  get lengths List<num>
  get orders List<String>
  get project_id
  get type
dataSource appwrite_vectorsdb_specifications DataAppwriteVectorsdbSpecifications vectorsdb
  reference project_id AppwriteProject id
  get project_id
resource appwrite_waf_rule AppwriteWafRule waf
  scalar name String required
  enumValue type WafRuleAction required
  scalar description String
  scalar enabled bool
  scalar priority num
  scalar conditions List<String>
  enumValue resource_type WafRuleResourceType
  scalar resource_id String
  scalar limit num
  scalar interval num
  enumValue key WafRuleKey
  enumValue strategy WafRuleStrategy
  scalar max_bucket_size num
  scalar location String
  scalar status_code num
  enumValue challenge_type WafRuleChallengeType
  scalar difficulty num
  scalar ttl num
  sealed =password merged
    password WafRulePasswordChoice
    password_wo WafRulePasswordWo
  scalar password_wo_version num
  scalar attempts num
  scalar attempts_interval num
  reference project_id AppwriteProject id
  get name
  get id
  get created_at
  get updated_at
  get attempts num
  get attempts_interval num
  get challenge_type
  get conditions List<String>
  get description
  get difficulty num
  get enabled bool
  get interval num
  get key
  get limit num
  get location
  get max_bucket_size num
  get password
  get password_wo_version num
  get priority num
  get project_id
  get resource_id
  get resource_type
  get status_code num
  get strategy
  get ttl num
  get type
  sensitive password
  sensitive password_wo
dataSource appwrite_waf_rule DataAppwriteWafRule waf
  scalar id String required
  reference project_id AppwriteProject id
  get name
  get id
  get attempts num
  get attempts_interval num
  get challenge_type
  get conditions List<String>
  get created_at
  get description
  get difficulty num
  get enabled bool
  get interval num
  get key
  get limit num
  get location
  get max_bucket_size num
  get priority num
  get resource_id
  get resource_type
  get status_code num
  get strategy
  get ttl num
  get type
  get updated_at
  get project_id
resource appwrite_webhook AppwriteWebhook webhooks
  sealed =authPassword merged
    auth_password WebhookAuthPasswordChoice
    auth_password_wo WebhookAuthPasswordWo
  scalar auth_password_wo_version num
  scalar auth_username String
  scalar enabled bool
  scalar events List<String> required
  scalar name String required
  reference project_id AppwriteProject id
  scalar tls bool
  scalar url String required
  get name
  get id
  get created_at
  get secret
  get updated_at
  get auth_password
  get auth_password_wo_version num
  get auth_username
  get enabled bool
  get events List<String>
  get project_id
  get tls bool
  get url
  sensitive auth_password
  sensitive auth_password_wo
  sensitive secret
dataSource appwrite_webhook DataAppwriteWebhook webhooks
  scalar id String required
  reference project_id AppwriteProject id
  get name
  get id
  get created_at
  get enabled bool
  get events List<String>
  get tls bool
  get updated_at
  get url
  get project_id
helper AuthTeamMembershipMemberEmail .email
  scalar email String required positional
helper AuthTeamMembershipMemberPhone .phone
  scalar phone String required positional
helper AuthTeamMembershipMemberUserId .userId
  reference user_id AppwriteAuthUser id required positional
helper AuthUserPasswordChoice .password
  scalar password String required positional
helper AuthUserPasswordHash
  scalar algorithm String required
  scalar cpu_cost num
  scalar hash String required
  scalar length num
  scalar memory_cost num
  scalar parallel_cost num
  scalar salt String
  scalar salt_separator String
  scalar sha_version String
  scalar signer_key String
helper AuthUserPasswordWo .passwordWo
  scalar password_wo String required positional
helper DataDomainIdentifierDomain .domain
  scalar domain String required positional
helper DataDomainIdentifierId .id
  scalar id String required positional
helper DataProxyRuleIdentifierDomain .domain
  scalar domain String required positional
helper DataProxyRuleIdentifierId .id
  scalar id String required positional
helper EscalationSteps
  scalar delay num
  scalar roles List<String>
  scalar user_ids List<String>
helper FunctionScheduleChoice .schedule
  scalar schedule String required positional
helper FunctionScheduleInterval .interval
  scalar interval num required positional
helper FunctionVariableValueChoice .value
  scalar value String required positional
helper FunctionVariableValueWo .valueWo
  scalar value_wo String required positional
helper MonitorTargetDomain .domain
  scalar domain String required positional
helper MonitorTargetHost .host
  scalar host String required positional
helper MonitorTargetUrl .url
  scalar url String required positional
helper OrganizationMembershipMemberEmail .email
  scalar email String required positional
helper OrganizationMembershipMemberUserId .userId
  scalar user_id String required positional
helper ProjectAuthPoliciesMembershipPrivacy
  scalar user_accessed_at bool
  scalar user_email bool
  scalar user_id bool
  scalar user_mfa bool
  scalar user_name bool
  scalar user_phone bool
helper ProjectAuthPoliciesMfaFactors
  scalar custom bool
  scalar email bool
  scalar phone bool
  scalar totp bool
helper ProjectAuthPoliciesPasswordPwned
  scalar enabled bool
  scalar sessions bool
  scalar users bool
helper ProjectAuthPoliciesPasswordRotation
  scalar enabled bool
  scalar max_age num
helper ProjectAuthPoliciesPasswordStrength
  scalar lowercase bool
  scalar min num
  scalar number bool
  scalar symbols bool
  scalar uppercase bool
helper ProjectOauthProviderClientSecretChoice .clientSecret
  scalar client_secret String required positional
helper ProjectOauthProviderClientSecretWo .clientSecretWo
  scalar client_secret_wo String required positional
helper ProjectPlatformBundleIdentifier .bundleIdentifier
  scalar bundle_identifier String required positional
helper ProjectPlatformIdentifierApplicationId .applicationId
  scalar application_id String required positional
helper ProjectPlatformIdentifierHostname .hostname
  scalar hostname String required positional
helper ProjectPlatformIdentifierPackageIdentifierName .packageIdentifierName
  scalar package_identifier_name String required positional
helper ProjectPlatformIdentifierPackageName .packageName
  scalar package_name String required positional
helper ProjectSmtpPasswordChoice .password
  scalar password String required positional
helper ProjectSmtpPasswordWo .passwordWo
  scalar password_wo String required positional
helper ProjectVariableValueChoice .value
  scalar value String required positional
helper ProjectVariableValueWo .valueWo
  scalar value_wo String required positional
helper SiteVariableValueChoice .value
  scalar value String required positional
helper SiteVariableValueWo .valueWo
  scalar value_wo String required positional
helper WafRulePasswordChoice .password
  scalar password String required positional
helper WafRulePasswordWo .passwordWo
  scalar password_wo String required positional
helper WebhookAuthPasswordChoice .authPassword
  scalar auth_password String required positional
helper WebhookAuthPasswordWo .authPasswordWo
  scalar auth_password_wo String required positional
enum AnalyticsPropertyType
  web web
  mobile mobile
  agent agent
enum AppType
  confidential confidential
  public public
enum AuthUserTargetProviderType
  email email
  sms sms
  push push
enum DocumentsdbSyncMode
  async async
  sync sync
  quorum quorum
enum DomainRecordType
  A a
  AAAA aaaa
  ALIAS alias
  CAA caa
  CNAME cname
  HTTPS https
  MX mx
  NS ns
  SRV srv
  TXT txt
enum FunctionDeploymentSourceType
  code code
  template template
enum MessagingProviderType
  sendgrid sendgrid
  mailgun mailgun
  smtp smtp
  resend resend
  twilio twilio
  vonage vonage
  msg91 msg91
  telesign telesign
  textmagic textmagic
  apns apns
  fcm fcm
  ses ses
  appwrite appwrite
enum MongoBackupPolicyType
  full full
  incremental incremental
enum MongoBackupStorageProvider
  s3 s3
  gcs gcs
  azure azure
enum MongoDatabaseMaintenanceWindowDay
  sun sun
  mon mon
  tue tue
  wed wed
  thu thu
  fri fri
  sat sat
enum MongoDatabaseStatus
  ready ready
  paused paused
  inactive inactive
enum MongoDatabaseSyncMode
  async async
  sync sync
  quorum quorum
enum MonitorMethod
  GET get
  HEAD head
  POST post
  PUT put
  PATCH patch
  DELETE delete
  OPTIONS options
enum MonitorRecord
  A a
  AAAA aaaa
  CNAME cname
  MX mx
  TXT txt
  NS ns
enum MonitorSeverity
  info info
  warning warning
  error error
  critical critical
enum MonitorTlsMode
  auto auto
  none none
  starttls starttls
  implicit implicit
enum MonitorType
  http http
  dns dns
  tcp tcp
  smtp smtp
  usage usage
enum MysqlBackupPolicyType
  full full
  incremental incremental
enum MysqlBackupStorageProvider
  s3 s3
  gcs gcs
  azure azure
enum MysqlDatabaseMaintenanceWindowDay
  sun sun
  mon mon
  tue tue
  wed wed
  thu thu
  fri fri
  sat sat
enum MysqlDatabaseStatus
  ready ready
  paused paused
  inactive inactive
enum MysqlDatabaseSyncMode
  async async
  sync sync
  quorum quorum
enum MysqlPoolerMode
  transaction transaction
  session session
enum PostgresqlBackupPolicyType
  full full
  incremental incremental
enum PostgresqlBackupStorageProvider
  s3 s3
  gcs gcs
  azure azure
enum PostgresqlDatabaseMaintenanceWindowDay
  sun sun
  mon mon
  tue tue
  wed wed
  thu thu
  fri fri
  sat sat
enum PostgresqlDatabaseStatus
  ready ready
  paused paused
  inactive inactive
enum PostgresqlDatabaseSyncMode
  async async
  sync sync
  quorum quorum
enum PostgresqlPoolerMode
  transaction transaction
  session session
enum ProjectEmailTemplateLocale
  af af
  ar-ae arAe
  ar-bh arBh
  ar-dz arDz
  ar-eg arEg
  ar-iq arIq
  ar-jo arJo
  ar-kw arKw
  ar-lb arLb
  ar-ly arLy
  ar-ma arMa
  ar-om arOm
  ar-qa arQa
  ar-sa arSa
  ar-sy arSy
  ar-tn arTn
  ar-ye arYe
  as as
  az az
  be be
  bg bg
  bh bh
  bn bn
  bs bs
  ca ca
  cs cs
  cy cy
  da da
  de de
  de-at deAt
  de-ch deCh
  de-li deLi
  de-lu deLu
  el el
  en en
  en-au enAu
  en-bz enBz
  en-ca enCa
  en-gb enGb
  en-ie enIe
  en-jm enJm
  en-nz enNz
  en-tt enTt
  en-us enUs
  en-za enZa
  eo eo
  es es
  es-ar esAr
  es-bo esBo
  es-cl esCl
  es-co esCo
  es-cr esCr
  es-do esDo
  es-ec esEc
  es-gt esGt
  es-hn esHn
  es-mx esMx
  es-ni esNi
  es-pa esPa
  es-pe esPe
  es-pr esPr
  es-py esPy
  es-sv esSv
  es-uy esUy
  es-ve esVe
  et et
  eu eu
  fa fa
  fi fi
  fo fo
  fr fr
  fr-be frBe
  fr-ca frCa
  fr-ch frCh
  fr-lu frLu
  ga ga
  gd gd
  he he
  hi hi
  hr hr
  hu hu
  id id
  is isCase
  it it
  it-ch itCh
  ja ja
  ji ji
  ko ko
  ku ku
  lt lt
  lv lv
  mk mk
  ml ml
  ms ms
  mt mt
  nb nb
  ne ne
  nl nl
  nl-be nlBe
  nn nn
  no no
  pa pa
  pl pl
  pt pt
  pt-br ptBr
  rm rm
  ro ro
  ro-md roMd
  ru ru
  ru-md ruMd
  sb sb
  sk sk
  sl sl
  sq sq
  sr sr
  sv sv
  sv-fi svFi
  th th
  tn tn
  tr tr
  ts ts
  ua ua
  ur ur
  ve ve
  vi vi
  xh xh
  zh-cn zhCn
  zh-hk zhHk
  zh-sg zhSg
  zh-tw zhTw
  zu zu
enum ProjectEmailTemplateType
  verification verification
  magicSession magicSession
  recovery recovery
  invitation invitation
  mfaChallenge mfaChallenge
  sessionAlert sessionAlert
  otpSession otpSession
enum ProjectEnvironmentResources
  user user
  team team
  membership membership
  auth-methods authMethods
  policies policies
  oauth2-provider oauth2Provider
  database database
  documentsdb documentsdb
  vectorsdb vectorsdb
  table table
  collection collection
  column column
  attribute attribute
  index indexCase
  row row
  document document
  bucket bucket
  file file
  function function
  environment-variable environmentVariable
  deployment deployment
  site site
  site-variable siteVariable
  site-deployment siteDeployment
  provider provider
  topic topic
  subscriber subscriber
  platform platform
  smtp smtp
  project-variable projectVariable
  project-protocols projectProtocols
  project-labels projectLabels
  project-services projectServices
  project-email-template projectEmailTemplate
enum ProjectLdapEncryption
  none none
  ldaps ldaps
  starttls starttls
enum ProjectOauthProviderName
  amazon amazon
  apple apple
  appwrite appwrite
  atlassian atlassian
  auth0 auth0
  authentik authentik
  autodesk autodesk
  bird bird
  bitbucket bitbucket
  bitly bitly
  box box
  cloudflare cloudflare
  dailymotion dailymotion
  discord discord
  disqus disqus
  dropbox dropbox
  etsy etsy
  facebook facebook
  figma figma
  fusionauth fusionauth
  github github
  gitlab gitlab
  google google
  huggingface huggingface
  instagram instagram
  kakao kakao
  keycloak keycloak
  kick kick
  line line
  linear linear
  linkedin linkedin
  microsoft microsoft
  naver naver
  netlify netlify
  notion notion
  oidc oidc
  okta okta
  patreon patreon
  paypal paypal
  paypalSandbox paypalSandbox
  podio podio
  railway railway
  reddit reddit
  resend resend
  roblox roblox
  salesforce salesforce
  slack slack
  spotify spotify
  strava strava
  stripe stripe
  supabase supabase
  tiktok tiktok
  tradeshift tradeshift
  tradeshiftBox tradeshiftBox
  twitch twitch
  vercel vercel
  vipps vipps
  vippsSandbox vippsSandbox
  vk vk
  webflow webflow
  wordpress wordpress
  workos workos
  x x
  yahoo yahoo
  yandex yandex
  zoho zoho
  zoom zoom
enum ProjectPlatformType
  web web
  android android
  apple apple
  linux linux
  windows windows
enum ProjectSmtpSecure
  tls tls
  ssl ssl
enum ProxyRuleRedirectResourceType
  site site
  function function
enum ProxyRuleType
  site site
  function function
  api api
  redirect redirect
  smtp smtp
enum SiteDeploymentSourceType
  code code
  template template
enum StorageBucketCompression
  none none
  gzip gzip
  zstd zstd
enum TablesdbColumnType
  string string
  varchar varchar
  text text
  longtext longtext
  mediumtext mediumtext
  integer integer
  bigint bigint
  float float
  boolean boolean
  enum enumCase
  email email
  datetime datetime
  url url
  ip ip
  point point
  line line
  polygon polygon
  relationship relationship
enum VectorsdbSyncMode
  async async
  sync sync
  quorum quorum
enum WafRuleAction
  bypass bypass
  challenge challenge
  deny deny
  rateLimit rateLimit
  redirect redirect
enum WafRuleChallengeType
  compute compute
  password password
enum WafRuleKey
  ip ip
  userId userId
enum WafRuleResourceType
  api api
  functions functions
  sites sites
enum WafRuleStrategy
  fixedWindow fixedWindow
  slidingWindow slidingWindow
  tokenBucket tokenBucket
end
''');
