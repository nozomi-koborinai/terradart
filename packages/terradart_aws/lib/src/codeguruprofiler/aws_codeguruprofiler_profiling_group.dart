// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_codeguruprofiler_profiling_group`.
const Set<String> _awsCodeguruprofilerProfilingGroupSensitive = <String>{};

/// Codeguruprofiler Profiling Group Compute enum for `compute_platform`.
extension type const CodeguruprofilerProfilingGroupComputePlatform._(
  TfArg<String> _
)
    implements TfArg<String> {
  CodeguruprofilerProfilingGroupComputePlatform.variable(String name)
    : this._(TfArg.variable(name));
  CodeguruprofilerProfilingGroupComputePlatform.expression(String template)
    : this._(TfArg.expression(template));
  const CodeguruprofilerProfilingGroupComputePlatform.arg(TfArg<String> arg)
    : this._(arg);

  static const defaultCase = CodeguruprofilerProfilingGroupComputePlatform._(
    TfArgLiteral('Default'),
  );
  static const awslambda = CodeguruprofilerProfilingGroupComputePlatform._(
    TfArgLiteral('AWSLambda'),
  );

  static const List<CodeguruprofilerProfilingGroupComputePlatform> values = [
    defaultCase,
    awslambda,
  ];
}

/// Typed helper for the `agent_orchestration_config` block of
/// `aws_codeguruprofiler_profiling_group` (derived from provider schema).
@immutable
final class CodeguruprofilerProfilingGroupAgentOrchestrationConfig {
  const CodeguruprofilerProfilingGroupAgentOrchestrationConfig({
    required this.profilingEnabled,
  });

  final TfArg<bool> profilingEnabled;

  @internal
  Map<String, Object?> encode() => {
    'profiling_enabled': profilingEnabled.toTfJson(),
  };
}

/// Factory wrapper for `aws_codeguruprofiler_profiling_group`.
final class AwsCodeguruprofilerProfilingGroup extends Resource {
  AwsCodeguruprofilerProfilingGroup(
    super.localName, {
    CodeguruprofilerProfilingGroupComputePlatform? computePlatform,
    required TfArg<String> name,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    List<CodeguruprofilerProfilingGroupAgentOrchestrationConfig>?
    agentOrchestrationConfig,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'compute_platform': ?computePlatform,
           'name': name,
           'region': ?region,
           'tags': ?tags,
           if (agentOrchestrationConfig != null)
             'agent_orchestration_config': TfArg.literal([
               for (final e in agentOrchestrationConfig) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_codeguruprofiler_profiling_group';

  @override
  Set<String> get sensitiveFields =>
      _awsCodeguruprofilerProfilingGroupSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsCodeguruprofilerProfilingGroup>`.
  RefTo<AwsCodeguruprofilerProfilingGroup> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `tags_all` attribute.
  TfRef<Map<String, String>> get tagsAll =>
      TfRef.attribute<Map<String, String>>(this, 'tags_all');

  /// Reference to `compute_platform` attribute.
  TfRef<String> get computePlatform =>
      TfRef.attribute<String>(this, 'compute_platform');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
