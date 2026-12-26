// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../compute/azurerm_capacity_reservation_group.dart'
    show AzurermCapacityReservationGroup;
import '../compute/azurerm_disk_encryption_set.dart'
    show AzurermDiskEncryptionSet;
import '../compute/azurerm_proximity_placement_group.dart'
    show AzurermProximityPlacementGroup;
import '../identity/azurerm_user_assigned_identity.dart'
    show AzurermUserAssignedIdentity;
import '../key_vault/azurerm_key_vault.dart' show AzurermKeyVault;
import '../lb/azurerm_lb_backend_address_pool.dart'
    show AzurermLbBackendAddressPool;
import '../network/azurerm_application_security_group.dart'
    show AzurermApplicationSecurityGroup;
import '../network/azurerm_network_security_group.dart'
    show AzurermNetworkSecurityGroup;
import '../network/azurerm_public_ip_prefix.dart' show AzurermPublicIpPrefix;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;
import '../storage/azurerm_storage_account.dart' show AzurermStorageAccount;
import '../subnet/azurerm_subnet.dart' show AzurermSubnet;

/// Sensitive field paths for `azurerm_orchestrated_virtual_machine_scale_set`.
const Set<String> _azurermOrchestratedVirtualMachineScaleSetSensitive =
    <String>{
      'extension.protected_settings',
      'os_profile.custom_data',
      'os_profile.linux_configuration.admin_password',
      'os_profile.windows_configuration.additional_unattend_content.content',
      'os_profile.windows_configuration.admin_password',
      'user_data_base64',
    };

/// Orchestrated Virtual Machine Scale Set Eviction enum for `eviction_policy`.
extension type const OrchestratedVirtualMachineScaleSetEvictionPolicy._(
  TfArg<String> _
)
    implements TfArg<String> {
  OrchestratedVirtualMachineScaleSetEvictionPolicy.variable(String name)
    : this._(TfArg.variable(name));
  OrchestratedVirtualMachineScaleSetEvictionPolicy.expression(String template)
    : this._(TfArg.expression(template));
  const OrchestratedVirtualMachineScaleSetEvictionPolicy.arg(TfArg<String> arg)
    : this._(arg);

  static const deallocate = OrchestratedVirtualMachineScaleSetEvictionPolicy._(
    TfArgLiteral('Deallocate'),
  );
  static const delete = OrchestratedVirtualMachineScaleSetEvictionPolicy._(
    TfArgLiteral('Delete'),
  );

  static const List<OrchestratedVirtualMachineScaleSetEvictionPolicy> values = [
    deallocate,
    delete,
  ];
}

/// Orchestrated Virtual Machine Scale Set License enum for `license_type`.
extension type const OrchestratedVirtualMachineScaleSetLicenseType._(
  TfArg<String> _
)
    implements TfArg<String> {
  OrchestratedVirtualMachineScaleSetLicenseType.variable(String name)
    : this._(TfArg.variable(name));
  OrchestratedVirtualMachineScaleSetLicenseType.expression(String template)
    : this._(TfArg.expression(template));
  const OrchestratedVirtualMachineScaleSetLicenseType.arg(TfArg<String> arg)
    : this._(arg);

  static const none = OrchestratedVirtualMachineScaleSetLicenseType._(
    TfArgLiteral('None'),
  );
  static const windowsClient = OrchestratedVirtualMachineScaleSetLicenseType._(
    TfArgLiteral('Windows_Client'),
  );
  static const windowsServer = OrchestratedVirtualMachineScaleSetLicenseType._(
    TfArgLiteral('Windows_Server'),
  );

  static const List<OrchestratedVirtualMachineScaleSetLicenseType> values = [
    none,
    windowsClient,
    windowsServer,
  ];
}

/// Orchestrated Virtual Machine Scale Set Network Api enum for `network_api_version`.
extension type const OrchestratedVirtualMachineScaleSetNetworkApiVersion._(
  TfArg<String> _
)
    implements TfArg<String> {
  OrchestratedVirtualMachineScaleSetNetworkApiVersion.variable(String name)
    : this._(TfArg.variable(name));
  OrchestratedVirtualMachineScaleSetNetworkApiVersion.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const OrchestratedVirtualMachineScaleSetNetworkApiVersion.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const v2022x11x01 =
      OrchestratedVirtualMachineScaleSetNetworkApiVersion._(
        TfArgLiteral('2022-11-01'),
      );
  static const v2020x11x01 =
      OrchestratedVirtualMachineScaleSetNetworkApiVersion._(
        TfArgLiteral('2020-11-01'),
      );

  static const List<OrchestratedVirtualMachineScaleSetNetworkApiVersion>
  values = [v2022x11x01, v2020x11x01];
}

/// Orchestrated Virtual Machine Scale Set enum for `priority`.
extension type const OrchestratedVirtualMachineScaleSetPriority._(
  TfArg<String> _
)
    implements TfArg<String> {
  OrchestratedVirtualMachineScaleSetPriority.variable(String name)
    : this._(TfArg.variable(name));
  OrchestratedVirtualMachineScaleSetPriority.expression(String template)
    : this._(TfArg.expression(template));
  const OrchestratedVirtualMachineScaleSetPriority.arg(TfArg<String> arg)
    : this._(arg);

  static const regular = OrchestratedVirtualMachineScaleSetPriority._(
    TfArgLiteral('Regular'),
  );
  static const spot = OrchestratedVirtualMachineScaleSetPriority._(
    TfArgLiteral('Spot'),
  );

  static const List<OrchestratedVirtualMachineScaleSetPriority> values = [
    regular,
    spot,
  ];
}

/// Orchestrated Virtual Machine Scale Set Upgrade enum for `upgrade_mode`.
extension type const OrchestratedVirtualMachineScaleSetUpgradeMode._(
  TfArg<String> _
)
    implements TfArg<String> {
  OrchestratedVirtualMachineScaleSetUpgradeMode.variable(String name)
    : this._(TfArg.variable(name));
  OrchestratedVirtualMachineScaleSetUpgradeMode.expression(String template)
    : this._(TfArg.expression(template));
  const OrchestratedVirtualMachineScaleSetUpgradeMode.arg(TfArg<String> arg)
    : this._(arg);

  static const automatic = OrchestratedVirtualMachineScaleSetUpgradeMode._(
    TfArgLiteral('Automatic'),
  );
  static const manual = OrchestratedVirtualMachineScaleSetUpgradeMode._(
    TfArgLiteral('Manual'),
  );
  static const rolling = OrchestratedVirtualMachineScaleSetUpgradeMode._(
    TfArgLiteral('Rolling'),
  );

  static const List<OrchestratedVirtualMachineScaleSetUpgradeMode> values = [
    automatic,
    manual,
    rolling,
  ];
}

/// At most one of `capacity_reservation_group_id`, `proximity_placement_group_id` on `azurerm_orchestrated_virtual_machine_scale_set`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.capacityReservationGroupId(...)`.
sealed class OrchestratedVirtualMachineScaleSetGroupId {
  const OrchestratedVirtualMachineScaleSetGroupId();

  /// Sets `capacity_reservation_group_id`.
  const factory OrchestratedVirtualMachineScaleSetGroupId.capacityReservationGroupId(
    RefTo<AzurermCapacityReservationGroup> capacityReservationGroupId,
  ) = OrchestratedVirtualMachineScaleSetCapacityReservationGroupId;

  /// Sets `proximity_placement_group_id`.
  const factory OrchestratedVirtualMachineScaleSetGroupId.proximityPlacementGroupId(
    RefTo<AzurermProximityPlacementGroup> proximityPlacementGroupId,
  ) = OrchestratedVirtualMachineScaleSetProximityPlacementGroupId;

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

/// The [OrchestratedVirtualMachineScaleSetGroupId.capacityReservationGroupId] choice: sets `capacity_reservation_group_id`.
final class OrchestratedVirtualMachineScaleSetCapacityReservationGroupId
    extends OrchestratedVirtualMachineScaleSetGroupId {
  const OrchestratedVirtualMachineScaleSetCapacityReservationGroupId(
    this.capacityReservationGroupId,
  );

  final RefTo<AzurermCapacityReservationGroup> capacityReservationGroupId;

  @internal
  @override
  String get blockKey => 'capacity_reservation_group_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'capacity_reservation_group_id': capacityReservationGroupId
        .encodeAs('id')
        .toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'capacity_reservation_group_id': capacityReservationGroupId.encodeAs('id'),
  };
}

/// The [OrchestratedVirtualMachineScaleSetGroupId.proximityPlacementGroupId] choice: sets `proximity_placement_group_id`.
final class OrchestratedVirtualMachineScaleSetProximityPlacementGroupId
    extends OrchestratedVirtualMachineScaleSetGroupId {
  const OrchestratedVirtualMachineScaleSetProximityPlacementGroupId(
    this.proximityPlacementGroupId,
  );

  final RefTo<AzurermProximityPlacementGroup> proximityPlacementGroupId;

  @internal
  @override
  String get blockKey => 'proximity_placement_group_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'proximity_placement_group_id': proximityPlacementGroupId
        .encodeAs('id')
        .toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'proximity_placement_group_id': proximityPlacementGroupId.encodeAs('id'),
  };
}

/// At most one of `source_image_id`, `source_image_reference` on `azurerm_orchestrated_virtual_machine_scale_set`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.sourceImageId(...)`.
sealed class OrchestratedVirtualMachineScaleSetSourceImage {
  const OrchestratedVirtualMachineScaleSetSourceImage();

  /// Sets `source_image_id`.
  const factory OrchestratedVirtualMachineScaleSetSourceImage.sourceImageId(
    TfArg<String> sourceImageId,
  ) = OrchestratedVirtualMachineScaleSetSourceImageId;

  /// Sets `source_image_reference`.
  const factory OrchestratedVirtualMachineScaleSetSourceImage.sourceImageReference(
    OrchestratedVirtualMachineScaleSetSourceImageReference sourceImageReference,
  ) = OrchestratedVirtualMachineScaleSetSourceImageReferenceChoice;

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

/// The [OrchestratedVirtualMachineScaleSetSourceImage.sourceImageId] choice: sets `source_image_id`.
final class OrchestratedVirtualMachineScaleSetSourceImageId
    extends OrchestratedVirtualMachineScaleSetSourceImage {
  const OrchestratedVirtualMachineScaleSetSourceImageId(this.sourceImageId);

  final TfArg<String> sourceImageId;

  @internal
  @override
  String get blockKey => 'source_image_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'source_image_id': sourceImageId.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'source_image_id': sourceImageId};
}

/// The [OrchestratedVirtualMachineScaleSetSourceImage.sourceImageReference] choice: sets `source_image_reference`.
final class OrchestratedVirtualMachineScaleSetSourceImageReferenceChoice
    extends OrchestratedVirtualMachineScaleSetSourceImage {
  const OrchestratedVirtualMachineScaleSetSourceImageReferenceChoice(
    this.sourceImageReference,
  );

  final OrchestratedVirtualMachineScaleSetSourceImageReference
  sourceImageReference;

  @internal
  @override
  String get blockKey => 'source_image_reference';

  @internal
  @override
  Map<String, Object?> encode() => {
    'source_image_reference': sourceImageReference.encode(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'source_image_reference': TfArg.literal(sourceImageReference.encode()),
  };
}

/// Typed helper for the `additional_capabilities` block of
/// `azurerm_orchestrated_virtual_machine_scale_set` (derived from provider schema).
@immutable
final class OrchestratedVirtualMachineScaleSetAdditionalCapabilities {
  const OrchestratedVirtualMachineScaleSetAdditionalCapabilities({
    this.ultraSsdEnabled,
  });

  final TfArg<bool>? ultraSsdEnabled;

  @internal
  Map<String, Object?> encode() => {
    'ultra_ssd_enabled': ?ultraSsdEnabled?.toTfJson(),
  };
}

/// Typed helper for the `automatic_instance_repair` block of
/// `azurerm_orchestrated_virtual_machine_scale_set` (derived from provider schema).
@immutable
final class OrchestratedVirtualMachineScaleSetAutomaticInstanceRepair {
  const OrchestratedVirtualMachineScaleSetAutomaticInstanceRepair({
    this.action,
    required this.enabled,
    this.gracePeriod,
  });

  final OrchestratedVirtualMachineScaleSetAction? action;

  final TfArg<bool> enabled;

  final TfArg<String>? gracePeriod;

  @internal
  Map<String, Object?> encode() => {
    'action': ?action?.toTfJson(),
    'enabled': enabled.toTfJson(),
    'grace_period': ?gracePeriod?.toTfJson(),
  };
}

/// `action` — derived from the provider schema description.
extension type const OrchestratedVirtualMachineScaleSetAction._(TfArg<String> _)
    implements TfArg<String> {
  OrchestratedVirtualMachineScaleSetAction.variable(String name)
    : this._(TfArg.variable(name));
  OrchestratedVirtualMachineScaleSetAction.expression(String template)
    : this._(TfArg.expression(template));
  const OrchestratedVirtualMachineScaleSetAction.arg(TfArg<String> arg)
    : this._(arg);

  static const reimage = OrchestratedVirtualMachineScaleSetAction._(
    TfArgLiteral('Reimage'),
  );
  static const replace = OrchestratedVirtualMachineScaleSetAction._(
    TfArgLiteral('Replace'),
  );
  static const restart = OrchestratedVirtualMachineScaleSetAction._(
    TfArgLiteral('Restart'),
  );

  static const List<OrchestratedVirtualMachineScaleSetAction> values = [
    reimage,
    replace,
    restart,
  ];
}

/// Typed helper for the `boot_diagnostics` block of
/// `azurerm_orchestrated_virtual_machine_scale_set` (derived from provider schema).
@immutable
final class OrchestratedVirtualMachineScaleSetBootDiagnostics {
  const OrchestratedVirtualMachineScaleSetBootDiagnostics({
    this.storageAccountUri,
  });

  final RefTo<AzurermStorageAccount>? storageAccountUri;

  @internal
  Map<String, Object?> encode() => {
    'storage_account_uri': ?storageAccountUri
        ?.encodeAs('primary_blob_endpoint')
        .toTfJson(),
  };
}

/// Typed helper for the `data_disk` block of
/// `azurerm_orchestrated_virtual_machine_scale_set` (derived from provider schema).
@immutable
final class OrchestratedVirtualMachineScaleSetDataDisk {
  const OrchestratedVirtualMachineScaleSetDataDisk({
    required this.caching,
    this.createOption,
    this.diskEncryptionSetId,
    this.diskIopsReadWrite,
    this.diskMbpsReadWrite,
    this.diskSizeGb,
    this.lun,
    required this.storageAccountType,
    this.writeAcceleratorEnabled,
  });

  final OrchestratedVirtualMachineScaleSetCaching caching;

  final OrchestratedVirtualMachineScaleSetCreateOption? createOption;

  final RefTo<AzurermDiskEncryptionSet>? diskEncryptionSetId;

  final TfArg<num>? diskIopsReadWrite;

  final TfArg<num>? diskMbpsReadWrite;

  final TfArg<num>? diskSizeGb;

  final TfArg<num>? lun;

  final OrchestratedVirtualMachineScaleSetDataDiskStorageAccountType
  storageAccountType;

  final TfArg<bool>? writeAcceleratorEnabled;

  @internal
  Map<String, Object?> encode() => {
    'caching': caching.toTfJson(),
    'create_option': ?createOption?.toTfJson(),
    'disk_encryption_set_id': ?diskEncryptionSetId?.encodeAs('id').toTfJson(),
    'disk_iops_read_write': ?diskIopsReadWrite?.toTfJson(),
    'disk_mbps_read_write': ?diskMbpsReadWrite?.toTfJson(),
    'disk_size_gb': ?diskSizeGb?.toTfJson(),
    'lun': ?lun?.toTfJson(),
    'storage_account_type': storageAccountType.toTfJson(),
    'write_accelerator_enabled': ?writeAcceleratorEnabled?.toTfJson(),
  };
}

/// `caching` — derived from the provider schema description.
extension type const OrchestratedVirtualMachineScaleSetCaching._(
  TfArg<String> _
)
    implements TfArg<String> {
  OrchestratedVirtualMachineScaleSetCaching.variable(String name)
    : this._(TfArg.variable(name));
  OrchestratedVirtualMachineScaleSetCaching.expression(String template)
    : this._(TfArg.expression(template));
  const OrchestratedVirtualMachineScaleSetCaching.arg(TfArg<String> arg)
    : this._(arg);

  static const none = OrchestratedVirtualMachineScaleSetCaching._(
    TfArgLiteral('None'),
  );
  static const readOnly = OrchestratedVirtualMachineScaleSetCaching._(
    TfArgLiteral('ReadOnly'),
  );
  static const readWrite = OrchestratedVirtualMachineScaleSetCaching._(
    TfArgLiteral('ReadWrite'),
  );

  static const List<OrchestratedVirtualMachineScaleSetCaching> values = [
    none,
    readOnly,
    readWrite,
  ];
}

/// `create_option` — derived from the provider schema description.
extension type const OrchestratedVirtualMachineScaleSetCreateOption._(
  TfArg<String> _
)
    implements TfArg<String> {
  OrchestratedVirtualMachineScaleSetCreateOption.variable(String name)
    : this._(TfArg.variable(name));
  OrchestratedVirtualMachineScaleSetCreateOption.expression(String template)
    : this._(TfArg.expression(template));
  const OrchestratedVirtualMachineScaleSetCreateOption.arg(TfArg<String> arg)
    : this._(arg);

  static const empty = OrchestratedVirtualMachineScaleSetCreateOption._(
    TfArgLiteral('Empty'),
  );
  static const fromImage = OrchestratedVirtualMachineScaleSetCreateOption._(
    TfArgLiteral('FromImage'),
  );

  static const List<OrchestratedVirtualMachineScaleSetCreateOption> values = [
    empty,
    fromImage,
  ];
}

/// `storage_account_type` — derived from the provider schema description.
extension type const OrchestratedVirtualMachineScaleSetDataDiskStorageAccountType._(
  TfArg<String> _
)
    implements TfArg<String> {
  OrchestratedVirtualMachineScaleSetDataDiskStorageAccountType.variable(
    String name,
  ) : this._(TfArg.variable(name));
  OrchestratedVirtualMachineScaleSetDataDiskStorageAccountType.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const OrchestratedVirtualMachineScaleSetDataDiskStorageAccountType.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const premiumLrs =
      OrchestratedVirtualMachineScaleSetDataDiskStorageAccountType._(
        TfArgLiteral('Premium_LRS'),
      );
  static const premiumV2Lrs =
      OrchestratedVirtualMachineScaleSetDataDiskStorageAccountType._(
        TfArgLiteral('PremiumV2_LRS'),
      );
  static const premiumZrs =
      OrchestratedVirtualMachineScaleSetDataDiskStorageAccountType._(
        TfArgLiteral('Premium_ZRS'),
      );
  static const standardLrs =
      OrchestratedVirtualMachineScaleSetDataDiskStorageAccountType._(
        TfArgLiteral('Standard_LRS'),
      );
  static const standardSsdLrs =
      OrchestratedVirtualMachineScaleSetDataDiskStorageAccountType._(
        TfArgLiteral('StandardSSD_LRS'),
      );
  static const standardSsdZrs =
      OrchestratedVirtualMachineScaleSetDataDiskStorageAccountType._(
        TfArgLiteral('StandardSSD_ZRS'),
      );
  static const ultraSsdLrs =
      OrchestratedVirtualMachineScaleSetDataDiskStorageAccountType._(
        TfArgLiteral('UltraSSD_LRS'),
      );

  static const List<
    OrchestratedVirtualMachineScaleSetDataDiskStorageAccountType
  >
  values = [
    premiumLrs,
    premiumV2Lrs,
    premiumZrs,
    standardLrs,
    standardSsdLrs,
    standardSsdZrs,
    ultraSsdLrs,
  ];
}

/// Typed helper for the `extension` block of
/// `azurerm_orchestrated_virtual_machine_scale_set` (derived from provider schema).
@immutable
final class OrchestratedVirtualMachineScaleSetExtension {
  const OrchestratedVirtualMachineScaleSetExtension({
    this.autoUpgradeMinorVersionEnabled,
    this.extensionsToProvisionAfterVmCreation,
    this.failureSuppressionEnabled,
    this.forceExtensionExecutionOnChange,
    required this.name,
    this.protectedSettings,
    required this.publisher,
    this.settings,
    required this.type,
    required this.typeHandlerVersion,
  });

  final TfArg<bool>? autoUpgradeMinorVersionEnabled;

  final TfArg<List<String>>? extensionsToProvisionAfterVmCreation;

  final TfArg<bool>? failureSuppressionEnabled;

  final TfArg<String>? forceExtensionExecutionOnChange;

  final TfArg<String> name;

  final OrchestratedVirtualMachineScaleSetProtectedSettings? protectedSettings;

  final TfArg<String> publisher;

  final TfArg<String>? settings;

  final TfArg<String> type;

  final TfArg<String> typeHandlerVersion;

  @internal
  Map<String, Object?> encode() => {
    'auto_upgrade_minor_version_enabled': ?autoUpgradeMinorVersionEnabled
        ?.toTfJson(),
    'extensions_to_provision_after_vm_creation':
        ?extensionsToProvisionAfterVmCreation?.toTfJson(),
    'failure_suppression_enabled': ?failureSuppressionEnabled?.toTfJson(),
    'force_extension_execution_on_change': ?forceExtensionExecutionOnChange
        ?.toTfJson(),
    'name': name.toTfJson(),
    ...?protectedSettings?.encode(),
    'publisher': publisher.toTfJson(),
    'settings': ?settings?.toTfJson(),
    'type': type.toTfJson(),
    'type_handler_version': typeHandlerVersion.toTfJson(),
  };
}

/// At most one of `protected_settings`, `protected_settings_from_key_vault` on the `extension` block of `azurerm_orchestrated_virtual_machine_scale_set`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.protectedSettings(...)`.
sealed class OrchestratedVirtualMachineScaleSetProtectedSettings {
  const OrchestratedVirtualMachineScaleSetProtectedSettings();

  /// Sets `protected_settings`.
  const factory OrchestratedVirtualMachineScaleSetProtectedSettings.protectedSettings(
    Sensitive<String> protectedSettings,
  ) = OrchestratedVirtualMachineScaleSetProtectedSettingsChoice;

  /// Sets `protected_settings_from_key_vault`.
  const factory OrchestratedVirtualMachineScaleSetProtectedSettings.protectedSettingsFromKeyVault(
    OrchestratedVirtualMachineScaleSetProtectedSettingsFromKeyVault
    protectedSettingsFromKeyVault,
  ) = OrchestratedVirtualMachineScaleSetProtectedSettingsFromKeyVaultChoice;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [OrchestratedVirtualMachineScaleSetProtectedSettings.protectedSettings] choice: sets `protected_settings`.
final class OrchestratedVirtualMachineScaleSetProtectedSettingsChoice
    extends OrchestratedVirtualMachineScaleSetProtectedSettings {
  const OrchestratedVirtualMachineScaleSetProtectedSettingsChoice(
    this.protectedSettings,
  );

  final Sensitive<String> protectedSettings;

  @internal
  @override
  String get blockKey => 'protected_settings';

  @internal
  @override
  Map<String, Object?> encode() => {
    'protected_settings': protectedSettings.toTfJson(),
  };
}

/// The [OrchestratedVirtualMachineScaleSetProtectedSettings.protectedSettingsFromKeyVault] choice: sets `protected_settings_from_key_vault`.
final class OrchestratedVirtualMachineScaleSetProtectedSettingsFromKeyVaultChoice
    extends OrchestratedVirtualMachineScaleSetProtectedSettings {
  const OrchestratedVirtualMachineScaleSetProtectedSettingsFromKeyVaultChoice(
    this.protectedSettingsFromKeyVault,
  );

  final OrchestratedVirtualMachineScaleSetProtectedSettingsFromKeyVault
  protectedSettingsFromKeyVault;

  @internal
  @override
  String get blockKey => 'protected_settings_from_key_vault';

  @internal
  @override
  Map<String, Object?> encode() => {
    'protected_settings_from_key_vault': protectedSettingsFromKeyVault.encode(),
  };
}

/// Typed helper for the `extension.protected_settings_from_key_vault` block of
/// `azurerm_orchestrated_virtual_machine_scale_set` (derived from provider schema).
@immutable
final class OrchestratedVirtualMachineScaleSetProtectedSettingsFromKeyVault {
  const OrchestratedVirtualMachineScaleSetProtectedSettingsFromKeyVault({
    required this.secretUrl,
    required this.sourceVaultId,
  });

  final TfArg<String> secretUrl;

  final TfArg<String> sourceVaultId;

  @internal
  Map<String, Object?> encode() => {
    'secret_url': secretUrl.toTfJson(),
    'source_vault_id': sourceVaultId.toTfJson(),
  };
}

/// Typed helper for the `identity` block of
/// `azurerm_orchestrated_virtual_machine_scale_set` (derived from provider schema).
@immutable
final class OrchestratedVirtualMachineScaleSetIdentity {
  const OrchestratedVirtualMachineScaleSetIdentity({
    required this.identityIds,
    required this.type,
  });

  final TfArg<List<RefTo<AzurermUserAssignedIdentity>>> identityIds;

  final OrchestratedVirtualMachineScaleSetType type;

  @internal
  Map<String, Object?> encode() => {
    'identity_ids': identityIds.encodeAs('id').toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const OrchestratedVirtualMachineScaleSetType._(TfArg<String> _)
    implements TfArg<String> {
  OrchestratedVirtualMachineScaleSetType.variable(String name)
    : this._(TfArg.variable(name));
  OrchestratedVirtualMachineScaleSetType.expression(String template)
    : this._(TfArg.expression(template));
  const OrchestratedVirtualMachineScaleSetType.arg(TfArg<String> arg)
    : this._(arg);

  static const userAssigned = OrchestratedVirtualMachineScaleSetType._(
    TfArgLiteral('UserAssigned'),
  );

  static const List<OrchestratedVirtualMachineScaleSetType> values = [
    userAssigned,
  ];
}

/// Typed helper for the `network_interface` block of
/// `azurerm_orchestrated_virtual_machine_scale_set` (derived from provider schema).
@immutable
final class OrchestratedVirtualMachineScaleSetNetworkInterface {
  const OrchestratedVirtualMachineScaleSetNetworkInterface({
    this.acceleratedNetworkingEnabled,
    this.auxiliaryMode,
    this.auxiliarySku,
    this.dnsServers,
    this.ipForwardingEnabled,
    required this.name,
    this.networkSecurityGroupId,
    this.primary,
    this.tags,
    required this.ipConfiguration,
  });

  final TfArg<bool>? acceleratedNetworkingEnabled;

  final OrchestratedVirtualMachineScaleSetAuxiliaryMode? auxiliaryMode;

  final OrchestratedVirtualMachineScaleSetAuxiliarySku? auxiliarySku;

  final TfArg<List<String>>? dnsServers;

  final TfArg<bool>? ipForwardingEnabled;

  final TfArg<String> name;

  final RefTo<AzurermNetworkSecurityGroup>? networkSecurityGroupId;

  final TfArg<bool>? primary;

  final TfArg<Map<String, String>>? tags;

  final List<OrchestratedVirtualMachineScaleSetIpConfiguration> ipConfiguration;

  @internal
  Map<String, Object?> encode() => {
    'accelerated_networking_enabled': ?acceleratedNetworkingEnabled?.toTfJson(),
    'auxiliary_mode': ?auxiliaryMode?.toTfJson(),
    'auxiliary_sku': ?auxiliarySku?.toTfJson(),
    'dns_servers': ?dnsServers?.toTfJson(),
    'ip_forwarding_enabled': ?ipForwardingEnabled?.toTfJson(),
    'name': name.toTfJson(),
    'network_security_group_id': ?networkSecurityGroupId
        ?.encodeAs('id')
        .toTfJson(),
    'primary': ?primary?.toTfJson(),
    'tags': ?tags?.toTfJson(),
    'ip_configuration': [for (final e in ipConfiguration) e.encode()],
  };
}

/// `auxiliary_mode` — derived from the provider schema description.
extension type const OrchestratedVirtualMachineScaleSetAuxiliaryMode._(
  TfArg<String> _
)
    implements TfArg<String> {
  OrchestratedVirtualMachineScaleSetAuxiliaryMode.variable(String name)
    : this._(TfArg.variable(name));
  OrchestratedVirtualMachineScaleSetAuxiliaryMode.expression(String template)
    : this._(TfArg.expression(template));
  const OrchestratedVirtualMachineScaleSetAuxiliaryMode.arg(TfArg<String> arg)
    : this._(arg);

  static const acceleratedConnections =
      OrchestratedVirtualMachineScaleSetAuxiliaryMode._(
        TfArgLiteral('AcceleratedConnections'),
      );
  static const floating = OrchestratedVirtualMachineScaleSetAuxiliaryMode._(
    TfArgLiteral('Floating'),
  );

  static const List<OrchestratedVirtualMachineScaleSetAuxiliaryMode> values = [
    acceleratedConnections,
    floating,
  ];
}

/// `auxiliary_sku` — derived from the provider schema description.
extension type const OrchestratedVirtualMachineScaleSetAuxiliarySku._(
  TfArg<String> _
)
    implements TfArg<String> {
  OrchestratedVirtualMachineScaleSetAuxiliarySku.variable(String name)
    : this._(TfArg.variable(name));
  OrchestratedVirtualMachineScaleSetAuxiliarySku.expression(String template)
    : this._(TfArg.expression(template));
  const OrchestratedVirtualMachineScaleSetAuxiliarySku.arg(TfArg<String> arg)
    : this._(arg);

  static const a8 = OrchestratedVirtualMachineScaleSetAuxiliarySku._(
    TfArgLiteral('A8'),
  );
  static const a4 = OrchestratedVirtualMachineScaleSetAuxiliarySku._(
    TfArgLiteral('A4'),
  );
  static const a1 = OrchestratedVirtualMachineScaleSetAuxiliarySku._(
    TfArgLiteral('A1'),
  );
  static const a2 = OrchestratedVirtualMachineScaleSetAuxiliarySku._(
    TfArgLiteral('A2'),
  );

  static const List<OrchestratedVirtualMachineScaleSetAuxiliarySku> values = [
    a8,
    a4,
    a1,
    a2,
  ];
}

/// Typed helper for the `network_interface.ip_configuration` block of
/// `azurerm_orchestrated_virtual_machine_scale_set` (derived from provider schema).
@immutable
final class OrchestratedVirtualMachineScaleSetIpConfiguration {
  const OrchestratedVirtualMachineScaleSetIpConfiguration({
    this.applicationGatewayBackendAddressPoolIds,
    this.applicationSecurityGroupIds,
    this.loadBalancerBackendAddressPoolIds,
    required this.name,
    this.primary,
    this.subnetId,
    this.version,
    this.publicIpAddress,
  });

  final TfArg<List<String>>? applicationGatewayBackendAddressPoolIds;

  final TfArg<List<RefTo<AzurermApplicationSecurityGroup>>>?
  applicationSecurityGroupIds;

  final TfArg<List<RefTo<AzurermLbBackendAddressPool>>>?
  loadBalancerBackendAddressPoolIds;

  final TfArg<String> name;

  final TfArg<bool>? primary;

  final RefTo<AzurermSubnet>? subnetId;

  final OrchestratedVirtualMachineScaleSetVersion? version;

  final List<OrchestratedVirtualMachineScaleSetPublicIpAddress>?
  publicIpAddress;

  @internal
  Map<String, Object?> encode() => {
    'application_gateway_backend_address_pool_ids':
        ?applicationGatewayBackendAddressPoolIds?.toTfJson(),
    'application_security_group_ids': ?applicationSecurityGroupIds
        ?.encodeAs('id')
        .toTfJson(),
    'load_balancer_backend_address_pool_ids': ?loadBalancerBackendAddressPoolIds
        ?.encodeAs('id')
        .toTfJson(),
    'name': name.toTfJson(),
    'primary': ?primary?.toTfJson(),
    'subnet_id': ?subnetId?.encodeAs('id').toTfJson(),
    'version': ?version?.toTfJson(),
    if (publicIpAddress != null)
      'public_ip_address': [for (final e in publicIpAddress!) e.encode()],
  };
}

/// `version` — derived from the provider schema description.
extension type const OrchestratedVirtualMachineScaleSetVersion._(
  TfArg<String> _
)
    implements TfArg<String> {
  OrchestratedVirtualMachineScaleSetVersion.variable(String name)
    : this._(TfArg.variable(name));
  OrchestratedVirtualMachineScaleSetVersion.expression(String template)
    : this._(TfArg.expression(template));
  const OrchestratedVirtualMachineScaleSetVersion.arg(TfArg<String> arg)
    : this._(arg);

  static const ipv4 = OrchestratedVirtualMachineScaleSetVersion._(
    TfArgLiteral('IPv4'),
  );
  static const ipv6 = OrchestratedVirtualMachineScaleSetVersion._(
    TfArgLiteral('IPv6'),
  );

  static const List<OrchestratedVirtualMachineScaleSetVersion> values = [
    ipv4,
    ipv6,
  ];
}

/// Typed helper for the `network_interface.ip_configuration.public_ip_address` block of
/// `azurerm_orchestrated_virtual_machine_scale_set` (derived from provider schema).
@immutable
final class OrchestratedVirtualMachineScaleSetPublicIpAddress {
  const OrchestratedVirtualMachineScaleSetPublicIpAddress({
    this.domainNameLabel,
    this.idleTimeoutInMinutes,
    required this.name,
    this.publicIpPrefixId,
    this.skuName,
    this.version,
    this.ipTag,
  });

  final TfArg<String>? domainNameLabel;

  final TfArg<num>? idleTimeoutInMinutes;

  final TfArg<String> name;

  final RefTo<AzurermPublicIpPrefix>? publicIpPrefixId;

  final TfArg<String>? skuName;

  final OrchestratedVirtualMachineScaleSetVersion? version;

  final List<OrchestratedVirtualMachineScaleSetIpTag>? ipTag;

  @internal
  Map<String, Object?> encode() => {
    'domain_name_label': ?domainNameLabel?.toTfJson(),
    'idle_timeout_in_minutes': ?idleTimeoutInMinutes?.toTfJson(),
    'name': name.toTfJson(),
    'public_ip_prefix_id': ?publicIpPrefixId?.encodeAs('id').toTfJson(),
    'sku_name': ?skuName?.toTfJson(),
    'version': ?version?.toTfJson(),
    if (ipTag != null) 'ip_tag': [for (final e in ipTag!) e.encode()],
  };
}

/// Typed helper for the `network_interface.ip_configuration.public_ip_address.ip_tag` block of
/// `azurerm_orchestrated_virtual_machine_scale_set` (derived from provider schema).
@immutable
final class OrchestratedVirtualMachineScaleSetIpTag {
  const OrchestratedVirtualMachineScaleSetIpTag({
    required this.tag,
    required this.type,
  });

  final TfArg<String> tag;

  final TfArg<String> type;

  @internal
  Map<String, Object?> encode() => {
    'tag': tag.toTfJson(),
    'type': type.toTfJson(),
  };
}

/// Typed helper for the `os_disk` block of
/// `azurerm_orchestrated_virtual_machine_scale_set` (derived from provider schema).
@immutable
final class OrchestratedVirtualMachineScaleSetOsDisk {
  const OrchestratedVirtualMachineScaleSetOsDisk({
    required this.caching,
    this.diskEncryptionSetId,
    this.diskSizeGb,
    required this.storageAccountType,
    this.writeAcceleratorEnabled,
    this.diffDiskSettings,
  });

  final OrchestratedVirtualMachineScaleSetCaching caching;

  final RefTo<AzurermDiskEncryptionSet>? diskEncryptionSetId;

  final TfArg<num>? diskSizeGb;

  final OrchestratedVirtualMachineScaleSetOsDiskStorageAccountType
  storageAccountType;

  final TfArg<bool>? writeAcceleratorEnabled;

  final OrchestratedVirtualMachineScaleSetDiffDiskSettings? diffDiskSettings;

  @internal
  Map<String, Object?> encode() => {
    'caching': caching.toTfJson(),
    'disk_encryption_set_id': ?diskEncryptionSetId?.encodeAs('id').toTfJson(),
    'disk_size_gb': ?diskSizeGb?.toTfJson(),
    'storage_account_type': storageAccountType.toTfJson(),
    'write_accelerator_enabled': ?writeAcceleratorEnabled?.toTfJson(),
    'diff_disk_settings': ?diffDiskSettings?.encode(),
  };
}

/// `storage_account_type` — derived from the provider schema description.
extension type const OrchestratedVirtualMachineScaleSetOsDiskStorageAccountType._(
  TfArg<String> _
)
    implements TfArg<String> {
  OrchestratedVirtualMachineScaleSetOsDiskStorageAccountType.variable(
    String name,
  ) : this._(TfArg.variable(name));
  OrchestratedVirtualMachineScaleSetOsDiskStorageAccountType.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const OrchestratedVirtualMachineScaleSetOsDiskStorageAccountType.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const premiumLrs =
      OrchestratedVirtualMachineScaleSetOsDiskStorageAccountType._(
        TfArgLiteral('Premium_LRS'),
      );
  static const premiumZrs =
      OrchestratedVirtualMachineScaleSetOsDiskStorageAccountType._(
        TfArgLiteral('Premium_ZRS'),
      );
  static const standardLrs =
      OrchestratedVirtualMachineScaleSetOsDiskStorageAccountType._(
        TfArgLiteral('Standard_LRS'),
      );
  static const standardSsdLrs =
      OrchestratedVirtualMachineScaleSetOsDiskStorageAccountType._(
        TfArgLiteral('StandardSSD_LRS'),
      );
  static const standardSsdZrs =
      OrchestratedVirtualMachineScaleSetOsDiskStorageAccountType._(
        TfArgLiteral('StandardSSD_ZRS'),
      );

  static const List<OrchestratedVirtualMachineScaleSetOsDiskStorageAccountType>
  values = [
    premiumLrs,
    premiumZrs,
    standardLrs,
    standardSsdLrs,
    standardSsdZrs,
  ];
}

/// Typed helper for the `os_disk.diff_disk_settings` block of
/// `azurerm_orchestrated_virtual_machine_scale_set` (derived from provider schema).
@immutable
final class OrchestratedVirtualMachineScaleSetDiffDiskSettings {
  const OrchestratedVirtualMachineScaleSetDiffDiskSettings({
    required this.option,
    this.placement,
  });

  final OrchestratedVirtualMachineScaleSetOption option;

  final OrchestratedVirtualMachineScaleSetPlacement? placement;

  @internal
  Map<String, Object?> encode() => {
    'option': option.toTfJson(),
    'placement': ?placement?.toTfJson(),
  };
}

/// `option` — derived from the provider schema description.
extension type const OrchestratedVirtualMachineScaleSetOption._(TfArg<String> _)
    implements TfArg<String> {
  OrchestratedVirtualMachineScaleSetOption.variable(String name)
    : this._(TfArg.variable(name));
  OrchestratedVirtualMachineScaleSetOption.expression(String template)
    : this._(TfArg.expression(template));
  const OrchestratedVirtualMachineScaleSetOption.arg(TfArg<String> arg)
    : this._(arg);

  static const local = OrchestratedVirtualMachineScaleSetOption._(
    TfArgLiteral('Local'),
  );

  static const List<OrchestratedVirtualMachineScaleSetOption> values = [local];
}

/// `placement` — derived from the provider schema description.
extension type const OrchestratedVirtualMachineScaleSetPlacement._(
  TfArg<String> _
)
    implements TfArg<String> {
  OrchestratedVirtualMachineScaleSetPlacement.variable(String name)
    : this._(TfArg.variable(name));
  OrchestratedVirtualMachineScaleSetPlacement.expression(String template)
    : this._(TfArg.expression(template));
  const OrchestratedVirtualMachineScaleSetPlacement.arg(TfArg<String> arg)
    : this._(arg);

  static const cacheDisk = OrchestratedVirtualMachineScaleSetPlacement._(
    TfArgLiteral('CacheDisk'),
  );
  static const nvmeDisk = OrchestratedVirtualMachineScaleSetPlacement._(
    TfArgLiteral('NvmeDisk'),
  );
  static const resourceDisk = OrchestratedVirtualMachineScaleSetPlacement._(
    TfArgLiteral('ResourceDisk'),
  );

  static const List<OrchestratedVirtualMachineScaleSetPlacement> values = [
    cacheDisk,
    nvmeDisk,
    resourceDisk,
  ];
}

/// Typed helper for the `os_profile` block of
/// `azurerm_orchestrated_virtual_machine_scale_set` (derived from provider schema).
@immutable
final class OrchestratedVirtualMachineScaleSetOsProfile {
  const OrchestratedVirtualMachineScaleSetOsProfile({
    this.customData,
    this.linuxConfiguration,
    this.windowsConfiguration,
  });

  final Sensitive<String>? customData;

  final OrchestratedVirtualMachineScaleSetLinuxConfiguration?
  linuxConfiguration;

  final OrchestratedVirtualMachineScaleSetWindowsConfiguration?
  windowsConfiguration;

  @internal
  Map<String, Object?> encode() => {
    'custom_data': ?customData?.toTfJson(),
    'linux_configuration': ?linuxConfiguration?.encode(),
    'windows_configuration': ?windowsConfiguration?.encode(),
  };
}

/// Typed helper for the `os_profile.linux_configuration` block of
/// `azurerm_orchestrated_virtual_machine_scale_set` (derived from provider schema).
@immutable
final class OrchestratedVirtualMachineScaleSetLinuxConfiguration {
  const OrchestratedVirtualMachineScaleSetLinuxConfiguration({
    this.adminPassword,
    required this.adminUsername,
    this.computerNamePrefix,
    this.disablePasswordAuthentication,
    this.patchAssessmentMode,
    this.patchMode,
    this.provisionVmAgent,
    this.adminSshKey,
    this.secret,
  });

  final Sensitive<String>? adminPassword;

  final TfArg<String> adminUsername;

  final TfArg<String>? computerNamePrefix;

  final TfArg<bool>? disablePasswordAuthentication;

  final OrchestratedVirtualMachineScaleSetPatchAssessmentMode?
  patchAssessmentMode;

  final OrchestratedVirtualMachineScaleSetLinuxConfigurationPatchMode?
  patchMode;

  final TfArg<bool>? provisionVmAgent;

  final List<OrchestratedVirtualMachineScaleSetAdminSshKey>? adminSshKey;

  final List<OrchestratedVirtualMachineScaleSetLinuxConfigurationSecret>?
  secret;

  @internal
  Map<String, Object?> encode() => {
    'admin_password': ?adminPassword?.toTfJson(),
    'admin_username': adminUsername.toTfJson(),
    'computer_name_prefix': ?computerNamePrefix?.toTfJson(),
    'disable_password_authentication': ?disablePasswordAuthentication
        ?.toTfJson(),
    'patch_assessment_mode': ?patchAssessmentMode?.toTfJson(),
    'patch_mode': ?patchMode?.toTfJson(),
    'provision_vm_agent': ?provisionVmAgent?.toTfJson(),
    if (adminSshKey != null)
      'admin_ssh_key': [for (final e in adminSshKey!) e.encode()],
    if (secret != null) 'secret': [for (final e in secret!) e.encode()],
  };
}

/// `patch_assessment_mode` — derived from the provider schema description.
extension type const OrchestratedVirtualMachineScaleSetPatchAssessmentMode._(
  TfArg<String> _
)
    implements TfArg<String> {
  OrchestratedVirtualMachineScaleSetPatchAssessmentMode.variable(String name)
    : this._(TfArg.variable(name));
  OrchestratedVirtualMachineScaleSetPatchAssessmentMode.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const OrchestratedVirtualMachineScaleSetPatchAssessmentMode.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const automaticByPlatform =
      OrchestratedVirtualMachineScaleSetPatchAssessmentMode._(
        TfArgLiteral('AutomaticByPlatform'),
      );
  static const imageDefault =
      OrchestratedVirtualMachineScaleSetPatchAssessmentMode._(
        TfArgLiteral('ImageDefault'),
      );

  static const List<OrchestratedVirtualMachineScaleSetPatchAssessmentMode>
  values = [automaticByPlatform, imageDefault];
}

/// `patch_mode` — derived from the provider schema description.
extension type const OrchestratedVirtualMachineScaleSetLinuxConfigurationPatchMode._(
  TfArg<String> _
)
    implements TfArg<String> {
  OrchestratedVirtualMachineScaleSetLinuxConfigurationPatchMode.variable(
    String name,
  ) : this._(TfArg.variable(name));
  OrchestratedVirtualMachineScaleSetLinuxConfigurationPatchMode.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const OrchestratedVirtualMachineScaleSetLinuxConfigurationPatchMode.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const automaticByPlatform =
      OrchestratedVirtualMachineScaleSetLinuxConfigurationPatchMode._(
        TfArgLiteral('AutomaticByPlatform'),
      );
  static const imageDefault =
      OrchestratedVirtualMachineScaleSetLinuxConfigurationPatchMode._(
        TfArgLiteral('ImageDefault'),
      );

  static const List<
    OrchestratedVirtualMachineScaleSetLinuxConfigurationPatchMode
  >
  values = [automaticByPlatform, imageDefault];
}

/// Typed helper for the `os_profile.linux_configuration.admin_ssh_key` block of
/// `azurerm_orchestrated_virtual_machine_scale_set` (derived from provider schema).
@immutable
final class OrchestratedVirtualMachineScaleSetAdminSshKey {
  const OrchestratedVirtualMachineScaleSetAdminSshKey({
    required this.publicKey,
    required this.username,
  });

  final TfArg<String> publicKey;

  final TfArg<String> username;

  @internal
  Map<String, Object?> encode() => {
    'public_key': publicKey.toTfJson(),
    'username': username.toTfJson(),
  };
}

/// Typed helper for the `os_profile.linux_configuration.secret` block of
/// `azurerm_orchestrated_virtual_machine_scale_set` (derived from provider schema).
@immutable
final class OrchestratedVirtualMachineScaleSetLinuxConfigurationSecret {
  const OrchestratedVirtualMachineScaleSetLinuxConfigurationSecret({
    required this.keyVaultId,
    required this.certificate,
  });

  final RefTo<AzurermKeyVault> keyVaultId;

  final List<OrchestratedVirtualMachineScaleSetLinuxConfigurationCertificate>
  certificate;

  @internal
  Map<String, Object?> encode() => {
    'key_vault_id': keyVaultId.encodeAs('id').toTfJson(),
    'certificate': [for (final e in certificate) e.encode()],
  };
}

/// Typed helper for the `os_profile.linux_configuration.secret.certificate` block of
/// `azurerm_orchestrated_virtual_machine_scale_set` (derived from provider schema).
@immutable
final class OrchestratedVirtualMachineScaleSetLinuxConfigurationCertificate {
  const OrchestratedVirtualMachineScaleSetLinuxConfigurationCertificate({
    required this.url,
  });

  final TfArg<String> url;

  @internal
  Map<String, Object?> encode() => {'url': url.toTfJson()};
}

/// Typed helper for the `os_profile.windows_configuration` block of
/// `azurerm_orchestrated_virtual_machine_scale_set` (derived from provider schema).
@immutable
final class OrchestratedVirtualMachineScaleSetWindowsConfiguration {
  const OrchestratedVirtualMachineScaleSetWindowsConfiguration({
    required this.adminPassword,
    required this.adminUsername,
    this.automaticUpdatesEnabled,
    this.computerNamePrefix,
    this.hotpatchingEnabled,
    this.patchAssessmentMode,
    this.patchMode,
    this.provisionVmAgent,
    this.timezone,
    this.additionalUnattendContent,
    this.secret,
    this.winrmListener,
  });

  final Sensitive<String> adminPassword;

  final TfArg<String> adminUsername;

  final TfArg<bool>? automaticUpdatesEnabled;

  final TfArg<String>? computerNamePrefix;

  final TfArg<bool>? hotpatchingEnabled;

  final OrchestratedVirtualMachineScaleSetPatchAssessmentMode?
  patchAssessmentMode;

  final OrchestratedVirtualMachineScaleSetWindowsConfigurationPatchMode?
  patchMode;

  final TfArg<bool>? provisionVmAgent;

  final TfArg<String>? timezone;

  final List<OrchestratedVirtualMachineScaleSetAdditionalUnattendContent>?
  additionalUnattendContent;

  final List<OrchestratedVirtualMachineScaleSetWindowsConfigurationSecret>?
  secret;

  final List<OrchestratedVirtualMachineScaleSetWinrmListener>? winrmListener;

  @internal
  Map<String, Object?> encode() => {
    'admin_password': adminPassword.toTfJson(),
    'admin_username': adminUsername.toTfJson(),
    'automatic_updates_enabled': ?automaticUpdatesEnabled?.toTfJson(),
    'computer_name_prefix': ?computerNamePrefix?.toTfJson(),
    'hotpatching_enabled': ?hotpatchingEnabled?.toTfJson(),
    'patch_assessment_mode': ?patchAssessmentMode?.toTfJson(),
    'patch_mode': ?patchMode?.toTfJson(),
    'provision_vm_agent': ?provisionVmAgent?.toTfJson(),
    'timezone': ?timezone?.toTfJson(),
    if (additionalUnattendContent != null)
      'additional_unattend_content': [
        for (final e in additionalUnattendContent!) e.encode(),
      ],
    if (secret != null) 'secret': [for (final e in secret!) e.encode()],
    if (winrmListener != null)
      'winrm_listener': [for (final e in winrmListener!) e.encode()],
  };
}

/// `patch_mode` — derived from the provider schema description.
extension type const OrchestratedVirtualMachineScaleSetWindowsConfigurationPatchMode._(
  TfArg<String> _
)
    implements TfArg<String> {
  OrchestratedVirtualMachineScaleSetWindowsConfigurationPatchMode.variable(
    String name,
  ) : this._(TfArg.variable(name));
  OrchestratedVirtualMachineScaleSetWindowsConfigurationPatchMode.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const OrchestratedVirtualMachineScaleSetWindowsConfigurationPatchMode.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const automaticByOs =
      OrchestratedVirtualMachineScaleSetWindowsConfigurationPatchMode._(
        TfArgLiteral('AutomaticByOS'),
      );
  static const automaticByPlatform =
      OrchestratedVirtualMachineScaleSetWindowsConfigurationPatchMode._(
        TfArgLiteral('AutomaticByPlatform'),
      );
  static const manual =
      OrchestratedVirtualMachineScaleSetWindowsConfigurationPatchMode._(
        TfArgLiteral('Manual'),
      );

  static const List<
    OrchestratedVirtualMachineScaleSetWindowsConfigurationPatchMode
  >
  values = [automaticByOs, automaticByPlatform, manual];
}

/// Typed helper for the `os_profile.windows_configuration.additional_unattend_content` block of
/// `azurerm_orchestrated_virtual_machine_scale_set` (derived from provider schema).
@immutable
final class OrchestratedVirtualMachineScaleSetAdditionalUnattendContent {
  const OrchestratedVirtualMachineScaleSetAdditionalUnattendContent({
    required this.content,
    required this.setting,
  });

  final Sensitive<String> content;

  final OrchestratedVirtualMachineScaleSetSetting setting;

  @internal
  Map<String, Object?> encode() => {
    'content': content.toTfJson(),
    'setting': setting.toTfJson(),
  };
}

/// `setting` — derived from the provider schema description.
extension type const OrchestratedVirtualMachineScaleSetSetting._(
  TfArg<String> _
)
    implements TfArg<String> {
  OrchestratedVirtualMachineScaleSetSetting.variable(String name)
    : this._(TfArg.variable(name));
  OrchestratedVirtualMachineScaleSetSetting.expression(String template)
    : this._(TfArg.expression(template));
  const OrchestratedVirtualMachineScaleSetSetting.arg(TfArg<String> arg)
    : this._(arg);

  static const autoLogon = OrchestratedVirtualMachineScaleSetSetting._(
    TfArgLiteral('AutoLogon'),
  );
  static const firstLogonCommands = OrchestratedVirtualMachineScaleSetSetting._(
    TfArgLiteral('FirstLogonCommands'),
  );

  static const List<OrchestratedVirtualMachineScaleSetSetting> values = [
    autoLogon,
    firstLogonCommands,
  ];
}

/// Typed helper for the `os_profile.windows_configuration.secret` block of
/// `azurerm_orchestrated_virtual_machine_scale_set` (derived from provider schema).
@immutable
final class OrchestratedVirtualMachineScaleSetWindowsConfigurationSecret {
  const OrchestratedVirtualMachineScaleSetWindowsConfigurationSecret({
    required this.keyVaultId,
    required this.certificate,
  });

  final RefTo<AzurermKeyVault> keyVaultId;

  final List<OrchestratedVirtualMachineScaleSetWindowsConfigurationCertificate>
  certificate;

  @internal
  Map<String, Object?> encode() => {
    'key_vault_id': keyVaultId.encodeAs('id').toTfJson(),
    'certificate': [for (final e in certificate) e.encode()],
  };
}

/// Typed helper for the `os_profile.windows_configuration.secret.certificate` block of
/// `azurerm_orchestrated_virtual_machine_scale_set` (derived from provider schema).
@immutable
final class OrchestratedVirtualMachineScaleSetWindowsConfigurationCertificate {
  const OrchestratedVirtualMachineScaleSetWindowsConfigurationCertificate({
    required this.store,
    required this.url,
  });

  final TfArg<String> store;

  final TfArg<String> url;

  @internal
  Map<String, Object?> encode() => {
    'store': store.toTfJson(),
    'url': url.toTfJson(),
  };
}

/// Typed helper for the `os_profile.windows_configuration.winrm_listener` block of
/// `azurerm_orchestrated_virtual_machine_scale_set` (derived from provider schema).
@immutable
final class OrchestratedVirtualMachineScaleSetWinrmListener {
  const OrchestratedVirtualMachineScaleSetWinrmListener({
    this.certificateUrl,
    required this.protocol,
  });

  final TfArg<String>? certificateUrl;

  final OrchestratedVirtualMachineScaleSetProtocol protocol;

  @internal
  Map<String, Object?> encode() => {
    'certificate_url': ?certificateUrl?.toTfJson(),
    'protocol': protocol.toTfJson(),
  };
}

/// `protocol` — derived from the provider schema description.
extension type const OrchestratedVirtualMachineScaleSetProtocol._(
  TfArg<String> _
)
    implements TfArg<String> {
  OrchestratedVirtualMachineScaleSetProtocol.variable(String name)
    : this._(TfArg.variable(name));
  OrchestratedVirtualMachineScaleSetProtocol.expression(String template)
    : this._(TfArg.expression(template));
  const OrchestratedVirtualMachineScaleSetProtocol.arg(TfArg<String> arg)
    : this._(arg);

  static const http = OrchestratedVirtualMachineScaleSetProtocol._(
    TfArgLiteral('Http'),
  );
  static const https = OrchestratedVirtualMachineScaleSetProtocol._(
    TfArgLiteral('Https'),
  );

  static const List<OrchestratedVirtualMachineScaleSetProtocol> values = [
    http,
    https,
  ];
}

/// Typed helper for the `plan` block of
/// `azurerm_orchestrated_virtual_machine_scale_set` (derived from provider schema).
@immutable
final class OrchestratedVirtualMachineScaleSetPlan {
  const OrchestratedVirtualMachineScaleSetPlan({
    required this.name,
    required this.product,
    required this.publisher,
  });

  final TfArg<String> name;

  final TfArg<String> product;

  final TfArg<String> publisher;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'product': product.toTfJson(),
    'publisher': publisher.toTfJson(),
  };
}

/// Typed helper for the `priority_mix` block of
/// `azurerm_orchestrated_virtual_machine_scale_set` (derived from provider schema).
@immutable
final class OrchestratedVirtualMachineScaleSetPriorityMix {
  const OrchestratedVirtualMachineScaleSetPriorityMix({
    this.baseRegularCount,
    this.regularPercentageAboveBase,
  });

  final TfArg<num>? baseRegularCount;

  final TfArg<num>? regularPercentageAboveBase;

  @internal
  Map<String, Object?> encode() => {
    'base_regular_count': ?baseRegularCount?.toTfJson(),
    'regular_percentage_above_base': ?regularPercentageAboveBase?.toTfJson(),
  };
}

/// Typed helper for the `rolling_upgrade_policy` block of
/// `azurerm_orchestrated_virtual_machine_scale_set` (derived from provider schema).
@immutable
final class OrchestratedVirtualMachineScaleSetRollingUpgradePolicy {
  const OrchestratedVirtualMachineScaleSetRollingUpgradePolicy({
    this.crossZoneUpgradesEnabled,
    required this.maxBatchInstancePercent,
    required this.maxUnhealthyInstancePercent,
    required this.maxUnhealthyUpgradedInstancePercent,
    this.maximumSurgeInstancesEnabled,
    required this.pauseTimeBetweenBatches,
    this.prioritizeUnhealthyInstancesEnabled,
  });

  final TfArg<bool>? crossZoneUpgradesEnabled;

  final TfArg<num> maxBatchInstancePercent;

  final TfArg<num> maxUnhealthyInstancePercent;

  final TfArg<num> maxUnhealthyUpgradedInstancePercent;

  final TfArg<bool>? maximumSurgeInstancesEnabled;

  final TfArg<String> pauseTimeBetweenBatches;

  final TfArg<bool>? prioritizeUnhealthyInstancesEnabled;

  @internal
  Map<String, Object?> encode() => {
    'cross_zone_upgrades_enabled': ?crossZoneUpgradesEnabled?.toTfJson(),
    'max_batch_instance_percent': maxBatchInstancePercent.toTfJson(),
    'max_unhealthy_instance_percent': maxUnhealthyInstancePercent.toTfJson(),
    'max_unhealthy_upgraded_instance_percent':
        maxUnhealthyUpgradedInstancePercent.toTfJson(),
    'maximum_surge_instances_enabled': ?maximumSurgeInstancesEnabled
        ?.toTfJson(),
    'pause_time_between_batches': pauseTimeBetweenBatches.toTfJson(),
    'prioritize_unhealthy_instances_enabled':
        ?prioritizeUnhealthyInstancesEnabled?.toTfJson(),
  };
}

/// Typed helper for the `sku_profile` block of
/// `azurerm_orchestrated_virtual_machine_scale_set` (derived from provider schema).
@immutable
final class OrchestratedVirtualMachineScaleSetSkuProfile {
  const OrchestratedVirtualMachineScaleSetSkuProfile({
    required this.allocationStrategy,
    required this.virtualMachineSize,
  });

  final OrchestratedVirtualMachineScaleSetAllocationStrategy allocationStrategy;

  final List<OrchestratedVirtualMachineScaleSetVirtualMachineSize>
  virtualMachineSize;

  @internal
  Map<String, Object?> encode() => {
    'allocation_strategy': allocationStrategy.toTfJson(),
    'virtual_machine_size': [for (final e in virtualMachineSize) e.encode()],
  };
}

/// `allocation_strategy` — derived from the provider schema description.
extension type const OrchestratedVirtualMachineScaleSetAllocationStrategy._(
  TfArg<String> _
)
    implements TfArg<String> {
  OrchestratedVirtualMachineScaleSetAllocationStrategy.variable(String name)
    : this._(TfArg.variable(name));
  OrchestratedVirtualMachineScaleSetAllocationStrategy.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const OrchestratedVirtualMachineScaleSetAllocationStrategy.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const capacityOptimized =
      OrchestratedVirtualMachineScaleSetAllocationStrategy._(
        TfArgLiteral('CapacityOptimized'),
      );
  static const lowestPrice =
      OrchestratedVirtualMachineScaleSetAllocationStrategy._(
        TfArgLiteral('LowestPrice'),
      );
  static const prioritized =
      OrchestratedVirtualMachineScaleSetAllocationStrategy._(
        TfArgLiteral('Prioritized'),
      );

  static const List<OrchestratedVirtualMachineScaleSetAllocationStrategy>
  values = [capacityOptimized, lowestPrice, prioritized];
}

/// Typed helper for the `sku_profile.virtual_machine_size` block of
/// `azurerm_orchestrated_virtual_machine_scale_set` (derived from provider schema).
@immutable
final class OrchestratedVirtualMachineScaleSetVirtualMachineSize {
  const OrchestratedVirtualMachineScaleSetVirtualMachineSize({
    required this.name,
    this.rank,
  });

  final TfArg<String> name;

  final TfArg<num>? rank;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'rank': ?rank?.toTfJson(),
  };
}

/// Typed helper for the `source_image_reference` block of
/// `azurerm_orchestrated_virtual_machine_scale_set` (derived from provider schema).
@immutable
final class OrchestratedVirtualMachineScaleSetSourceImageReference {
  const OrchestratedVirtualMachineScaleSetSourceImageReference({
    required this.offer,
    required this.publisher,
    required this.sku,
    required this.version,
  });

  final TfArg<String> offer;

  final TfArg<String> publisher;

  final TfArg<String> sku;

  final TfArg<String> version;

  @internal
  Map<String, Object?> encode() => {
    'offer': offer.toTfJson(),
    'publisher': publisher.toTfJson(),
    'sku': sku.toTfJson(),
    'version': version.toTfJson(),
  };
}

/// Typed helper for the `termination_notification` block of
/// `azurerm_orchestrated_virtual_machine_scale_set` (derived from provider schema).
@immutable
final class OrchestratedVirtualMachineScaleSetTerminationNotification {
  const OrchestratedVirtualMachineScaleSetTerminationNotification({
    required this.enabled,
    this.timeout,
  });

  final TfArg<bool> enabled;

  final TfArg<String>? timeout;

  @internal
  Map<String, Object?> encode() => {
    'enabled': enabled.toTfJson(),
    'timeout': ?timeout?.toTfJson(),
  };
}

/// Factory wrapper for `azurerm_orchestrated_virtual_machine_scale_set`.
///
/// Manages an Orchestrated Virtual Machine Scale Set in Flexible Orchestration
/// Mode.
final class AzurermOrchestratedVirtualMachineScaleSet extends Resource {
  AzurermOrchestratedVirtualMachineScaleSet(
    super.localName, {
    TfArg<bool>? automaticZoneRebalancingEnabled,
    OrchestratedVirtualMachineScaleSetGroupId? groupId,
    TfArg<bool>? encryptionAtHostEnabled,
    OrchestratedVirtualMachineScaleSetEvictionPolicy? evictionPolicy,
    TfArg<bool>? extensionOperationsEnabled,
    TfArg<String>? extensionsTimeBudget,
    TfArg<num>? instances,
    OrchestratedVirtualMachineScaleSetLicenseType? licenseType,
    required TfArg<String> location,
    TfArg<num>? maxBidPrice,
    required TfArg<String> name,
    OrchestratedVirtualMachineScaleSetNetworkApiVersion? networkApiVersion,
    required TfArg<num> platformFaultDomainCount,
    OrchestratedVirtualMachineScaleSetPriority? priority,
    TfArg<bool>? resilientVirtualMachineCreationEnabled,
    TfArg<bool>? resilientVirtualMachineDeletionEnabled,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    TfArg<bool>? singlePlacementGroup,
    TfArg<String>? skuName,
    OrchestratedVirtualMachineScaleSetSourceImage? sourceImage,
    TfArg<Map<String, String>>? tags,
    OrchestratedVirtualMachineScaleSetUpgradeMode? upgradeMode,
    Sensitive<String>? userDataBase64,
    TfArg<bool>? zoneBalance,
    TfArg<List<String>>? zones,
    OrchestratedVirtualMachineScaleSetAdditionalCapabilities?
    additionalCapabilities,
    OrchestratedVirtualMachineScaleSetAutomaticInstanceRepair?
    automaticInstanceRepair,
    OrchestratedVirtualMachineScaleSetBootDiagnostics? bootDiagnostics,
    List<OrchestratedVirtualMachineScaleSetDataDisk>? dataDisk,
    List<OrchestratedVirtualMachineScaleSetExtension>? extension,
    OrchestratedVirtualMachineScaleSetIdentity? identity,
    List<OrchestratedVirtualMachineScaleSetNetworkInterface>? networkInterface,
    OrchestratedVirtualMachineScaleSetOsDisk? osDisk,
    OrchestratedVirtualMachineScaleSetOsProfile? osProfile,
    OrchestratedVirtualMachineScaleSetPlan? plan,
    OrchestratedVirtualMachineScaleSetPriorityMix? priorityMix,
    OrchestratedVirtualMachineScaleSetRollingUpgradePolicy?
    rollingUpgradePolicy,
    OrchestratedVirtualMachineScaleSetSkuProfile? skuProfile,
    OrchestratedVirtualMachineScaleSetTerminationNotification?
    terminationNotification,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'automatic_zone_rebalancing_enabled':
               ?automaticZoneRebalancingEnabled,
           ...?groupId?.argMap,
           'encryption_at_host_enabled': ?encryptionAtHostEnabled,
           'eviction_policy': ?evictionPolicy,
           'extension_operations_enabled': ?extensionOperationsEnabled,
           'extensions_time_budget': ?extensionsTimeBudget,
           'instances': ?instances,
           'license_type': ?licenseType,
           'location': location,
           'max_bid_price': ?maxBidPrice,
           'name': name,
           'network_api_version': ?networkApiVersion,
           'platform_fault_domain_count': platformFaultDomainCount,
           'priority': ?priority,
           'resilient_virtual_machine_creation_enabled':
               ?resilientVirtualMachineCreationEnabled,
           'resilient_virtual_machine_deletion_enabled':
               ?resilientVirtualMachineDeletionEnabled,
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'single_placement_group': ?singlePlacementGroup,
           'sku_name': ?skuName,
           ...?sourceImage?.argMap,
           'tags': ?tags,
           'upgrade_mode': ?upgradeMode,
           'user_data_base64': ?userDataBase64,
           'zone_balance': ?zoneBalance,
           'zones': ?zones,
           if (additionalCapabilities != null)
             'additional_capabilities': TfArg.literal(
               additionalCapabilities.encode(),
             ),
           if (automaticInstanceRepair != null)
             'automatic_instance_repair': TfArg.literal(
               automaticInstanceRepair.encode(),
             ),
           if (bootDiagnostics != null)
             'boot_diagnostics': TfArg.literal(bootDiagnostics.encode()),
           if (dataDisk != null)
             'data_disk': TfArg.literal([for (final e in dataDisk) e.encode()]),
           if (extension != null)
             'extension': TfArg.literal([
               for (final e in extension) e.encode(),
             ]),
           if (identity != null) 'identity': TfArg.literal(identity.encode()),
           if (networkInterface != null)
             'network_interface': TfArg.literal([
               for (final e in networkInterface) e.encode(),
             ]),
           if (osDisk != null) 'os_disk': TfArg.literal(osDisk.encode()),
           if (osProfile != null)
             'os_profile': TfArg.literal(osProfile.encode()),
           if (plan != null) 'plan': TfArg.literal(plan.encode()),
           if (priorityMix != null)
             'priority_mix': TfArg.literal(priorityMix.encode()),
           if (rollingUpgradePolicy != null)
             'rolling_upgrade_policy': TfArg.literal(
               rollingUpgradePolicy.encode(),
             ),
           if (skuProfile != null)
             'sku_profile': TfArg.literal(skuProfile.encode()),
           if (terminationNotification != null)
             'termination_notification': TfArg.literal(
               terminationNotification.encode(),
             ),
         },
       );

  static const String tfType = 'azurerm_orchestrated_virtual_machine_scale_set';

  @override
  Set<String> get sensitiveFields =>
      _azurermOrchestratedVirtualMachineScaleSetSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermOrchestratedVirtualMachineScaleSet>`.
  RefTo<AzurermOrchestratedVirtualMachineScaleSet> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `unique_id` attribute.
  TfRef<String> get uniqueId => TfRef.attribute<String>(this, 'unique_id');

  /// Reference to `automatic_zone_rebalancing_enabled` attribute.
  TfRef<bool> get automaticZoneRebalancingEnabled =>
      TfRef.attribute<bool>(this, 'automatic_zone_rebalancing_enabled');

  /// Reference to `capacity_reservation_group_id` attribute.
  TfRef<String> get capacityReservationGroupId =>
      TfRef.attribute<String>(this, 'capacity_reservation_group_id');

  /// Reference to `encryption_at_host_enabled` attribute.
  TfRef<bool> get encryptionAtHostEnabled =>
      TfRef.attribute<bool>(this, 'encryption_at_host_enabled');

  /// Reference to `eviction_policy` attribute.
  TfRef<String> get evictionPolicy =>
      TfRef.attribute<String>(this, 'eviction_policy');

  /// Reference to `extension_operations_enabled` attribute.
  TfRef<bool> get extensionOperationsEnabled =>
      TfRef.attribute<bool>(this, 'extension_operations_enabled');

  /// Reference to `extensions_time_budget` attribute.
  TfRef<String> get extensionsTimeBudget =>
      TfRef.attribute<String>(this, 'extensions_time_budget');

  /// Reference to `instances` attribute.
  TfRef<num> get instances => TfRef.attribute<num>(this, 'instances');

  /// Reference to `license_type` attribute.
  TfRef<String> get licenseType =>
      TfRef.attribute<String>(this, 'license_type');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `max_bid_price` attribute.
  TfRef<num> get maxBidPrice => TfRef.attribute<num>(this, 'max_bid_price');

  /// Reference to `network_api_version` attribute.
  TfRef<String> get networkApiVersion =>
      TfRef.attribute<String>(this, 'network_api_version');

  /// Reference to `platform_fault_domain_count` attribute.
  TfRef<num> get platformFaultDomainCount =>
      TfRef.attribute<num>(this, 'platform_fault_domain_count');

  /// Reference to `priority` attribute.
  TfRef<String> get priority => TfRef.attribute<String>(this, 'priority');

  /// Reference to `proximity_placement_group_id` attribute.
  TfRef<String> get proximityPlacementGroupId =>
      TfRef.attribute<String>(this, 'proximity_placement_group_id');

  /// Reference to `resilient_virtual_machine_creation_enabled` attribute.
  TfRef<bool> get resilientVirtualMachineCreationEnabled =>
      TfRef.attribute<bool>(this, 'resilient_virtual_machine_creation_enabled');

  /// Reference to `resilient_virtual_machine_deletion_enabled` attribute.
  TfRef<bool> get resilientVirtualMachineDeletionEnabled =>
      TfRef.attribute<bool>(this, 'resilient_virtual_machine_deletion_enabled');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `single_placement_group` attribute.
  TfRef<bool> get singlePlacementGroup =>
      TfRef.attribute<bool>(this, 'single_placement_group');

  /// Reference to `sku_name` attribute.
  TfRef<String> get skuName => TfRef.attribute<String>(this, 'sku_name');

  /// Reference to `source_image_id` attribute.
  TfRef<String> get sourceImageId =>
      TfRef.attribute<String>(this, 'source_image_id');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `upgrade_mode` attribute.
  TfRef<String> get upgradeMode =>
      TfRef.attribute<String>(this, 'upgrade_mode');

  /// Reference to `user_data_base64` attribute.
  TfRef<String> get userDataBase64 =>
      TfRef.attribute<String>(this, 'user_data_base64');

  /// Reference to `zone_balance` attribute.
  TfRef<bool> get zoneBalance => TfRef.attribute<bool>(this, 'zone_balance');

  /// Reference to `zones` attribute.
  TfRef<List<String>> get zones => TfRef.attribute<List<String>>(this, 'zones');
}
