// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../organizations/aws_organizations_policy.dart'
    show AwsOrganizationsPolicy;

/// Sensitive field paths for `aws_organizations_policy_attachment`.
const Set<String> _awsOrganizationsPolicyAttachmentSensitive = <String>{};

/// Factory wrapper for `aws_organizations_policy_attachment`.
final class AwsOrganizationsPolicyAttachment extends Resource {
  AwsOrganizationsPolicyAttachment(
    super.localName, {
    required RefTo<AwsOrganizationsPolicy> policyId,
    TfArg<bool>? skipDestroy,
    required TfArg<String> targetId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'policy_id': policyId.encodeAs('id'),
           'skip_destroy': ?skipDestroy,
           'target_id': targetId,
         },
       );

  static const String tfType = 'aws_organizations_policy_attachment';

  @override
  Set<String> get sensitiveFields => _awsOrganizationsPolicyAttachmentSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsOrganizationsPolicyAttachment>`.
  RefTo<AwsOrganizationsPolicyAttachment> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `policy_id` attribute.
  TfRef<String> get policyId => TfRef.attribute<String>(this, 'policy_id');

  /// Reference to `skip_destroy` attribute.
  TfRef<bool> get skipDestroy => TfRef.attribute<bool>(this, 'skip_destroy');

  /// Reference to `target_id` attribute.
  TfRef<String> get targetId => TfRef.attribute<String>(this, 'target_id');
}
