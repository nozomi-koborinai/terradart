// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../appstream/aws_appstream_stack.dart' show AwsAppstreamStack;
import '../appstream/aws_appstream_user.dart' show AwsAppstreamUser;

/// Sensitive field paths for `aws_appstream_user_stack_association`.
const Set<String> _awsAppstreamUserStackAssociationSensitive = <String>{};

/// Appstream User Stack Association Authentication enum for `authentication_type`.
extension type const AppstreamUserStackAssociationAuthenticationType._(
  TfArg<String> _
)
    implements TfArg<String> {
  AppstreamUserStackAssociationAuthenticationType.variable(String name)
    : this._(TfArg.variable(name));
  AppstreamUserStackAssociationAuthenticationType.expression(String template)
    : this._(TfArg.expression(template));
  const AppstreamUserStackAssociationAuthenticationType.arg(TfArg<String> arg)
    : this._(arg);

  static const api = AppstreamUserStackAssociationAuthenticationType._(
    TfArgLiteral('API'),
  );
  static const saml = AppstreamUserStackAssociationAuthenticationType._(
    TfArgLiteral('SAML'),
  );
  static const userpool = AppstreamUserStackAssociationAuthenticationType._(
    TfArgLiteral('USERPOOL'),
  );
  static const awsAd = AppstreamUserStackAssociationAuthenticationType._(
    TfArgLiteral('AWS_AD'),
  );

  static const List<AppstreamUserStackAssociationAuthenticationType> values = [
    api,
    saml,
    userpool,
    awsAd,
  ];
}

/// Factory wrapper for `aws_appstream_user_stack_association`.
final class AwsAppstreamUserStackAssociation extends Resource {
  AwsAppstreamUserStackAssociation(
    super.localName, {
    required AppstreamUserStackAssociationAuthenticationType authenticationType,
    TfArg<String>? region,
    TfArg<bool>? sendEmailNotification,
    required RefTo<AwsAppstreamStack> stackName,
    required RefTo<AwsAppstreamUser> userName,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'authentication_type': authenticationType,
           'region': ?region,
           'send_email_notification': ?sendEmailNotification,
           'stack_name': stackName.encodeAs('name'),
           'user_name': userName.encodeAs('user_name'),
         },
       );

  static const String tfType = 'aws_appstream_user_stack_association';

  @override
  Set<String> get sensitiveFields => _awsAppstreamUserStackAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsAppstreamUserStackAssociation>`.
  RefTo<AwsAppstreamUserStackAssociation> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `authentication_type` attribute.
  TfRef<String> get authenticationType =>
      TfRef.attribute<String>(this, 'authentication_type');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `send_email_notification` attribute.
  TfRef<bool> get sendEmailNotification =>
      TfRef.attribute<bool>(this, 'send_email_notification');

  /// Reference to `stack_name` attribute.
  TfRef<String> get stackName => TfRef.attribute<String>(this, 'stack_name');

  /// Reference to `user_name` attribute.
  TfRef<String> get userName => TfRef.attribute<String>(this, 'user_name');
}
