// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../bedrockagent/aws_bedrockagent_agent.dart' show AwsBedrockagentAgent;

/// Sensitive field paths for `aws_bedrockagent_agent_versions`.
const Set<String> _awsBedrockagentAgentVersionsSensitive = <String>{};

/// Typed helper for the `agent_version_summaries` block of
/// `aws_bedrockagent_agent_versions` (derived from provider schema).
@immutable
final class DataBedrockagentAgentVersionsAgentVersionSummaries {
  const DataBedrockagentAgentVersionsAgentVersionSummaries({
    this.guardrailConfiguration,
  });

  final List<DataBedrockagentAgentVersionsGuardrailConfiguration>?
  guardrailConfiguration;

  @internal
  Map<String, Object?> encode() => {
    if (guardrailConfiguration != null)
      'guardrail_configuration': [
        for (final e in guardrailConfiguration!) e.encode(),
      ],
  };
}

/// Typed helper for the `agent_version_summaries.guardrail_configuration` block of
/// `aws_bedrockagent_agent_versions` (derived from provider schema).
@immutable
final class DataBedrockagentAgentVersionsGuardrailConfiguration {
  const DataBedrockagentAgentVersionsGuardrailConfiguration();

  @internal
  Map<String, Object?> encode() => {};
}

/// Factory wrapper for `aws_bedrockagent_agent_versions`.
final class DataAwsBedrockagentAgentVersions extends Data {
  DataAwsBedrockagentAgentVersions(
    super.localName, {
    required RefTo<AwsBedrockagentAgent> agentId,
    TfArg<String>? region,
    List<DataBedrockagentAgentVersionsAgentVersionSummaries>?
    agentVersionSummaries,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'agent_id': agentId.encodeAs('agent_id'),
           'region': ?region,
           if (agentVersionSummaries != null)
             'agent_version_summaries': TfArg.literal([
               for (final e in agentVersionSummaries) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_bedrockagent_agent_versions';

  @override
  Set<String> get sensitiveFields => _awsBedrockagentAgentVersionsSensitive;

  /// Reference to `agent_id` attribute.
  TfRef<String> get agentId => TfRef.attribute<String>(this, 'agent_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
