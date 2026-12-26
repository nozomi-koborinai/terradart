// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../cloudformation/aws_cloudformation_type.dart';

/// Sensitive field paths for `aws_cloudformation_type`.
const Set<String> _awsCloudformationTypeSensitive = <String>{};

/// Data Cloudformation enum for `type`.
extension type const DataCloudformationType._(TfArg<String> _)
    implements TfArg<String> {
  DataCloudformationType.variable(String name) : this._(TfArg.variable(name));
  DataCloudformationType.expression(String template)
    : this._(TfArg.expression(template));
  const DataCloudformationType.arg(TfArg<String> arg) : this._(arg);

  static const resource = DataCloudformationType._(TfArgLiteral('RESOURCE'));
  static const module = DataCloudformationType._(TfArgLiteral('MODULE'));
  static const hook = DataCloudformationType._(TfArgLiteral('HOOK'));

  static const List<DataCloudformationType> values = [resource, module, hook];
}

/// Factory wrapper for `aws_cloudformation_type`.
final class DataAwsCloudformationType extends Data {
  DataAwsCloudformationType(
    super.localName, {
    TfArg<String>? arn,
    TfArg<String>? region,
    DataCloudformationType? type,
    TfArg<String>? typeName,
    TfArg<String>? versionId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'arn': ?arn,
           'region': ?region,
           'type': ?type,
           'type_name': ?typeName,
           'version_id': ?versionId,
         },
       );

  static const String tfType = 'aws_cloudformation_type';

  @override
  Set<String> get sensitiveFields => _awsCloudformationTypeSensitive;

  /// A reference to the `aws_cloudformation_type` this data source reads, for
  /// arguments typed `RefTo<AwsCloudformationType>`.
  RefTo<AwsCloudformationType> get ref => refAs<AwsCloudformationType>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `default_version_id` attribute.
  TfRef<String> get defaultVersionId =>
      TfRef.attribute<String>(this, 'default_version_id');

  /// Reference to `deprecated_status` attribute.
  TfRef<String> get deprecatedStatus =>
      TfRef.attribute<String>(this, 'deprecated_status');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `documentation_url` attribute.
  TfRef<String> get documentationUrl =>
      TfRef.attribute<String>(this, 'documentation_url');

  /// Reference to `execution_role_arn` attribute.
  TfRef<String> get executionRoleArn =>
      TfRef.attribute<String>(this, 'execution_role_arn');

  /// Reference to `is_default_version` attribute.
  TfRef<bool> get isDefaultVersion =>
      TfRef.attribute<bool>(this, 'is_default_version');

  /// Reference to `logging_config` attribute.
  TfRef<List<Map<String, Object?>>> get loggingConfig =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'logging_config');

  /// Reference to `provisioning_type` attribute.
  TfRef<String> get provisioningType =>
      TfRef.attribute<String>(this, 'provisioning_type');

  /// Reference to `schema` attribute.
  TfRef<String> get schema => TfRef.attribute<String>(this, 'schema');

  /// Reference to `source_url` attribute.
  TfRef<String> get sourceUrl => TfRef.attribute<String>(this, 'source_url');

  /// Reference to `type_arn` attribute.
  TfRef<String> get typeArn => TfRef.attribute<String>(this, 'type_arn');

  /// Reference to `visibility` attribute.
  TfRef<String> get visibility => TfRef.attribute<String>(this, 'visibility');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');

  /// Reference to `type_name` attribute.
  TfRef<String> get typeName => TfRef.attribute<String>(this, 'type_name');

  /// Reference to `version_id` attribute.
  TfRef<String> get versionId => TfRef.attribute<String>(this, 'version_id');
}
