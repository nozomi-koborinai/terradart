// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
/// Azure Resource Manager firewall resources.
library;

export 'package:terradart_core/terradart_core.dart';

export 'src/data/azurerm_firewall.dart' show DataAzurermFirewall;
export 'src/data/azurerm_firewall_policy.dart' show DataAzurermFirewallPolicy;
export 'src/firewall/azurerm_firewall.dart'
    show
        AzurermFirewall,
        FirewallIpConfiguration,
        FirewallManagementIpConfiguration,
        FirewallSkuName,
        FirewallSkuTier,
        FirewallThreatIntelMode,
        FirewallVirtualHub;
export 'src/firewall/azurerm_firewall_application_rule_collection.dart'
    show
        AzurermFirewallApplicationRuleCollection,
        FirewallApplicationRuleCollectionAction,
        FirewallApplicationRuleCollectionProtocol,
        FirewallApplicationRuleCollectionRule,
        FirewallApplicationRuleCollectionType;
export 'src/firewall/azurerm_firewall_nat_rule_collection.dart'
    show
        AzurermFirewallNatRuleCollection,
        FirewallNatRuleCollectionAction,
        FirewallNatRuleCollectionProtocols,
        FirewallNatRuleCollectionRule;
export 'src/firewall/azurerm_firewall_network_rule_collection.dart'
    show
        AzurermFirewallNetworkRuleCollection,
        FirewallNetworkRuleCollectionAction,
        FirewallNetworkRuleCollectionProtocols,
        FirewallNetworkRuleCollectionRule;
export 'src/firewall/azurerm_firewall_policy.dart'
    show
        AzurermFirewallPolicy,
        FirewallPolicyDns,
        FirewallPolicyExplicitProxy,
        FirewallPolicyIdentity,
        FirewallPolicyInsights,
        FirewallPolicyIntrusionDetection,
        FirewallPolicyLogAnalyticsWorkspace,
        FirewallPolicyMode,
        FirewallPolicyProtocol,
        FirewallPolicySignatureOverrides,
        FirewallPolicySku,
        FirewallPolicyState,
        FirewallPolicyThreatIntelligenceAllowlist,
        FirewallPolicyThreatIntelligenceMode,
        FirewallPolicyTlsCertificate,
        FirewallPolicyTrafficBypass,
        FirewallPolicyType;
export 'src/firewall/azurerm_firewall_policy_rule_collection_group.dart'
    show
        AzurermFirewallPolicyRuleCollectionGroup,
        FirewallPolicyRuleCollectionGroupApplicationRuleCollection,
        FirewallPolicyRuleCollectionGroupApplicationRuleCollectionAction,
        FirewallPolicyRuleCollectionGroupApplicationRuleCollectionProtocols,
        FirewallPolicyRuleCollectionGroupApplicationRuleCollectionRule,
        FirewallPolicyRuleCollectionGroupHttpHeaders,
        FirewallPolicyRuleCollectionGroupNatRuleCollection,
        FirewallPolicyRuleCollectionGroupNatRuleCollectionAction,
        FirewallPolicyRuleCollectionGroupNatRuleCollectionProtocols,
        FirewallPolicyRuleCollectionGroupNatRuleCollectionRule,
        FirewallPolicyRuleCollectionGroupNetworkRuleCollection,
        FirewallPolicyRuleCollectionGroupNetworkRuleCollectionProtocols,
        FirewallPolicyRuleCollectionGroupNetworkRuleCollectionRule,
        FirewallPolicyRuleCollectionGroupType;
