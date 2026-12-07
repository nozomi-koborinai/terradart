// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:terradart_core/terradart_core.dart';
import '../marketplace/azurerm_marketplace_agreement.dart';

/// Sensitive field paths for `azurerm_marketplace_agreement`.
const Set<String> _azurermMarketplaceAgreementSensitive = <String>{};

/// Factory wrapper for `azurerm_marketplace_agreement`.
///
/// Uses this data source to access information about an existing Marketplace
/// Agreement.
final class DataAzurermMarketplaceAgreement extends Data {
  static const String tfType = 'azurerm_marketplace_agreement';

  DataAzurermMarketplaceAgreement(
    super.localName, {
    required TfArg<String> offer,
    required TfArg<String> plan,
    required TfArg<String> publisher,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'offer': offer, 'plan': plan, 'publisher': publisher},
       );

  @override
  Set<String> get sensitiveFields => _azurermMarketplaceAgreementSensitive;

  /// A reference to the `azurerm_marketplace_agreement` this data source reads, for
  /// arguments typed `RefTo<AzurermMarketplaceAgreement>`.
  RefTo<AzurermMarketplaceAgreement> get ref =>
      RefTo.read(this); // ignore: invalid_use_of_internal_member

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `accepted` attribute.
  TfRef<bool> get accepted => TfRef.attribute<bool>(this, 'accepted');

  /// Reference to `license_text_link` attribute.
  TfRef<String> get licenseTextLink =>
      TfRef.attribute<String>(this, 'license_text_link');

  /// Reference to `privacy_policy_link` attribute.
  TfRef<String> get privacyPolicyLink =>
      TfRef.attribute<String>(this, 'privacy_policy_link');

  /// Reference to `offer` attribute.
  TfRef<String> get offer => TfRef.attribute<String>(this, 'offer');

  /// Reference to `plan` attribute.
  TfRef<String> get plan => TfRef.attribute<String>(this, 'plan');

  /// Reference to `publisher` attribute.
  TfRef<String> get publisher => TfRef.attribute<String>(this, 'publisher');
}
