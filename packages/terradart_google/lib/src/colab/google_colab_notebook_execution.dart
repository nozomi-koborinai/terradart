// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../colab/google_colab_runtime_template.dart'
    show GoogleColabRuntimeTemplate;
import '../compute/google_compute_network.dart' show GoogleComputeNetwork;
import '../compute/google_compute_subnetwork.dart' show GoogleComputeSubnetwork;
import '../dataform/google_dataform_repository.dart'
    show GoogleDataformRepository;
import '../iam/google_service_account.dart' show GoogleServiceAccount;

/// Sensitive field paths for `google_colab_notebook_execution`.
const Set<String> _googleColabNotebookExecutionSensitive = <String>{};

/// Exactly one of `dataform_repository_source`, `gcs_notebook_source`, `direct_notebook_source` on `google_colab_notebook_execution`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.dataformRepositorySource(...)`.
sealed class ColabNotebookExecutionSource {
  const ColabNotebookExecutionSource();

  /// Sets `dataform_repository_source`.
  const factory ColabNotebookExecutionSource.dataformRepositorySource(
    ColabNotebookExecutionDataformRepositorySource dataformRepositorySource,
  ) = ColabNotebookExecutionDataformRepositorySourceChoice;

  /// Sets `gcs_notebook_source`.
  const factory ColabNotebookExecutionSource.gcsNotebookSource(
    ColabNotebookExecutionGcsNotebookSource gcsNotebookSource,
  ) = ColabNotebookExecutionGcsNotebookSourceChoice;

  /// Sets `direct_notebook_source`.
  const factory ColabNotebookExecutionSource.directNotebookSource(
    ColabNotebookExecutionDirectNotebookSource directNotebookSource,
  ) = ColabNotebookExecutionDirectNotebookSourceChoice;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();

  /// The resource arguments behind [encode], as the caller's
  /// [TfArg]s.
  @internal
  Map<String, TfArg<Object?>> get argMap;
}

/// The [ColabNotebookExecutionSource.dataformRepositorySource] choice: sets `dataform_repository_source`.
final class ColabNotebookExecutionDataformRepositorySourceChoice
    extends ColabNotebookExecutionSource {
  const ColabNotebookExecutionDataformRepositorySourceChoice(
    this.dataformRepositorySource,
  );

  final ColabNotebookExecutionDataformRepositorySource dataformRepositorySource;

  @internal
  @override
  String get blockKey => 'dataform_repository_source';

  @internal
  @override
  Map<String, Object?> encode() => {
    'dataform_repository_source': dataformRepositorySource.encode(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'dataform_repository_source': TfArg.literal(
      dataformRepositorySource.encode(),
    ),
  };
}

/// The [ColabNotebookExecutionSource.gcsNotebookSource] choice: sets `gcs_notebook_source`.
final class ColabNotebookExecutionGcsNotebookSourceChoice
    extends ColabNotebookExecutionSource {
  const ColabNotebookExecutionGcsNotebookSourceChoice(this.gcsNotebookSource);

  final ColabNotebookExecutionGcsNotebookSource gcsNotebookSource;

  @internal
  @override
  String get blockKey => 'gcs_notebook_source';

  @internal
  @override
  Map<String, Object?> encode() => {
    'gcs_notebook_source': gcsNotebookSource.encode(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'gcs_notebook_source': TfArg.literal(gcsNotebookSource.encode()),
  };
}

/// The [ColabNotebookExecutionSource.directNotebookSource] choice: sets `direct_notebook_source`.
final class ColabNotebookExecutionDirectNotebookSourceChoice
    extends ColabNotebookExecutionSource {
  const ColabNotebookExecutionDirectNotebookSourceChoice(
    this.directNotebookSource,
  );

  final ColabNotebookExecutionDirectNotebookSource directNotebookSource;

  @internal
  @override
  String get blockKey => 'direct_notebook_source';

  @internal
  @override
  Map<String, Object?> encode() => {
    'direct_notebook_source': directNotebookSource.encode(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'direct_notebook_source': TfArg.literal(directNotebookSource.encode()),
  };
}

/// Exactly one of `notebook_runtime_template_resource_name`, `custom_environment_spec` on `google_colab_notebook_execution`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.notebookRuntimeTemplateResourceName(...)`.
sealed class ColabNotebookExecutionCompute {
  const ColabNotebookExecutionCompute();

  /// Sets `notebook_runtime_template_resource_name`.
  const factory ColabNotebookExecutionCompute.notebookRuntimeTemplateResourceName(
    RefTo<GoogleColabRuntimeTemplate> notebookRuntimeTemplateResourceName,
  ) = ColabNotebookExecutionComputeNotebookRuntimeTemplateResourceName;

  /// Sets `custom_environment_spec`.
  const factory ColabNotebookExecutionCompute.customEnvironmentSpec(
    ColabNotebookExecutionCustomEnvironmentSpec customEnvironmentSpec,
  ) = ColabNotebookExecutionComputeCustomEnvironmentSpec;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();

  /// The resource arguments behind [encode], as the caller's
  /// [TfArg]s.
  @internal
  Map<String, TfArg<Object?>> get argMap;
}

/// The [ColabNotebookExecutionCompute.notebookRuntimeTemplateResourceName] choice: sets `notebook_runtime_template_resource_name`.
final class ColabNotebookExecutionComputeNotebookRuntimeTemplateResourceName
    extends ColabNotebookExecutionCompute {
  const ColabNotebookExecutionComputeNotebookRuntimeTemplateResourceName(
    this.notebookRuntimeTemplateResourceName,
  );

  final RefTo<GoogleColabRuntimeTemplate> notebookRuntimeTemplateResourceName;

  @internal
  @override
  String get blockKey => 'notebook_runtime_template_resource_name';

  @internal
  @override
  Map<String, Object?> encode() => {
    'notebook_runtime_template_resource_name':
        notebookRuntimeTemplateResourceName.encodeAs('id').toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'notebook_runtime_template_resource_name':
        notebookRuntimeTemplateResourceName.encodeAs('id'),
  };
}

/// The [ColabNotebookExecutionCompute.customEnvironmentSpec] choice: sets `custom_environment_spec`.
final class ColabNotebookExecutionComputeCustomEnvironmentSpec
    extends ColabNotebookExecutionCompute {
  const ColabNotebookExecutionComputeCustomEnvironmentSpec(
    this.customEnvironmentSpec,
  );

  final ColabNotebookExecutionCustomEnvironmentSpec customEnvironmentSpec;

  @internal
  @override
  String get blockKey => 'custom_environment_spec';

  @internal
  @override
  Map<String, Object?> encode() => {
    'custom_environment_spec': customEnvironmentSpec.encode(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'custom_environment_spec': TfArg.literal(customEnvironmentSpec.encode()),
  };
}

/// Exactly one of `execution_user`, `service_account` on `google_colab_notebook_execution`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.executionUser(...)`.
sealed class ColabNotebookExecutionIdentity {
  const ColabNotebookExecutionIdentity();

  /// Sets `execution_user`.
  const factory ColabNotebookExecutionIdentity.executionUser(
    TfArg<String> executionUser,
  ) = ColabNotebookExecutionIdentityExecutionUser;

  /// Sets `service_account`.
  const factory ColabNotebookExecutionIdentity.serviceAccount(
    RefTo<GoogleServiceAccount> serviceAccount,
  ) = ColabNotebookExecutionIdentityServiceAccount;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();

  /// The resource arguments behind [encode], as the caller's
  /// [TfArg]s.
  @internal
  Map<String, TfArg<Object?>> get argMap;
}

/// The [ColabNotebookExecutionIdentity.executionUser] choice: sets `execution_user`.
final class ColabNotebookExecutionIdentityExecutionUser
    extends ColabNotebookExecutionIdentity {
  const ColabNotebookExecutionIdentityExecutionUser(this.executionUser);

  final TfArg<String> executionUser;

  @internal
  @override
  String get blockKey => 'execution_user';

  @internal
  @override
  Map<String, Object?> encode() => {'execution_user': executionUser.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'execution_user': executionUser};
}

/// The [ColabNotebookExecutionIdentity.serviceAccount] choice: sets `service_account`.
final class ColabNotebookExecutionIdentityServiceAccount
    extends ColabNotebookExecutionIdentity {
  const ColabNotebookExecutionIdentityServiceAccount(this.serviceAccount);

  final RefTo<GoogleServiceAccount> serviceAccount;

  @internal
  @override
  String get blockKey => 'service_account';

  @internal
  @override
  Map<String, Object?> encode() => {
    'service_account': serviceAccount.encodeAs('email').toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'service_account': serviceAccount.encodeAs('email'),
  };
}

/// Typed helper for the `custom_environment_spec` block of
/// `google_colab_notebook_execution` (derived from provider schema).
@immutable
final class ColabNotebookExecutionCustomEnvironmentSpec {
  const ColabNotebookExecutionCustomEnvironmentSpec({
    this.machineSpec,
    this.networkSpec,
    this.persistentDiskSpec,
    this.shieldedInstanceConfig,
  });

  final ColabNotebookExecutionMachineSpec? machineSpec;

  final ColabNotebookExecutionNetworkSpec? networkSpec;

  final ColabNotebookExecutionPersistentDiskSpec? persistentDiskSpec;

  final ColabNotebookExecutionShieldedInstanceConfig? shieldedInstanceConfig;

  @internal
  Map<String, Object?> encode() => {
    'machine_spec': ?machineSpec?.encode(),
    'network_spec': ?networkSpec?.encode(),
    'persistent_disk_spec': ?persistentDiskSpec?.encode(),
    'shielded_instance_config': ?shieldedInstanceConfig?.encode(),
  };
}

/// Typed helper for the `custom_environment_spec.machine_spec` block of
/// `google_colab_notebook_execution` (derived from provider schema).
@immutable
final class ColabNotebookExecutionMachineSpec {
  const ColabNotebookExecutionMachineSpec({
    this.acceleratorCount,
    this.acceleratorType,
    this.machineType,
  });

  final TfArg<num>? acceleratorCount;

  final ColabNotebookExecutionAcceleratorType? acceleratorType;

  final TfArg<String>? machineType;

  @internal
  Map<String, Object?> encode() => {
    'accelerator_count': ?acceleratorCount?.toTfJson(),
    'accelerator_type': ?acceleratorType?.toTfJson(),
    'machine_type': ?machineType?.toTfJson(),
  };
}

/// `accelerator_type` — derived from the provider schema description.
extension type const ColabNotebookExecutionAcceleratorType._(TfArg<String> _)
    implements TfArg<String> {
  ColabNotebookExecutionAcceleratorType.variable(String name)
    : this._(TfArg.variable(name));
  ColabNotebookExecutionAcceleratorType.expression(String template)
    : this._(TfArg.expression(template));
  const ColabNotebookExecutionAcceleratorType.arg(TfArg<String> arg)
    : this._(arg);

  static const nvidiaTeslaK80 = ColabNotebookExecutionAcceleratorType._(
    TfArgLiteral('NVIDIA_TESLA_K80'),
  );
  static const nvidiaTeslaP100 = ColabNotebookExecutionAcceleratorType._(
    TfArgLiteral('NVIDIA_TESLA_P100'),
  );
  static const nvidiaTeslaV100 = ColabNotebookExecutionAcceleratorType._(
    TfArgLiteral('NVIDIA_TESLA_V100'),
  );
  static const nvidiaTeslaP4 = ColabNotebookExecutionAcceleratorType._(
    TfArgLiteral('NVIDIA_TESLA_P4'),
  );
  static const nvidiaTeslaT4 = ColabNotebookExecutionAcceleratorType._(
    TfArgLiteral('NVIDIA_TESLA_T4'),
  );
  static const nvidiaTeslaA100 = ColabNotebookExecutionAcceleratorType._(
    TfArgLiteral('NVIDIA_TESLA_A100'),
  );
  static const nvidiaA10080gb = ColabNotebookExecutionAcceleratorType._(
    TfArgLiteral('NVIDIA_A100_80GB'),
  );
  static const nvidiaL4 = ColabNotebookExecutionAcceleratorType._(
    TfArgLiteral('NVIDIA_L4'),
  );
  static const nvidiaH10080gb = ColabNotebookExecutionAcceleratorType._(
    TfArgLiteral('NVIDIA_H100_80GB'),
  );
  static const nvidiaH100Mega80gb = ColabNotebookExecutionAcceleratorType._(
    TfArgLiteral('NVIDIA_H100_MEGA_80GB'),
  );
  static const nvidiaH200141gb = ColabNotebookExecutionAcceleratorType._(
    TfArgLiteral('NVIDIA_H200_141GB'),
  );
  static const nvidiaB200 = ColabNotebookExecutionAcceleratorType._(
    TfArgLiteral('NVIDIA_B200'),
  );
  static const nvidiaGb200 = ColabNotebookExecutionAcceleratorType._(
    TfArgLiteral('NVIDIA_GB200'),
  );
  static const nvidiaRtxPro6000 = ColabNotebookExecutionAcceleratorType._(
    TfArgLiteral('NVIDIA_RTX_PRO_6000'),
  );
  static const tpuV2 = ColabNotebookExecutionAcceleratorType._(
    TfArgLiteral('TPU_V2'),
  );
  static const tpuV3 = ColabNotebookExecutionAcceleratorType._(
    TfArgLiteral('TPU_V3'),
  );
  static const tpuV4Pod = ColabNotebookExecutionAcceleratorType._(
    TfArgLiteral('TPU_V4_POD'),
  );
  static const tpuV5Litepod = ColabNotebookExecutionAcceleratorType._(
    TfArgLiteral('TPU_V5_LITEPOD'),
  );

  static const List<ColabNotebookExecutionAcceleratorType> values = [
    nvidiaTeslaK80,
    nvidiaTeslaP100,
    nvidiaTeslaV100,
    nvidiaTeslaP4,
    nvidiaTeslaT4,
    nvidiaTeslaA100,
    nvidiaA10080gb,
    nvidiaL4,
    nvidiaH10080gb,
    nvidiaH100Mega80gb,
    nvidiaH200141gb,
    nvidiaB200,
    nvidiaGb200,
    nvidiaRtxPro6000,
    tpuV2,
    tpuV3,
    tpuV4Pod,
    tpuV5Litepod,
  ];
}

/// Typed helper for the `custom_environment_spec.network_spec` block of
/// `google_colab_notebook_execution` (derived from provider schema).
@immutable
final class ColabNotebookExecutionNetworkSpec {
  const ColabNotebookExecutionNetworkSpec({
    this.enableInternetAccess,
    this.network,
    this.subnetwork,
  });

  final TfArg<bool>? enableInternetAccess;

  final RefTo<GoogleComputeNetwork>? network;

  final RefTo<GoogleComputeSubnetwork>? subnetwork;

  @internal
  Map<String, Object?> encode() => {
    'enable_internet_access': ?enableInternetAccess?.toTfJson(),
    'network': ?network?.encodeAs('id').toTfJson(),
    'subnetwork': ?subnetwork?.encodeAs('id').toTfJson(),
  };
}

/// Typed helper for the `custom_environment_spec.persistent_disk_spec` block of
/// `google_colab_notebook_execution` (derived from provider schema).
@immutable
final class ColabNotebookExecutionPersistentDiskSpec {
  const ColabNotebookExecutionPersistentDiskSpec({
    this.diskSizeGb,
    this.diskType,
  });

  final TfArg<String>? diskSizeGb;

  final TfArg<String>? diskType;

  @internal
  Map<String, Object?> encode() => {
    'disk_size_gb': ?diskSizeGb?.toTfJson(),
    'disk_type': ?diskType?.toTfJson(),
  };
}

/// Typed helper for the `custom_environment_spec.shielded_instance_config` block of
/// `google_colab_notebook_execution` (derived from provider schema).
@immutable
final class ColabNotebookExecutionShieldedInstanceConfig {
  const ColabNotebookExecutionShieldedInstanceConfig({
    this.enableIntegrityMonitoring,
    this.enableSecureBoot,
    this.enableVtpm,
  });

  final TfArg<bool>? enableIntegrityMonitoring;

  final TfArg<bool>? enableSecureBoot;

  final TfArg<bool>? enableVtpm;

  @internal
  Map<String, Object?> encode() => {
    'enable_integrity_monitoring': ?enableIntegrityMonitoring?.toTfJson(),
    'enable_secure_boot': ?enableSecureBoot?.toTfJson(),
    'enable_vtpm': ?enableVtpm?.toTfJson(),
  };
}

/// Typed helper for the `dataform_repository_source` block of
/// `google_colab_notebook_execution` (derived from provider schema).
@immutable
final class ColabNotebookExecutionDataformRepositorySource {
  const ColabNotebookExecutionDataformRepositorySource({
    this.commitSha,
    required this.dataformRepositoryResourceName,
  });

  final TfArg<String>? commitSha;

  final RefTo<GoogleDataformRepository> dataformRepositoryResourceName;

  @internal
  Map<String, Object?> encode() => {
    'commit_sha': ?commitSha?.toTfJson(),
    'dataform_repository_resource_name': dataformRepositoryResourceName
        .encodeAs('id')
        .toTfJson(),
  };
}

/// Typed helper for the `direct_notebook_source` block of
/// `google_colab_notebook_execution` (derived from provider schema).
@immutable
final class ColabNotebookExecutionDirectNotebookSource {
  const ColabNotebookExecutionDirectNotebookSource({required this.content});

  final TfArg<String> content;

  @internal
  Map<String, Object?> encode() => {'content': content.toTfJson()};
}

/// Typed helper for the `gcs_notebook_source` block of
/// `google_colab_notebook_execution` (derived from provider schema).
@immutable
final class ColabNotebookExecutionGcsNotebookSource {
  const ColabNotebookExecutionGcsNotebookSource({
    this.generation,
    required this.uri,
  });

  final TfArg<String>? generation;

  final TfArg<String> uri;

  @internal
  Map<String, Object?> encode() => {
    'generation': ?generation?.toTfJson(),
    'uri': uri.toTfJson(),
  };
}

/// Exactly one of `vm_image`, `custom_container_image` on the `workbench_runtime` block of `google_colab_notebook_execution`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.vmImage(...)`.
sealed class ColabNotebookExecutionWorkbenchRuntime {
  const ColabNotebookExecutionWorkbenchRuntime();

  /// Sets `vm_image`.
  const factory ColabNotebookExecutionWorkbenchRuntime.vmImage(
    ColabNotebookExecutionVmImage vmImage,
  ) = ColabNotebookExecutionWorkbenchRuntimeVmImage;

  /// Sets `custom_container_image`.
  const factory ColabNotebookExecutionWorkbenchRuntime.customContainerImage(
    ColabNotebookExecutionCustomContainerImage customContainerImage,
  ) = ColabNotebookExecutionWorkbenchRuntimeCustomContainerImage;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [ColabNotebookExecutionWorkbenchRuntime.vmImage] choice: sets `vm_image`.
final class ColabNotebookExecutionWorkbenchRuntimeVmImage
    extends ColabNotebookExecutionWorkbenchRuntime {
  const ColabNotebookExecutionWorkbenchRuntimeVmImage(this.vmImage);

  final ColabNotebookExecutionVmImage vmImage;

  @internal
  @override
  String get blockKey => 'vm_image';

  @internal
  @override
  Map<String, Object?> encode() => {'vm_image': vmImage.encode()};
}

/// The [ColabNotebookExecutionWorkbenchRuntime.customContainerImage] choice: sets `custom_container_image`.
final class ColabNotebookExecutionWorkbenchRuntimeCustomContainerImage
    extends ColabNotebookExecutionWorkbenchRuntime {
  const ColabNotebookExecutionWorkbenchRuntimeCustomContainerImage(
    this.customContainerImage,
  );

  final ColabNotebookExecutionCustomContainerImage customContainerImage;

  @internal
  @override
  String get blockKey => 'custom_container_image';

  @internal
  @override
  Map<String, Object?> encode() => {
    'custom_container_image': customContainerImage.encode(),
  };
}

/// Typed helper for the `workbench_runtime.custom_container_image` block of
/// `google_colab_notebook_execution` (derived from provider schema).
@immutable
final class ColabNotebookExecutionCustomContainerImage {
  const ColabNotebookExecutionCustomContainerImage({
    required this.repository,
    this.tag,
  });

  final TfArg<String> repository;

  final TfArg<String>? tag;

  @internal
  Map<String, Object?> encode() => {
    'repository': repository.toTfJson(),
    'tag': ?tag?.toTfJson(),
  };
}

/// Typed helper for the `workbench_runtime.vm_image` block of
/// `google_colab_notebook_execution` (derived from provider schema).
@immutable
final class ColabNotebookExecutionVmImage {
  const ColabNotebookExecutionVmImage({required this.selector, this.project});

  final ColabNotebookExecutionSelector selector;

  final TfArg<String>? project;

  @internal
  Map<String, Object?> encode() => {
    ...selector.encode(),
    'project': ?project?.toTfJson(),
  };
}

/// Exactly one of `family`, `name` on the `workbench_runtime.vm_image` block of `google_colab_notebook_execution`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.family(...)`.
sealed class ColabNotebookExecutionSelector {
  const ColabNotebookExecutionSelector();

  /// Sets `family`.
  const factory ColabNotebookExecutionSelector.family(TfArg<String> family) =
      ColabNotebookExecutionSelectorFamily;

  /// Sets `name`.
  const factory ColabNotebookExecutionSelector.name(TfArg<String> name) =
      ColabNotebookExecutionSelectorName;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [ColabNotebookExecutionSelector.family] choice: sets `family`.
final class ColabNotebookExecutionSelectorFamily
    extends ColabNotebookExecutionSelector {
  const ColabNotebookExecutionSelectorFamily(this.family);

  final TfArg<String> family;

  @internal
  @override
  String get blockKey => 'family';

  @internal
  @override
  Map<String, Object?> encode() => {'family': family.toTfJson()};
}

/// The [ColabNotebookExecutionSelector.name] choice: sets `name`.
final class ColabNotebookExecutionSelectorName
    extends ColabNotebookExecutionSelector {
  const ColabNotebookExecutionSelectorName(this.name);

  final TfArg<String> name;

  @internal
  @override
  String get blockKey => 'name';

  @internal
  @override
  Map<String, Object?> encode() => {'name': name.toTfJson()};
}

/// Factory wrapper for `google_colab_notebook_execution`.
///
/// 'An instance of a notebook Execution'
///
/// Colab Enterprise **notebook execution** — starts a one-shot notebook
/// run (Dataform / GCS / inline source) on a runtime template or custom
/// environment.
///
/// Exactly-one seals:
/// - [source] — [ColabNotebookExecutionSource]
/// - [compute] — [ColabNotebookExecutionCompute]
/// - [identity] — [ColabNotebookExecutionIdentity]
///
/// **Cost / apply:** gcp-cost: Vertex AI `C7E2-9256-1C43` Vertex Colab N2
/// CPU usage us-central1 SKU `7362-581B-29B4` **$0.0379332/h** (+ E2 RAM
/// `9215-A98F-C4CD` **$0.003508236/GiBy.h**). billing-behavior: creating
/// an execution starts Colab Enterprise compute for the job duration
/// (same SKU family as [GoogleColabRuntime]). **Never** wire into
/// apply-smoke.
///
/// Enable `aiplatform.googleapis.com` via [GoogleProjectService] before apply.
final class GoogleColabNotebookExecution extends Resource {
  GoogleColabNotebookExecution(
    super.localName, {
    required TfArg<String> location,
    required TfArg<String> displayName,
    required TfArg<String> gcsOutputUri,
    required ColabNotebookExecutionSource source,
    required ColabNotebookExecutionCompute compute,
    required ColabNotebookExecutionIdentity identity,
    TfArg<String>? notebookExecutionJobId,
    TfArg<String>? executionTimeout,
    TfArg<String>? kernelName,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    ColabNotebookExecutionWorkbenchRuntime? workbenchRuntime,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'location': location,
           'display_name': displayName,
           'gcs_output_uri': gcsOutputUri,
           'notebook_execution_job_id': ?notebookExecutionJobId,
           'execution_timeout': ?executionTimeout,
           'kernel_name': ?kernelName,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
           ...source.argMap,
           ...compute.argMap,
           ...identity.argMap,
           if (workbenchRuntime != null)
             'workbench_runtime': TfArg.literal(workbenchRuntime.encode()),
         },
       );

  static const String tfType = 'google_colab_notebook_execution';

  @override
  Set<String> get sensitiveFields => _googleColabNotebookExecutionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleColabNotebookExecution>`.
  RefTo<GoogleColabNotebookExecution> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `display_name` attribute.
  TfRef<String> get displayName =>
      TfRef.attribute<String>(this, 'display_name');

  /// Reference to `execution_timeout` attribute.
  TfRef<String> get executionTimeout =>
      TfRef.attribute<String>(this, 'execution_timeout');

  /// Reference to `execution_user` attribute.
  TfRef<String> get executionUser =>
      TfRef.attribute<String>(this, 'execution_user');

  /// Reference to `gcs_output_uri` attribute.
  TfRef<String> get gcsOutputUri =>
      TfRef.attribute<String>(this, 'gcs_output_uri');

  /// Reference to `kernel_name` attribute.
  TfRef<String> get kernelName => TfRef.attribute<String>(this, 'kernel_name');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `notebook_execution_job_id` attribute.
  TfRef<String> get notebookExecutionJobId =>
      TfRef.attribute<String>(this, 'notebook_execution_job_id');

  /// Reference to `notebook_runtime_template_resource_name` attribute.
  TfRef<String> get notebookRuntimeTemplateResourceName =>
      TfRef.attribute<String>(this, 'notebook_runtime_template_resource_name');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `service_account` attribute.
  TfRef<String> get serviceAccount =>
      TfRef.attribute<String>(this, 'service_account');
}
