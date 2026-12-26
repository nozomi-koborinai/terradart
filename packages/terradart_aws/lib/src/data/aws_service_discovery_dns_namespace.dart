// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_service_discovery_dns_namespace`.
const Set<String> _awsServiceDiscoveryDnsNamespaceSensitive = <String>{};

/// Data Service Discovery Dns Namespace enum for `type`.
extension type const DataServiceDiscoveryDnsNamespaceType._(TfArg<String> _)
    implements TfArg<String> {
  DataServiceDiscoveryDnsNamespaceType.variable(String name)
    : this._(TfArg.variable(name));
  DataServiceDiscoveryDnsNamespaceType.expression(String template)
    : this._(TfArg.expression(template));
  const DataServiceDiscoveryDnsNamespaceType.arg(TfArg<String> arg)
    : this._(arg);

  static const dnsPublic = DataServiceDiscoveryDnsNamespaceType._(
    TfArgLiteral('DNS_PUBLIC'),
  );
  static const dnsPrivate = DataServiceDiscoveryDnsNamespaceType._(
    TfArgLiteral('DNS_PRIVATE'),
  );

  static const List<DataServiceDiscoveryDnsNamespaceType> values = [
    dnsPublic,
    dnsPrivate,
  ];
}

/// Factory wrapper for `aws_service_discovery_dns_namespace`.
final class DataAwsServiceDiscoveryDnsNamespace extends Data {
  DataAwsServiceDiscoveryDnsNamespace(
    super.localName, {
    required TfArg<String> name,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    required DataServiceDiscoveryDnsNamespaceType type,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'name': name, 'region': ?region, 'tags': ?tags, 'type': type},
       );

  static const String tfType = 'aws_service_discovery_dns_namespace';

  @override
  Set<String> get sensitiveFields => _awsServiceDiscoveryDnsNamespaceSensitive;

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `hosted_zone` attribute.
  TfRef<String> get hostedZone => TfRef.attribute<String>(this, 'hosted_zone');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');
}
