// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../sesv2/aws_sesv2_email_identity.dart' show AwsSesv2EmailIdentity;

/// Sensitive field paths for `aws_sesv2_email_identity_mail_from_attributes`.
const Set<String> _awsSesv2EmailIdentityMailFromAttributesSensitive =
    <String>{};

/// Sesv2 Email Identity Mail From Attributes Behavior On Mx enum for `behavior_on_mx_failure`.
extension type const Sesv2EmailIdentityMailFromAttributesBehaviorOnMxFailure._(
  TfArg<String> _
)
    implements TfArg<String> {
  Sesv2EmailIdentityMailFromAttributesBehaviorOnMxFailure.variable(String name)
    : this._(TfArg.variable(name));
  Sesv2EmailIdentityMailFromAttributesBehaviorOnMxFailure.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const Sesv2EmailIdentityMailFromAttributesBehaviorOnMxFailure.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const useDefaultValue =
      Sesv2EmailIdentityMailFromAttributesBehaviorOnMxFailure._(
        TfArgLiteral('USE_DEFAULT_VALUE'),
      );
  static const rejectMessage =
      Sesv2EmailIdentityMailFromAttributesBehaviorOnMxFailure._(
        TfArgLiteral('REJECT_MESSAGE'),
      );

  static const List<Sesv2EmailIdentityMailFromAttributesBehaviorOnMxFailure>
  values = [useDefaultValue, rejectMessage];
}

/// Factory wrapper for `aws_sesv2_email_identity_mail_from_attributes`.
final class AwsSesv2EmailIdentityMailFromAttributes extends Resource {
  AwsSesv2EmailIdentityMailFromAttributes(
    super.localName, {
    Sesv2EmailIdentityMailFromAttributesBehaviorOnMxFailure?
    behaviorOnMxFailure,
    required RefTo<AwsSesv2EmailIdentity> emailIdentity,
    TfArg<String>? mailFromDomain,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'behavior_on_mx_failure': ?behaviorOnMxFailure,
           'email_identity': emailIdentity.encodeAs('email_identity'),
           'mail_from_domain': ?mailFromDomain,
           'region': ?region,
         },
       );

  static const String tfType = 'aws_sesv2_email_identity_mail_from_attributes';

  @override
  Set<String> get sensitiveFields =>
      _awsSesv2EmailIdentityMailFromAttributesSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsSesv2EmailIdentityMailFromAttributes>`.
  RefTo<AwsSesv2EmailIdentityMailFromAttributes> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `behavior_on_mx_failure` attribute.
  TfRef<String> get behaviorOnMxFailure =>
      TfRef.attribute<String>(this, 'behavior_on_mx_failure');

  /// Reference to `email_identity` attribute.
  TfRef<String> get emailIdentity =>
      TfRef.attribute<String>(this, 'email_identity');

  /// Reference to `mail_from_domain` attribute.
  TfRef<String> get mailFromDomain =>
      TfRef.attribute<String>(this, 'mail_from_domain');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
