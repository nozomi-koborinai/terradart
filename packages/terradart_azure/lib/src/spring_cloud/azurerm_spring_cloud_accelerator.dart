// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../spring_cloud/azurerm_spring_cloud_service.dart'
    show AzurermSpringCloudService;

/// Sensitive field paths for `azurerm_spring_cloud_accelerator`.
const Set<String> _azurermSpringCloudAcceleratorSensitive = <String>{};

/// Spring Cloud Accelerator enum for `name`.
extension type const SpringCloudAcceleratorName._(TfArg<String> _)
    implements TfArg<String> {
  SpringCloudAcceleratorName.variable(String name)
    : this._(TfArg.variable(name));
  SpringCloudAcceleratorName.expression(String template)
    : this._(TfArg.expression(template));
  const SpringCloudAcceleratorName.arg(TfArg<String> arg) : this._(arg);

  static const defaultCase = SpringCloudAcceleratorName._(
    TfArgLiteral('default'),
  );

  static const List<SpringCloudAcceleratorName> values = [defaultCase];
}

/// Factory wrapper for `azurerm_spring_cloud_accelerator`.
final class AzurermSpringCloudAccelerator extends Resource {
  AzurermSpringCloudAccelerator(
    super.localName, {
    required SpringCloudAcceleratorName name,
    required RefTo<AzurermSpringCloudService> springCloudServiceId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'spring_cloud_service_id': springCloudServiceId.encodeAs('id'),
         },
       );

  static const String tfType = 'azurerm_spring_cloud_accelerator';

  @override
  Set<String> get sensitiveFields => _azurermSpringCloudAcceleratorSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermSpringCloudAccelerator>`.
  RefTo<AzurermSpringCloudAccelerator> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `spring_cloud_service_id` attribute.
  TfRef<String> get springCloudServiceId =>
      TfRef.attribute<String>(this, 'spring_cloud_service_id');
}
