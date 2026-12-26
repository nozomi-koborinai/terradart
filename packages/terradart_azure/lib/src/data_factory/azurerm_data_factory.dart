// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../identity/azurerm_user_assigned_identity.dart'
    show AzurermUserAssignedIdentity;
import '../purview/azurerm_purview_account.dart' show AzurermPurviewAccount;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_data_factory`.
const Set<String> _azurermDataFactorySensitive = <String>{};

/// At most one of `github_configuration`, `vsts_configuration` on `azurerm_data_factory`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.githubConfiguration(...)`.
sealed class DataFactoryRepository {
  const DataFactoryRepository();

  /// Sets `github_configuration`.
  const factory DataFactoryRepository.githubConfiguration(
    DataFactoryGithubConfiguration githubConfiguration,
  ) = DataFactoryRepositoryGithubConfiguration;

  /// Sets `vsts_configuration`.
  const factory DataFactoryRepository.vstsConfiguration(
    DataFactoryVstsConfiguration vstsConfiguration,
  ) = DataFactoryRepositoryVstsConfiguration;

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

/// The [DataFactoryRepository.githubConfiguration] choice: sets `github_configuration`.
final class DataFactoryRepositoryGithubConfiguration
    extends DataFactoryRepository {
  const DataFactoryRepositoryGithubConfiguration(this.githubConfiguration);

  final DataFactoryGithubConfiguration githubConfiguration;

  @internal
  @override
  String get blockKey => 'github_configuration';

  @internal
  @override
  Map<String, Object?> encode() => {
    'github_configuration': githubConfiguration.encode(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'github_configuration': TfArg.literal(githubConfiguration.encode()),
  };
}

/// The [DataFactoryRepository.vstsConfiguration] choice: sets `vsts_configuration`.
final class DataFactoryRepositoryVstsConfiguration
    extends DataFactoryRepository {
  const DataFactoryRepositoryVstsConfiguration(this.vstsConfiguration);

  final DataFactoryVstsConfiguration vstsConfiguration;

  @internal
  @override
  String get blockKey => 'vsts_configuration';

  @internal
  @override
  Map<String, Object?> encode() => {
    'vsts_configuration': vstsConfiguration.encode(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'vsts_configuration': TfArg.literal(vstsConfiguration.encode()),
  };
}

/// Typed helper for the `github_configuration` block of
/// `azurerm_data_factory` (derived from provider schema).
@immutable
final class DataFactoryGithubConfiguration {
  const DataFactoryGithubConfiguration({
    required this.accountName,
    required this.branchName,
    this.gitUrl,
    this.lastCommitId,
    this.publishingEnabled,
    required this.repositoryName,
    required this.rootFolder,
  });

  final TfArg<String> accountName;

  final TfArg<String> branchName;

  final TfArg<String>? gitUrl;

  final TfArg<String>? lastCommitId;

  final TfArg<bool>? publishingEnabled;

  final TfArg<String> repositoryName;

  final TfArg<String> rootFolder;

  @internal
  Map<String, Object?> encode() => {
    'account_name': accountName.toTfJson(),
    'branch_name': branchName.toTfJson(),
    'git_url': ?gitUrl?.toTfJson(),
    'last_commit_id': ?lastCommitId?.toTfJson(),
    'publishing_enabled': ?publishingEnabled?.toTfJson(),
    'repository_name': repositoryName.toTfJson(),
    'root_folder': rootFolder.toTfJson(),
  };
}

/// Typed helper for the `global_parameter` block of
/// `azurerm_data_factory` (derived from provider schema).
@immutable
final class DataFactoryGlobalParameter {
  const DataFactoryGlobalParameter({
    required this.name,
    required this.type,
    required this.value,
  });

  final TfArg<String> name;

  final DataFactoryGlobalParameterType type;

  final TfArg<String> value;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'type': type.toTfJson(),
    'value': value.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const DataFactoryGlobalParameterType._(TfArg<String> _)
    implements TfArg<String> {
  DataFactoryGlobalParameterType.variable(String name)
    : this._(TfArg.variable(name));
  DataFactoryGlobalParameterType.expression(String template)
    : this._(TfArg.expression(template));
  const DataFactoryGlobalParameterType.arg(TfArg<String> arg) : this._(arg);

  static const array = DataFactoryGlobalParameterType._(TfArgLiteral('Array'));
  static const bool = DataFactoryGlobalParameterType._(TfArgLiteral('Bool'));
  static const float = DataFactoryGlobalParameterType._(TfArgLiteral('Float'));
  static const int = DataFactoryGlobalParameterType._(TfArgLiteral('Int'));
  static const object = DataFactoryGlobalParameterType._(
    TfArgLiteral('Object'),
  );
  static const string = DataFactoryGlobalParameterType._(
    TfArgLiteral('String'),
  );

  static const List<DataFactoryGlobalParameterType> values = [
    array,
    bool,
    float,
    int,
    object,
    string,
  ];
}

/// Typed helper for the `identity` block of
/// `azurerm_data_factory` (derived from provider schema).
@immutable
final class DataFactoryIdentity {
  const DataFactoryIdentity({this.identityIds, required this.type});

  final TfArg<List<RefTo<AzurermUserAssignedIdentity>>>? identityIds;

  final DataFactoryIdentityType type;

  @internal
  Map<String, Object?> encode() => {
    'identity_ids': ?identityIds?.encodeAs('id').toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const DataFactoryIdentityType._(TfArg<String> _)
    implements TfArg<String> {
  DataFactoryIdentityType.variable(String name) : this._(TfArg.variable(name));
  DataFactoryIdentityType.expression(String template)
    : this._(TfArg.expression(template));
  const DataFactoryIdentityType.arg(TfArg<String> arg) : this._(arg);

  static const userAssigned = DataFactoryIdentityType._(
    TfArgLiteral('UserAssigned'),
  );
  static const systemAssigned = DataFactoryIdentityType._(
    TfArgLiteral('SystemAssigned'),
  );
  static const systemAssignedUserAssigned = DataFactoryIdentityType._(
    TfArgLiteral('SystemAssigned, UserAssigned'),
  );

  static const List<DataFactoryIdentityType> values = [
    userAssigned,
    systemAssigned,
    systemAssignedUserAssigned,
  ];
}

/// Typed helper for the `vsts_configuration` block of
/// `azurerm_data_factory` (derived from provider schema).
@immutable
final class DataFactoryVstsConfiguration {
  const DataFactoryVstsConfiguration({
    required this.accountName,
    required this.branchName,
    required this.projectName,
    this.publishingEnabled,
    required this.repositoryName,
    required this.rootFolder,
    required this.tenantId,
  });

  final TfArg<String> accountName;

  final TfArg<String> branchName;

  final TfArg<String> projectName;

  final TfArg<bool>? publishingEnabled;

  final TfArg<String> repositoryName;

  final TfArg<String> rootFolder;

  final TfArg<String> tenantId;

  @internal
  Map<String, Object?> encode() => {
    'account_name': accountName.toTfJson(),
    'branch_name': branchName.toTfJson(),
    'project_name': projectName.toTfJson(),
    'publishing_enabled': ?publishingEnabled?.toTfJson(),
    'repository_name': repositoryName.toTfJson(),
    'root_folder': rootFolder.toTfJson(),
    'tenant_id': tenantId.toTfJson(),
  };
}

/// Factory wrapper for `azurerm_data_factory`.
///
/// Manages an Azure Data Factory (Version 2).
final class AzurermDataFactory extends Resource {
  AzurermDataFactory(
    super.localName, {
    TfArg<String>? customerManagedKeyId,
    RefTo<AzurermUserAssignedIdentity>? customerManagedKeyIdentityId,
    required TfArg<String> location,
    TfArg<bool>? managedVirtualNetworkEnabled,
    required TfArg<String> name,
    TfArg<bool>? publicNetworkEnabled,
    RefTo<AzurermPurviewAccount>? purviewId,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    TfArg<Map<String, String>>? tags,
    DataFactoryRepository? repository,
    List<DataFactoryGlobalParameter>? globalParameter,
    DataFactoryIdentity? identity,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'customer_managed_key_id': ?customerManagedKeyId,
           'customer_managed_key_identity_id': ?customerManagedKeyIdentityId
               ?.encodeAs('id'),
           'location': location,
           'managed_virtual_network_enabled': ?managedVirtualNetworkEnabled,
           'name': name,
           'public_network_enabled': ?publicNetworkEnabled,
           'purview_id': ?purviewId?.encodeAs('id'),
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'tags': ?tags,
           ...?repository?.argMap,
           if (globalParameter != null)
             'global_parameter': TfArg.literal([
               for (final e in globalParameter) e.encode(),
             ]),
           if (identity != null) 'identity': TfArg.literal(identity.encode()),
         },
       );

  static const String tfType = 'azurerm_data_factory';

  @override
  Set<String> get sensitiveFields => _azurermDataFactorySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermDataFactory>`.
  RefTo<AzurermDataFactory> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `customer_managed_key_id` attribute.
  TfRef<String> get customerManagedKeyId =>
      TfRef.attribute<String>(this, 'customer_managed_key_id');

  /// Reference to `customer_managed_key_identity_id` attribute.
  TfRef<String> get customerManagedKeyIdentityId =>
      TfRef.attribute<String>(this, 'customer_managed_key_identity_id');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `managed_virtual_network_enabled` attribute.
  TfRef<bool> get managedVirtualNetworkEnabled =>
      TfRef.attribute<bool>(this, 'managed_virtual_network_enabled');

  /// Reference to `public_network_enabled` attribute.
  TfRef<bool> get publicNetworkEnabled =>
      TfRef.attribute<bool>(this, 'public_network_enabled');

  /// Reference to `purview_id` attribute.
  TfRef<String> get purviewId => TfRef.attribute<String>(this, 'purview_id');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
