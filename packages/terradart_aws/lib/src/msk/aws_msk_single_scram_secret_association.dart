// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../msk/aws_msk_cluster.dart' show AwsMskCluster;
import '../secretsmanager/aws_secretsmanager_secret.dart'
    show AwsSecretsmanagerSecret;

/// Sensitive field paths for `aws_msk_single_scram_secret_association`.
const Set<String> _awsMskSingleScramSecretAssociationSensitive = <String>{};

/// Factory wrapper for `aws_msk_single_scram_secret_association`.
final class AwsMskSingleScramSecretAssociation extends Resource {
  AwsMskSingleScramSecretAssociation(
    super.localName, {
    required RefTo<AwsMskCluster> clusterArn,
    TfArg<String>? region,
    required RefTo<AwsSecretsmanagerSecret> secretArn,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'cluster_arn': clusterArn.encodeAs('arn'),
           'region': ?region,
           'secret_arn': secretArn.encodeAs('arn'),
         },
       );

  static const String tfType = 'aws_msk_single_scram_secret_association';

  @override
  Set<String> get sensitiveFields =>
      _awsMskSingleScramSecretAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsMskSingleScramSecretAssociation>`.
  RefTo<AwsMskSingleScramSecretAssociation> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `cluster_arn` attribute.
  TfRef<String> get clusterArn => TfRef.attribute<String>(this, 'cluster_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `secret_arn` attribute.
  TfRef<String> get secretArn => TfRef.attribute<String>(this, 'secret_arn');
}
