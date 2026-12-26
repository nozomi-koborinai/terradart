// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../msk/aws_msk_cluster.dart' show AwsMskCluster;
import '../secretsmanager/aws_secretsmanager_secret.dart'
    show AwsSecretsmanagerSecret;

/// Sensitive field paths for `aws_msk_scram_secret_association`.
const Set<String> _awsMskScramSecretAssociationSensitive = <String>{};

/// Factory wrapper for `aws_msk_scram_secret_association`.
final class AwsMskScramSecretAssociation extends Resource {
  AwsMskScramSecretAssociation(
    super.localName, {
    required RefTo<AwsMskCluster> clusterArn,
    TfArg<String>? region,
    required TfArg<List<RefTo<AwsSecretsmanagerSecret>>> secretArnList,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'cluster_arn': clusterArn.encodeAs('arn'),
           'region': ?region,
           'secret_arn_list': secretArnList.encodeAs('arn'),
         },
       );

  static const String tfType = 'aws_msk_scram_secret_association';

  @override
  Set<String> get sensitiveFields => _awsMskScramSecretAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsMskScramSecretAssociation>`.
  RefTo<AwsMskScramSecretAssociation> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `cluster_arn` attribute.
  TfRef<String> get clusterArn => TfRef.attribute<String>(this, 'cluster_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `secret_arn_list` attribute.
  TfRef<List<String>> get secretArnList =>
      TfRef.attribute<List<String>>(this, 'secret_arn_list');
}
