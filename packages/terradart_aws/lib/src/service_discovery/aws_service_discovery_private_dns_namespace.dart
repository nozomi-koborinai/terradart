// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_vpc.dart' show AwsVpc;

/// Sensitive field paths for `aws_service_discovery_private_dns_namespace`.
const Set<String> _awsServiceDiscoveryPrivateDnsNamespaceSensitive = <String>{};

/// Factory wrapper for `aws_service_discovery_private_dns_namespace`.
final class AwsServiceDiscoveryPrivateDnsNamespace extends Resource {
  AwsServiceDiscoveryPrivateDnsNamespace(
    super.localName, {
    TfArg<String>? description,
    required TfArg<String> name,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    required RefTo<AwsVpc> vpc,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'description': ?description,
           'name': name,
           'region': ?region,
           'tags': ?tags,
           'vpc': vpc.encodeAs('id'),
         },
       );

  static const String tfType = 'aws_service_discovery_private_dns_namespace';

  @override
  Set<String> get sensitiveFields =>
      _awsServiceDiscoveryPrivateDnsNamespaceSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsServiceDiscoveryPrivateDnsNamespace>`.
  RefTo<AwsServiceDiscoveryPrivateDnsNamespace> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `hosted_zone` attribute.
  TfRef<String> get hostedZone => TfRef.attribute<String>(this, 'hosted_zone');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `vpc` attribute.
  TfRef<String> get vpc => TfRef.attribute<String>(this, 'vpc');
}
