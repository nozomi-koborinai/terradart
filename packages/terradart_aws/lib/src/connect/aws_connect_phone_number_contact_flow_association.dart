// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../connect/aws_connect_contact_flow.dart' show AwsConnectContactFlow;
import '../connect/aws_connect_instance.dart' show AwsConnectInstance;
import '../connect/aws_connect_phone_number.dart' show AwsConnectPhoneNumber;

/// Sensitive field paths for `aws_connect_phone_number_contact_flow_association`.
const Set<String> _awsConnectPhoneNumberContactFlowAssociationSensitive =
    <String>{};

/// Factory wrapper for `aws_connect_phone_number_contact_flow_association`.
final class AwsConnectPhoneNumberContactFlowAssociation extends Resource {
  AwsConnectPhoneNumberContactFlowAssociation(
    super.localName, {
    required RefTo<AwsConnectContactFlow> contactFlowId,
    required RefTo<AwsConnectInstance> instanceId,
    required RefTo<AwsConnectPhoneNumber> phoneNumberId,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'contact_flow_id': contactFlowId.encodeAs('contact_flow_id'),
           'instance_id': instanceId.encodeAs('id'),
           'phone_number_id': phoneNumberId.encodeAs('id'),
           'region': ?region,
         },
       );

  static const String tfType =
      'aws_connect_phone_number_contact_flow_association';

  @override
  Set<String> get sensitiveFields =>
      _awsConnectPhoneNumberContactFlowAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsConnectPhoneNumberContactFlowAssociation>`.
  RefTo<AwsConnectPhoneNumberContactFlowAssociation> get ref => RefTo.of(this);

  /// Reference to `contact_flow_id` attribute.
  TfRef<String> get contactFlowId =>
      TfRef.attribute<String>(this, 'contact_flow_id');

  /// Reference to `instance_id` attribute.
  TfRef<String> get instanceId => TfRef.attribute<String>(this, 'instance_id');

  /// Reference to `phone_number_id` attribute.
  TfRef<String> get phoneNumberId =>
      TfRef.attribute<String>(this, 'phone_number_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
