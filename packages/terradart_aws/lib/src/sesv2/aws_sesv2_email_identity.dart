// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../sesv2/aws_sesv2_configuration_set.dart'
    show AwsSesv2ConfigurationSet;

/// Sensitive field paths for `aws_sesv2_email_identity`.
const Set<String> _awsSesv2EmailIdentitySensitive = <String>{
  'dkim_signing_attributes.domain_signing_private_key',
};

/// Typed helper for the `dkim_signing_attributes` block of
/// `aws_sesv2_email_identity` (derived from provider schema).
@immutable
final class Sesv2EmailIdentityDkimSigningAttributes {
  const Sesv2EmailIdentityDkimSigningAttributes({
    this.domainSigningPrivateKey,
    this.domainSigningSelector,
    this.nextSigningKeyLength,
  });

  final Sensitive<String>? domainSigningPrivateKey;

  final TfArg<String>? domainSigningSelector;

  final Sesv2EmailIdentityNextSigningKeyLength? nextSigningKeyLength;

  @internal
  Map<String, Object?> encode() => {
    'domain_signing_private_key': ?domainSigningPrivateKey?.toTfJson(),
    'domain_signing_selector': ?domainSigningSelector?.toTfJson(),
    'next_signing_key_length': ?nextSigningKeyLength?.toTfJson(),
  };
}

/// `next_signing_key_length` — derived from the provider schema description.
extension type const Sesv2EmailIdentityNextSigningKeyLength._(TfArg<String> _)
    implements TfArg<String> {
  Sesv2EmailIdentityNextSigningKeyLength.variable(String name)
    : this._(TfArg.variable(name));
  Sesv2EmailIdentityNextSigningKeyLength.expression(String template)
    : this._(TfArg.expression(template));
  const Sesv2EmailIdentityNextSigningKeyLength.arg(TfArg<String> arg)
    : this._(arg);

  static const rsa1024Bit = Sesv2EmailIdentityNextSigningKeyLength._(
    TfArgLiteral('RSA_1024_BIT'),
  );
  static const rsa2048Bit = Sesv2EmailIdentityNextSigningKeyLength._(
    TfArgLiteral('RSA_2048_BIT'),
  );

  static const List<Sesv2EmailIdentityNextSigningKeyLength> values = [
    rsa1024Bit,
    rsa2048Bit,
  ];
}

/// Factory wrapper for `aws_sesv2_email_identity`.
final class AwsSesv2EmailIdentity extends Resource {
  AwsSesv2EmailIdentity(
    super.localName, {
    RefTo<AwsSesv2ConfigurationSet>? configurationSetName,
    required TfArg<String> emailIdentity,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    Sesv2EmailIdentityDkimSigningAttributes? dkimSigningAttributes,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'configuration_set_name': ?configurationSetName?.encodeAs(
             'configuration_set_name',
           ),
           'email_identity': emailIdentity,
           'region': ?region,
           'tags': ?tags,
           if (dkimSigningAttributes != null)
             'dkim_signing_attributes': TfArg.literal(
               dkimSigningAttributes.encode(),
             ),
         },
       );

  static const String tfType = 'aws_sesv2_email_identity';

  @override
  Set<String> get sensitiveFields => _awsSesv2EmailIdentitySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsSesv2EmailIdentity>`.
  RefTo<AwsSesv2EmailIdentity> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `identity_type` attribute.
  TfRef<String> get identityType =>
      TfRef.attribute<String>(this, 'identity_type');

  /// Reference to `verification_status` attribute.
  TfRef<String> get verificationStatus =>
      TfRef.attribute<String>(this, 'verification_status');

  /// Reference to `verified_for_sending_status` attribute.
  TfRef<bool> get verifiedForSendingStatus =>
      TfRef.attribute<bool>(this, 'verified_for_sending_status');

  /// Reference to `configuration_set_name` attribute.
  TfRef<String> get configurationSetName =>
      TfRef.attribute<String>(this, 'configuration_set_name');

  /// Reference to `email_identity` attribute.
  TfRef<String> get emailIdentity =>
      TfRef.attribute<String>(this, 'email_identity');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
