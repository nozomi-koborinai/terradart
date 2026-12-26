// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_redshift_producer_data_shares`.
const Set<String> _awsRedshiftProducerDataSharesSensitive = <String>{};

/// Data Redshift Producer Data Shares enum for `status`.
extension type const DataRedshiftProducerDataSharesStatus._(TfArg<String> _)
    implements TfArg<String> {
  DataRedshiftProducerDataSharesStatus.variable(String name)
    : this._(TfArg.variable(name));
  DataRedshiftProducerDataSharesStatus.expression(String template)
    : this._(TfArg.expression(template));
  const DataRedshiftProducerDataSharesStatus.arg(TfArg<String> arg)
    : this._(arg);

  static const active = DataRedshiftProducerDataSharesStatus._(
    TfArgLiteral('ACTIVE'),
  );
  static const authorized = DataRedshiftProducerDataSharesStatus._(
    TfArgLiteral('AUTHORIZED'),
  );
  static const pendingAuthorization = DataRedshiftProducerDataSharesStatus._(
    TfArgLiteral('PENDING_AUTHORIZATION'),
  );
  static const deauthorized = DataRedshiftProducerDataSharesStatus._(
    TfArgLiteral('DEAUTHORIZED'),
  );
  static const rejected = DataRedshiftProducerDataSharesStatus._(
    TfArgLiteral('REJECTED'),
  );

  static const List<DataRedshiftProducerDataSharesStatus> values = [
    active,
    authorized,
    pendingAuthorization,
    deauthorized,
    rejected,
  ];
}

/// Factory wrapper for `aws_redshift_producer_data_shares`.
final class DataAwsRedshiftProducerDataShares extends Data {
  DataAwsRedshiftProducerDataShares(
    super.localName, {
    required TfArg<String> producerArn,
    TfArg<String>? region,
    DataRedshiftProducerDataSharesStatus? status,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'producer_arn': producerArn,
           'region': ?region,
           'status': ?status,
         },
       );

  static const String tfType = 'aws_redshift_producer_data_shares';

  @override
  Set<String> get sensitiveFields => _awsRedshiftProducerDataSharesSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `data_shares` attribute.
  TfRef<List<Map<String, Object?>>> get dataShares =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'data_shares');

  /// Reference to `producer_arn` attribute.
  TfRef<String> get producerArn =>
      TfRef.attribute<String>(this, 'producer_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');
}
