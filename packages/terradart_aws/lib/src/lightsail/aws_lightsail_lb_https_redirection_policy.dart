// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../lightsail/aws_lightsail_lb.dart' show AwsLightsailLb;

/// Sensitive field paths for `aws_lightsail_lb_https_redirection_policy`.
const Set<String> _awsLightsailLbHttpsRedirectionPolicySensitive = <String>{};

/// Factory wrapper for `aws_lightsail_lb_https_redirection_policy`.
final class AwsLightsailLbHttpsRedirectionPolicy extends Resource {
  AwsLightsailLbHttpsRedirectionPolicy(
    super.localName, {
    required TfArg<bool> enabled,
    required RefTo<AwsLightsailLb> lbName,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'enabled': enabled,
           'lb_name': lbName.encodeAs('name'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_lightsail_lb_https_redirection_policy';

  @override
  Set<String> get sensitiveFields =>
      _awsLightsailLbHttpsRedirectionPolicySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsLightsailLbHttpsRedirectionPolicy>`.
  RefTo<AwsLightsailLbHttpsRedirectionPolicy> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `lb_name` attribute.
  TfRef<String> get lbName => TfRef.attribute<String>(this, 'lb_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
