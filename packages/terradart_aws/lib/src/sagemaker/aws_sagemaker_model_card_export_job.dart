// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../sagemaker/aws_sagemaker_model_card.dart' show AwsSagemakerModelCard;

/// Sensitive field paths for `aws_sagemaker_model_card_export_job`.
const Set<String> _awsSagemakerModelCardExportJobSensitive = <String>{};

/// Typed helper for the `output_config` block of
/// `aws_sagemaker_model_card_export_job` (derived from provider schema).
@immutable
final class SagemakerModelCardExportJobOutputConfig {
  const SagemakerModelCardExportJobOutputConfig({required this.s3OutputPath});

  final TfArg<String> s3OutputPath;

  @internal
  Map<String, Object?> encode() => {'s3_output_path': s3OutputPath.toTfJson()};
}

/// Factory wrapper for `aws_sagemaker_model_card_export_job`.
final class AwsSagemakerModelCardExportJob extends Resource {
  AwsSagemakerModelCardExportJob(
    super.localName, {
    required TfArg<String> modelCardExportJobName,
    required RefTo<AwsSagemakerModelCard> modelCardName,
    TfArg<num>? modelCardVersion,
    TfArg<String>? region,
    List<SagemakerModelCardExportJobOutputConfig>? outputConfig,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'model_card_export_job_name': modelCardExportJobName,
           'model_card_name': modelCardName.encodeAs('model_card_name'),
           'model_card_version': ?modelCardVersion,
           'region': ?region,
           if (outputConfig != null)
             'output_config': TfArg.literal([
               for (final e in outputConfig) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_sagemaker_model_card_export_job';

  @override
  Set<String> get sensitiveFields => _awsSagemakerModelCardExportJobSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsSagemakerModelCardExportJob>`.
  RefTo<AwsSagemakerModelCardExportJob> get ref => RefTo.of(this);

  /// Reference to `export_artifacts` attribute.
  TfRef<List<Map<String, Object?>>> get exportArtifacts =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'export_artifacts');

  /// Reference to `model_card_export_job_arn` attribute.
  TfRef<String> get modelCardExportJobArn =>
      TfRef.attribute<String>(this, 'model_card_export_job_arn');

  /// Reference to `model_card_export_job_name` attribute.
  TfRef<String> get modelCardExportJobName =>
      TfRef.attribute<String>(this, 'model_card_export_job_name');

  /// Reference to `model_card_name` attribute.
  TfRef<String> get modelCardName =>
      TfRef.attribute<String>(this, 'model_card_name');

  /// Reference to `model_card_version` attribute.
  TfRef<num> get modelCardVersion =>
      TfRef.attribute<num>(this, 'model_card_version');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
