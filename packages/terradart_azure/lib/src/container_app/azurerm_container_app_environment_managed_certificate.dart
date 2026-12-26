// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../container_app/azurerm_container_app_environment.dart'
    show AzurermContainerAppEnvironment;

/// Sensitive field paths for `azurerm_container_app_environment_managed_certificate`.
const Set<String> _azurermContainerAppEnvironmentManagedCertificateSensitive =
    <String>{};

/// Container App Environment Managed Certificate Domain Control enum for `domain_control_validation`.
extension type const ContainerAppEnvironmentManagedCertificateDomainControlValidation._(
  TfArg<String> _
)
    implements TfArg<String> {
  ContainerAppEnvironmentManagedCertificateDomainControlValidation.variable(
    String name,
  ) : this._(TfArg.variable(name));
  ContainerAppEnvironmentManagedCertificateDomainControlValidation.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const ContainerAppEnvironmentManagedCertificateDomainControlValidation.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const cname =
      ContainerAppEnvironmentManagedCertificateDomainControlValidation._(
        TfArgLiteral('CNAME'),
      );
  static const http =
      ContainerAppEnvironmentManagedCertificateDomainControlValidation._(
        TfArgLiteral('HTTP'),
      );

  static const List<
    ContainerAppEnvironmentManagedCertificateDomainControlValidation
  >
  values = [cname, http];
}

/// Factory wrapper for `azurerm_container_app_environment_managed_certificate`.
final class AzurermContainerAppEnvironmentManagedCertificate extends Resource {
  AzurermContainerAppEnvironmentManagedCertificate(
    super.localName, {
    required RefTo<AzurermContainerAppEnvironment> containerAppEnvironmentId,
    ContainerAppEnvironmentManagedCertificateDomainControlValidation?
    domainControlValidation,
    required TfArg<String> name,
    required TfArg<String> subjectName,
    TfArg<Map<String, String>>? tags,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'container_app_environment_id': containerAppEnvironmentId.encodeAs(
             'id',
           ),
           'domain_control_validation': ?domainControlValidation,
           'name': name,
           'subject_name': subjectName,
           'tags': ?tags,
         },
       );

  static const String tfType =
      'azurerm_container_app_environment_managed_certificate';

  @override
  Set<String> get sensitiveFields =>
      _azurermContainerAppEnvironmentManagedCertificateSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermContainerAppEnvironmentManagedCertificate>`.
  RefTo<AzurermContainerAppEnvironmentManagedCertificate> get ref =>
      RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `validation_token` attribute.
  TfRef<String> get validationToken =>
      TfRef.attribute<String>(this, 'validation_token');

  /// Reference to `container_app_environment_id` attribute.
  TfRef<String> get containerAppEnvironmentId =>
      TfRef.attribute<String>(this, 'container_app_environment_id');

  /// Reference to `domain_control_validation` attribute.
  TfRef<String> get domainControlValidation =>
      TfRef.attribute<String>(this, 'domain_control_validation');

  /// Reference to `subject_name` attribute.
  TfRef<String> get subjectName =>
      TfRef.attribute<String>(this, 'subject_name');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
