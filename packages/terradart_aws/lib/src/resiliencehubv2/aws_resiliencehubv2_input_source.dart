// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../resiliencehubv2/aws_resiliencehubv2_service.dart'
    show AwsResiliencehubv2Service;

/// Sensitive field paths for `aws_resiliencehubv2_input_source`.
const Set<String> _awsResiliencehubv2InputSourceSensitive = <String>{};

/// Exactly one of `cfn_stack_arn`, `design_file_s3_url`, `eks`, `resource_tag`, `tf_state_file_url` on the `resource_configuration` block of `aws_resiliencehubv2_input_source`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.cfnStackArn(...)`.
sealed class Resiliencehubv2InputSourceResourceConfiguration {
  const Resiliencehubv2InputSourceResourceConfiguration();

  /// Sets `cfn_stack_arn`.
  const factory Resiliencehubv2InputSourceResourceConfiguration.cfnStackArn(
    TfArg<String> cfnStackArn,
  ) = Resiliencehubv2InputSourceResourceConfigurationCfnStackArn;

  /// Sets `design_file_s3_url`.
  const factory Resiliencehubv2InputSourceResourceConfiguration.designFileS3Url(
    TfArg<String> designFileS3Url,
  ) = Resiliencehubv2InputSourceResourceConfigurationDesignFileS3Url;

  /// Sets `eks`.
  const factory Resiliencehubv2InputSourceResourceConfiguration.eks(
    List<Resiliencehubv2InputSourceEks> eks,
  ) = Resiliencehubv2InputSourceResourceConfigurationEks;

  /// Sets `resource_tag`.
  const factory Resiliencehubv2InputSourceResourceConfiguration.resourceTag(
    List<Resiliencehubv2InputSourceResourceTag> resourceTag,
  ) = Resiliencehubv2InputSourceResourceConfigurationResourceTag;

  /// Sets `tf_state_file_url`.
  const factory Resiliencehubv2InputSourceResourceConfiguration.tfStateFileUrl(
    TfArg<String> tfStateFileUrl,
  ) = Resiliencehubv2InputSourceResourceConfigurationTfStateFileUrl;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [Resiliencehubv2InputSourceResourceConfiguration.cfnStackArn] choice: sets `cfn_stack_arn`.
final class Resiliencehubv2InputSourceResourceConfigurationCfnStackArn
    extends Resiliencehubv2InputSourceResourceConfiguration {
  const Resiliencehubv2InputSourceResourceConfigurationCfnStackArn(
    this.cfnStackArn,
  );

  final TfArg<String> cfnStackArn;

  @internal
  @override
  String get blockKey => 'cfn_stack_arn';

  @internal
  @override
  Map<String, Object?> encode() => {'cfn_stack_arn': cfnStackArn.toTfJson()};
}

/// The [Resiliencehubv2InputSourceResourceConfiguration.designFileS3Url] choice: sets `design_file_s3_url`.
final class Resiliencehubv2InputSourceResourceConfigurationDesignFileS3Url
    extends Resiliencehubv2InputSourceResourceConfiguration {
  const Resiliencehubv2InputSourceResourceConfigurationDesignFileS3Url(
    this.designFileS3Url,
  );

  final TfArg<String> designFileS3Url;

  @internal
  @override
  String get blockKey => 'design_file_s3_url';

  @internal
  @override
  Map<String, Object?> encode() => {
    'design_file_s3_url': designFileS3Url.toTfJson(),
  };
}

/// The [Resiliencehubv2InputSourceResourceConfiguration.eks] choice: sets `eks`.
final class Resiliencehubv2InputSourceResourceConfigurationEks
    extends Resiliencehubv2InputSourceResourceConfiguration {
  const Resiliencehubv2InputSourceResourceConfigurationEks(this.eks);

  final List<Resiliencehubv2InputSourceEks> eks;

  @internal
  @override
  String get blockKey => 'eks';

  @internal
  @override
  Map<String, Object?> encode() => {
    'eks': [for (final e in eks) e.encode()],
  };
}

/// The [Resiliencehubv2InputSourceResourceConfiguration.resourceTag] choice: sets `resource_tag`.
final class Resiliencehubv2InputSourceResourceConfigurationResourceTag
    extends Resiliencehubv2InputSourceResourceConfiguration {
  const Resiliencehubv2InputSourceResourceConfigurationResourceTag(
    this.resourceTag,
  );

  final List<Resiliencehubv2InputSourceResourceTag> resourceTag;

  @internal
  @override
  String get blockKey => 'resource_tag';

  @internal
  @override
  Map<String, Object?> encode() => {
    'resource_tag': [for (final e in resourceTag) e.encode()],
  };
}

/// The [Resiliencehubv2InputSourceResourceConfiguration.tfStateFileUrl] choice: sets `tf_state_file_url`.
final class Resiliencehubv2InputSourceResourceConfigurationTfStateFileUrl
    extends Resiliencehubv2InputSourceResourceConfiguration {
  const Resiliencehubv2InputSourceResourceConfigurationTfStateFileUrl(
    this.tfStateFileUrl,
  );

  final TfArg<String> tfStateFileUrl;

  @internal
  @override
  String get blockKey => 'tf_state_file_url';

  @internal
  @override
  Map<String, Object?> encode() => {
    'tf_state_file_url': tfStateFileUrl.toTfJson(),
  };
}

/// Typed helper for the `resource_configuration.eks` block of
/// `aws_resiliencehubv2_input_source` (derived from provider schema).
@immutable
final class Resiliencehubv2InputSourceEks {
  const Resiliencehubv2InputSourceEks({
    required this.clusterArn,
    required this.namespaces,
    this.labelSelector,
  });

  final TfArg<String> clusterArn;

  final TfArg<List<String>> namespaces;

  final List<Resiliencehubv2InputSourceLabelSelector>? labelSelector;

  @internal
  Map<String, Object?> encode() => {
    'cluster_arn': clusterArn.toTfJson(),
    'namespaces': namespaces.toTfJson(),
    if (labelSelector != null)
      'label_selector': [for (final e in labelSelector!) e.encode()],
  };
}

/// Typed helper for the `resource_configuration.eks.label_selector` block of
/// `aws_resiliencehubv2_input_source` (derived from provider schema).
@immutable
final class Resiliencehubv2InputSourceLabelSelector {
  const Resiliencehubv2InputSourceLabelSelector({
    this.matchLabels,
    this.matchExpressions,
  });

  final TfArg<Map<String, String>>? matchLabels;

  final List<Resiliencehubv2InputSourceMatchExpressions>? matchExpressions;

  @internal
  Map<String, Object?> encode() => {
    'match_labels': ?matchLabels?.toTfJson(),
    if (matchExpressions != null)
      'match_expressions': [for (final e in matchExpressions!) e.encode()],
  };
}

/// Typed helper for the `resource_configuration.eks.label_selector.match_expressions` block of
/// `aws_resiliencehubv2_input_source` (derived from provider schema).
@immutable
final class Resiliencehubv2InputSourceMatchExpressions {
  const Resiliencehubv2InputSourceMatchExpressions({
    required this.key,
    required this.operator,
    this.values,
  });

  final TfArg<String> key;

  final Resiliencehubv2InputSourceOperator operator;

  final TfArg<List<String>>? values;

  @internal
  Map<String, Object?> encode() => {
    'key': key.toTfJson(),
    'operator': operator.toTfJson(),
    'values': ?values?.toTfJson(),
  };
}

/// `operator` — derived from the provider schema description.
extension type const Resiliencehubv2InputSourceOperator._(TfArg<String> _)
    implements TfArg<String> {
  Resiliencehubv2InputSourceOperator.variable(String name)
    : this._(TfArg.variable(name));
  Resiliencehubv2InputSourceOperator.expression(String template)
    : this._(TfArg.expression(template));
  const Resiliencehubv2InputSourceOperator.arg(TfArg<String> arg) : this._(arg);

  static const inCase = Resiliencehubv2InputSourceOperator._(
    TfArgLiteral('IN'),
  );
  static const notIn = Resiliencehubv2InputSourceOperator._(
    TfArgLiteral('NOT_IN'),
  );
  static const exists = Resiliencehubv2InputSourceOperator._(
    TfArgLiteral('EXISTS'),
  );
  static const doesNotExist = Resiliencehubv2InputSourceOperator._(
    TfArgLiteral('DOES_NOT_EXIST'),
  );

  static const List<Resiliencehubv2InputSourceOperator> values = [
    inCase,
    notIn,
    exists,
    doesNotExist,
  ];
}

/// Typed helper for the `resource_configuration.resource_tag` block of
/// `aws_resiliencehubv2_input_source` (derived from provider schema).
@immutable
final class Resiliencehubv2InputSourceResourceTag {
  const Resiliencehubv2InputSourceResourceTag({
    required this.key,
    required this.values,
  });

  final TfArg<String> key;

  final TfArg<List<String>> values;

  @internal
  Map<String, Object?> encode() => {
    'key': key.toTfJson(),
    'values': values.toTfJson(),
  };
}

/// Factory wrapper for `aws_resiliencehubv2_input_source`.
final class AwsResiliencehubv2InputSource extends Resource {
  AwsResiliencehubv2InputSource(
    super.localName, {
    TfArg<String>? region,
    required RefTo<AwsResiliencehubv2Service> serviceArn,
    List<Resiliencehubv2InputSourceResourceConfiguration>?
    resourceConfiguration,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'service_arn': serviceArn.encodeAs('arn'),
           if (resourceConfiguration != null)
             'resource_configuration': TfArg.literal([
               for (final e in resourceConfiguration) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_resiliencehubv2_input_source';

  @override
  Set<String> get sensitiveFields => _awsResiliencehubv2InputSourceSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsResiliencehubv2InputSource>`.
  RefTo<AwsResiliencehubv2InputSource> get ref => RefTo.of(this);

  /// Reference to `input_source_id` attribute.
  TfRef<String> get inputSourceId =>
      TfRef.attribute<String>(this, 'input_source_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `service_arn` attribute.
  TfRef<String> get serviceArn => TfRef.attribute<String>(this, 'service_arn');
}
