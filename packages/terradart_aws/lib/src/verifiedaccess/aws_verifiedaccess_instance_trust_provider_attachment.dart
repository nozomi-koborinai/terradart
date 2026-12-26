// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../verifiedaccess/aws_verifiedaccess_instance.dart'
    show AwsVerifiedaccessInstance;
import '../verifiedaccess/aws_verifiedaccess_trust_provider.dart'
    show AwsVerifiedaccessTrustProvider;

/// Sensitive field paths for `aws_verifiedaccess_instance_trust_provider_attachment`.
const Set<String> _awsVerifiedaccessInstanceTrustProviderAttachmentSensitive =
    <String>{};

/// Factory wrapper for `aws_verifiedaccess_instance_trust_provider_attachment`.
final class AwsVerifiedaccessInstanceTrustProviderAttachment extends Resource {
  AwsVerifiedaccessInstanceTrustProviderAttachment(
    super.localName, {
    TfArg<String>? region,
    required RefTo<AwsVerifiedaccessInstance> verifiedaccessInstanceId,
    required RefTo<AwsVerifiedaccessTrustProvider>
    verifiedaccessTrustProviderId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'verifiedaccess_instance_id': verifiedaccessInstanceId.encodeAs(
             'id',
           ),
           'verifiedaccess_trust_provider_id': verifiedaccessTrustProviderId
               .encodeAs('id'),
         },
       );

  static const String tfType =
      'aws_verifiedaccess_instance_trust_provider_attachment';

  @override
  Set<String> get sensitiveFields =>
      _awsVerifiedaccessInstanceTrustProviderAttachmentSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsVerifiedaccessInstanceTrustProviderAttachment>`.
  RefTo<AwsVerifiedaccessInstanceTrustProviderAttachment> get ref =>
      RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `verifiedaccess_instance_id` attribute.
  TfRef<String> get verifiedaccessInstanceId =>
      TfRef.attribute<String>(this, 'verifiedaccess_instance_id');

  /// Reference to `verifiedaccess_trust_provider_id` attribute.
  TfRef<String> get verifiedaccessTrustProviderId =>
      TfRef.attribute<String>(this, 'verifiedaccess_trust_provider_id');
}
