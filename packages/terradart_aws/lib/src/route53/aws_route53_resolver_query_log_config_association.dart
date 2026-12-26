// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../route53/aws_route53_resolver_query_log_config.dart'
    show AwsRoute53ResolverQueryLogConfig;

/// Sensitive field paths for `aws_route53_resolver_query_log_config_association`.
const Set<String> _awsRoute53ResolverQueryLogConfigAssociationSensitive =
    <String>{};

/// Factory wrapper for `aws_route53_resolver_query_log_config_association`.
final class AwsRoute53ResolverQueryLogConfigAssociation extends Resource {
  AwsRoute53ResolverQueryLogConfigAssociation(
    super.localName, {
    TfArg<String>? region,
    required RefTo<AwsRoute53ResolverQueryLogConfig> resolverQueryLogConfigId,
    required TfArg<String> resourceId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'resolver_query_log_config_id': resolverQueryLogConfigId.encodeAs(
             'id',
           ),
           'resource_id': resourceId,
         },
       );

  static const String tfType =
      'aws_route53_resolver_query_log_config_association';

  @override
  Set<String> get sensitiveFields =>
      _awsRoute53ResolverQueryLogConfigAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsRoute53ResolverQueryLogConfigAssociation>`.
  RefTo<AwsRoute53ResolverQueryLogConfigAssociation> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `resolver_query_log_config_id` attribute.
  TfRef<String> get resolverQueryLogConfigId =>
      TfRef.attribute<String>(this, 'resolver_query_log_config_id');

  /// Reference to `resource_id` attribute.
  TfRef<String> get resourceId => TfRef.attribute<String>(this, 'resource_id');
}
