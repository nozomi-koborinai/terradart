// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../palo_alto/azurerm_palo_alto_local_rulestack.dart'
    show AzurermPaloAltoLocalRulestack;

/// Sensitive field paths for `azurerm_palo_alto_local_rulestack_fqdn_list`.
const Set<String> _azurermPaloAltoLocalRulestackFqdnListSensitive = <String>{};

/// Factory wrapper for `azurerm_palo_alto_local_rulestack_fqdn_list`.
final class AzurermPaloAltoLocalRulestackFqdnList extends Resource {
  AzurermPaloAltoLocalRulestackFqdnList(
    super.localName, {
    TfArg<String>? auditComment,
    TfArg<String>? description,
    required TfArg<List<String>> fullyQualifiedDomainNames,
    required TfArg<String> name,
    required RefTo<AzurermPaloAltoLocalRulestack> rulestackId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'audit_comment': ?auditComment,
           'description': ?description,
           'fully_qualified_domain_names': fullyQualifiedDomainNames,
           'name': name,
           'rulestack_id': rulestackId.encodeAs('id'),
         },
       );

  static const String tfType = 'azurerm_palo_alto_local_rulestack_fqdn_list';

  @override
  Set<String> get sensitiveFields =>
      _azurermPaloAltoLocalRulestackFqdnListSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermPaloAltoLocalRulestackFqdnList>`.
  RefTo<AzurermPaloAltoLocalRulestackFqdnList> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `audit_comment` attribute.
  TfRef<String> get auditComment =>
      TfRef.attribute<String>(this, 'audit_comment');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `fully_qualified_domain_names` attribute.
  TfRef<List<String>> get fullyQualifiedDomainNames =>
      TfRef.attribute<List<String>>(this, 'fully_qualified_domain_names');

  /// Reference to `rulestack_id` attribute.
  TfRef<String> get rulestackId =>
      TfRef.attribute<String>(this, 'rulestack_id');
}
