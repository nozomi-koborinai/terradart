// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../quicksight/aws_quicksight_data_set.dart' show AwsQuicksightDataSet;

/// Sensitive field paths for `aws_quicksight_ingestion`.
const Set<String> _awsQuicksightIngestionSensitive = <String>{};

/// Quicksight Ingestion enum for `ingestion_type`.
extension type const QuicksightIngestionType._(TfArg<String> _)
    implements TfArg<String> {
  QuicksightIngestionType.variable(String name) : this._(TfArg.variable(name));
  QuicksightIngestionType.expression(String template)
    : this._(TfArg.expression(template));
  const QuicksightIngestionType.arg(TfArg<String> arg) : this._(arg);

  static const incrementalRefresh = QuicksightIngestionType._(
    TfArgLiteral('INCREMENTAL_REFRESH'),
  );
  static const fullRefresh = QuicksightIngestionType._(
    TfArgLiteral('FULL_REFRESH'),
  );

  static const List<QuicksightIngestionType> values = [
    incrementalRefresh,
    fullRefresh,
  ];
}

/// Factory wrapper for `aws_quicksight_ingestion`.
final class AwsQuicksightIngestion extends Resource {
  AwsQuicksightIngestion(
    super.localName, {
    TfArg<String>? awsAccountId,
    required RefTo<AwsQuicksightDataSet> dataSetId,
    required TfArg<String> ingestionId,
    required QuicksightIngestionType ingestionType,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'aws_account_id': ?awsAccountId,
           'data_set_id': dataSetId.encodeAs('data_set_id'),
           'ingestion_id': ingestionId,
           'ingestion_type': ingestionType,
           'region': ?region,
         },
       );

  static const String tfType = 'aws_quicksight_ingestion';

  @override
  Set<String> get sensitiveFields => _awsQuicksightIngestionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsQuicksightIngestion>`.
  RefTo<AwsQuicksightIngestion> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `ingestion_status` attribute.
  TfRef<String> get ingestionStatus =>
      TfRef.attribute<String>(this, 'ingestion_status');

  /// Reference to `aws_account_id` attribute.
  TfRef<String> get awsAccountId =>
      TfRef.attribute<String>(this, 'aws_account_id');

  /// Reference to `data_set_id` attribute.
  TfRef<String> get dataSetId => TfRef.attribute<String>(this, 'data_set_id');

  /// Reference to `ingestion_id` attribute.
  TfRef<String> get ingestionId =>
      TfRef.attribute<String>(this, 'ingestion_id');

  /// Reference to `ingestion_type` attribute.
  TfRef<String> get ingestionType =>
      TfRef.attribute<String>(this, 'ingestion_type');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
