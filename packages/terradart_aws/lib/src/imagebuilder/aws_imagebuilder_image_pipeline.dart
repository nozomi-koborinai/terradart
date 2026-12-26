// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../cloudwatch/aws_cloudwatch_log_group.dart' show AwsCloudwatchLogGroup;
import '../ecr/aws_ecr_repository.dart' show AwsEcrRepository;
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

/// Sensitive field paths for `aws_imagebuilder_image_pipeline`.
const Set<String> _awsImagebuilderImagePipelineSensitive = <String>{};

/// Imagebuilder Image Pipeline enum for `status`.
extension type const ImagebuilderImagePipelineStatus._(TfArg<String> _)
    implements TfArg<String> {
  ImagebuilderImagePipelineStatus.variable(String name)
    : this._(TfArg.variable(name));
  ImagebuilderImagePipelineStatus.expression(String template)
    : this._(TfArg.expression(template));
  const ImagebuilderImagePipelineStatus.arg(TfArg<String> arg) : this._(arg);

  static const disabled = ImagebuilderImagePipelineStatus._(
    TfArgLiteral('DISABLED'),
  );
  static const enabled = ImagebuilderImagePipelineStatus._(
    TfArgLiteral('ENABLED'),
  );

  static const List<ImagebuilderImagePipelineStatus> values = [
    disabled,
    enabled,
  ];
}

/// Exactly one of `container_recipe_arn`, `image_recipe_arn` on `aws_imagebuilder_image_pipeline`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.containerRecipeArn(...)`.
sealed class ImagebuilderImagePipelineRecipeArn {
  const ImagebuilderImagePipelineRecipeArn();

  /// Sets `container_recipe_arn`.
  const factory ImagebuilderImagePipelineRecipeArn.containerRecipeArn(
    RefTo<AwsImagebuilderContainerRecipe> containerRecipeArn,
  ) = ImagebuilderImagePipelineContainerRecipeArn;

  /// Sets `image_recipe_arn`.
  const factory ImagebuilderImagePipelineRecipeArn.imageRecipeArn(
    RefTo<AwsImagebuilderImageRecipe> imageRecipeArn,
  ) = ImagebuilderImagePipelineImageRecipeArn;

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

/// The [ImagebuilderImagePipelineRecipeArn.containerRecipeArn] choice: sets `container_recipe_arn`.
final class ImagebuilderImagePipelineContainerRecipeArn
    extends ImagebuilderImagePipelineRecipeArn {
  const ImagebuilderImagePipelineContainerRecipeArn(this.containerRecipeArn);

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

/// The [ImagebuilderImagePipelineRecipeArn.imageRecipeArn] choice: sets `image_recipe_arn`.
final class ImagebuilderImagePipelineImageRecipeArn
    extends ImagebuilderImagePipelineRecipeArn {
  const ImagebuilderImagePipelineImageRecipeArn(this.imageRecipeArn);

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
/// `aws_imagebuilder_image_pipeline` (derived from provider schema).
@immutable
final class ImagebuilderImagePipelineImageScanningConfiguration {
  const ImagebuilderImagePipelineImageScanningConfiguration({
    this.imageScanningEnabled,
    this.ecrConfiguration,
  });

  final TfArg<bool>? imageScanningEnabled;

  final ImagebuilderImagePipelineEcrConfiguration? ecrConfiguration;

  @internal
  Map<String, Object?> encode() => {
    'image_scanning_enabled': ?imageScanningEnabled?.toTfJson(),
    'ecr_configuration': ?ecrConfiguration?.encode(),
  };
}

/// Typed helper for the `image_scanning_configuration.ecr_configuration` block of
/// `aws_imagebuilder_image_pipeline` (derived from provider schema).
@immutable
final class ImagebuilderImagePipelineEcrConfiguration {
  const ImagebuilderImagePipelineEcrConfiguration({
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
/// `aws_imagebuilder_image_pipeline` (derived from provider schema).
@immutable
final class ImagebuilderImagePipelineImageTestsConfiguration {
  const ImagebuilderImagePipelineImageTestsConfiguration({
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
/// `aws_imagebuilder_image_pipeline` (derived from provider schema).
@immutable
final class ImagebuilderImagePipelineLoggingConfiguration {
  const ImagebuilderImagePipelineLoggingConfiguration({
    this.imageLogGroupName,
    this.pipelineLogGroupName,
  });

  final RefTo<AwsCloudwatchLogGroup>? imageLogGroupName;

  final RefTo<AwsCloudwatchLogGroup>? pipelineLogGroupName;

  @internal
  Map<String, Object?> encode() => {
    'image_log_group_name': ?imageLogGroupName?.encodeAs('name').toTfJson(),
    'pipeline_log_group_name': ?pipelineLogGroupName
        ?.encodeAs('name')
        .toTfJson(),
  };
}

/// Typed helper for the `schedule` block of
/// `aws_imagebuilder_image_pipeline` (derived from provider schema).
@immutable
final class ImagebuilderImagePipelineSchedule {
  const ImagebuilderImagePipelineSchedule({
    this.pipelineExecutionStartCondition,
    required this.scheduleExpression,
    this.timezone,
  });

  final ImagebuilderImagePipelineExecutionStartCondition?
  pipelineExecutionStartCondition;

  final TfArg<String> scheduleExpression;

  final TfArg<String>? timezone;

  @internal
  Map<String, Object?> encode() => {
    'pipeline_execution_start_condition': ?pipelineExecutionStartCondition
        ?.toTfJson(),
    'schedule_expression': scheduleExpression.toTfJson(),
    'timezone': ?timezone?.toTfJson(),
  };
}

/// `pipeline_execution_start_condition` — derived from the provider schema description.
extension type const ImagebuilderImagePipelineExecutionStartCondition._(
  TfArg<String> _
)
    implements TfArg<String> {
  ImagebuilderImagePipelineExecutionStartCondition.variable(String name)
    : this._(TfArg.variable(name));
  ImagebuilderImagePipelineExecutionStartCondition.expression(String template)
    : this._(TfArg.expression(template));
  const ImagebuilderImagePipelineExecutionStartCondition.arg(TfArg<String> arg)
    : this._(arg);

  static const expressionMatchOnly =
      ImagebuilderImagePipelineExecutionStartCondition._(
        TfArgLiteral('EXPRESSION_MATCH_ONLY'),
      );
  static const expressionMatchAndDependencyUpdatesAvailable =
      ImagebuilderImagePipelineExecutionStartCondition._(
        TfArgLiteral('EXPRESSION_MATCH_AND_DEPENDENCY_UPDATES_AVAILABLE'),
      );

  static const List<ImagebuilderImagePipelineExecutionStartCondition> values = [
    expressionMatchOnly,
    expressionMatchAndDependencyUpdatesAvailable,
  ];
}

/// Typed helper for the `workflow` block of
/// `aws_imagebuilder_image_pipeline` (derived from provider schema).
@immutable
final class ImagebuilderImagePipelineWorkflow {
  const ImagebuilderImagePipelineWorkflow({
    this.onFailure,
    this.parallelGroup,
    required this.workflowArn,
    this.parameter,
  });

  final ImagebuilderImagePipelineOnFailure? onFailure;

  final TfArg<String>? parallelGroup;

  final RefTo<AwsImagebuilderWorkflow> workflowArn;

  final List<ImagebuilderImagePipelineParameter>? parameter;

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
extension type const ImagebuilderImagePipelineOnFailure._(TfArg<String> _)
    implements TfArg<String> {
  ImagebuilderImagePipelineOnFailure.variable(String name)
    : this._(TfArg.variable(name));
  ImagebuilderImagePipelineOnFailure.expression(String template)
    : this._(TfArg.expression(template));
  const ImagebuilderImagePipelineOnFailure.arg(TfArg<String> arg) : this._(arg);

  static const continueCase = ImagebuilderImagePipelineOnFailure._(
    TfArgLiteral('CONTINUE'),
  );
  static const abort = ImagebuilderImagePipelineOnFailure._(
    TfArgLiteral('ABORT'),
  );

  static const List<ImagebuilderImagePipelineOnFailure> values = [
    continueCase,
    abort,
  ];
}

/// Typed helper for the `workflow.parameter` block of
/// `aws_imagebuilder_image_pipeline` (derived from provider schema).
@immutable
final class ImagebuilderImagePipelineParameter {
  const ImagebuilderImagePipelineParameter({
    required this.name,
    required this.value,
  });

  final TfArg<String> name;

  final TfArg<String> value;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'value': value.toTfJson(),
  };
}

/// Factory wrapper for `aws_imagebuilder_image_pipeline`.
final class AwsImagebuilderImagePipeline extends Resource {
  AwsImagebuilderImagePipeline(
    super.localName, {
    required ImagebuilderImagePipelineRecipeArn recipeArn,
    TfArg<String>? description,
    RefTo<AwsImagebuilderDistributionConfiguration>?
    distributionConfigurationArn,
    TfArg<bool>? enhancedImageMetadataEnabled,
    TfArg<String>? executionRole,
    required RefTo<AwsImagebuilderInfrastructureConfiguration>
    infrastructureConfigurationArn,
    required TfArg<String> name,
    TfArg<String>? region,
    ImagebuilderImagePipelineStatus? status,
    TfArg<Map<String, String>>? tags,
    ImagebuilderImagePipelineImageScanningConfiguration?
    imageScanningConfiguration,
    ImagebuilderImagePipelineImageTestsConfiguration? imageTestsConfiguration,
    ImagebuilderImagePipelineLoggingConfiguration? loggingConfiguration,
    ImagebuilderImagePipelineSchedule? schedule,
    List<ImagebuilderImagePipelineWorkflow>? workflow,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...recipeArn.argMap,
           'description': ?description,
           'distribution_configuration_arn': ?distributionConfigurationArn
               ?.encodeAs('arn'),
           'enhanced_image_metadata_enabled': ?enhancedImageMetadataEnabled,
           'execution_role': ?executionRole,
           'infrastructure_configuration_arn': infrastructureConfigurationArn
               .encodeAs('arn'),
           'name': name,
           'region': ?region,
           'status': ?status,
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
           if (schedule != null) 'schedule': TfArg.literal(schedule.encode()),
           if (workflow != null)
             'workflow': TfArg.literal([for (final e in workflow) e.encode()]),
         },
       );

  static const String tfType = 'aws_imagebuilder_image_pipeline';

  @override
  Set<String> get sensitiveFields => _awsImagebuilderImagePipelineSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsImagebuilderImagePipeline>`.
  RefTo<AwsImagebuilderImagePipeline> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `date_created` attribute.
  TfRef<String> get dateCreated =>
      TfRef.attribute<String>(this, 'date_created');

  /// Reference to `date_last_run` attribute.
  TfRef<String> get dateLastRun =>
      TfRef.attribute<String>(this, 'date_last_run');

  /// Reference to `date_next_run` attribute.
  TfRef<String> get dateNextRun =>
      TfRef.attribute<String>(this, 'date_next_run');

  /// Reference to `date_updated` attribute.
  TfRef<String> get dateUpdated =>
      TfRef.attribute<String>(this, 'date_updated');

  /// Reference to `platform` attribute.
  TfRef<String> get platform => TfRef.attribute<String>(this, 'platform');

  /// Reference to `container_recipe_arn` attribute.
  TfRef<String> get containerRecipeArn =>
      TfRef.attribute<String>(this, 'container_recipe_arn');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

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

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
