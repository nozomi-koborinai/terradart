// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_security_group.dart' show AwsSecurityGroup;
import '../ec2/aws_subnet.dart' show AwsSubnet;
import '../iam/aws_iam_role.dart' show AwsIamRole;
import '../s3/aws_s3_bucket.dart' show AwsS3Bucket;
import '../secretsmanager/aws_secretsmanager_secret_version.dart'
    show AwsSecretsmanagerSecretVersion;

/// Sensitive field paths for `aws_bedrockagentcore_browser`.
const Set<String> _awsBedrockagentcoreBrowserSensitive = <String>{};

/// Typed helper for the `browser_signing` block of
/// `aws_bedrockagentcore_browser` (derived from provider schema).
@immutable
final class BedrockagentcoreBrowserSigning {
  const BedrockagentcoreBrowserSigning({required this.enabled});

  final TfArg<bool> enabled;

  @internal
  Map<String, Object?> encode() => {'enabled': enabled.toTfJson()};
}

/// Typed helper for the `certificate` block of
/// `aws_bedrockagentcore_browser` (derived from provider schema).
@immutable
final class BedrockagentcoreBrowserCertificate {
  const BedrockagentcoreBrowserCertificate({this.location});

  final List<BedrockagentcoreBrowserCertificateLocation>? location;

  @internal
  Map<String, Object?> encode() => {
    if (location != null) 'location': [for (final e in location!) e.encode()],
  };
}

/// Typed helper for the `certificate.location` block of
/// `aws_bedrockagentcore_browser` (derived from provider schema).
@immutable
final class BedrockagentcoreBrowserCertificateLocation {
  const BedrockagentcoreBrowserCertificateLocation({this.secretsManager});

  final List<BedrockagentcoreBrowserSecretsManager>? secretsManager;

  @internal
  Map<String, Object?> encode() => {
    if (secretsManager != null)
      'secrets_manager': [for (final e in secretsManager!) e.encode()],
  };
}

/// Typed helper for the `certificate.location.secrets_manager` block of
/// `aws_bedrockagentcore_browser` (derived from provider schema).
@immutable
final class BedrockagentcoreBrowserSecretsManager {
  const BedrockagentcoreBrowserSecretsManager({required this.secretArn});

  final RefTo<AwsSecretsmanagerSecretVersion> secretArn;

  @internal
  Map<String, Object?> encode() => {
    'secret_arn': secretArn.encodeAs('arn').toTfJson(),
  };
}

/// Typed helper for the `enterprise_policy` block of
/// `aws_bedrockagentcore_browser` (derived from provider schema).
@immutable
final class BedrockagentcoreBrowserEnterprisePolicy {
  const BedrockagentcoreBrowserEnterprisePolicy({this.type, this.location});

  final BedrockagentcoreBrowserType? type;

  final List<BedrockagentcoreBrowserEnterprisePolicyLocation>? location;

  @internal
  Map<String, Object?> encode() => {
    'type': ?type?.toTfJson(),
    if (location != null) 'location': [for (final e in location!) e.encode()],
  };
}

/// `type` — derived from the provider schema description.
extension type const BedrockagentcoreBrowserType._(TfArg<String> _)
    implements TfArg<String> {
  BedrockagentcoreBrowserType.variable(String name)
    : this._(TfArg.variable(name));
  BedrockagentcoreBrowserType.expression(String template)
    : this._(TfArg.expression(template));
  const BedrockagentcoreBrowserType.arg(TfArg<String> arg) : this._(arg);

  static const managed = BedrockagentcoreBrowserType._(TfArgLiteral('MANAGED'));
  static const recommended = BedrockagentcoreBrowserType._(
    TfArgLiteral('RECOMMENDED'),
  );

  static const List<BedrockagentcoreBrowserType> values = [
    managed,
    recommended,
  ];
}

/// Typed helper for the `enterprise_policy.location` block of
/// `aws_bedrockagentcore_browser` (derived from provider schema).
@immutable
final class BedrockagentcoreBrowserEnterprisePolicyLocation {
  const BedrockagentcoreBrowserEnterprisePolicyLocation({this.s3});

  final List<BedrockagentcoreBrowserS3>? s3;

  @internal
  Map<String, Object?> encode() => {
    if (s3 != null) 's3': [for (final e in s3!) e.encode()],
  };
}

/// Typed helper for the `enterprise_policy.location.s3` block of
/// `aws_bedrockagentcore_browser` (derived from provider schema).
@immutable
final class BedrockagentcoreBrowserS3 {
  const BedrockagentcoreBrowserS3({
    required this.bucket,
    required this.prefix,
    this.versionId,
  });

  final RefTo<AwsS3Bucket> bucket;

  final TfArg<String> prefix;

  final TfArg<String>? versionId;

  @internal
  Map<String, Object?> encode() => {
    'bucket': bucket.encodeAs('id').toTfJson(),
    'prefix': prefix.toTfJson(),
    'version_id': ?versionId?.toTfJson(),
  };
}

/// Typed helper for the `network_configuration` block of
/// `aws_bedrockagentcore_browser` (derived from provider schema).
@immutable
final class BedrockagentcoreBrowserNetworkConfiguration {
  const BedrockagentcoreBrowserNetworkConfiguration({
    required this.networkMode,
    this.vpcConfig,
  });

  final BedrockagentcoreBrowserNetworkMode networkMode;

  final List<BedrockagentcoreBrowserVpcConfig>? vpcConfig;

  @internal
  Map<String, Object?> encode() => {
    'network_mode': networkMode.toTfJson(),
    if (vpcConfig != null)
      'vpc_config': [for (final e in vpcConfig!) e.encode()],
  };
}

/// `network_mode` — derived from the provider schema description.
extension type const BedrockagentcoreBrowserNetworkMode._(TfArg<String> _)
    implements TfArg<String> {
  BedrockagentcoreBrowserNetworkMode.variable(String name)
    : this._(TfArg.variable(name));
  BedrockagentcoreBrowserNetworkMode.expression(String template)
    : this._(TfArg.expression(template));
  const BedrockagentcoreBrowserNetworkMode.arg(TfArg<String> arg) : this._(arg);

  static const public = BedrockagentcoreBrowserNetworkMode._(
    TfArgLiteral('PUBLIC'),
  );
  static const vpc = BedrockagentcoreBrowserNetworkMode._(TfArgLiteral('VPC'));

  static const List<BedrockagentcoreBrowserNetworkMode> values = [public, vpc];
}

/// Typed helper for the `network_configuration.vpc_config` block of
/// `aws_bedrockagentcore_browser` (derived from provider schema).
@immutable
final class BedrockagentcoreBrowserVpcConfig {
  const BedrockagentcoreBrowserVpcConfig({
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

/// Typed helper for the `recording` block of
/// `aws_bedrockagentcore_browser` (derived from provider schema).
@immutable
final class BedrockagentcoreBrowserRecording {
  const BedrockagentcoreBrowserRecording({this.enabled, this.s3Location});

  final TfArg<bool>? enabled;

  final List<BedrockagentcoreBrowserS3Location>? s3Location;

  @internal
  Map<String, Object?> encode() => {
    'enabled': ?enabled?.toTfJson(),
    if (s3Location != null)
      's3_location': [for (final e in s3Location!) e.encode()],
  };
}

/// Typed helper for the `recording.s3_location` block of
/// `aws_bedrockagentcore_browser` (derived from provider schema).
@immutable
final class BedrockagentcoreBrowserS3Location {
  const BedrockagentcoreBrowserS3Location({
    required this.bucket,
    required this.prefix,
  });

  final RefTo<AwsS3Bucket> bucket;

  final TfArg<String> prefix;

  @internal
  Map<String, Object?> encode() => {
    'bucket': bucket.encodeAs('id').toTfJson(),
    'prefix': prefix.toTfJson(),
  };
}

/// Factory wrapper for `aws_bedrockagentcore_browser`.
final class AwsBedrockagentcoreBrowser extends Resource {
  AwsBedrockagentcoreBrowser(
    super.localName, {
    TfArg<String>? description,
    RefTo<AwsIamRole>? executionRoleArn,
    required TfArg<String> name,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    List<BedrockagentcoreBrowserSigning>? browserSigning,
    List<BedrockagentcoreBrowserCertificate>? certificate,
    List<BedrockagentcoreBrowserEnterprisePolicy>? enterprisePolicy,
    List<BedrockagentcoreBrowserNetworkConfiguration>? networkConfiguration,
    List<BedrockagentcoreBrowserRecording>? recording,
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
           if (browserSigning != null)
             'browser_signing': TfArg.literal([
               for (final e in browserSigning) e.encode(),
             ]),
           if (certificate != null)
             'certificate': TfArg.literal([
               for (final e in certificate) e.encode(),
             ]),
           if (enterprisePolicy != null)
             'enterprise_policy': TfArg.literal([
               for (final e in enterprisePolicy) e.encode(),
             ]),
           if (networkConfiguration != null)
             'network_configuration': TfArg.literal([
               for (final e in networkConfiguration) e.encode(),
             ]),
           if (recording != null)
             'recording': TfArg.literal([
               for (final e in recording) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_bedrockagentcore_browser';

  @override
  Set<String> get sensitiveFields => _awsBedrockagentcoreBrowserSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsBedrockagentcoreBrowser>`.
  RefTo<AwsBedrockagentcoreBrowser> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `browser_arn` attribute.
  TfRef<String> get browserArn => TfRef.attribute<String>(this, 'browser_arn');

  /// Reference to `browser_id` attribute.
  TfRef<String> get browserId => TfRef.attribute<String>(this, 'browser_id');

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
