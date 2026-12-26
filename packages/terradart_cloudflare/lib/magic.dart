// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
/// Cloudflare Magic WAN, Magic Transit, and Magic Network Monitoring.
library;

export 'package:terradart_core/terradart_core.dart';

export 'src/data/cloudflare_magic_network_monitoring_configuration.dart'
    show DataCloudflareMagicNetworkMonitoringConfiguration;
export 'src/data/cloudflare_magic_network_monitoring_rule.dart'
    show DataCloudflareMagicNetworkMonitoringRule;
export 'src/data/cloudflare_magic_network_monitoring_rules.dart'
    show DataCloudflareMagicNetworkMonitoringRules;
export 'src/data/cloudflare_magic_transit_cf1_site.dart'
    show DataCloudflareMagicTransitCf1Site;
export 'src/data/cloudflare_magic_transit_cf1_sites.dart'
    show DataCloudflareMagicTransitCf1Sites;
export 'src/data/cloudflare_magic_transit_connector.dart'
    show
        DataCloudflareMagicTransitConnector,
        DataMagicTransitConnectorDeviceType,
        DataMagicTransitConnectorFilter,
        DataMagicTransitConnectorLookup,
        DataMagicTransitConnectorLookupConnectorId,
        DataMagicTransitConnectorLookupFilter;
export 'src/data/cloudflare_magic_transit_connectors.dart'
    show
        DataCloudflareMagicTransitConnectors,
        DataMagicTransitConnectorsDeviceType;
export 'src/data/cloudflare_magic_transit_site.dart'
    show
        DataCloudflareMagicTransitSite,
        DataMagicTransitSiteFilter,
        DataMagicTransitSiteLookup,
        DataMagicTransitSiteLookupFilter,
        DataMagicTransitSiteLookupSiteId;
export 'src/data/cloudflare_magic_transit_site_acl.dart'
    show DataCloudflareMagicTransitSiteAcl;
export 'src/data/cloudflare_magic_transit_site_acls.dart'
    show DataCloudflareMagicTransitSiteAcls;
export 'src/data/cloudflare_magic_transit_site_lan.dart'
    show DataCloudflareMagicTransitSiteLan;
export 'src/data/cloudflare_magic_transit_site_lans.dart'
    show DataCloudflareMagicTransitSiteLans;
export 'src/data/cloudflare_magic_transit_site_wan.dart'
    show DataCloudflareMagicTransitSiteWan;
export 'src/data/cloudflare_magic_transit_site_wans.dart'
    show DataCloudflareMagicTransitSiteWans;
export 'src/data/cloudflare_magic_transit_sites.dart'
    show DataCloudflareMagicTransitSites;
export 'src/data/cloudflare_magic_wan_bgp_filter_profile.dart'
    show DataCloudflareMagicWanBgpFilterProfile;
export 'src/data/cloudflare_magic_wan_bgp_filter_profiles.dart'
    show DataCloudflareMagicWanBgpFilterProfiles;
export 'src/data/cloudflare_magic_wan_gre_tunnel.dart'
    show DataCloudflareMagicWanGreTunnel;
export 'src/data/cloudflare_magic_wan_ipsec_tunnel.dart'
    show DataCloudflareMagicWanIpsecTunnel;
export 'src/data/cloudflare_magic_wan_static_route.dart'
    show DataCloudflareMagicWanStaticRoute;
export 'src/magic/cloudflare_magic_network_monitoring_configuration.dart'
    show
        CloudflareMagicNetworkMonitoringConfiguration,
        MagicNetworkMonitoringConfigurationWarpDevices;
export 'src/magic/cloudflare_magic_network_monitoring_rule.dart'
    show
        CloudflareMagicNetworkMonitoringRule,
        MagicNetworkMonitoringRuleDuration,
        MagicNetworkMonitoringRulePrefixMatch,
        MagicNetworkMonitoringRuleType,
        MagicNetworkMonitoringRuleZscoreSensitivity,
        MagicNetworkMonitoringRuleZscoreTarget;
export 'src/magic/cloudflare_magic_transit_cf1_site.dart'
    show
        CloudflareMagicTransitCf1Site,
        MagicTransitCf1SiteBody,
        MagicTransitCf1SiteLocation;
export 'src/magic/cloudflare_magic_transit_connector.dart'
    show CloudflareMagicTransitConnector, MagicTransitConnectorDevice;
export 'src/magic/cloudflare_magic_transit_site.dart'
    show CloudflareMagicTransitSite, MagicTransitSiteLocation;
export 'src/magic/cloudflare_magic_transit_site_acl.dart'
    show
        CloudflareMagicTransitSiteAcl,
        MagicTransitSiteAclLan1,
        MagicTransitSiteAclLan2,
        MagicTransitSiteAclProtocols;
export 'src/magic/cloudflare_magic_transit_site_lan.dart'
    show
        CloudflareMagicTransitSiteLan,
        MagicTransitSiteLanDhcpOptions,
        MagicTransitSiteLanDhcpRelay,
        MagicTransitSiteLanDhcpServer,
        MagicTransitSiteLanNat,
        MagicTransitSiteLanRemoteSubnets,
        MagicTransitSiteLanRoutedSubnets,
        MagicTransitSiteLanStaticAddressing,
        MagicTransitSiteLanType;
export 'src/magic/cloudflare_magic_transit_site_wan.dart'
    show
        CloudflareMagicTransitSiteWan,
        MagicTransitSiteWanHealthCheckRate,
        MagicTransitSiteWanStaticAddressing;
export 'src/magic/cloudflare_magic_wan_bgp_filter_profile.dart'
    show
        CloudflareMagicWanBgpFilterProfile,
        MagicWanBgpFilterProfileMatchAction;
export 'src/magic/cloudflare_magic_wan_gre_tunnel.dart'
    show
        CloudflareMagicWanGreTunnel,
        MagicWanGreTunnelBgp,
        MagicWanGreTunnelDirection,
        MagicWanGreTunnelHealthCheck,
        MagicWanGreTunnelRate,
        MagicWanGreTunnelTarget,
        MagicWanGreTunnelType;
export 'src/magic/cloudflare_magic_wan_ipsec_tunnel.dart'
    show
        CloudflareMagicWanIpsecTunnel,
        MagicWanIpsecTunnelBgp,
        MagicWanIpsecTunnelCustomRemoteIdentities,
        MagicWanIpsecTunnelDirection,
        MagicWanIpsecTunnelHealthCheck,
        MagicWanIpsecTunnelRate,
        MagicWanIpsecTunnelTarget,
        MagicWanIpsecTunnelType;
export 'src/magic/cloudflare_magic_wan_static_route.dart'
    show CloudflareMagicWanStaticRoute, MagicWanStaticRouteScope;
