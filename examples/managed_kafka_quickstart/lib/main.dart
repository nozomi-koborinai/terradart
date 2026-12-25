/// Managed Service for Apache Kafka quickstart -- orders from Kafka to
/// Pub/Sub.
///
/// Defines a `ManagedKafkaStack` that provisions:
/// - a Kafka cluster in its own VPC, with an `orders` topic,
/// - a producer service account, and an ACL that lets only it write `orders`,
/// - a Kafka Connect cluster whose Pub/Sub Sink connector copies `orders` to
///   a Pub/Sub topic with a pull subscription.
///
/// Both clusters bill by the hour: read `## Before you apply` in the README.
/// Run `bin/infra.dart` to synth into `tf-out/`.
library;

import 'package:terradart_google/compute.dart';
import 'package:terradart_google/iam.dart';
import 'package:terradart_google/managed.dart';
import 'package:terradart_google/project.dart';
import 'package:terradart_google/provider.dart';
import 'package:terradart_google/pubsub.dart';
import 'package:terradart_time/terradart_time.dart';

final class ManagedKafkaStack extends Stack {
  ManagedKafkaStack({required String projectId})
    : super(
        providers: [
          GoogleProvider(project: projectId, region: 'us-central1'),
          const TimeProvider(),
        ],
      ) {
    const region = 'us-central1';
    const connectorId = 'orders-to-pubsub';

    // The smallest size either cluster accepts: 3 vCPUs with 1 GiB each.
    const minVcpus = '3';
    const minMemoryBytes = '${3 * 1024 * 1024 * 1024}';

    final apis = [
      for (final (name, api) in [
        ('compute', GoogleApi.compute),
        ('iam', GoogleApi.iam),
        ('managedkafka', GoogleApi.managedkafka),
        ('pubsub', GoogleApi.pubsub),
      ])
        add(
          GoogleProjectService(
            'api_$name',
            service: api,
            disableOnDestroy: .literal(false),
          ),
        ),
    ];
    final apiDeps = [
      add(
        TimeSleep(
          'api_propagation',
          createDuration: .duration(const Duration(seconds: 60)),
          triggers: .literal({
            for (final api in apis) api.localName: api.id.interpolation,
          }),
          dependsOn: apis,
        ),
      ),
    ];

    final vpc = add(
      GoogleComputeNetwork(
        'kafka',
        name: .literal('kafka-vpc'),
        autoCreateSubnetworks: .literal(false),
        dependsOn: apiDeps,
      ),
    );

    final subnet = add(
      GoogleComputeSubnetwork(
        'kafka',
        name: .literal('kafka-subnet'),
        region: .literal(region),
        network: vpc.ref,
        // Kafka Connect rejects a worker subnet smaller than /22.
        ipCidrRange: .literal('10.10.0.0/22'),
      ),
    );

    final kafka = add(
      GoogleManagedKafkaCluster(
        'orders',
        clusterId: .literal('orders-kafka'),
        location: .literal(region),
        capacityConfig: ManagedKafkaClusterCapacityConfig(
          vcpuCount: .literal(minVcpus),
          memoryBytes: .literal(minMemoryBytes),
        ),
        gcpConfig: ManagedKafkaClusterGcpConfig(
          accessConfig: .new(networkConfigs: [.new(subnet: subnet.ref)]),
        ),
        dependsOn: apiDeps,
      ),
    );

    final orders = add(
      GoogleManagedKafkaTopic(
        'orders',
        topicId: .literal('orders'),
        cluster: kafka.clusterId,
        location: .literal(region),
        partitionCount: .literal(3),
        replicationFactor: .literal(3),
        configs: .literal({
          'retention.ms': '${const Duration(days: 7).inMilliseconds}',
        }),
      ),
    );

    final producer = add(
      GoogleServiceAccount(
        'producer',
        accountId: .literal('orders-producer'),
        displayName: .literal('Orders Kafka producer'),
        dependsOn: apiDeps,
      ),
    );

    // IAM decides who may connect to the cluster; the ACL below decides what
    // a connected client may do. A producer needs both.
    add(
      GoogleProjectIamMember(
        'producer_kafka_client',
        project: .literal(projectId),
        role: .literal('roles/managedkafka.client'),
        member: producer.principal,
      ),
    );

    // The connector runs as this service agent. Google creates it when the
    // Managed Kafka API is enabled.
    final current = add(DataGoogleProject('current'));
    final kafkaAgent =
        'service-${current.number.interpolation}'
        '@gcp-sa-managedkafka.iam.gserviceaccount.com';

    // A topic without an ACL is open to every client that can connect. The
    // first entry closes it to everyone not listed, the service agent
    // included, so the connector needs its own READ entry.
    final ordersAcl = add(
      GoogleManagedKafkaAcl(
        'orders',
        aclId: .expression('topic/${orders.topicId.interpolation}'),
        cluster: kafka.clusterId,
        location: .literal(region),
        aclEntries: [
          .new(
            principal: .expression('User:${producer.email.interpolation}'),
            operation: .write,
            permissionType: .allow,
          ),
          .new(
            principal: .expression('User:$kafkaAgent'),
            operation: .read,
            permissionType: .allow,
          ),
        ],
      ),
    );

    final connect = add(
      GoogleManagedKafkaConnectCluster(
        'orders',
        connectClusterId: .literal('orders-connect'),
        kafkaCluster: kafka.id,
        location: .literal(region),
        capacityConfig: ManagedKafkaConnectClusterCapacityConfig(
          vcpuCount: .literal(minVcpus),
          memoryBytes: .literal(minMemoryBytes),
        ),
        gcpConfig: ManagedKafkaConnectClusterGcpConfig(
          accessConfig: .new(networkConfigs: [.new(primarySubnet: subnet.ref)]),
        ),
      ),
    );

    final ordersCopy = add(
      GooglePubsubTopic(
        'orders',
        name: .literal('orders-from-kafka'),
        dependsOn: apiDeps,
      ),
    );

    // Pub/Sub drops a message published to a topic without a subscription.
    final ordersPull = add(
      GooglePubsubSubscription(
        'orders',
        name: .literal('orders-from-kafka-pull'),
        topic: ordersCopy.ref,
      ),
    );

    final agentPublisher = add(
      GooglePubsubTopicIamMember(
        'kafka_agent_publisher',
        topic: ordersCopy.ref,
        role: .literal('roles/pubsub.publisher'),
        member: .serviceAccount(kafkaAgent),
        // IAM rejects a principal that does not exist yet. The service agent
        // creates the cluster, so it exists once the cluster does.
        dependsOn: [kafka],
      ),
    );

    add(
      GoogleManagedKafkaConnector(
        'orders_to_pubsub',
        connectorId: .literal(connectorId),
        connectCluster: connect.connectClusterId,
        location: .literal(region),
        configs: .literal({
          'connector.class':
              'com.google.pubsub.kafka.sink.CloudPubSubSinkConnector',
          'name': connectorId,
          // One task per partition is the most that can run in parallel.
          'tasks.max': orders.partitionCount.interpolation,
          'topics': orders.topicId.interpolation,
          'key.converter': 'org.apache.kafka.connect.storage.StringConverter',
          'value.converter': 'org.apache.kafka.connect.storage.StringConverter',
          'cps.project': projectId,
          'cps.topic': ordersCopy.name.interpolation,
        }),
        // Without a policy a failed task stays failed, even after a transient
        // error such as a grant that has not propagated yet.
        taskRestartPolicy: ManagedKafkaConnectorTaskRestartPolicy(
          minimumBackoff: .duration(const Duration(minutes: 1)),
          maximumBackoff: .duration(const Duration(minutes: 30)),
        ),
        dependsOn: [ordersAcl, agentPublisher],
      ),
    );

    addOutput('bootstrap_address', kafka.bootstrapAddress);
    addOutput('orders_subscription', ordersPull.name);
  }
}
