// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_security_group.dart' show AwsSecurityGroup;
import '../ec2/aws_subnet.dart' show AwsSubnet;
import '../iam/aws_iam_role.dart' show AwsIamRole;
import '../secretsmanager/aws_secretsmanager_secret_version.dart'
    show AwsSecretsmanagerSecretVersion;

/// Sensitive field paths for `aws_bedrockagentcore_code_interpreter`.
const Set<String> _awsBedrockagentcoreCodeInterpreterSensitive = <String>{};

/// Typed helper for the `certificate` block of
/// `aws_bedrockagentcore_code_interpreter` (derived from provider schema).
@immutable
final class BedrockagentcoreCodeInterpreterCertificate {
  const BedrockagentcoreCodeInterpreterCertificate({this.location});

  final List<BedrockagentcoreCodeInterpreterLocation>? location;

  @internal
  Map<String, Object?> encode() => {
    if (location != null) 'location': [for (final e in location!) e.encode()],
  };
}

/// Typed helper for the `certificate.location` block of
/// `aws_bedrockagentcore_code_interpreter` (derived from provider schema).
@immutable
final class BedrockagentcoreCodeInterpreterLocation {
  const BedrockagentcoreCodeInterpreterLocation({this.secretsManager});

  final List<BedrockagentcoreCodeInterpreterSecretsManager>? secretsManager;

  @internal
  Map<String, Object?> encode() => {
    if (secretsManager != null)
      'secrets_manager': [for (final e in secretsManager!) e.encode()],
  };
}

/// Typed helper for the `certificate.location.secrets_manager` block of
/// `aws_bedrockagentcore_code_interpreter` (derived from provider schema).
@immutable
final class BedrockagentcoreCodeInterpreterSecretsManager {
  const BedrockagentcoreCodeInterpreterSecretsManager({
    required this.secretArn,
  });

  final RefTo<AwsSecretsmanagerSecretVersion> secretArn;

  @internal
  Map<String, Object?> encode() => {
    'secret_arn': secretArn.encodeAs('arn').toTfJson(),
  };
}

/// Typed helper for the `network_configuration` block of
/// `aws_bedrockagentcore_code_interpreter` (derived from provider schema).
@immutable
final class BedrockagentcoreCodeInterpreterNetworkConfiguration {
  const BedrockagentcoreCodeInterpreterNetworkConfiguration({
    required this.networkMode,
    this.vpcConfig,
  });

  final BedrockagentcoreCodeInterpreterNetworkMode networkMode;

  final List<BedrockagentcoreCodeInterpreterVpcConfig>? vpcConfig;

  @internal
  Map<String, Object?> encode() => {
    'network_mode': networkMode.toTfJson(),
    if (vpcConfig != null)
      'vpc_config': [for (final e in vpcConfig!) e.encode()],
  };
}

/// `network_mode` — derived from the provider schema description.
extension type const BedrockagentcoreCodeInterpreterNetworkMode._(
  TfArg<String> _
)
    implements TfArg<String> {
  BedrockagentcoreCodeInterpreterNetworkMode.variable(String name)
    : this._(TfArg.variable(name));
  BedrockagentcoreCodeInterpreterNetworkMode.expression(String template)
    : this._(TfArg.expression(template));
  const BedrockagentcoreCodeInterpreterNetworkMode.arg(TfArg<String> arg)
    : this._(arg);

  static const public = BedrockagentcoreCodeInterpreterNetworkMode._(
    TfArgLiteral('PUBLIC'),
  );
  static const sandbox = BedrockagentcoreCodeInterpreterNetworkMode._(
    TfArgLiteral('SANDBOX'),
  );
  static const vpc = BedrockagentcoreCodeInterpreterNetworkMode._(
    TfArgLiteral('VPC'),
  );

  static const List<BedrockagentcoreCodeInterpreterNetworkMode> values = [
    public,
    sandbox,
    vpc,
  ];
}

/// Typed helper for the `network_configuration.vpc_config` block of
/// `aws_bedrockagentcore_code_interpreter` (derived from provider schema).
@immutable
final class BedrockagentcoreCodeInterpreterVpcConfig {
  const BedrockagentcoreCodeInterpreterVpcConfig({
    required this.securityGroups,
    required this.subnets,
  });

  final TfArg<List<RefTo<AwsSecurityGroup>>> securityGroups;

  final TfArg<List<RefTo<AwsSubnet>>> subnets;

  @internal
  Map<String, Object?> encode() => {
    'security_groups': securityGroups.encodeAs('id').toTfJson(),
    'subnets': subnets.encodeAs('id').toTfJson(),
  };
}

/// Factory wrapper for `aws_bedrockagentcore_code_interpreter`.
final class AwsBedrockagentcoreCodeInterpreter extends Resource {
  AwsBedrockagentcoreCodeInterpreter(
    super.localName, {
    TfArg<String>? description,
    RefTo<AwsIamRole>? executionRoleArn,
    required TfArg<String> name,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    List<BedrockagentcoreCodeInterpreterCertificate>? certificate,
    List<BedrockagentcoreCodeInterpreterNetworkConfiguration>?
    networkConfiguration,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'description': ?description,
           'execution_role_arn': ?executionRoleArn?.encodeAs('arn'),
           'name': name,
           'region': ?region,
           'tags': ?tags,
           if (certificate != null)
             'certificate': TfArg.literal([
               for (final e in certificate) e.encode(),
             ]),
           if (networkConfiguration != null)
             'network_configuration': TfArg.literal([
               for (final e in networkConfiguration) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_bedrockagentcore_code_interpreter';

  @override
  Set<String> get sensitiveFields =>
      _awsBedrockagentcoreCodeInterpreterSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsBedrockagentcoreCodeInterpreter>`.
  RefTo<AwsBedrockagentcoreCodeInterpreter> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `code_interpreter_arn` attribute.
  TfRef<String> get codeInterpreterArn =>
      TfRef.attribute<String>(this, 'code_interpreter_arn');

  /// Reference to `code_interpreter_id` attribute.
  TfRef<String> get codeInterpreterId =>
      TfRef.attribute<String>(this, 'code_interpreter_id');

  /// Reference to `tags_all` attribute.
  TfRef<Map<String, String>> get tagsAll =>
      TfRef.attribute<Map<String, String>>(this, 'tags_all');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `execution_role_arn` attribute.
  TfRef<String> get executionRoleArn =>
      TfRef.attribute<String>(this, 'execution_role_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
