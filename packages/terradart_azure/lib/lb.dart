// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
/// Azure Resource Manager lb resources.
library;

export 'package:terradart_core/terradart_core.dart';

export 'src/data/azurerm_lb.dart' show DataAzurermLb;
export 'src/data/azurerm_lb_backend_address_pool.dart'
    show DataAzurermLbBackendAddressPool;
export 'src/data/azurerm_lb_outbound_rule.dart' show DataAzurermLbOutboundRule;
export 'src/data/azurerm_lb_rule.dart' show DataAzurermLbRule;
export 'src/lb/azurerm_lb.dart'
    show
        AzurermLb,
        LbFrontendIpConfiguration,
        LbPrivateIpAddressAllocation,
        LbPrivateIpAddressVersion,
        LbSku,
        LbSkuTier;
export 'src/lb/azurerm_lb_backend_address_pool.dart'
    show
        AzurermLbBackendAddressPool,
        LbBackendAddressPoolProtocol,
        LbBackendAddressPoolSynchronousMode,
        LbBackendAddressPoolTunnelInterface,
        LbBackendAddressPoolType;
export 'src/lb/azurerm_lb_backend_address_pool_address.dart'
    show
        AzurermLbBackendAddressPoolAddress,
        LbBackendAddressPoolAddressAttachment,
        LbBackendAddressPoolAddressAttachmentBackendAddressIpConfigurationId,
        LbBackendAddressPoolAddressAttachmentVirtualNetworkId;
export 'src/lb/azurerm_lb_nat_pool.dart'
    show AzurermLbNatPool, LbNatPoolProtocol;
export 'src/lb/azurerm_lb_nat_rule.dart'
    show AzurermLbNatRule, LbNatRuleProtocol;
export 'src/lb/azurerm_lb_outbound_rule.dart'
    show
        AzurermLbOutboundRule,
        LbOutboundRuleFrontendIpConfiguration,
        LbOutboundRuleProtocol;
export 'src/lb/azurerm_lb_probe.dart'
    show AzurermLbProbe, LbProbeNoHealthyBackendsBehavior, LbProbeProtocol;
export 'src/lb/azurerm_lb_rule.dart' show AzurermLbRule, LbRuleProtocol;
