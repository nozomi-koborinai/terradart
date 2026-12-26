// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../bedrockagent/aws_bedrockagent_agent.dart' show AwsBedrockagentAgent;
import '../bedrockagent/aws_bedrockagent_agent_alias.dart'
    show AwsBedrockagentAgentAlias;

/// Sensitive field paths for `aws_bedrockagent_agent_collaborator`.
const Set<String> _awsBedrockagentAgentCollaboratorSensitive = <String>{};

/// Bedrockagent Agent Collaborator Relay Conversation enum for `relay_conversation_history`.
extension type const BedrockagentAgentCollaboratorRelayConversationHistory._(
  TfArg<String> _
)
    implements TfArg<String> {
  BedrockagentAgentCollaboratorRelayConversationHistory.variable(String name)
    : this._(TfArg.variable(name));
  BedrockagentAgentCollaboratorRelayConversationHistory.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const BedrockagentAgentCollaboratorRelayConversationHistory.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const toCollaborator =
      BedrockagentAgentCollaboratorRelayConversationHistory._(
        TfArgLiteral('TO_COLLABORATOR'),
      );
  static const disabled =
      BedrockagentAgentCollaboratorRelayConversationHistory._(
        TfArgLiteral('DISABLED'),
      );

  static const List<BedrockagentAgentCollaboratorRelayConversationHistory>
  values = [toCollaborator, disabled];
}

/// Typed helper for the `agent_descriptor` block of
/// `aws_bedrockagent_agent_collaborator` (derived from provider schema).
@immutable
final class BedrockagentAgentCollaboratorAgentDescriptor {
  const BedrockagentAgentCollaboratorAgentDescriptor({required this.aliasArn});

  final RefTo<AwsBedrockagentAgentAlias> aliasArn;

  @internal
  Map<String, Object?> encode() => {
    'alias_arn': aliasArn.encodeAs('agent_alias_arn').toTfJson(),
  };
}

/// Factory wrapper for `aws_bedrockagent_agent_collaborator`.
final class AwsBedrockagentAgentCollaborator extends Resource {
  AwsBedrockagentAgentCollaborator(
    super.localName, {
    required RefTo<AwsBedrockagentAgent> agentId,
    TfArg<String>? agentVersion,
    required TfArg<String> collaborationInstruction,
    required TfArg<String> collaboratorName,
    TfArg<bool>? prepareAgent,
    TfArg<String>? region,
    BedrockagentAgentCollaboratorRelayConversationHistory?
    relayConversationHistory,
    List<BedrockagentAgentCollaboratorAgentDescriptor>? agentDescriptor,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'agent_id': agentId.encodeAs('agent_id'),
           'agent_version': ?agentVersion,
           'collaboration_instruction': collaborationInstruction,
           'collaborator_name': collaboratorName,
           'prepare_agent': ?prepareAgent,
           'region': ?region,
           'relay_conversation_history': ?relayConversationHistory,
           if (agentDescriptor != null)
             'agent_descriptor': TfArg.literal([
               for (final e in agentDescriptor) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_bedrockagent_agent_collaborator';

  @override
  Set<String> get sensitiveFields => _awsBedrockagentAgentCollaboratorSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsBedrockagentAgentCollaborator>`.
  RefTo<AwsBedrockagentAgentCollaborator> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `collaborator_id` attribute.
  TfRef<String> get collaboratorId =>
      TfRef.attribute<String>(this, 'collaborator_id');

  /// Reference to `agent_id` attribute.
  TfRef<String> get agentId => TfRef.attribute<String>(this, 'agent_id');

  /// Reference to `agent_version` attribute.
  TfRef<String> get agentVersion =>
      TfRef.attribute<String>(this, 'agent_version');

  /// Reference to `collaboration_instruction` attribute.
  TfRef<String> get collaborationInstruction =>
      TfRef.attribute<String>(this, 'collaboration_instruction');

  /// Reference to `collaborator_name` attribute.
  TfRef<String> get collaboratorName =>
      TfRef.attribute<String>(this, 'collaborator_name');

  /// Reference to `prepare_agent` attribute.
  TfRef<bool> get prepareAgent => TfRef.attribute<bool>(this, 'prepare_agent');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `relay_conversation_history` attribute.
  TfRef<String> get relayConversationHistory =>
      TfRef.attribute<String>(this, 'relay_conversation_history');
}
