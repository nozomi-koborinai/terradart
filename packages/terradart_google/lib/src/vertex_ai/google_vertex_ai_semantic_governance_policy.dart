// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `google_vertex_ai_semantic_governance_policy`.
const Set<String> _googleVertexAiSemanticGovernancePolicySensitive = <String>{};

/// Factory wrapper for `google_vertex_ai_semantic_governance_policy`.
///
/// A Semantic Governance Policy governs an AI agent's actions and tool
/// execution using natural language constraints. A policy requires an active
/// SemanticGovernancePolicyEngine
/// (`google_vertex_ai_semantic_governance_policy_engine`) in the same project
/// and region.
final class GoogleVertexAiSemanticGovernancePolicy extends Resource {
  GoogleVertexAiSemanticGovernancePolicy(
    super.localName, {
    required TfArg<String> semanticGovernancePolicyId,
    TfArg<String>? region,
    required TfArg<String> agent,
    required TfArg<String> naturalLanguageConstraint,
    TfArg<Map<String, dynamic>>? mcpTools,
    TfArg<Map<String, dynamic>>? agentResponseCustomization,
    TfArg<String>? displayName,
    TfArg<String>? description,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'semantic_governance_policy_id': semanticGovernancePolicyId,
           'region': ?region,
           'agent': agent,
           'natural_language_constraint': naturalLanguageConstraint,
           'mcp_tools': ?mcpTools,
           'agent_response_customization': ?agentResponseCustomization,
           'display_name': ?displayName,
           'description': ?description,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_vertex_ai_semantic_governance_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleVertexAiSemanticGovernancePolicySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleVertexAiSemanticGovernancePolicy>`.
  RefTo<GoogleVertexAiSemanticGovernancePolicy> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `agent_identity` attribute.
  TfRef<String> get agentIdentity =>
      TfRef.attribute<String>(this, 'agent_identity');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `agent` attribute.
  TfRef<String> get agent => TfRef.attribute<String>(this, 'agent');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `display_name` attribute.
  TfRef<String> get displayName =>
      TfRef.attribute<String>(this, 'display_name');

  /// Reference to `natural_language_constraint` attribute.
  TfRef<String> get naturalLanguageConstraint =>
      TfRef.attribute<String>(this, 'natural_language_constraint');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `semantic_governance_policy_id` attribute.
  TfRef<String> get semanticGovernancePolicyId =>
      TfRef.attribute<String>(this, 'semantic_governance_policy_id');
}
