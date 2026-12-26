// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../workspacesweb/aws_workspacesweb_portal.dart'
    show AwsWorkspaceswebPortal;
import '../workspacesweb/aws_workspacesweb_trust_store.dart'
    show AwsWorkspaceswebTrustStore;

/// Sensitive field paths for `aws_workspacesweb_trust_store_association`.
const Set<String> _awsWorkspaceswebTrustStoreAssociationSensitive = <String>{};

/// Factory wrapper for `aws_workspacesweb_trust_store_association`.
final class AwsWorkspaceswebTrustStoreAssociation extends Resource {
  AwsWorkspaceswebTrustStoreAssociation(
    super.localName, {
    required RefTo<AwsWorkspaceswebPortal> portalArn,
    TfArg<String>? region,
    required RefTo<AwsWorkspaceswebTrustStore> trustStoreArn,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'portal_arn': portalArn.encodeAs('portal_arn'),
           'region': ?region,
           'trust_store_arn': trustStoreArn.encodeAs('trust_store_arn'),
         },
       );

  static const String tfType = 'aws_workspacesweb_trust_store_association';

  @override
  Set<String> get sensitiveFields =>
      _awsWorkspaceswebTrustStoreAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsWorkspaceswebTrustStoreAssociation>`.
  RefTo<AwsWorkspaceswebTrustStoreAssociation> get ref => RefTo.of(this);

  /// Reference to `portal_arn` attribute.
  TfRef<String> get portalArn => TfRef.attribute<String>(this, 'portal_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `trust_store_arn` attribute.
  TfRef<String> get trustStoreArn =>
      TfRef.attribute<String>(this, 'trust_store_arn');
}
