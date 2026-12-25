import 'package:terradart_google/terradart_google.dart';
import 'package:test/test.dart';

void main() {
  test('a subnetwork input of any name takes a reference, in a list too', () {
    final resources = _SubnetworkStack().synth().tfJson['resource'] as Map;
    const id = r'${google_compute_subnetwork.app.id}';

    expect(
      resources,
      containsPair('google_container_cluster', {
        'app': containsPair('private_cluster_config', {
          'private_endpoint_subnetwork': id,
        }),
      }),
    );
    expect(
      resources,
      containsPair('google_composer_environment', {
        'app': containsPair('config', {
          'private_environment_config': {
            'cloud_composer_connection_subnetwork': id,
          },
        }),
      }),
    );
    expect(
      resources,
      containsPair('google_network_connectivity_service_connection_policy', {
        'app': containsPair('psc_config', {
          'subnetworks': [id, 'projects/p/regions/r/subnetworks/other'],
        }),
      }),
    );
    expect(
      resources,
      containsPair('google_vpc_access_connector', {
        'app': containsPair('subnet', [
          {'name': r'${google_compute_subnetwork.app.name}'},
        ]),
      }),
    );
    // Typed by Magic Modules as a `selfLink` reference.
    expect(
      resources,
      containsPair('google_compute_network_attachment', {
        'app': containsPair('subnetworks', [
          r'${google_compute_subnetwork.app.self_link}',
        ]),
      }),
    );
  });
}

final class _SubnetworkStack extends Stack {
  _SubnetworkStack() : super(providers: const [GoogleProvider(project: 'p')]) {
    final network = add(
      GoogleComputeNetwork('app', name: const .literal('app')),
    );
    final subnet = add(
      GoogleComputeSubnetwork(
        'app',
        name: const .literal('app'),
        network: network.ref,
      ),
    );
    add(
      GoogleContainerCluster(
        'app',
        name: const .literal('app'),
        privateClusterConfig: .new(privateEndpointSubnetwork: subnet.ref),
      ),
    );
    add(
      GoogleComposerEnvironment(
        'app',
        name: const .literal('app'),
        config: .new(
          privateEnvironmentConfig: .new(
            cloudComposerConnectionSubnetwork: subnet.ref,
          ),
        ),
      ),
    );
    add(
      GoogleNetworkConnectivityServiceConnectionPolicy(
        'app',
        name: const .literal('app'),
        location: const .literal('r'),
        network: network.ref,
        serviceClass: const .literal('gcp-memorystore-redis'),
        pscConfig: .new(
          subnetworks: .literal([
            subnet.ref,
            .literal('projects/p/regions/r/subnetworks/other'),
          ]),
        ),
      ),
    );
    add(
      GoogleVpcAccessConnector(
        'app',
        name: const .literal('app'),
        subnet: .new(name: subnet.ref),
      ),
    );
    add(
      GoogleComputeNetworkAttachment(
        'app',
        name: const .literal('app'),
        connectionPreference: .acceptAutomatic,
        subnetworks: .literal([subnet.ref]),
      ),
    );
  }
}
