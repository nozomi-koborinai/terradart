// GENERATED FILE - DO NOT EDIT
// Regenerate with `terradart wrap --migrate-manifest <this file>` (lanes: tool/providers.yaml).
// The imported decoder library describes the payload format.
import '../migrate_manifest_decoder.dart';

/// The migration manifest of `terradart_supabase`: one [MigrateEntry] per curated factory.
final MigrateManifest supabaseMigrateManifest = lazyMigrateManifest(r'''
migrate-manifest 1 terradart_supabase caseInsensitiveEnums
resource supabase_apikey SupabaseApikey project
  scalar description String
  scalar name String required
  reference project_ref SupabaseProject id required
  enumValue type ApikeyType
  get name
  get id
  get api_key
  get description
  get project_ref
  get type
  sensitive api_key
dataSource supabase_apikeys DataSupabaseApikeys data
  reference project_ref SupabaseProject id required
  get anon_key
  get publishable_key
  get service_role_key
  get project_ref
  sensitive anon_key
  sensitive publishable_key
  sensitive secret_keys.api_key
  sensitive service_role_key
resource supabase_branch SupabaseBranch branch
  scalar git_branch String required
  reference parent_project_ref SupabaseProject id required
  scalar persistent bool
  enumValue region BranchRegion
  get id
  get git_branch
  get parent_project_ref
  get persistent bool
  get region
  sensitive database.jwt_secret
  sensitive database.password
dataSource supabase_branch DataSupabaseBranch branch
  reference parent_project_ref SupabaseProject id required
  get parent_project_ref
resource supabase_edge_function SupabaseEdgeFunction functions
  scalar entrypoint String required
  scalar import_map String
  scalar name String
  reference project_ref SupabaseProject id required
  scalar slug String required
  scalar static_files List<String>
  scalar verify_jwt bool
  get name
  get id
  get checksum
  get created_at num
  get local_checksum
  get status
  get updated_at num
  get version num
  get entrypoint
  get import_map
  get project_ref
  get slug
  get static_files List<String>
  get verify_jwt bool
resource supabase_edge_function_secrets SupabaseEdgeFunctionSecrets functions
  reference project_ref SupabaseProject id required
  helper secrets EdgeFunctionSecrets required repeated
  get id
  get secret_digests Map<String, String>
  get project_ref
  sensitive secrets.value
dataSource supabase_network_bans DataSupabaseNetworkBans data
  reference project_ref SupabaseProject id required
  get banned_ipv4_addresses List<String>
  get project_ref
dataSource supabase_pooler DataSupabasePooler data
  reference project_ref SupabaseProject id required
  get url Map<String, String>
  get project_ref
resource supabase_project SupabaseProject project
  sealed =databasePassword required merged
    database_password ProjectDatabasePasswordChoice
    database_password_wo ProjectDatabasePasswordWo
  scalar database_password_wo_version num
  scalar force_destroy bool
  enumValue instance_size ProjectInstanceSize
  scalar legacy_api_keys_enabled bool
  scalar name String required
  scalar organization_id String required
  enumValue region ProjectRegion required
  get name
  get id
  get database_password
  get database_password_wo_version num
  get force_destroy bool
  get instance_size
  get legacy_api_keys_enabled bool
  get organization_id
  get region
  sensitive database_password
  sensitive database_password_wo
resource supabase_settings SupabaseSettings project
  scalar api String
  scalar auth String
  scalar database String
  scalar network String
  scalar pooler String
  reference project_ref SupabaseProject id required
  scalar ssl_enforcement bool
  scalar storage String
  get id
  get api
  get auth
  get database
  get network
  get pooler
  get project_ref
  get ssl_enforcement bool
  get storage
resource supabase_third_party_auth SupabaseThirdPartyAuth auth
  sealed =jwks required merged
    oidc_issuer_url ThirdPartyAuthJwksOidcIssuerUrl
    jwks_url ThirdPartyAuthJwksUrl
    custom_jwks ThirdPartyAuthCustomJwks
  reference project_ref SupabaseProject id required
  get id
  get inserted_at
  get resolved_at
  get resolved_jwks
  get type
  get updated_at
  get custom_jwks
  get jwks_url
  get oidc_issuer_url
  get project_ref
helper EdgeFunctionSecrets
  scalar name String required
  scalar value String required
helper ProjectDatabasePasswordChoice .databasePassword
  scalar database_password String required positional
helper ProjectDatabasePasswordWo .databasePasswordWo
  scalar database_password_wo String required positional
helper ThirdPartyAuthCustomJwks .customJwks
  scalar custom_jwks String required positional
helper ThirdPartyAuthJwksOidcIssuerUrl .oidcIssuerUrl
  scalar oidc_issuer_url String required positional
helper ThirdPartyAuthJwksUrl .jwksUrl
  scalar jwks_url String required positional
enum ApikeyType
  secret secret
  publishable publishable
enum BranchRegion
  ap-northeast-1 apNortheast1
  ap-northeast-2 apNortheast2
  ap-south-1 apSouth1
  ap-southeast-1 apSoutheast1
  ap-southeast-2 apSoutheast2
  ca-central-1 caCentral1
  eu-central-1 euCentral1
  eu-central-2 euCentral2
  eu-north-1 euNorth1
  eu-west-1 euWest1
  eu-west-2 euWest2
  eu-west-3 euWest3
  sa-east-1 saEast1
  us-east-1 usEast1
  us-east-2 usEast2
  us-west-1 usWest1
  us-west-2 usWest2
enum ProjectInstanceSize
  large large
  medium medium
  micro micro
  12xlarge v12xlarge
  16xlarge v16xlarge
  24xlarge v24xlarge
  24xlarge_high_memory v24xlargeHighMemory
  24xlarge_optimized_cpu v24xlargeOptimizedCpu
  24xlarge_optimized_memory v24xlargeOptimizedMemory
  2xlarge v2xlarge
  48xlarge v48xlarge
  48xlarge_high_memory v48xlargeHighMemory
  48xlarge_optimized_cpu v48xlargeOptimizedCpu
  48xlarge_optimized_memory v48xlargeOptimizedMemory
  4xlarge v4xlarge
  8xlarge v8xlarge
  nano nano
  small small
  xlarge xlarge
enum ProjectRegion
  ap-northeast-1 apNortheast1
  ap-northeast-2 apNortheast2
  ap-south-1 apSouth1
  ap-southeast-1 apSoutheast1
  ap-southeast-2 apSoutheast2
  ca-central-1 caCentral1
  eu-central-1 euCentral1
  eu-central-2 euCentral2
  eu-north-1 euNorth1
  eu-west-1 euWest1
  eu-west-2 euWest2
  eu-west-3 euWest3
  sa-east-1 saEast1
  us-east-1 usEast1
  us-east-2 usEast2
  us-west-1 usWest1
  us-west-2 usWest2
end
''');
