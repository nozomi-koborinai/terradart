// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../route53/aws_route53_delegation_set.dart';

/// Sensitive field paths for `aws_route53_delegation_set`.
const Set<String> _awsRoute53DelegationSetSensitive = <String>{};

/// Factory wrapper for `aws_route53_delegation_set`.
final class DataAwsRoute53DelegationSet extends Data {
  DataAwsRoute53DelegationSet(
    super.localName, {
    required TfArg<String> id,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {'id': id});

  static const String tfType = 'aws_route53_delegation_set';

  @override
  Set<String> get sensitiveFields => _awsRoute53DelegationSetSensitive;

  /// A reference to the `aws_route53_delegation_set` this data source reads, for
  /// arguments typed `RefTo<AwsRoute53DelegationSet>`.
  RefTo<AwsRoute53DelegationSet> get ref => refAs<AwsRoute53DelegationSet>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `caller_reference` attribute.
  TfRef<String> get callerReference =>
      TfRef.attribute<String>(this, 'caller_reference');

  /// Reference to `name_servers` attribute.
  TfRef<List<String>> get nameServers =>
      TfRef.attribute<List<String>>(this, 'name_servers');
}
