// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../dx/aws_dx_hosted_public_virtual_interface.dart'
    show AwsDxHostedPublicVirtualInterface;

/// Sensitive field paths for `aws_dx_hosted_public_virtual_interface_accepter`.
const Set<String> _awsDxHostedPublicVirtualInterfaceAccepterSensitive =
    <String>{};

/// Factory wrapper for `aws_dx_hosted_public_virtual_interface_accepter`.
final class AwsDxHostedPublicVirtualInterfaceAccepter extends Resource {
  AwsDxHostedPublicVirtualInterfaceAccepter(
    super.localName, {
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    required RefTo<AwsDxHostedPublicVirtualInterface> virtualInterfaceId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'tags': ?tags,
           'virtual_interface_id': virtualInterfaceId.encodeAs('id'),
         },
       );

  static const String tfType =
      'aws_dx_hosted_public_virtual_interface_accepter';

  @override
  Set<String> get sensitiveFields =>
      _awsDxHostedPublicVirtualInterfaceAccepterSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsDxHostedPublicVirtualInterfaceAccepter>`.
  RefTo<AwsDxHostedPublicVirtualInterfaceAccepter> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `virtual_interface_id` attribute.
  TfRef<String> get virtualInterfaceId =>
      TfRef.attribute<String>(this, 'virtual_interface_id');
}
