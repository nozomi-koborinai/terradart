// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../route53/aws_route53_zone.dart' show AwsRoute53Zone;

/// Sensitive field paths for `aws_route53_hosted_zone_dnssec`.
const Set<String> _awsRoute53HostedZoneDnssecSensitive = <String>{};

/// Route53 Hosted Zone Dnssec Signing enum for `signing_status`.
extension type const Route53HostedZoneDnssecSigningStatus._(TfArg<String> _)
    implements TfArg<String> {
  Route53HostedZoneDnssecSigningStatus.variable(String name)
    : this._(TfArg.variable(name));
  Route53HostedZoneDnssecSigningStatus.expression(String template)
    : this._(TfArg.expression(template));
  const Route53HostedZoneDnssecSigningStatus.arg(TfArg<String> arg)
    : this._(arg);

  static const signing = Route53HostedZoneDnssecSigningStatus._(
    TfArgLiteral('SIGNING'),
  );
  static const notSigning = Route53HostedZoneDnssecSigningStatus._(
    TfArgLiteral('NOT_SIGNING'),
  );

  static const List<Route53HostedZoneDnssecSigningStatus> values = [
    signing,
    notSigning,
  ];
}

/// Factory wrapper for `aws_route53_hosted_zone_dnssec`.
final class AwsRoute53HostedZoneDnssec extends Resource {
  AwsRoute53HostedZoneDnssec(
    super.localName, {
    required RefTo<AwsRoute53Zone> hostedZoneId,
    Route53HostedZoneDnssecSigningStatus? signingStatus,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'hosted_zone_id': hostedZoneId.encodeAs('id'),
           'signing_status': ?signingStatus,
         },
       );

  static const String tfType = 'aws_route53_hosted_zone_dnssec';

  @override
  Set<String> get sensitiveFields => _awsRoute53HostedZoneDnssecSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsRoute53HostedZoneDnssec>`.
  RefTo<AwsRoute53HostedZoneDnssec> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `hosted_zone_id` attribute.
  TfRef<String> get hostedZoneId =>
      TfRef.attribute<String>(this, 'hosted_zone_id');

  /// Reference to `signing_status` attribute.
  TfRef<String> get signingStatus =>
      TfRef.attribute<String>(this, 'signing_status');
}
