// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../cloudwatch/aws_cloudwatch_log_group.dart' show AwsCloudwatchLogGroup;
import '../ecr/aws_ecr_repository.dart' show AwsEcrRepository;
import '../iam/aws_iam_role.dart' show AwsIamRole;
import '../imagebuilder/aws_imagebuilder_container_recipe.dart'
    show AwsImagebuilderContainerRecipe;
import '../imagebuilder/aws_imagebuilder_distribution_configuration.dart'
    show AwsImagebuilderDistributionConfiguration;
import '../imagebuilder/aws_imagebuilder_image_recipe.dart'
    show AwsImagebuilderImageRecipe;
import '../imagebuilder/aws_imagebuilder_infrastructure_configuration.dart'
    show AwsImagebuilderInfrastructureConfiguration;
import '../imagebuilder/aws_imagebuilder_workflow.dart'
    show AwsImagebuilderWorkflow;

/// Sensitive field paths for `aws_imagebuilder_image`.
const Set<String> _awsImagebuilderImageSensitive = <String>{};

/// Exactly one of `container_recipe_arn`, `image_recipe_arn` on `aws_imagebuilder_image`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.containerRecipeArn(...)`.
sealed class ImagebuilderImageRecipeArn {
  const ImagebuilderImageRecipeArn();

  /// Sets `container_recipe_arn`.
  const factory ImagebuilderImageRecipeArn.containerRecipeArn(
    RefTo<AwsImagebuilderContainerRecipe> containerRecipeArn,
  ) = ImagebuilderImageContainerRecipeArn;

  /// Sets `image_recipe_arn`.
  const factory ImagebuilderImageRecipeArn.imageRecipeArn(
    RefTo<AwsImagebuilderImageRecipe> imageRecipeArn,
  ) = ImagebuilderImageRecipeArnChoice;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();

  /// The resource arguments behind [encode], as the caller's
  /// [TfArg]s.
  @internal
  Map<String, TfArg<Object?>> get argMap;
}

/// The [ImagebuilderImageRecipeArn.containerRecipeArn] choice: sets `container_recipe_arn`.
final class ImagebuilderImageContainerRecipeArn
    extends ImagebuilderImageRecipeArn {
  const ImagebuilderImageContainerRecipeArn(this.containerRecipeArn);

  final RefTo<AwsImagebuilderContainerRecipe> containerRecipeArn;

  @internal
  @override
  String get blockKey => 'container_recipe_arn';

  @internal
  @override
  Map<String, Object?> encode() => {
    'container_recipe_arn': containerRecipeArn.encodeAs('arn').toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'container_recipe_arn': containerRecipeArn.encodeAs('arn'),
  };
}

/// The [ImagebuilderImageRecipeArn.imageRecipeArn] choice: sets `image_recipe_arn`.
final class ImagebuilderImageRecipeArnChoice
    extends ImagebuilderImageRecipeArn {
  const ImagebuilderImageRecipeArnChoice(this.imageRecipeArn);

  final RefTo<AwsImagebuilderImageRecipe> imageRecipeArn;

  @internal
  @override
  String get blockKey => 'image_recipe_arn';

  @internal
  @override
  Map<String, Object?> encode() => {
    'image_recipe_arn': imageRecipeArn.encodeAs('arn').toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'image_recipe_arn': imageRecipeArn.encodeAs('arn'),
  };
}

/// Typed helper for the `image_scanning_configuration` block of
/// `aws_imagebuilder_image` (derived from provider schema).
@immutable
final class ImagebuilderImageScanningConfiguration {
  const ImagebuilderImageScanningConfiguration({
    this.imageScanningEnabled,
    this.ecrConfiguration,
  });

  final TfArg<bool>? imageScanningEnabled;

  final ImagebuilderImageEcrConfiguration? ecrConfiguration;

  @internal
  Map<String, Object?> encode() => {
    'image_scanning_enabled': ?imageScanningEnabled?.toTfJson(),
    'ecr_configuration': ?ecrConfiguration?.encode(),
  };
}

/// Typed helper for the `image_scanning_configuration.ecr_configuration` block of
/// `aws_imagebuilder_image` (derived from provider schema).
@immutable
final class ImagebuilderImageEcrConfiguration {
  const ImagebuilderImageEcrConfiguration({
    this.containerTags,
    this.repositoryName,
  });

  final TfArg<List<String>>? containerTags;

  final RefTo<AwsEcrRepository>? repositoryName;

  @internal
  Map<String, Object?> encode() => {
    'container_tags': ?containerTags?.toTfJson(),
    'repository_name': ?repositoryName?.encodeAs('name').toTfJson(),
  };
}

/// Typed helper for the `image_tests_configuration` block of
/// `aws_imagebuilder_image` (derived from provider schema).
@immutable
final class ImagebuilderImageTestsConfiguration {
  const ImagebuilderImageTestsConfiguration({
    this.imageTestsEnabled,
    this.timeoutMinutes,
  });

  final TfArg<bool>? imageTestsEnabled;

  final TfArg<num>? timeoutMinutes;

  @internal
  Map<String, Object?> encode() => {
    'image_tests_enabled': ?imageTestsEnabled?.toTfJson(),
    'timeout_minutes': ?timeoutMinutes?.toTfJson(),
  };
}

/// Typed helper for the `logging_configuration` block of
/// `aws_imagebuilder_image` (derived from provider schema).
@immutable
final class ImagebuilderImageLoggingConfiguration {
  const ImagebuilderImageLoggingConfiguration({required this.logGroupName});

  final RefTo<AwsCloudwatchLogGroup> logGroupName;

  @internal
  Map<String, Object?> encode() => {
    'log_group_name': logGroupName.encodeAs('name').toTfJson(),
  };
}

/// Typed helper for the `workflow` block of
/// `aws_imagebuilder_image` (derived from provider schema).
@immutable
final class ImagebuilderImageWorkflow {
  const ImagebuilderImageWorkflow({
    this.onFailure,
    this.parallelGroup,
    required this.workflowArn,
    this.parameter,
  });

  final ImagebuilderImageOnFailure? onFailure;

  final TfArg<String>? parallelGroup;

  final RefTo<AwsImagebuilderWorkflow> workflowArn;

  final List<ImagebuilderImageParameter>? parameter;

  @internal
  Map<String, Object?> encode() => {
    'on_failure': ?onFailure?.toTfJson(),
    'parallel_group': ?parallelGroup?.toTfJson(),
    'workflow_arn': workflowArn.encodeAs('arn').toTfJson(),
    if (parameter != null)
      'parameter': [for (final e in parameter!) e.encode()],
  };
}

/// `on_failure` — derived from the provider schema description.
extension type const ImagebuilderImageOnFailure._(TfArg<String> _)
    implements TfArg<String> {
  ImagebuilderImageOnFailure.variable(String name)
    : this._(TfArg.variable(name));
  ImagebuilderImageOnFailure.expression(String template)
    : this._(TfArg.expression(template));
  const ImagebuilderImageOnFailure.arg(TfArg<String> arg) : this._(arg);

  static const continueCase = ImagebuilderImageOnFailure._(
    TfArgLiteral('CONTINUE'),
  );
  static const abort = ImagebuilderImageOnFailure._(TfArgLiteral('ABORT'));

  static const List<ImagebuilderImageOnFailure> values = [continueCase, abort];
}

/// Typed helper for the `workflow.parameter` block of
/// `aws_imagebuilder_image` (derived from provider schema).
@immutable
final class ImagebuilderImageParameter {
  const ImagebuilderImageParameter({required this.name, required this.value});

  final TfArg<String> name;

  final TfArg<String> value;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'value': value.toTfJson(),
  };
}

/// Factory wrapper for `aws_imagebuilder_image`.
final class AwsImagebuilderImage extends Resource {
  AwsImagebuilderImage(
    super.localName, {
    required ImagebuilderImageRecipeArn recipeArn,
    RefTo<AwsImagebuilderDistributionConfiguration>?
    distributionConfigurationArn,
    TfArg<bool>? enhancedImageMetadataEnabled,
    RefTo<AwsIamRole>? executionRole,
    required RefTo<AwsImagebuilderInfrastructureConfiguration>
    infrastructureConfigurationArn,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    ImagebuilderImageScanningConfiguration? imageScanningConfiguration,
    ImagebuilderImageTestsConfiguration? imageTestsConfiguration,
    ImagebuilderImageLoggingConfiguration? loggingConfiguration,
    List<ImagebuilderImageWorkflow>? workflow,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...recipeArn.argMap,
           'distribution_configuration_arn': ?distributionConfigurationArn
               ?.encodeAs('arn'),
           'enhanced_image_metadata_enabled': ?enhancedImageMetadataEnabled,
           'execution_role': ?executionRole?.encodeAs('arn'),
           'infrastructure_configuration_arn': infrastructureConfigurationArn
               .encodeAs('arn'),
           'region': ?region,
           'tags': ?tags,
           if (imageScanningConfiguration != null)
             'image_scanning_configuration': TfArg.literal(
               imageScanningConfiguration.encode(),
             ),
           if (imageTestsConfiguration != null)
             'image_tests_configuration': TfArg.literal(
               imageTestsConfiguration.encode(),
             ),
           if (loggingConfiguration != null)
             'logging_configuration': TfArg.literal(
               loggingConfiguration.encode(),
             ),
           if (workflow != null)
             'workflow': TfArg.literal([for (final e in workflow) e.encode()]),
         },
       );

  static const String tfType = 'aws_imagebuilder_image';

  @override
  Set<String> get sensitiveFields => _awsImagebuilderImageSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsImagebuilderImage>`.
  RefTo<AwsImagebuilderImage> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `date_created` attribute.
  TfRef<String> get dateCreated =>
      TfRef.attribute<String>(this, 'date_created');

  /// Reference to `os_version` attribute.
  TfRef<String> get osVersion => TfRef.attribute<String>(this, 'os_version');

  /// Reference to `output_resources` attribute.
  TfRef<List<Map<String, Object?>>> get outputResources =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'output_resources');

  /// Reference to `platform` attribute.
  TfRef<String> get platform => TfRef.attribute<String>(this, 'platform');

  /// Reference to `version` attribute.
  TfRef<String> get version => TfRef.attribute<String>(this, 'version');

  /// Reference to `container_recipe_arn` attribute.
  TfRef<String> get containerRecipeArn =>
      TfRef.attribute<String>(this, 'container_recipe_arn');

  /// Reference to `distribution_configuration_arn` attribute.
  TfRef<String> get distributionConfigurationArn =>
      TfRef.attribute<String>(this, 'distribution_configuration_arn');

  /// Reference to `enhanced_image_metadata_enabled` attribute.
  TfRef<bool> get enhancedImageMetadataEnabled =>
      TfRef.attribute<bool>(this, 'enhanced_image_metadata_enabled');

  /// Reference to `execution_role` attribute.
  TfRef<String> get executionRole =>
      TfRef.attribute<String>(this, 'execution_role');

  /// Reference to `image_recipe_arn` attribute.
  TfRef<String> get imageRecipeArn =>
      TfRef.attribute<String>(this, 'image_recipe_arn');

  /// Reference to `infrastructure_configuration_arn` attribute.
  TfRef<String> get infrastructureConfigurationArn =>
      TfRef.attribute<String>(this, 'infrastructure_configuration_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
