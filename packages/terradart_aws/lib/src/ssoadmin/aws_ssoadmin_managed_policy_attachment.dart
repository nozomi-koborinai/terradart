// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ssoadmin/aws_ssoadmin_permission_set.dart'
    show AwsSsoadminPermissionSet;

/// Sensitive field paths for `aws_ssoadmin_managed_policy_attachment`.
const Set<String> _awsSsoadminManagedPolicyAttachmentSensitive = <String>{};

/// Factory wrapper for `aws_ssoadmin_managed_policy_attachment`.
final class AwsSsoadminManagedPolicyAttachment extends Resource {
  AwsSsoadminManagedPolicyAttachment(
    super.localName, {
    required TfArg<String> instanceArn,
    required TfArg<String> managedPolicyArn,
    required RefTo<AwsSsoadminPermissionSet> permissionSetArn,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'instance_arn': instanceArn,
           'managed_policy_arn': managedPolicyArn,
           'permission_set_arn': permissionSetArn.encodeAs('arn'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_ssoadmin_managed_policy_attachment';

  @override
  Set<String> get sensitiveFields =>
      _awsSsoadminManagedPolicyAttachmentSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsSsoadminManagedPolicyAttachment>`.
  RefTo<AwsSsoadminManagedPolicyAttachment> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `managed_policy_name` attribute.
  TfRef<String> get managedPolicyName =>
      TfRef.attribute<String>(this, 'managed_policy_name');

  /// Reference to `instance_arn` attribute.
  TfRef<String> get instanceArn =>
      TfRef.attribute<String>(this, 'instance_arn');

  /// Reference to `managed_policy_arn` attribute.
  TfRef<String> get managedPolicyArn =>
      TfRef.attribute<String>(this, 'managed_policy_arn');

  /// Reference to `permission_set_arn` attribute.
  TfRef<String> get permissionSetArn =>
      TfRef.attribute<String>(this, 'permission_set_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
