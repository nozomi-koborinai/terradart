// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_vpc.dart' show AwsVpc;
import '../odb/aws_odb_network.dart' show AwsOdbNetwork;

/// Sensitive field paths for `aws_odb_network_peering_connection`.
const Set<String> _awsOdbNetworkPeeringConnectionSensitive = <String>{};

/// Factory wrapper for `aws_odb_network_peering_connection`.
///
/// A peering connection between an ODB network and either another ODB network
/// or a customer-owned VPC.
final class AwsOdbNetworkPeeringConnection extends Resource {
  AwsOdbNetworkPeeringConnection(
    super.localName, {
    required TfArg<String> displayName,
    RefTo<AwsOdbNetwork>? odbNetworkArn,
    RefTo<AwsOdbNetwork>? odbNetworkId,
    TfArg<List<String>>? peerNetworkCidrs,
    required RefTo<AwsVpc> peerNetworkId,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'display_name': displayName,
           'odb_network_arn': ?odbNetworkArn?.encodeAs('arn'),
           'odb_network_id': ?odbNetworkId?.encodeAs('id'),
           'peer_network_cidrs': ?peerNetworkCidrs,
           'peer_network_id': peerNetworkId.encodeAs('id'),
           'region': ?region,
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_odb_network_peering_connection';

  @override
  Set<String> get sensitiveFields => _awsOdbNetworkPeeringConnectionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsOdbNetworkPeeringConnection>`.
  RefTo<AwsOdbNetworkPeeringConnection> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `odb_peering_connection_type` attribute.
  TfRef<String> get odbPeeringConnectionType =>
      TfRef.attribute<String>(this, 'odb_peering_connection_type');

  /// Reference to `peer_network_arn` attribute.
  TfRef<String> get peerNetworkArn =>
      TfRef.attribute<String>(this, 'peer_network_arn');

  /// Reference to `percent_progress` attribute.
  TfRef<num> get percentProgress =>
      TfRef.attribute<num>(this, 'percent_progress');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `status_reason` attribute.
  TfRef<String> get statusReason =>
      TfRef.attribute<String>(this, 'status_reason');

  /// Reference to `tags_all` attribute.
  TfRef<Map<String, String>> get tagsAll =>
      TfRef.attribute<Map<String, String>>(this, 'tags_all');

  /// Reference to `display_name` attribute.
  TfRef<String> get displayName =>
      TfRef.attribute<String>(this, 'display_name');

  /// Reference to `odb_network_arn` attribute.
  TfRef<String> get odbNetworkArn =>
      TfRef.attribute<String>(this, 'odb_network_arn');

  /// Reference to `odb_network_id` attribute.
  TfRef<String> get odbNetworkId =>
      TfRef.attribute<String>(this, 'odb_network_id');

  /// Reference to `peer_network_cidrs` attribute.
  TfRef<List<String>> get peerNetworkCidrs =>
      TfRef.attribute<List<String>>(this, 'peer_network_cidrs');

  /// Reference to `peer_network_id` attribute.
  TfRef<String> get peerNetworkId =>
      TfRef.attribute<String>(this, 'peer_network_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
