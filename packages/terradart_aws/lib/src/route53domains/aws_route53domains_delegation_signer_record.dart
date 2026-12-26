// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../route53/aws_route53_key_signing_key.dart'
    show AwsRoute53KeySigningKey;

/// Sensitive field paths for `aws_route53domains_delegation_signer_record`.
const Set<String> _awsRoute53domainsDelegationSignerRecordSensitive =
    <String>{};

/// Typed helper for the `signing_attributes` block of
/// `aws_route53domains_delegation_signer_record` (derived from provider schema).
@immutable
final class Route53domainsDelegationSignerRecordSigningAttributes {
  const Route53domainsDelegationSignerRecordSigningAttributes({
    required this.algorithm,
    required this.flags,
    required this.publicKey,
  });

  final TfArg<num> algorithm;

  final TfArg<num> flags;

  final RefTo<AwsRoute53KeySigningKey> publicKey;

  @internal
  Map<String, Object?> encode() => {
    'algorithm': algorithm.toTfJson(),
    'flags': flags.toTfJson(),
    'public_key': publicKey.encodeAs('public_key').toTfJson(),
  };
}

/// Factory wrapper for `aws_route53domains_delegation_signer_record`.
final class AwsRoute53domainsDelegationSignerRecord extends Resource {
  AwsRoute53domainsDelegationSignerRecord(
    super.localName, {
    required TfArg<String> domainName,
    List<Route53domainsDelegationSignerRecordSigningAttributes>?
    signingAttributes,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'domain_name': domainName,
           if (signingAttributes != null)
             'signing_attributes': TfArg.literal([
               for (final e in signingAttributes) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_route53domains_delegation_signer_record';

  @override
  Set<String> get sensitiveFields =>
      _awsRoute53domainsDelegationSignerRecordSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsRoute53domainsDelegationSignerRecord>`.
  RefTo<AwsRoute53domainsDelegationSignerRecord> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `dnssec_key_id` attribute.
  TfRef<String> get dnssecKeyId =>
      TfRef.attribute<String>(this, 'dnssec_key_id');

  /// Reference to `domain_name` attribute.
  TfRef<String> get domainName => TfRef.attribute<String>(this, 'domain_name');
}
