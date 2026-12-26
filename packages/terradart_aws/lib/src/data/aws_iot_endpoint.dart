// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_iot_endpoint`.
const Set<String> _awsIotEndpointSensitive = <String>{};

/// Data Iot Endpoint enum for `endpoint_type`.
extension type const DataIotEndpointType._(TfArg<String> _)
    implements TfArg<String> {
  DataIotEndpointType.variable(String name) : this._(TfArg.variable(name));
  DataIotEndpointType.expression(String template)
    : this._(TfArg.expression(template));
  const DataIotEndpointType.arg(TfArg<String> arg) : this._(arg);

  static const iotCredentialProvider = DataIotEndpointType._(
    TfArgLiteral('iot:CredentialProvider'),
  );
  static const iotData = DataIotEndpointType._(TfArgLiteral('iot:Data'));
  static const iotDataAts = DataIotEndpointType._(TfArgLiteral('iot:Data-ATS'));
  static const iotJobs = DataIotEndpointType._(TfArgLiteral('iot:Jobs'));

  static const List<DataIotEndpointType> values = [
    iotCredentialProvider,
    iotData,
    iotDataAts,
    iotJobs,
  ];
}

/// Factory wrapper for `aws_iot_endpoint`.
final class DataAwsIotEndpoint extends Data {
  DataAwsIotEndpoint(
    super.localName, {
    DataIotEndpointType? endpointType,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'endpoint_type': ?endpointType, 'region': ?region},
       );

  static const String tfType = 'aws_iot_endpoint';

  @override
  Set<String> get sensitiveFields => _awsIotEndpointSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `endpoint_address` attribute.
  TfRef<String> get endpointAddress =>
      TfRef.attribute<String>(this, 'endpoint_address');

  /// Reference to `endpoint_type` attribute.
  TfRef<String> get endpointType =>
      TfRef.attribute<String>(this, 'endpoint_type');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
