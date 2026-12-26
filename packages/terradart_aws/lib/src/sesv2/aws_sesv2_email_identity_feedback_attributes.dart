// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../sesv2/aws_sesv2_email_identity.dart' show AwsSesv2EmailIdentity;

/// Sensitive field paths for `aws_sesv2_email_identity_feedback_attributes`.
const Set<String> _awsSesv2EmailIdentityFeedbackAttributesSensitive =
    <String>{};

/// Factory wrapper for `aws_sesv2_email_identity_feedback_attributes`.
final class AwsSesv2EmailIdentityFeedbackAttributes extends Resource {
  AwsSesv2EmailIdentityFeedbackAttributes(
    super.localName, {
    TfArg<bool>? emailForwardingEnabled,
    required RefTo<AwsSesv2EmailIdentity> emailIdentity,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'email_forwarding_enabled': ?emailForwardingEnabled,
           'email_identity': emailIdentity.encodeAs('email_identity'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_sesv2_email_identity_feedback_attributes';

  @override
  Set<String> get sensitiveFields =>
      _awsSesv2EmailIdentityFeedbackAttributesSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsSesv2EmailIdentityFeedbackAttributes>`.
  RefTo<AwsSesv2EmailIdentityFeedbackAttributes> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `email_forwarding_enabled` attribute.
  TfRef<bool> get emailForwardingEnabled =>
      TfRef.attribute<bool>(this, 'email_forwarding_enabled');

  /// Reference to `email_identity` attribute.
  TfRef<String> get emailIdentity =>
      TfRef.attribute<String>(this, 'email_identity');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
