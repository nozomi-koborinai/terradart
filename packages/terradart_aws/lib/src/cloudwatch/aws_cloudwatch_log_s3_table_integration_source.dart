// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../observabilityadmin/aws_observabilityadmin_s3_table_integration.dart'
    show AwsObservabilityadminS3TableIntegration;

/// Sensitive field paths for `aws_cloudwatch_log_s3_table_integration_source`.
const Set<String> _awsCloudwatchLogS3TableIntegrationSourceSensitive =
    <String>{};

/// Typed helper for the `data_source` block of
/// `aws_cloudwatch_log_s3_table_integration_source` (derived from provider schema).
@immutable
final class CloudwatchLogS3TableIntegrationSourceDataSource {
  const CloudwatchLogS3TableIntegrationSourceDataSource({
    required this.name,
    required this.type,
  });

  final TfArg<String> name;

  final TfArg<String> type;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'type': type.toTfJson(),
  };
}

/// Factory wrapper for `aws_cloudwatch_log_s3_table_integration_source`.
final class AwsCloudwatchLogS3TableIntegrationSource extends Resource {
  AwsCloudwatchLogS3TableIntegrationSource(
    super.localName, {
    required RefTo<AwsObservabilityadminS3TableIntegration> integrationArn,
    TfArg<String>? region,
    List<CloudwatchLogS3TableIntegrationSourceDataSource>? dataSource,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'integration_arn': integrationArn.encodeAs('arn'),
           'region': ?region,
           if (dataSource != null)
             'data_source': TfArg.literal([
               for (final e in dataSource) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_cloudwatch_log_s3_table_integration_source';

  @override
  Set<String> get sensitiveFields =>
      _awsCloudwatchLogS3TableIntegrationSourceSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsCloudwatchLogS3TableIntegrationSource>`.
  RefTo<AwsCloudwatchLogS3TableIntegrationSource> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `integration_arn` attribute.
  TfRef<String> get integrationArn =>
      TfRef.attribute<String>(this, 'integration_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
