// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../ssmcontacts/aws_ssmcontacts_contact.dart' show AwsSsmcontactsContact;

/// Sensitive field paths for `aws_ssmcontacts_contact_channel`.
const Set<String> _awsSsmcontactsContactChannelSensitive = <String>{};

/// Typed helper for the `delivery_address` block of
/// `aws_ssmcontacts_contact_channel` (derived from provider schema).
@immutable
final class SsmcontactsContactChannelDeliveryAddress {
  const SsmcontactsContactChannelDeliveryAddress({required this.simpleAddress});

  final TfArg<String> simpleAddress;

  @internal
  Map<String, Object?> encode() => {'simple_address': simpleAddress.toTfJson()};
}

/// Factory wrapper for `aws_ssmcontacts_contact_channel`.
final class AwsSsmcontactsContactChannel extends Resource {
  AwsSsmcontactsContactChannel(
    super.localName, {
    required RefTo<AwsSsmcontactsContact> contactId,
    required TfArg<String> name,
    TfArg<String>? region,
    required TfArg<String> type,
    required SsmcontactsContactChannelDeliveryAddress deliveryAddress,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'contact_id': contactId.encodeAs('arn'),
           'name': name,
           'region': ?region,
           'type': type,
           'delivery_address': TfArg.literal(deliveryAddress.encode()),
         },
       );

  static const String tfType = 'aws_ssmcontacts_contact_channel';

  @override
  Set<String> get sensitiveFields => _awsSsmcontactsContactChannelSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsSsmcontactsContactChannel>`.
  RefTo<AwsSsmcontactsContactChannel> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `activation_status` attribute.
  TfRef<String> get activationStatus =>
      TfRef.attribute<String>(this, 'activation_status');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `contact_id` attribute.
  TfRef<String> get contactId => TfRef.attribute<String>(this, 'contact_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');
}
