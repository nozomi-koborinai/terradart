// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../opensearch/aws_opensearch_outbound_connection.dart'
    show AwsOpensearchOutboundConnection;

/// Sensitive field paths for `aws_opensearch_inbound_connection_accepter`.
const Set<String> _awsOpensearchInboundConnectionAccepterSensitive = <String>{};

/// Factory wrapper for `aws_opensearch_inbound_connection_accepter`.
final class AwsOpensearchInboundConnectionAccepter extends Resource {
  AwsOpensearchInboundConnectionAccepter(
    super.localName, {
    required RefTo<AwsOpensearchOutboundConnection> connectionId,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'connection_id': connectionId.encodeAs('id'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_opensearch_inbound_connection_accepter';

  @override
  Set<String> get sensitiveFields =>
      _awsOpensearchInboundConnectionAccepterSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsOpensearchInboundConnectionAccepter>`.
  RefTo<AwsOpensearchInboundConnectionAccepter> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `connection_status` attribute.
  TfRef<String> get connectionStatus =>
      TfRef.attribute<String>(this, 'connection_status');

  /// Reference to `connection_id` attribute.
  TfRef<String> get connectionId =>
      TfRef.attribute<String>(this, 'connection_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
