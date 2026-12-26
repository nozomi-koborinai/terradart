// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../kms/aws_kms_key.dart' show AwsKmsKey;
import '../route53/aws_route53_zone.dart' show AwsRoute53Zone;

/// Sensitive field paths for `aws_route53_key_signing_key`.
const Set<String> _awsRoute53KeySigningKeySensitive = <String>{};

/// Route53 Key Signing Key enum for `status`.
extension type const Route53KeySigningKeyStatus._(TfArg<String> _)
    implements TfArg<String> {
  Route53KeySigningKeyStatus.variable(String name)
    : this._(TfArg.variable(name));
  Route53KeySigningKeyStatus.expression(String template)
    : this._(TfArg.expression(template));
  const Route53KeySigningKeyStatus.arg(TfArg<String> arg) : this._(arg);

  static const active = Route53KeySigningKeyStatus._(TfArgLiteral('ACTIVE'));
  static const inactive = Route53KeySigningKeyStatus._(
    TfArgLiteral('INACTIVE'),
  );

  static const List<Route53KeySigningKeyStatus> values = [active, inactive];
}

/// Factory wrapper for `aws_route53_key_signing_key`.
final class AwsRoute53KeySigningKey extends Resource {
  AwsRoute53KeySigningKey(
    super.localName, {
    required RefTo<AwsRoute53Zone> hostedZoneId,
    required RefTo<AwsKmsKey> keyManagementServiceArn,
    required TfArg<String> name,
    Route53KeySigningKeyStatus? status,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'hosted_zone_id': hostedZoneId.encodeAs('id'),
           'key_management_service_arn': keyManagementServiceArn.encodeAs(
             'arn',
           ),
           'name': name,
           'status': ?status,
         },
       );

  static const String tfType = 'aws_route53_key_signing_key';

  @override
  Set<String> get sensitiveFields => _awsRoute53KeySigningKeySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsRoute53KeySigningKey>`.
  RefTo<AwsRoute53KeySigningKey> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `digest_algorithm_mnemonic` attribute.
  TfRef<String> get digestAlgorithmMnemonic =>
      TfRef.attribute<String>(this, 'digest_algorithm_mnemonic');

  /// Reference to `digest_algorithm_type` attribute.
  TfRef<num> get digestAlgorithmType =>
      TfRef.attribute<num>(this, 'digest_algorithm_type');

  /// Reference to `digest_value` attribute.
  TfRef<String> get digestValue =>
      TfRef.attribute<String>(this, 'digest_value');

  /// Reference to `dnskey_record` attribute.
  TfRef<String> get dnskeyRecord =>
      TfRef.attribute<String>(this, 'dnskey_record');

  /// Reference to `ds_record` attribute.
  TfRef<String> get dsRecord => TfRef.attribute<String>(this, 'ds_record');

  /// Reference to `flag` attribute.
  TfRef<num> get flag => TfRef.attribute<num>(this, 'flag');

  /// Reference to `key_tag` attribute.
  TfRef<num> get keyTag => TfRef.attribute<num>(this, 'key_tag');

  /// Reference to `public_key` attribute.
  TfRef<String> get publicKey => TfRef.attribute<String>(this, 'public_key');

  /// Reference to `signing_algorithm_mnemonic` attribute.
  TfRef<String> get signingAlgorithmMnemonic =>
      TfRef.attribute<String>(this, 'signing_algorithm_mnemonic');

  /// Reference to `signing_algorithm_type` attribute.
  TfRef<num> get signingAlgorithmType =>
      TfRef.attribute<num>(this, 'signing_algorithm_type');

  /// Reference to `hosted_zone_id` attribute.
  TfRef<String> get hostedZoneId =>
      TfRef.attribute<String>(this, 'hosted_zone_id');

  /// Reference to `key_management_service_arn` attribute.
  TfRef<String> get keyManagementServiceArn =>
      TfRef.attribute<String>(this, 'key_management_service_arn');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');
}
