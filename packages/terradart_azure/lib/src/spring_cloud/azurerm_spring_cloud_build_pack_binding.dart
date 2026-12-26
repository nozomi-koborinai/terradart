// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../spring_cloud/azurerm_spring_cloud_builder.dart'
    show AzurermSpringCloudBuilder;

/// Sensitive field paths for `azurerm_spring_cloud_build_pack_binding`.
const Set<String> _azurermSpringCloudBuildPackBindingSensitive = <String>{};

/// Spring Cloud Build Pack Binding enum for `binding_type`.
extension type const SpringCloudBuildPackBindingType._(TfArg<String> _)
    implements TfArg<String> {
  SpringCloudBuildPackBindingType.variable(String name)
    : this._(TfArg.variable(name));
  SpringCloudBuildPackBindingType.expression(String template)
    : this._(TfArg.expression(template));
  const SpringCloudBuildPackBindingType.arg(TfArg<String> arg) : this._(arg);

  static const applicationInsights = SpringCloudBuildPackBindingType._(
    TfArgLiteral('ApplicationInsights'),
  );
  static const apacheSkyWalking = SpringCloudBuildPackBindingType._(
    TfArgLiteral('ApacheSkyWalking'),
  );
  static const appDynamics = SpringCloudBuildPackBindingType._(
    TfArgLiteral('AppDynamics'),
  );
  static const dynatrace = SpringCloudBuildPackBindingType._(
    TfArgLiteral('Dynatrace'),
  );
  static const newRelic = SpringCloudBuildPackBindingType._(
    TfArgLiteral('NewRelic'),
  );
  static const elasticApm = SpringCloudBuildPackBindingType._(
    TfArgLiteral('ElasticAPM'),
  );

  static const List<SpringCloudBuildPackBindingType> values = [
    applicationInsights,
    apacheSkyWalking,
    appDynamics,
    dynatrace,
    newRelic,
    elasticApm,
  ];
}

/// Typed helper for the `launch` block of
/// `azurerm_spring_cloud_build_pack_binding` (derived from provider schema).
@immutable
final class SpringCloudBuildPackBindingLaunch {
  const SpringCloudBuildPackBindingLaunch({this.properties, this.secrets});

  final TfArg<Map<String, String>>? properties;

  final TfArg<Map<String, String>>? secrets;

  @internal
  Map<String, Object?> encode() => {
    'properties': ?properties?.toTfJson(),
    'secrets': ?secrets?.toTfJson(),
  };
}

/// Factory wrapper for `azurerm_spring_cloud_build_pack_binding`.
///
/// Manages a Spring Cloud Build Pack Binding.
final class AzurermSpringCloudBuildPackBinding extends Resource {
  AzurermSpringCloudBuildPackBinding(
    super.localName, {
    SpringCloudBuildPackBindingType? bindingType,
    required TfArg<String> name,
    required RefTo<AzurermSpringCloudBuilder> springCloudBuilderId,
    SpringCloudBuildPackBindingLaunch? launch,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'binding_type': ?bindingType,
           'name': name,
           'spring_cloud_builder_id': springCloudBuilderId.encodeAs('id'),
           if (launch != null) 'launch': TfArg.literal(launch.encode()),
         },
       );

  static const String tfType = 'azurerm_spring_cloud_build_pack_binding';

  @override
  Set<String> get sensitiveFields =>
      _azurermSpringCloudBuildPackBindingSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermSpringCloudBuildPackBinding>`.
  RefTo<AzurermSpringCloudBuildPackBinding> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `binding_type` attribute.
  TfRef<String> get bindingType =>
      TfRef.attribute<String>(this, 'binding_type');

  /// Reference to `spring_cloud_builder_id` attribute.
  TfRef<String> get springCloudBuilderId =>
      TfRef.attribute<String>(this, 'spring_cloud_builder_id');
}
