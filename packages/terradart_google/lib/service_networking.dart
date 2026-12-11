// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
/// Service Networking — VPC peering between user networks and Google service
/// VPCs, plus Serverless VPC Access connectors for Cloud Run / Functions /
/// App Engine egress into a consumer VPC.
library;

export 'package:terradart_core/terradart_core.dart';

export 'src/data/google_service_networking_peered_dns_domain.dart'
    show DataGoogleServiceNetworkingPeeredDnsDomain;
export 'src/data/google_vpc_access_connector.dart'
    show DataGoogleVpcAccessConnector;
export 'src/service_networking/google_service_networking_connection.dart'
    show GoogleServiceNetworkingConnection;
export 'src/service_networking/google_service_networking_peered_dns_domain.dart'
    show GoogleServiceNetworkingPeeredDnsDomain;
export 'src/service_networking/google_service_networking_vpc_service_controls.dart'
    show GoogleServiceNetworkingVpcServiceControls;
export 'src/service_networking/google_vpc_access_connector.dart'
    show
        GoogleVpcAccessConnector,
        VpcAccessConnectorMaxCapacity,
        VpcAccessConnectorMaxCapacityMaxInstances,
        VpcAccessConnectorMaxCapacityMaxThroughput,
        VpcAccessConnectorMinCapacity,
        VpcAccessConnectorMinCapacityMinInstances,
        VpcAccessConnectorMinCapacityMinThroughput,
        VpcAccessConnectorSubnet;
