// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_confidential_ledger`.
const Set<String> _azurermConfidentialLedgerSensitive = <String>{};

/// Confidential Ledger enum for `ledger_type`.
extension type const ConfidentialLedgerType._(TfArg<String> _)
    implements TfArg<String> {
  ConfidentialLedgerType.variable(String name) : this._(TfArg.variable(name));
  ConfidentialLedgerType.expression(String template)
    : this._(TfArg.expression(template));
  const ConfidentialLedgerType.arg(TfArg<String> arg) : this._(arg);

  static const private = ConfidentialLedgerType._(TfArgLiteral('Private'));
  static const public = ConfidentialLedgerType._(TfArgLiteral('Public'));

  static const List<ConfidentialLedgerType> values = [private, public];
}

/// Typed helper for the `azuread_based_service_principal` block of
/// `azurerm_confidential_ledger` (derived from provider schema).
@immutable
final class ConfidentialLedgerAzureadBasedServicePrincipal {
  const ConfidentialLedgerAzureadBasedServicePrincipal({
    required this.ledgerRoleName,
    required this.principalId,
    required this.tenantId,
  });

  final ConfidentialLedgerRoleName ledgerRoleName;

  final TfArg<String> principalId;

  final TfArg<String> tenantId;

  @internal
  Map<String, Object?> encode() => {
    'ledger_role_name': ledgerRoleName.toTfJson(),
    'principal_id': principalId.toTfJson(),
    'tenant_id': tenantId.toTfJson(),
  };
}

/// `ledger_role_name` — derived from the provider schema description.
extension type const ConfidentialLedgerRoleName._(TfArg<String> _)
    implements TfArg<String> {
  ConfidentialLedgerRoleName.variable(String name)
    : this._(TfArg.variable(name));
  ConfidentialLedgerRoleName.expression(String template)
    : this._(TfArg.expression(template));
  const ConfidentialLedgerRoleName.arg(TfArg<String> arg) : this._(arg);

  static const administrator = ConfidentialLedgerRoleName._(
    TfArgLiteral('Administrator'),
  );
  static const contributor = ConfidentialLedgerRoleName._(
    TfArgLiteral('Contributor'),
  );
  static const reader = ConfidentialLedgerRoleName._(TfArgLiteral('Reader'));

  static const List<ConfidentialLedgerRoleName> values = [
    administrator,
    contributor,
    reader,
  ];
}

/// Typed helper for the `certificate_based_security_principal` block of
/// `azurerm_confidential_ledger` (derived from provider schema).
@immutable
final class ConfidentialLedgerCertificateBasedSecurityPrincipal {
  const ConfidentialLedgerCertificateBasedSecurityPrincipal({
    required this.ledgerRoleName,
    required this.pemPublicKey,
  });

  final ConfidentialLedgerRoleName ledgerRoleName;

  final TfArg<String> pemPublicKey;

  @internal
  Map<String, Object?> encode() => {
    'ledger_role_name': ledgerRoleName.toTfJson(),
    'pem_public_key': pemPublicKey.toTfJson(),
  };
}

/// Factory wrapper for `azurerm_confidential_ledger`.
///
/// Manages a Confidential Ledger.
final class AzurermConfidentialLedger extends Resource {
  static const String tfType = 'azurerm_confidential_ledger';

  AzurermConfidentialLedger(
    super.localName, {
    required ConfidentialLedgerType ledgerType,
    required TfArg<String> location,
    required TfArg<String> name,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    TfArg<Map<String, String>>? tags,
    required List<ConfidentialLedgerAzureadBasedServicePrincipal>
    azureadBasedServicePrincipal,
    List<ConfidentialLedgerCertificateBasedSecurityPrincipal>?
    certificateBasedSecurityPrincipal,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'ledger_type': ledgerType,
           'location': location,
           'name': name,
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'tags': ?tags,
           'azuread_based_service_principal': TfArg.literal([
             for (final e in azureadBasedServicePrincipal) e.encode(),
           ]),
           if (certificateBasedSecurityPrincipal != null)
             'certificate_based_security_principal': TfArg.literal([
               for (final e in certificateBasedSecurityPrincipal) e.encode(),
             ]),
         },
       );

  @override
  Set<String> get sensitiveFields => _azurermConfidentialLedgerSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermConfidentialLedger>`.
  RefTo<AzurermConfidentialLedger> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `identity_service_endpoint` attribute.
  TfRef<String> get identityServiceEndpoint =>
      TfRef.attribute<String>(this, 'identity_service_endpoint');

  /// Reference to `ledger_endpoint` attribute.
  TfRef<String> get ledgerEndpoint =>
      TfRef.attribute<String>(this, 'ledger_endpoint');

  /// Reference to `ledger_type` attribute.
  TfRef<String> get ledgerType => TfRef.attribute<String>(this, 'ledger_type');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
