// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
/// Agent Identity / Agent Registry — auth providers (API key / OAuth)
/// plus registered agent/MCP services and auth-provider bindings.
/// Requires Agent Identity scaffolding; ships debt-only (not applyable
/// on terradart-validate).
library;

export 'package:terradart_core/terradart_core.dart';

export 'src/agent/google_agent_identity_auth_provider.dart'
    show
        AgentIdentityAuthProviderApiKey,
        AgentIdentityAuthProviderClient,
        AgentIdentityAuthProviderClientAssertionJwtAuth,
        AgentIdentityAuthProviderClientAssertionJwtAuthChoice,
        AgentIdentityAuthProviderClientSecretAuth,
        AgentIdentityAuthProviderClientSecretAuthChoice,
        AgentIdentityAuthProviderConnectorReferenceAuthProvider,
        AgentIdentityAuthProviderCustomIssuer,
        AgentIdentityAuthProviderIdTokenInput,
        AgentIdentityAuthProviderThreeLeggedOauth,
        AgentIdentityAuthProviderThreeLeggedOauthClientSecret,
        AgentIdentityAuthProviderThreeLeggedOauthClientSecretChoice,
        AgentIdentityAuthProviderThreeLeggedOauthClientSecretWo,
        AgentIdentityAuthProviderTwoLeggedOauth,
        AgentIdentityAuthProviderTwoLeggedOauthClientSecret,
        AgentIdentityAuthProviderTwoLeggedOauthClientSecretChoice,
        AgentIdentityAuthProviderTwoLeggedOauthClientSecretWo,
        AgentIdentityAuthProviderTypeParams,
        AgentIdentityAuthProviderTypeParamsApiKey,
        AgentIdentityAuthProviderTypeParamsConnectorReferenceAuthProvider,
        AgentIdentityAuthProviderTypeParamsThreeLeggedOauth,
        AgentIdentityAuthProviderTypeParamsTwoLeggedOauth,
        AgentIdentityAuthProviderTypeParamsXaaAuthProvider,
        AgentIdentityAuthProviderXaaAuthProvider,
        GoogleAgentIdentityAuthProvider;
export 'src/agent/google_agent_identity_auth_provider_iam_binding.dart'
    show
        AgentIdentityAuthProviderIamBindingCondition,
        GoogleAgentIdentityAuthProviderIamBinding;
export 'src/agent/google_agent_identity_auth_provider_iam_member.dart'
    show
        AgentIdentityAuthProviderIamMemberCondition,
        GoogleAgentIdentityAuthProviderIamMember;
export 'src/agent/google_agent_identity_auth_provider_iam_policy.dart'
    show GoogleAgentIdentityAuthProviderIamPolicy;
export 'src/agent/google_agent_registry_binding.dart'
    show
        AgentRegistryBindingAuthProviderBinding,
        AgentRegistryBindingSource,
        AgentRegistryBindingTarget,
        GoogleAgentRegistryBinding;
export 'src/agent/google_agent_registry_service.dart'
    show
        AgentRegistryServiceAgentSpec,
        AgentRegistryServiceAgentSpecType,
        AgentRegistryServiceEndpointSpec,
        AgentRegistryServiceEndpointSpecType,
        AgentRegistryServiceInterfaces,
        AgentRegistryServiceInterfacesProtocolBinding,
        AgentRegistryServiceMcpServerSpec,
        AgentRegistryServiceMcpServerSpecType,
        AgentRegistryServiceSpec,
        GoogleAgentRegistryService;
export 'src/data/google_agent_identity_auth_provider_iam_policy.dart'
    show DataGoogleAgentIdentityAuthProviderIamPolicy;
export 'src/data/google_agent_registry_agent.dart'
    show DataGoogleAgentRegistryAgent;
export 'src/data/google_agent_registry_endpoint.dart'
    show DataGoogleAgentRegistryEndpoint;
export 'src/data/google_agent_registry_mcp_server.dart'
    show DataGoogleAgentRegistryMcpServer;
