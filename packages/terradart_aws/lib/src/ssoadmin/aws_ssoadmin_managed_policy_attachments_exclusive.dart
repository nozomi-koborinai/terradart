// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ssoadmin/aws_ssoadmin_permission_set.dart'
    show AwsSsoadminPermissionSet;

/// Sensitive field paths for `aws_ssoadmin_managed_policy_attachments_exclusive`.
const Set<String> _awsSsoadminManagedPolicyAttachmentsExclusiveSensitive =
    <String>{};

/// Factory wrapper for `aws_ssoadmin_managed_policy_attachments_exclusive`.
final class AwsSsoadminManagedPolicyAttachmentsExclusive extends Resource {
  AwsSsoadminManagedPolicyAttachmentsExclusive(
    super.localName, {
    required TfArg<String> instanceArn,
    required TfArg<List<String>> managedPolicyArns,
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
           'managed_policy_arns': managedPolicyArns,
           'permission_set_arn': permissionSetArn.encodeAs('arn'),
           'region': ?region,
         },
       );

  static const String tfType =
      'aws_ssoadmin_managed_policy_attachments_exclusive';

  @override
  Set<String> get sensitiveFields =>
      _awsSsoadminManagedPolicyAttachmentsExclusiveSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsSsoadminManagedPolicyAttachmentsExclusive>`.
  RefTo<AwsSsoadminManagedPolicyAttachmentsExclusive> get ref => RefTo.of(this);

  /// Reference to `instance_arn` attribute.
  TfRef<String> get instanceArn =>
      TfRef.attribute<String>(this, 'instance_arn');

  /// Reference to `managed_policy_arns` attribute.
  TfRef<List<String>> get managedPolicyArns =>
      TfRef.attribute<List<String>>(this, 'managed_policy_arns');

  /// Reference to `permission_set_arn` attribute.
  TfRef<String> get permissionSetArn =>
      TfRef.attribute<String>(this, 'permission_set_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
