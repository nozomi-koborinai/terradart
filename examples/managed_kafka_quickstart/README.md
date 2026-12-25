# Managed Service for Apache Kafka quickstart

A Kafka topic that one service account may write, copied to Pub/Sub by a managed connector:

```text
orders-producer ──write──▶ Kafka topic `orders` ──Pub/Sub Sink connector──▶ Pub/Sub topic `orders-from-kafka`
```

It shows how the five factories fit together, and how the topic's ACL decides who gets through.

## Before you apply

Both clusters bill by the hour while they exist, even when idle. At the minimum size used here (3 vCPUs and 3 GiB each) the us-central1 list prices add up to about $0.50 an hour, or $12 a day:

| | Per hour |
|---|---|
| Kafka cluster compute | $0.19 |
| Kafka cluster storage (300 GB) | $0.07 |
| Kafka Connect cluster compute | $0.25 |

Check the [current prices](https://cloud.google.com/managed-service-for-apache-kafka/pricing) first, and run `terradart destroy` when you are done. Each cluster can take up to 30 minutes to create.

## Prerequisites

- Dart SDK >= 3.12
- The [`terradart` command](https://terradart.dev/docs/cli/): `dart install terradart_cli`. It brings its own OpenTofu, so there is no Terraform to install
- A GCP project with billing enabled and credentials configured (`gcloud auth application-default login`)
- The Cloud Resource Manager API enabled in that project (`gcloud services enable cloudresourcemanager.googleapis.com`). The provider reads the project number and sets the project IAM grant through it. The stack enables the other APIs

## Usage

```bash
dart pub get
cd examples/managed_kafka_quickstart
export GCP_PROJECT_ID=your-project-id
terradart plan
```

## What gets created

- VPC `kafka-vpc` with a `/22` subnet, the smallest a Kafka Connect cluster accepts
- Kafka cluster `orders-kafka` with the topic `orders` (3 partitions, 3 replicas, 7-day retention)
- Service account `orders-producer`, with `roles/managedkafka.client` so it can connect to the cluster
- An ACL on `orders`
- Kafka Connect cluster `orders-connect` with the connector `orders-to-pubsub`
- Pub/Sub topic `orders-from-kafka` and the pull subscription `orders-from-kafka-pull`

## How access works

IAM decides who may connect to the cluster. Kafka ACLs decide what a connected client may do.

A topic without an ACL is open to every client that can connect. The first ACL entry closes it to everyone who is not listed. That includes the Managed Kafka service agent, which the connector runs as, so the ACL has two entries:

| Principal | Operation | Why |
|---|---|---|
| `orders-producer` | `WRITE` | sends orders |
| the Managed Kafka service agent | `READ` | the connector reads orders |

This ACL covers `orders` only. The connector's consumer group and the topics Kafka Connect keeps for itself have no ACL, so they stay open to it. If you later add an ACL on `allTopics` or `allConsumerGroups`, [list the service agent there too](https://docs.cloud.google.com/managed-service-for-apache-kafka/docs/connect-cluster/create-connect-cluster).

To add a consumer, give its service account `roles/managedkafka.client` and a `READ` entry in the same ACL. `GoogleManagedKafkaAcl` is authoritative: an apply removes entries that are not in the Stack.

## Try it

The cluster has no public address, so run the producer inside `kafka-vpc`, as `orders-producer`. The `bootstrap_address` output is the address to connect to. Then read the copies from Pub/Sub:

```bash
gcloud pubsub subscriptions pull orders-from-kafka-pull --auto-ack --limit=5
```
