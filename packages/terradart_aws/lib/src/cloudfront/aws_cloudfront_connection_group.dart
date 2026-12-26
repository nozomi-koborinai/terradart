// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../cloudfront/aws_cloudfront_anycast_ip_list.dart'
    show AwsCloudfrontAnycastIpList;

/// Sensitive field paths for `aws_cloudfront_connection_group`.
const Set<String> _awsCloudfrontConnectionGroupSensitive = <String>{};

/// Factory wrapper for `aws_cloudfront_connection_group`.
final class AwsCloudfrontConnectionGroup extends Resource {
  AwsCloudfrontConnectionGroup(
    super.localName, {
    RefTo<AwsCloudfrontAnycastIpList>? anycastIpListId,
    TfArg<bool>? enabled,
    TfArg<bool>? ipv6Enabled,
    required TfArg<String> name,
    TfArg<Map<String, String>>? tags,
    TfArg<bool>? waitForDeployment,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'anycast_ip_list_id': ?anycastIpListId?.encodeAs('id'),
           'enabled': ?enabled,
           'ipv6_enabled': ?ipv6Enabled,
           'name': name,
           'tags': ?tags,
           'wait_for_deployment': ?waitForDeployment,
         },
       );

  static const String tfType = 'aws_cloudfront_connection_group';

  @override
  Set<String> get sensitiveFields => _awsCloudfrontConnectionGroupSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsCloudfrontConnectionGroup>`.
  RefTo<AwsCloudfrontConnectionGroup> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `is_default` attribute.
  TfRef<bool> get isDefault => TfRef.attribute<bool>(this, 'is_default');

  /// Reference to `last_modified_time` attribute.
  TfRef<String> get lastModifiedTime =>
      TfRef.attribute<String>(this, 'last_modified_time');

  /// Reference to `routing_endpoint` attribute.
  TfRef<String> get routingEndpoint =>
      TfRef.attribute<String>(this, 'routing_endpoint');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `tags_all` attribute.
  TfRef<Map<String, String>> get tagsAll =>
      TfRef.attribute<Map<String, String>>(this, 'tags_all');

  /// Reference to `anycast_ip_list_id` attribute.
  TfRef<String> get anycastIpListId =>
      TfRef.attribute<String>(this, 'anycast_ip_list_id');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `ipv6_enabled` attribute.
  TfRef<bool> get ipv6Enabled => TfRef.attribute<bool>(this, 'ipv6_enabled');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `wait_for_deployment` attribute.
  TfRef<bool> get waitForDeployment =>
      TfRef.attribute<bool>(this, 'wait_for_deployment');
}
