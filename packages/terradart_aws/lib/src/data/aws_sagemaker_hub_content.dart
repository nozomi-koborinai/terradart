// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../sagemaker/aws_sagemaker_hub.dart' show AwsSagemakerHub;
import '../sagemaker/aws_sagemaker_hub_content_reference.dart'
    show AwsSagemakerHubContentReference;

/// Sensitive field paths for `aws_sagemaker_hub_content`.
const Set<String> _awsSagemakerHubContentSensitive = <String>{};

/// Data Sagemaker Hub Content enum for `hub_content_type`.
extension type const DataSagemakerHubContentType._(TfArg<String> _)
    implements TfArg<String> {
  DataSagemakerHubContentType.variable(String name)
    : this._(TfArg.variable(name));
  DataSagemakerHubContentType.expression(String template)
    : this._(TfArg.expression(template));
  const DataSagemakerHubContentType.arg(TfArg<String> arg) : this._(arg);

  static const model = DataSagemakerHubContentType._(TfArgLiteral('Model'));
  static const notebook = DataSagemakerHubContentType._(
    TfArgLiteral('Notebook'),
  );
  static const modelReference = DataSagemakerHubContentType._(
    TfArgLiteral('ModelReference'),
  );
  static const dataSet = DataSagemakerHubContentType._(TfArgLiteral('DataSet'));
  static const jsonDoc = DataSagemakerHubContentType._(TfArgLiteral('JsonDoc'));

  static const List<DataSagemakerHubContentType> values = [
    model,
    notebook,
    modelReference,
    dataSet,
    jsonDoc,
  ];
}

/// Factory wrapper for `aws_sagemaker_hub_content`.
final class DataAwsSagemakerHubContent extends Data {
  DataAwsSagemakerHubContent(
    super.localName, {
    required RefTo<AwsSagemakerHubContentReference> hubContentName,
    required DataSagemakerHubContentType hubContentType,
    TfArg<String>? hubContentVersion,
    required RefTo<AwsSagemakerHub> hubName,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'hub_content_name': hubContentName.encodeAs('hub_content_name'),
           'hub_content_type': hubContentType,
           'hub_content_version': ?hubContentVersion,
           'hub_name': hubName.encodeAs('hub_name'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_sagemaker_hub_content';

  @override
  Set<String> get sensitiveFields => _awsSagemakerHubContentSensitive;

  /// Reference to `creation_time` attribute.
  TfRef<String> get creationTime =>
      TfRef.attribute<String>(this, 'creation_time');

  /// Reference to `document_schema_version` attribute.
  TfRef<String> get documentSchemaVersion =>
      TfRef.attribute<String>(this, 'document_schema_version');

  /// Reference to `failure_reason` attribute.
  TfRef<String> get failureReason =>
      TfRef.attribute<String>(this, 'failure_reason');

  /// Reference to `hub_arn` attribute.
  TfRef<String> get hubArn => TfRef.attribute<String>(this, 'hub_arn');

  /// Reference to `hub_content_arn` attribute.
  TfRef<String> get hubContentArn =>
      TfRef.attribute<String>(this, 'hub_content_arn');

  /// Reference to `hub_content_dependency` attribute.
  TfRef<List<Map<String, Object?>>> get hubContentDependency =>
      TfRef.attribute<List<Map<String, Object?>>>(
        this,
        'hub_content_dependency',
      );

  /// Reference to `hub_content_description` attribute.
  TfRef<String> get hubContentDescription =>
      TfRef.attribute<String>(this, 'hub_content_description');

  /// Reference to `hub_content_display_name` attribute.
  TfRef<String> get hubContentDisplayName =>
      TfRef.attribute<String>(this, 'hub_content_display_name');

  /// Reference to `hub_content_document` attribute.
  TfRef<String> get hubContentDocument =>
      TfRef.attribute<String>(this, 'hub_content_document');

  /// Reference to `hub_content_markdown` attribute.
  TfRef<String> get hubContentMarkdown =>
      TfRef.attribute<String>(this, 'hub_content_markdown');

  /// Reference to `hub_content_search_keywords` attribute.
  TfRef<List<String>> get hubContentSearchKeywords =>
      TfRef.attribute<List<String>>(this, 'hub_content_search_keywords');

  /// Reference to `hub_content_status` attribute.
  TfRef<String> get hubContentStatus =>
      TfRef.attribute<String>(this, 'hub_content_status');

  /// Reference to `last_modified_time` attribute.
  TfRef<String> get lastModifiedTime =>
      TfRef.attribute<String>(this, 'last_modified_time');

  /// Reference to `reference_min_version` attribute.
  TfRef<String> get referenceMinVersion =>
      TfRef.attribute<String>(this, 'reference_min_version');

  /// Reference to `sagemaker_public_hub_content_arn` attribute.
  TfRef<String> get sagemakerPublicHubContentArn =>
      TfRef.attribute<String>(this, 'sagemaker_public_hub_content_arn');

  /// Reference to `support_status` attribute.
  TfRef<String> get supportStatus =>
      TfRef.attribute<String>(this, 'support_status');

  /// Reference to `versioned_hub_content_arn` attribute.
  TfRef<String> get versionedHubContentArn =>
      TfRef.attribute<String>(this, 'versioned_hub_content_arn');

  /// Reference to `hub_content_name` attribute.
  TfRef<String> get hubContentName =>
      TfRef.attribute<String>(this, 'hub_content_name');

  /// Reference to `hub_content_type` attribute.
  TfRef<String> get hubContentType =>
      TfRef.attribute<String>(this, 'hub_content_type');

  /// Reference to `hub_content_version` attribute.
  TfRef<String> get hubContentVersion =>
      TfRef.attribute<String>(this, 'hub_content_version');

  /// Reference to `hub_name` attribute.
  TfRef<String> get hubName => TfRef.attribute<String>(this, 'hub_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
