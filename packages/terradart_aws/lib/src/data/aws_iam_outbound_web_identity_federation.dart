// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../iam/aws_iam_outbound_web_identity_federation.dart';

/// Sensitive field paths for `aws_iam_outbound_web_identity_federation`.
const Set<String> _awsIamOutboundWebIdentityFederationSensitive = <String>{};

/// Factory wrapper for `aws_iam_outbound_web_identity_federation`.
final class DataAwsIamOutboundWebIdentityFederation extends Data {
  DataAwsIamOutboundWebIdentityFederation(
    super.localName, {
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {});

  static const String tfType = 'aws_iam_outbound_web_identity_federation';

  @override
  Set<String> get sensitiveFields =>
      _awsIamOutboundWebIdentityFederationSensitive;

  /// A reference to the `aws_iam_outbound_web_identity_federation` this data source reads, for
  /// arguments typed `RefTo<AwsIamOutboundWebIdentityFederation>`.
  RefTo<AwsIamOutboundWebIdentityFederation> get ref =>
      refAs<AwsIamOutboundWebIdentityFederation>();

  /// Reference to `issuer_identifier` attribute.
  TfRef<String> get issuerIdentifier =>
      TfRef.attribute<String>(this, 'issuer_identifier');
}
