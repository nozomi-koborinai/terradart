// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../detective/aws_detective_graph.dart' show AwsDetectiveGraph;

/// Sensitive field paths for `aws_detective_invitation_accepter`.
const Set<String> _awsDetectiveInvitationAccepterSensitive = <String>{};

/// Factory wrapper for `aws_detective_invitation_accepter`.
final class AwsDetectiveInvitationAccepter extends Resource {
  AwsDetectiveInvitationAccepter(
    super.localName, {
    required RefTo<AwsDetectiveGraph> graphArn,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'graph_arn': graphArn.encodeAs('graph_arn'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_detective_invitation_accepter';

  @override
  Set<String> get sensitiveFields => _awsDetectiveInvitationAccepterSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsDetectiveInvitationAccepter>`.
  RefTo<AwsDetectiveInvitationAccepter> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `graph_arn` attribute.
  TfRef<String> get graphArn => TfRef.attribute<String>(this, 'graph_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
