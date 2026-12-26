// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../dsql/aws_dsql_cluster.dart' show AwsDsqlCluster;

/// Sensitive field paths for `aws_dsql_cluster_peering`.
const Set<String> _awsDsqlClusterPeeringSensitive = <String>{};

/// Factory wrapper for `aws_dsql_cluster_peering`.
final class AwsDsqlClusterPeering extends Resource {
  AwsDsqlClusterPeering(
    super.localName, {
    required TfArg<List<RefTo<AwsDsqlCluster>>> clusters,
    required RefTo<AwsDsqlCluster> identifier,
    TfArg<String>? region,
    required TfArg<String> witnessRegion,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'clusters': clusters.encodeAs('arn'),
           'identifier': identifier.encodeAs('identifier'),
           'region': ?region,
           'witness_region': witnessRegion,
         },
       );

  static const String tfType = 'aws_dsql_cluster_peering';

  @override
  Set<String> get sensitiveFields => _awsDsqlClusterPeeringSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsDsqlClusterPeering>`.
  RefTo<AwsDsqlClusterPeering> get ref => RefTo.of(this);

  /// Reference to `clusters` attribute.
  TfRef<List<String>> get clusters =>
      TfRef.attribute<List<String>>(this, 'clusters');

  /// Reference to `identifier` attribute.
  TfRef<String> get identifier => TfRef.attribute<String>(this, 'identifier');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `witness_region` attribute.
  TfRef<String> get witnessRegion =>
      TfRef.attribute<String>(this, 'witness_region');
}
