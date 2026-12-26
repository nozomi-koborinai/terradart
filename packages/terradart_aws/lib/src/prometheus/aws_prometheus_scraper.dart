// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_security_group.dart' show AwsSecurityGroup;
import '../ec2/aws_subnet.dart' show AwsSubnet;
import '../eks/aws_eks_cluster.dart' show AwsEksCluster;
import '../iam/aws_iam_role.dart' show AwsIamRole;
import '../opensearch/aws_opensearch_domain.dart' show AwsOpensearchDomain;
import '../prometheus/aws_prometheus_workspace.dart'
    show AwsPrometheusWorkspace;

/// Sensitive field paths for `aws_prometheus_scraper`.
const Set<String> _awsPrometheusScraperSensitive = <String>{};

/// Exactly one of `amp`, `cloudwatch` on the `destination` block of `aws_prometheus_scraper`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.amp(...)`.
sealed class PrometheusScraperDestination {
  const PrometheusScraperDestination();

  /// Sets `amp`.
  const factory PrometheusScraperDestination.amp(
    List<PrometheusScraperAmp> amp,
  ) = PrometheusScraperDestinationAmp;

  /// Sets `cloudwatch`.
  const factory PrometheusScraperDestination.cloudwatch(
    List<PrometheusScraperCloudwatch> cloudwatch,
  ) = PrometheusScraperDestinationCloudwatch;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [PrometheusScraperDestination.amp] choice: sets `amp`.
final class PrometheusScraperDestinationAmp
    extends PrometheusScraperDestination {
  const PrometheusScraperDestinationAmp(this.amp);

  final List<PrometheusScraperAmp> amp;

  @internal
  @override
  String get blockKey => 'amp';

  @internal
  @override
  Map<String, Object?> encode() => {
    'amp': [for (final e in amp) e.encode()],
  };
}

/// The [PrometheusScraperDestination.cloudwatch] choice: sets `cloudwatch`.
final class PrometheusScraperDestinationCloudwatch
    extends PrometheusScraperDestination {
  const PrometheusScraperDestinationCloudwatch(this.cloudwatch);

  final List<PrometheusScraperCloudwatch> cloudwatch;

  @internal
  @override
  String get blockKey => 'cloudwatch';

  @internal
  @override
  Map<String, Object?> encode() => {
    'cloudwatch': [for (final e in cloudwatch) e.encode()],
  };
}

/// Typed helper for the `destination.amp` block of
/// `aws_prometheus_scraper` (derived from provider schema).
@immutable
final class PrometheusScraperAmp {
  const PrometheusScraperAmp({required this.workspaceArn});

  final RefTo<AwsPrometheusWorkspace> workspaceArn;

  @internal
  Map<String, Object?> encode() => {
    'workspace_arn': workspaceArn.encodeAs('arn').toTfJson(),
  };
}

/// Typed helper for the `destination.cloudwatch` block of
/// `aws_prometheus_scraper` (derived from provider schema).
@immutable
final class PrometheusScraperCloudwatch {
  const PrometheusScraperCloudwatch({required this.datasetArn});

  final TfArg<String> datasetArn;

  @internal
  Map<String, Object?> encode() => {'dataset_arn': datasetArn.toTfJson()};
}

/// Typed helper for the `exporter` block of
/// `aws_prometheus_scraper` (derived from provider schema).
@immutable
final class PrometheusScraperExporter {
  const PrometheusScraperExporter({this.opensearch});

  final List<PrometheusScraperOpensearch>? opensearch;

  @internal
  Map<String, Object?> encode() => {
    if (opensearch != null)
      'opensearch': [for (final e in opensearch!) e.encode()],
  };
}

/// Typed helper for the `exporter.opensearch` block of
/// `aws_prometheus_scraper` (derived from provider schema).
@immutable
final class PrometheusScraperOpensearch {
  const PrometheusScraperOpensearch({required this.domainArn});

  final RefTo<AwsOpensearchDomain> domainArn;

  @internal
  Map<String, Object?> encode() => {
    'domain_arn': domainArn.encodeAs('arn').toTfJson(),
  };
}

/// Typed helper for the `role_configuration` block of
/// `aws_prometheus_scraper` (derived from provider schema).
@immutable
final class PrometheusScraperRoleConfiguration {
  const PrometheusScraperRoleConfiguration({
    this.sourceRoleArn,
    this.targetRoleArn,
  });

  final RefTo<AwsIamRole>? sourceRoleArn;

  final RefTo<AwsIamRole>? targetRoleArn;

  @internal
  Map<String, Object?> encode() => {
    'source_role_arn': ?sourceRoleArn?.encodeAs('arn').toTfJson(),
    'target_role_arn': ?targetRoleArn?.encodeAs('arn').toTfJson(),
  };
}

/// Exactly one of `eks`, `vpc` on the `source` block of `aws_prometheus_scraper`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.eks(...)`.
sealed class PrometheusScraperSource {
  const PrometheusScraperSource();

  /// Sets `eks`.
  const factory PrometheusScraperSource.eks(List<PrometheusScraperEks> eks) =
      PrometheusScraperSourceEks;

  /// Sets `vpc`.
  const factory PrometheusScraperSource.vpc(List<PrometheusScraperVpc> vpc) =
      PrometheusScraperSourceVpc;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [PrometheusScraperSource.eks] choice: sets `eks`.
final class PrometheusScraperSourceEks extends PrometheusScraperSource {
  const PrometheusScraperSourceEks(this.eks);

  final List<PrometheusScraperEks> eks;

  @internal
  @override
  String get blockKey => 'eks';

  @internal
  @override
  Map<String, Object?> encode() => {
    'eks': [for (final e in eks) e.encode()],
  };
}

/// The [PrometheusScraperSource.vpc] choice: sets `vpc`.
final class PrometheusScraperSourceVpc extends PrometheusScraperSource {
  const PrometheusScraperSourceVpc(this.vpc);

  final List<PrometheusScraperVpc> vpc;

  @internal
  @override
  String get blockKey => 'vpc';

  @internal
  @override
  Map<String, Object?> encode() => {
    'vpc': [for (final e in vpc) e.encode()],
  };
}

/// Typed helper for the `source.eks` block of
/// `aws_prometheus_scraper` (derived from provider schema).
@immutable
final class PrometheusScraperEks {
  const PrometheusScraperEks({
    required this.clusterArn,
    this.securityGroupIds,
    required this.subnetIds,
  });

  final RefTo<AwsEksCluster> clusterArn;

  final TfArg<List<RefTo<AwsSecurityGroup>>>? securityGroupIds;

  final TfArg<List<RefTo<AwsSubnet>>> subnetIds;

  @internal
  Map<String, Object?> encode() => {
    'cluster_arn': clusterArn.encodeAs('arn').toTfJson(),
    'security_group_ids': ?securityGroupIds?.encodeAs('id').toTfJson(),
    'subnet_ids': subnetIds.encodeAs('id').toTfJson(),
  };
}

/// Typed helper for the `source.vpc` block of
/// `aws_prometheus_scraper` (derived from provider schema).
@immutable
final class PrometheusScraperVpc {
  const PrometheusScraperVpc({
    required this.securityGroupIds,
    required this.subnetIds,
  });

  final TfArg<List<RefTo<AwsSecurityGroup>>> securityGroupIds;

  final TfArg<List<RefTo<AwsSubnet>>> subnetIds;

  @internal
  Map<String, Object?> encode() => {
    'security_group_ids': securityGroupIds.encodeAs('id').toTfJson(),
    'subnet_ids': subnetIds.encodeAs('id').toTfJson(),
  };
}

/// Factory wrapper for `aws_prometheus_scraper`.
final class AwsPrometheusScraper extends Resource {
  AwsPrometheusScraper(
    super.localName, {
    TfArg<String>? alias,
    TfArg<String>? region,
    required TfArg<String> scrapeConfiguration,
    TfArg<Map<String, String>>? tags,
    List<PrometheusScraperDestination>? destination,
    List<PrometheusScraperExporter>? exporter,
    List<PrometheusScraperRoleConfiguration>? roleConfiguration,
    List<PrometheusScraperSource>? source,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'alias': ?alias,
           'region': ?region,
           'scrape_configuration': scrapeConfiguration,
           'tags': ?tags,
           if (destination != null)
             'destination': TfArg.literal([
               for (final e in destination) e.encode(),
             ]),
           if (exporter != null)
             'exporter': TfArg.literal([for (final e in exporter) e.encode()]),
           if (roleConfiguration != null)
             'role_configuration': TfArg.literal([
               for (final e in roleConfiguration) e.encode(),
             ]),
           if (source != null)
             'source': TfArg.literal([for (final e in source) e.encode()]),
         },
       );

  static const String tfType = 'aws_prometheus_scraper';

  @override
  Set<String> get sensitiveFields => _awsPrometheusScraperSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsPrometheusScraper>`.
  RefTo<AwsPrometheusScraper> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `role_arn` attribute.
  TfRef<String> get roleArn => TfRef.attribute<String>(this, 'role_arn');

  /// Reference to `tags_all` attribute.
  TfRef<Map<String, String>> get tagsAll =>
      TfRef.attribute<Map<String, String>>(this, 'tags_all');

  /// Reference to `alias` attribute.
  TfRef<String> get alias => TfRef.attribute<String>(this, 'alias');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `scrape_configuration` attribute.
  TfRef<String> get scrapeConfiguration =>
      TfRef.attribute<String>(this, 'scrape_configuration');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
