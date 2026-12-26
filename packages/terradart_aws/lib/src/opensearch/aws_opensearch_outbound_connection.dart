// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../opensearch/aws_opensearch_domain.dart' show AwsOpensearchDomain;

/// Sensitive field paths for `aws_opensearch_outbound_connection`.
const Set<String> _awsOpensearchOutboundConnectionSensitive = <String>{};

/// Opensearch Outbound Connection enum for `connection_mode`.
extension type const OpensearchOutboundConnectionMode._(TfArg<String> _)
    implements TfArg<String> {
  OpensearchOutboundConnectionMode.variable(String name)
    : this._(TfArg.variable(name));
  OpensearchOutboundConnectionMode.expression(String template)
    : this._(TfArg.expression(template));
  const OpensearchOutboundConnectionMode.arg(TfArg<String> arg) : this._(arg);

  static const direct = OpensearchOutboundConnectionMode._(
    TfArgLiteral('DIRECT'),
  );
  static const vpcEndpoint = OpensearchOutboundConnectionMode._(
    TfArgLiteral('VPC_ENDPOINT'),
  );

  static const List<OpensearchOutboundConnectionMode> values = [
    direct,
    vpcEndpoint,
  ];
}

/// Typed helper for the `connection_properties` block of
/// `aws_opensearch_outbound_connection` (derived from provider schema).
@immutable
final class OpensearchOutboundConnectionProperties {
  const OpensearchOutboundConnectionProperties({this.crossClusterSearch});

  final OpensearchOutboundConnectionCrossClusterSearch? crossClusterSearch;

  @internal
  Map<String, Object?> encode() => {
    'cross_cluster_search': ?crossClusterSearch?.encode(),
  };
}

/// Typed helper for the `connection_properties.cross_cluster_search` block of
/// `aws_opensearch_outbound_connection` (derived from provider schema).
@immutable
final class OpensearchOutboundConnectionCrossClusterSearch {
  const OpensearchOutboundConnectionCrossClusterSearch({this.skipUnavailable});

  final TfArg<String>? skipUnavailable;

  @internal
  Map<String, Object?> encode() => {
    'skip_unavailable': ?skipUnavailable?.toTfJson(),
  };
}

/// Typed helper for the `local_domain_info` block of
/// `aws_opensearch_outbound_connection` (derived from provider schema).
@immutable
final class OpensearchOutboundConnectionLocalDomainInfo {
  const OpensearchOutboundConnectionLocalDomainInfo({
    required this.domainName,
    required this.ownerId,
    required this.region,
  });

  final RefTo<AwsOpensearchDomain> domainName;

  final TfArg<String> ownerId;

  final TfArg<String> region;

  @internal
  Map<String, Object?> encode() => {
    'domain_name': domainName.encodeAs('domain_name').toTfJson(),
    'owner_id': ownerId.toTfJson(),
    'region': region.toTfJson(),
  };
}

/// Typed helper for the `remote_domain_info` block of
/// `aws_opensearch_outbound_connection` (derived from provider schema).
@immutable
final class OpensearchOutboundConnectionRemoteDomainInfo {
  const OpensearchOutboundConnectionRemoteDomainInfo({
    required this.domainName,
    required this.ownerId,
    required this.region,
  });

  final RefTo<AwsOpensearchDomain> domainName;

  final TfArg<String> ownerId;

  final TfArg<String> region;

  @internal
  Map<String, Object?> encode() => {
    'domain_name': domainName.encodeAs('domain_name').toTfJson(),
    'owner_id': ownerId.toTfJson(),
    'region': region.toTfJson(),
  };
}

/// Factory wrapper for `aws_opensearch_outbound_connection`.
final class AwsOpensearchOutboundConnection extends Resource {
  AwsOpensearchOutboundConnection(
    super.localName, {
    TfArg<bool>? acceptConnection,
    required TfArg<String> connectionAlias,
    OpensearchOutboundConnectionMode? connectionMode,
    TfArg<String>? region,
    OpensearchOutboundConnectionProperties? connectionProperties,
    required OpensearchOutboundConnectionLocalDomainInfo localDomainInfo,
    required OpensearchOutboundConnectionRemoteDomainInfo remoteDomainInfo,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'accept_connection': ?acceptConnection,
           'connection_alias': connectionAlias,
           'connection_mode': ?connectionMode,
           'region': ?region,
           if (connectionProperties != null)
             'connection_properties': TfArg.literal(
               connectionProperties.encode(),
             ),
           'local_domain_info': TfArg.literal(localDomainInfo.encode()),
           'remote_domain_info': TfArg.literal(remoteDomainInfo.encode()),
         },
       );

  static const String tfType = 'aws_opensearch_outbound_connection';

  @override
  Set<String> get sensitiveFields => _awsOpensearchOutboundConnectionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsOpensearchOutboundConnection>`.
  RefTo<AwsOpensearchOutboundConnection> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `connection_status` attribute.
  TfRef<String> get connectionStatus =>
      TfRef.attribute<String>(this, 'connection_status');

  /// Reference to `accept_connection` attribute.
  TfRef<bool> get acceptConnection =>
      TfRef.attribute<bool>(this, 'accept_connection');

  /// Reference to `connection_alias` attribute.
  TfRef<String> get connectionAlias =>
      TfRef.attribute<String>(this, 'connection_alias');

  /// Reference to `connection_mode` attribute.
  TfRef<String> get connectionMode =>
      TfRef.attribute<String>(this, 'connection_mode');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
