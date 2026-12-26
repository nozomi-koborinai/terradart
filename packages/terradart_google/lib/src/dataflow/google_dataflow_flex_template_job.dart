// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_network.dart' show GoogleComputeNetwork;
import '../compute/google_compute_subnetwork.dart' show GoogleComputeSubnetwork;
import '../iam/google_service_account.dart' show GoogleServiceAccount;
import '../kms/google_kms_crypto_key.dart' show GoogleKmsCryptoKey;

/// Sensitive field paths for `google_dataflow_flex_template_job`.
const Set<String> _googleDataflowFlexTemplateJobSensitive = <String>{};

/// Dataflow Flex Template Job Autoscaling enum for `autoscaling_algorithm`.
extension type const DataflowFlexTemplateJobAutoscalingAlgorithm._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataflowFlexTemplateJobAutoscalingAlgorithm.variable(String name)
    : this._(TfArg.variable(name));
  DataflowFlexTemplateJobAutoscalingAlgorithm.expression(String template)
    : this._(TfArg.expression(template));
  const DataflowFlexTemplateJobAutoscalingAlgorithm.arg(TfArg<String> arg)
    : this._(arg);

  static const autoscalingAlgorithmUnknown =
      DataflowFlexTemplateJobAutoscalingAlgorithm._(
        TfArgLiteral('AUTOSCALING_ALGORITHM_UNKNOWN'),
      );
  static const autoscalingAlgorithmNone =
      DataflowFlexTemplateJobAutoscalingAlgorithm._(
        TfArgLiteral('AUTOSCALING_ALGORITHM_NONE'),
      );
  static const autoscalingAlgorithmBasic =
      DataflowFlexTemplateJobAutoscalingAlgorithm._(
        TfArgLiteral('AUTOSCALING_ALGORITHM_BASIC'),
      );

  static const List<DataflowFlexTemplateJobAutoscalingAlgorithm> values = [
    autoscalingAlgorithmUnknown,
    autoscalingAlgorithmNone,
    autoscalingAlgorithmBasic,
  ];
}

/// Dataflow Flex Template Job Ip enum for `ip_configuration`.
extension type const DataflowFlexTemplateJobIpConfiguration._(TfArg<String> _)
    implements TfArg<String> {
  DataflowFlexTemplateJobIpConfiguration.variable(String name)
    : this._(TfArg.variable(name));
  DataflowFlexTemplateJobIpConfiguration.expression(String template)
    : this._(TfArg.expression(template));
  const DataflowFlexTemplateJobIpConfiguration.arg(TfArg<String> arg)
    : this._(arg);

  static const workerIpPublic = DataflowFlexTemplateJobIpConfiguration._(
    TfArgLiteral('WORKER_IP_PUBLIC'),
  );
  static const workerIpPrivate = DataflowFlexTemplateJobIpConfiguration._(
    TfArgLiteral('WORKER_IP_PRIVATE'),
  );

  static const List<DataflowFlexTemplateJobIpConfiguration> values = [
    workerIpPublic,
    workerIpPrivate,
  ];
}

/// Dataflow Flex Template Job On enum for `on_delete`.
extension type const DataflowFlexTemplateJobOnDelete._(TfArg<String> _)
    implements TfArg<String> {
  DataflowFlexTemplateJobOnDelete.variable(String name)
    : this._(TfArg.variable(name));
  DataflowFlexTemplateJobOnDelete.expression(String template)
    : this._(TfArg.expression(template));
  const DataflowFlexTemplateJobOnDelete.arg(TfArg<String> arg) : this._(arg);

  static const cancel = DataflowFlexTemplateJobOnDelete._(
    TfArgLiteral('cancel'),
  );
  static const drain = DataflowFlexTemplateJobOnDelete._(TfArgLiteral('drain'));

  static const List<DataflowFlexTemplateJobOnDelete> values = [cancel, drain];
}

/// Factory wrapper for `google_dataflow_flex_template_job`.
///
/// Launches a Dataflow job from a Flex Template (`container_spec_gcs_path`).
///
/// A job that reaches a terminal state is launched again on the next apply.
/// This suits a streaming job and surprises with a batch job.
///
/// Destroying the resource cancels the job. With [onDelete] set to `drain`,
/// the job first processes the data it already took in, so a destroy can take
/// long.
///
/// Set workers, network, locations and the service account with the arguments
/// of this class. The provider rejects a value that is also in [parameters].
final class GoogleDataflowFlexTemplateJob extends Resource {
  GoogleDataflowFlexTemplateJob(
    super.localName, {
    required TfArg<String> name,
    required TfArg<String> containerSpecGcsPath,
    TfArg<String>? region,
    TfArg<Map<String, String>>? parameters,
    TfArg<String>? tempLocation,
    TfArg<String>? stagingLocation,
    RefTo<GoogleServiceAccount>? serviceAccountEmail,
    RefTo<GoogleComputeNetwork>? network,
    RefTo<GoogleComputeSubnetwork>? subnetwork,
    DataflowFlexTemplateJobIpConfiguration? ipConfiguration,
    TfArg<num>? numWorkers,
    TfArg<num>? maxWorkers,
    TfArg<String>? machineType,
    TfArg<String>? launcherMachineType,
    DataflowFlexTemplateJobAutoscalingAlgorithm? autoscalingAlgorithm,
    TfArg<bool>? enableStreamingEngine,
    TfArg<String>? sdkContainerImage,
    RefTo<GoogleKmsCryptoKey>? kmsKeyName,
    TfArg<List<String>>? additionalExperiments,
    TfArg<List<String>>? additionalPipelineOptions,
    TfArg<Map<String, String>>? transformNameMapping,
    TfArg<Map<String, String>>? labels,
    DataflowFlexTemplateJobOnDelete? onDelete,
    TfArg<bool>? skipWaitOnJobTermination,
    TfArg<bool>? createIgnoreAlreadyExists,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'container_spec_gcs_path': containerSpecGcsPath,
           'region': ?region,
           'parameters': ?parameters,
           'temp_location': ?tempLocation,
           'staging_location': ?stagingLocation,
           'service_account_email': ?serviceAccountEmail?.encodeAs('email'),
           'network': ?network?.encodeAs('name'),
           'subnetwork': ?subnetwork?.encodeAs('self_link'),
           'ip_configuration': ?ipConfiguration,
           'num_workers': ?numWorkers,
           'max_workers': ?maxWorkers,
           'machine_type': ?machineType,
           'launcher_machine_type': ?launcherMachineType,
           'autoscaling_algorithm': ?autoscalingAlgorithm,
           'enable_streaming_engine': ?enableStreamingEngine,
           'sdk_container_image': ?sdkContainerImage,
           'kms_key_name': ?kmsKeyName?.encodeAs('id'),
           'additional_experiments': ?additionalExperiments,
           'additional_pipeline_options': ?additionalPipelineOptions,
           'transform_name_mapping': ?transformNameMapping,
           'labels': ?labels,
           'on_delete': ?onDelete,
           'skip_wait_on_job_termination': ?skipWaitOnJobTermination,
           'create_ignore_already_exists': ?createIgnoreAlreadyExists,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_dataflow_flex_template_job';

  @override
  Set<String> get sensitiveFields => _googleDataflowFlexTemplateJobSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleDataflowFlexTemplateJob>`.
  RefTo<GoogleDataflowFlexTemplateJob> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `job_id` attribute.
  TfRef<String> get jobId => TfRef.attribute<String>(this, 'job_id');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');

  /// Reference to `additional_experiments` attribute.
  TfRef<List<String>> get additionalExperiments =>
      TfRef.attribute<List<String>>(this, 'additional_experiments');

  /// Reference to `additional_pipeline_options` attribute.
  TfRef<List<String>> get additionalPipelineOptions =>
      TfRef.attribute<List<String>>(this, 'additional_pipeline_options');

  /// Reference to `autoscaling_algorithm` attribute.
  TfRef<String> get autoscalingAlgorithm =>
      TfRef.attribute<String>(this, 'autoscaling_algorithm');

  /// Reference to `container_spec_gcs_path` attribute.
  TfRef<String> get containerSpecGcsPath =>
      TfRef.attribute<String>(this, 'container_spec_gcs_path');

  /// Reference to `create_ignore_already_exists` attribute.
  TfRef<bool> get createIgnoreAlreadyExists =>
      TfRef.attribute<bool>(this, 'create_ignore_already_exists');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `enable_streaming_engine` attribute.
  TfRef<bool> get enableStreamingEngine =>
      TfRef.attribute<bool>(this, 'enable_streaming_engine');

  /// Reference to `ip_configuration` attribute.
  TfRef<String> get ipConfiguration =>
      TfRef.attribute<String>(this, 'ip_configuration');

  /// Reference to `kms_key_name` attribute.
  TfRef<String> get kmsKeyName => TfRef.attribute<String>(this, 'kms_key_name');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `launcher_machine_type` attribute.
  TfRef<String> get launcherMachineType =>
      TfRef.attribute<String>(this, 'launcher_machine_type');

  /// Reference to `machine_type` attribute.
  TfRef<String> get machineType =>
      TfRef.attribute<String>(this, 'machine_type');

  /// Reference to `max_workers` attribute.
  TfRef<num> get maxWorkers => TfRef.attribute<num>(this, 'max_workers');

  /// Reference to `network` attribute.
  TfRef<String> get network => TfRef.attribute<String>(this, 'network');

  /// Reference to `num_workers` attribute.
  TfRef<num> get numWorkers => TfRef.attribute<num>(this, 'num_workers');

  /// Reference to `on_delete` attribute.
  TfRef<String> get onDelete => TfRef.attribute<String>(this, 'on_delete');

  /// Reference to `parameters` attribute.
  TfRef<Map<String, String>> get parameters =>
      TfRef.attribute<Map<String, String>>(this, 'parameters');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `sdk_container_image` attribute.
  TfRef<String> get sdkContainerImage =>
      TfRef.attribute<String>(this, 'sdk_container_image');

  /// Reference to `service_account_email` attribute.
  TfRef<String> get serviceAccountEmail =>
      TfRef.attribute<String>(this, 'service_account_email');

  /// Reference to `skip_wait_on_job_termination` attribute.
  TfRef<bool> get skipWaitOnJobTermination =>
      TfRef.attribute<bool>(this, 'skip_wait_on_job_termination');

  /// Reference to `staging_location` attribute.
  TfRef<String> get stagingLocation =>
      TfRef.attribute<String>(this, 'staging_location');

  /// Reference to `subnetwork` attribute.
  TfRef<String> get subnetwork => TfRef.attribute<String>(this, 'subnetwork');

  /// Reference to `temp_location` attribute.
  TfRef<String> get tempLocation =>
      TfRef.attribute<String>(this, 'temp_location');

  /// Reference to `transform_name_mapping` attribute.
  TfRef<Map<String, String>> get transformNameMapping =>
      TfRef.attribute<Map<String, String>>(this, 'transform_name_mapping');
}
