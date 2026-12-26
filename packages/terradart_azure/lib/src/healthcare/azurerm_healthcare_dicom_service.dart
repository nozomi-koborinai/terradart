// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../healthcare/azurerm_healthcare_workspace.dart'
    show AzurermHealthcareWorkspace;
import '../identity/azurerm_user_assigned_identity.dart'
    show AzurermUserAssignedIdentity;
import '../key_vault/azurerm_key_vault_key.dart' show AzurermKeyVaultKey;
import '../storage/azurerm_storage_account.dart' show AzurermStorageAccount;
import '../storage/azurerm_storage_data_lake_gen2_filesystem.dart'
    show AzurermStorageDataLakeGen2Filesystem;

/// Sensitive field paths for `azurerm_healthcare_dicom_service`.
const Set<String> _azurermHealthcareDicomServiceSensitive = <String>{};

/// Typed helper for the `cors` block of
/// `azurerm_healthcare_dicom_service` (derived from provider schema).
@immutable
final class HealthcareDicomServiceCors {
  const HealthcareDicomServiceCors({
    this.allowCredentials,
    this.allowedHeaders,
    this.allowedMethods,
    this.allowedOrigins,
    this.maxAgeInSeconds,
  });

  final TfArg<bool>? allowCredentials;

  final TfArg<List<String>>? allowedHeaders;

  final TfArg<List<String>>? allowedMethods;

  final TfArg<List<String>>? allowedOrigins;

  final TfArg<num>? maxAgeInSeconds;

  @internal
  Map<String, Object?> encode() => {
    'allow_credentials': ?allowCredentials?.toTfJson(),
    'allowed_headers': ?allowedHeaders?.toTfJson(),
    'allowed_methods': ?allowedMethods?.toTfJson(),
    'allowed_origins': ?allowedOrigins?.toTfJson(),
    'max_age_in_seconds': ?maxAgeInSeconds?.toTfJson(),
  };
}

/// Typed helper for the `identity` block of
/// `azurerm_healthcare_dicom_service` (derived from provider schema).
@immutable
final class HealthcareDicomServiceIdentity {
  const HealthcareDicomServiceIdentity({this.identityIds, required this.type});

  final TfArg<List<RefTo<AzurermUserAssignedIdentity>>>? identityIds;

  final HealthcareDicomServiceType type;

  @internal
  Map<String, Object?> encode() => {
    'identity_ids': ?identityIds?.encodeAs('id').toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const HealthcareDicomServiceType._(TfArg<String> _)
    implements TfArg<String> {
  HealthcareDicomServiceType.variable(String name)
    : this._(TfArg.variable(name));
  HealthcareDicomServiceType.expression(String template)
    : this._(TfArg.expression(template));
  const HealthcareDicomServiceType.arg(TfArg<String> arg) : this._(arg);

  static const userAssigned = HealthcareDicomServiceType._(
    TfArgLiteral('UserAssigned'),
  );
  static const systemAssigned = HealthcareDicomServiceType._(
    TfArgLiteral('SystemAssigned'),
  );
  static const systemAssignedUserAssigned = HealthcareDicomServiceType._(
    TfArgLiteral('SystemAssigned, UserAssigned'),
  );

  static const List<HealthcareDicomServiceType> values = [
    userAssigned,
    systemAssigned,
    systemAssignedUserAssigned,
  ];
}

/// Typed helper for the `storage` block of
/// `azurerm_healthcare_dicom_service` (derived from provider schema).
@immutable
final class HealthcareDicomServiceStorage {
  const HealthcareDicomServiceStorage({
    required this.fileSystemName,
    required this.storageAccountId,
  });

  final RefTo<AzurermStorageDataLakeGen2Filesystem> fileSystemName;

  final RefTo<AzurermStorageAccount> storageAccountId;

  @internal
  Map<String, Object?> encode() => {
    'file_system_name': fileSystemName.encodeAs('name').toTfJson(),
    'storage_account_id': storageAccountId.encodeAs('id').toTfJson(),
  };
}

/// Factory wrapper for `azurerm_healthcare_dicom_service`.
///
/// Manages a Healthcare DICOM Service.
final class AzurermHealthcareDicomService extends Resource {
  AzurermHealthcareDicomService(
    super.localName, {
    TfArg<bool>? dataPartitionsEnabled,
    RefTo<AzurermKeyVaultKey>? encryptionKeyUrl,
    required TfArg<String> location,
    required TfArg<String> name,
    TfArg<bool>? publicNetworkAccessEnabled,
    TfArg<Map<String, String>>? tags,
    required RefTo<AzurermHealthcareWorkspace> workspaceId,
    HealthcareDicomServiceCors? cors,
    HealthcareDicomServiceIdentity? identity,
    HealthcareDicomServiceStorage? storage,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'data_partitions_enabled': ?dataPartitionsEnabled,
           'encryption_key_url': ?encryptionKeyUrl?.encodeAs('id'),
           'location': location,
           'name': name,
           'public_network_access_enabled': ?publicNetworkAccessEnabled,
           'tags': ?tags,
           'workspace_id': workspaceId.encodeAs('id'),
           if (cors != null) 'cors': TfArg.literal(cors.encode()),
           if (identity != null) 'identity': TfArg.literal(identity.encode()),
           if (storage != null) 'storage': TfArg.literal(storage.encode()),
         },
       );

  static const String tfType = 'azurerm_healthcare_dicom_service';

  @override
  Set<String> get sensitiveFields => _azurermHealthcareDicomServiceSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermHealthcareDicomService>`.
  RefTo<AzurermHealthcareDicomService> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `authentication` attribute.
  TfRef<List<Map<String, Object?>>> get authentication =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'authentication');

  /// Reference to `private_endpoint` attribute.
  TfRef<List<Map<String, Object?>>> get privateEndpoint =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'private_endpoint');

  /// Reference to `service_url` attribute.
  TfRef<String> get serviceUrl => TfRef.attribute<String>(this, 'service_url');

  /// Reference to `data_partitions_enabled` attribute.
  TfRef<bool> get dataPartitionsEnabled =>
      TfRef.attribute<bool>(this, 'data_partitions_enabled');

  /// Reference to `encryption_key_url` attribute.
  TfRef<String> get encryptionKeyUrl =>
      TfRef.attribute<String>(this, 'encryption_key_url');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `public_network_access_enabled` attribute.
  TfRef<bool> get publicNetworkAccessEnabled =>
      TfRef.attribute<bool>(this, 'public_network_access_enabled');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `workspace_id` attribute.
  TfRef<String> get workspaceId =>
      TfRef.attribute<String>(this, 'workspace_id');
}
