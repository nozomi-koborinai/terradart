// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../datasync/aws_datasync_agent.dart' show AwsDatasyncAgent;

/// Sensitive field paths for `aws_datasync_location_object_storage`.
const Set<String> _awsDatasyncLocationObjectStorageSensitive = <String>{
  'secret_key',
};

/// Datasync Location Object Storage Server enum for `server_protocol`.
extension type const DatasyncLocationObjectStorageServerProtocol._(
  TfArg<String> _
)
    implements TfArg<String> {
  DatasyncLocationObjectStorageServerProtocol.variable(String name)
    : this._(TfArg.variable(name));
  DatasyncLocationObjectStorageServerProtocol.expression(String template)
    : this._(TfArg.expression(template));
  const DatasyncLocationObjectStorageServerProtocol.arg(TfArg<String> arg)
    : this._(arg);

  static const https = DatasyncLocationObjectStorageServerProtocol._(
    TfArgLiteral('HTTPS'),
  );
  static const http = DatasyncLocationObjectStorageServerProtocol._(
    TfArgLiteral('HTTP'),
  );

  static const List<DatasyncLocationObjectStorageServerProtocol> values = [
    https,
    http,
  ];
}

/// Factory wrapper for `aws_datasync_location_object_storage`.
final class AwsDatasyncLocationObjectStorage extends Resource {
  AwsDatasyncLocationObjectStorage(
    super.localName, {
    TfArg<String>? accessKey,
    TfArg<List<RefTo<AwsDatasyncAgent>>>? agentArns,
    required TfArg<String> bucketName,
    TfArg<String>? region,
    Sensitive<String>? secretKey,
    TfArg<String>? serverCertificate,
    required TfArg<String> serverHostname,
    TfArg<num>? serverPort,
    DatasyncLocationObjectStorageServerProtocol? serverProtocol,
    TfArg<String>? subdirectory,
    TfArg<Map<String, String>>? tags,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'access_key': ?accessKey,
           'agent_arns': ?agentArns?.encodeAs('arn'),
           'bucket_name': bucketName,
           'region': ?region,
           'secret_key': ?secretKey,
           'server_certificate': ?serverCertificate,
           'server_hostname': serverHostname,
           'server_port': ?serverPort,
           'server_protocol': ?serverProtocol,
           'subdirectory': ?subdirectory,
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_datasync_location_object_storage';

  @override
  Set<String> get sensitiveFields => _awsDatasyncLocationObjectStorageSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsDatasyncLocationObjectStorage>`.
  RefTo<AwsDatasyncLocationObjectStorage> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `uri` attribute.
  TfRef<String> get uri => TfRef.attribute<String>(this, 'uri');

  /// Reference to `access_key` attribute.
  TfRef<String> get accessKey => TfRef.attribute<String>(this, 'access_key');

  /// Reference to `agent_arns` attribute.
  TfRef<List<String>> get agentArns =>
      TfRef.attribute<List<String>>(this, 'agent_arns');

  /// Reference to `bucket_name` attribute.
  TfRef<String> get bucketName => TfRef.attribute<String>(this, 'bucket_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `secret_key` attribute.
  TfRef<String> get secretKey => TfRef.attribute<String>(this, 'secret_key');

  /// Reference to `server_certificate` attribute.
  TfRef<String> get serverCertificate =>
      TfRef.attribute<String>(this, 'server_certificate');

  /// Reference to `server_hostname` attribute.
  TfRef<String> get serverHostname =>
      TfRef.attribute<String>(this, 'server_hostname');

  /// Reference to `server_port` attribute.
  TfRef<num> get serverPort => TfRef.attribute<num>(this, 'server_port');

  /// Reference to `server_protocol` attribute.
  TfRef<String> get serverProtocol =>
      TfRef.attribute<String>(this, 'server_protocol');

  /// Reference to `subdirectory` attribute.
  TfRef<String> get subdirectory =>
      TfRef.attribute<String>(this, 'subdirectory');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
