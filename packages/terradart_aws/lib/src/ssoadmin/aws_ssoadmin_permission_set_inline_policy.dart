// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ssoadmin/aws_ssoadmin_permission_set.dart'
    show AwsSsoadminPermissionSet;

/// Sensitive field paths for `aws_ssoadmin_permission_set_inline_policy`.
const Set<String> _awsSsoadminPermissionSetInlinePolicySensitive = <String>{};

/// Factory wrapper for `aws_ssoadmin_permission_set_inline_policy`.
final class AwsSsoadminPermissionSetInlinePolicy extends Resource {
  AwsSsoadminPermissionSetInlinePolicy(
    super.localName, {
    required TfArg<String> inlinePolicy,
    required TfArg<String> instanceArn,
    required RefTo<AwsSsoadminPermissionSet> permissionSetArn,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'inline_policy': inlinePolicy,
           'instance_arn': instanceArn,
           'permission_set_arn': permissionSetArn.encodeAs('arn'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_ssoadmin_permission_set_inline_policy';

  @override
  Set<String> get sensitiveFields =>
      _awsSsoadminPermissionSetInlinePolicySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsSsoadminPermissionSetInlinePolicy>`.
  RefTo<AwsSsoadminPermissionSetInlinePolicy> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `inline_policy` attribute.
  TfRef<String> get inlinePolicy =>
      TfRef.attribute<String>(this, 'inline_policy');

  /// Reference to `instance_arn` attribute.
  TfRef<String> get instanceArn =>
      TfRef.attribute<String>(this, 'instance_arn');

  /// Reference to `permission_set_arn` attribute.
  TfRef<String> get permissionSetArn =>
      TfRef.attribute<String>(this, 'permission_set_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
