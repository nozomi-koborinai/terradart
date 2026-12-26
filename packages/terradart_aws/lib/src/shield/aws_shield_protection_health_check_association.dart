// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../route53/aws_route53_health_check.dart' show AwsRoute53HealthCheck;
import '../shield/aws_shield_protection.dart' show AwsShieldProtection;

/// Sensitive field paths for `aws_shield_protection_health_check_association`.
const Set<String> _awsShieldProtectionHealthCheckAssociationSensitive =
    <String>{};

/// Factory wrapper for `aws_shield_protection_health_check_association`.
final class AwsShieldProtectionHealthCheckAssociation extends Resource {
  AwsShieldProtectionHealthCheckAssociation(
    super.localName, {
    required RefTo<AwsRoute53HealthCheck> healthCheckArn,
    required RefTo<AwsShieldProtection> shieldProtectionId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'health_check_arn': healthCheckArn.encodeAs('arn'),
           'shield_protection_id': shieldProtectionId.encodeAs('id'),
         },
       );

  static const String tfType = 'aws_shield_protection_health_check_association';

  @override
  Set<String> get sensitiveFields =>
      _awsShieldProtectionHealthCheckAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsShieldProtectionHealthCheckAssociation>`.
  RefTo<AwsShieldProtectionHealthCheckAssociation> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `health_check_arn` attribute.
  TfRef<String> get healthCheckArn =>
      TfRef.attribute<String>(this, 'health_check_arn');

  /// Reference to `shield_protection_id` attribute.
  TfRef<String> get shieldProtectionId =>
      TfRef.attribute<String>(this, 'shield_protection_id');
}
