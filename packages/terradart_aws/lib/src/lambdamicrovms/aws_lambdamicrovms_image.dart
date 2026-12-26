// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../iam/aws_iam_role.dart' show AwsIamRole;

/// Sensitive field paths for `aws_lambdamicrovms_image`.
const Set<String> _awsLambdamicrovmsImageSensitive = <String>{};

/// Lambdamicrovms Image Additional Os enum for `additional_os_capabilities`.
extension type const LambdamicrovmsImageAdditionalOsCapabilities._(
  TfArg<String> _
)
    implements TfArg<String> {
  LambdamicrovmsImageAdditionalOsCapabilities.variable(String name)
    : this._(TfArg.variable(name));
  LambdamicrovmsImageAdditionalOsCapabilities.expression(String template)
    : this._(TfArg.expression(template));
  const LambdamicrovmsImageAdditionalOsCapabilities.arg(TfArg<String> arg)
    : this._(arg);
  LambdamicrovmsImageAdditionalOsCapabilities.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const all = LambdamicrovmsImageAdditionalOsCapabilities._(
    TfArgLiteral('ALL'),
  );

  static const List<LambdamicrovmsImageAdditionalOsCapabilities> values = [all];
}

/// Typed helper for the `code_artifact` block of
/// `aws_lambdamicrovms_image` (derived from provider schema).
@immutable
final class LambdamicrovmsImageCodeArtifact {
  const LambdamicrovmsImageCodeArtifact({required this.uri});

  final TfArg<String> uri;

  @internal
  Map<String, Object?> encode() => {'uri': uri.toTfJson()};
}

/// Typed helper for the `cpu_configuration` block of
/// `aws_lambdamicrovms_image` (derived from provider schema).
@immutable
final class LambdamicrovmsImageCpuConfiguration {
  const LambdamicrovmsImageCpuConfiguration({required this.architecture});

  final LambdamicrovmsImageArchitecture architecture;

  @internal
  Map<String, Object?> encode() => {'architecture': architecture.toTfJson()};
}

/// `architecture` — derived from the provider schema description.
extension type const LambdamicrovmsImageArchitecture._(TfArg<String> _)
    implements TfArg<String> {
  LambdamicrovmsImageArchitecture.variable(String name)
    : this._(TfArg.variable(name));
  LambdamicrovmsImageArchitecture.expression(String template)
    : this._(TfArg.expression(template));
  const LambdamicrovmsImageArchitecture.arg(TfArg<String> arg) : this._(arg);

  static const arm64 = LambdamicrovmsImageArchitecture._(
    TfArgLiteral('ARM_64'),
  );

  static const List<LambdamicrovmsImageArchitecture> values = [arm64];
}

/// Factory wrapper for `aws_lambdamicrovms_image`.
final class AwsLambdamicrovmsImage extends Resource {
  AwsLambdamicrovmsImage(
    super.localName, {
    List<LambdamicrovmsImageAdditionalOsCapabilities>? additionalOsCapabilities,
    required TfArg<String> baseImageArn,
    TfArg<String>? baseImageVersion,
    required RefTo<AwsIamRole> buildRoleArn,
    TfArg<String>? description,
    TfArg<List<String>>? egressNetworkConnectors,
    TfArg<Map<String, String>>? environmentVariables,
    required TfArg<String> name,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    List<LambdamicrovmsImageCodeArtifact>? codeArtifact,
    List<LambdamicrovmsImageCpuConfiguration>? cpuConfiguration,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'additional_os_capabilities': ?additionalOsCapabilities?.encode(),
           'base_image_arn': baseImageArn,
           'base_image_version': ?baseImageVersion,
           'build_role_arn': buildRoleArn.encodeAs('arn'),
           'description': ?description,
           'egress_network_connectors': ?egressNetworkConnectors,
           'environment_variables': ?environmentVariables,
           'name': name,
           'region': ?region,
           'tags': ?tags,
           if (codeArtifact != null)
             'code_artifact': TfArg.literal([
               for (final e in codeArtifact) e.encode(),
             ]),
           if (cpuConfiguration != null)
             'cpu_configuration': TfArg.literal([
               for (final e in cpuConfiguration) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_lambdamicrovms_image';

  @override
  Set<String> get sensitiveFields => _awsLambdamicrovmsImageSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsLambdamicrovmsImage>`.
  RefTo<AwsLambdamicrovmsImage> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `image_version` attribute.
  TfRef<String> get imageVersion =>
      TfRef.attribute<String>(this, 'image_version');

  /// Reference to `latest_active_image_version` attribute.
  TfRef<String> get latestActiveImageVersion =>
      TfRef.attribute<String>(this, 'latest_active_image_version');

  /// Reference to `latest_failed_image_version` attribute.
  TfRef<String> get latestFailedImageVersion =>
      TfRef.attribute<String>(this, 'latest_failed_image_version');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `tags_all` attribute.
  TfRef<Map<String, String>> get tagsAll =>
      TfRef.attribute<Map<String, String>>(this, 'tags_all');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `additional_os_capabilities` attribute.
  TfRef<List<String>> get additionalOsCapabilities =>
      TfRef.attribute<List<String>>(this, 'additional_os_capabilities');

  /// Reference to `base_image_arn` attribute.
  TfRef<String> get baseImageArn =>
      TfRef.attribute<String>(this, 'base_image_arn');

  /// Reference to `base_image_version` attribute.
  TfRef<String> get baseImageVersion =>
      TfRef.attribute<String>(this, 'base_image_version');

  /// Reference to `build_role_arn` attribute.
  TfRef<String> get buildRoleArn =>
      TfRef.attribute<String>(this, 'build_role_arn');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `egress_network_connectors` attribute.
  TfRef<List<String>> get egressNetworkConnectors =>
      TfRef.attribute<List<String>>(this, 'egress_network_connectors');

  /// Reference to `environment_variables` attribute.
  TfRef<Map<String, String>> get environmentVariables =>
      TfRef.attribute<Map<String, String>>(this, 'environment_variables');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
