// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../identity/azurerm_user_assigned_identity.dart'
    show AzurermUserAssignedIdentity;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;
import '../storage/azurerm_storage_account.dart' show AzurermStorageAccount;

/// Sensitive field paths for `azurerm_resource_deployment_script_azure_cli`.
const Set<String> _azurermResourceDeploymentScriptAzureCliSensitive = <String>{
  'environment_variable.secure_value',
  'storage_account.key',
};

/// Resource Deployment Script Azure Cli Cleanup enum for `cleanup_preference`.
extension type const ResourceDeploymentScriptAzureCliCleanupPreference._(
  TfArg<String> _
)
    implements TfArg<String> {
  ResourceDeploymentScriptAzureCliCleanupPreference.variable(String name)
    : this._(TfArg.variable(name));
  ResourceDeploymentScriptAzureCliCleanupPreference.expression(String template)
    : this._(TfArg.expression(template));
  const ResourceDeploymentScriptAzureCliCleanupPreference.arg(TfArg<String> arg)
    : this._(arg);

  static const always = ResourceDeploymentScriptAzureCliCleanupPreference._(
    TfArgLiteral('Always'),
  );
  static const onExpiration =
      ResourceDeploymentScriptAzureCliCleanupPreference._(
        TfArgLiteral('OnExpiration'),
      );
  static const onSuccess = ResourceDeploymentScriptAzureCliCleanupPreference._(
    TfArgLiteral('OnSuccess'),
  );

  static const List<ResourceDeploymentScriptAzureCliCleanupPreference> values =
      [always, onExpiration, onSuccess];
}

/// Exactly one of `primary_script_uri`, `script_content` on `azurerm_resource_deployment_script_azure_cli`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.primaryScriptUri(...)`.
sealed class ResourceDeploymentScriptAzureCliScript {
  const ResourceDeploymentScriptAzureCliScript();

  /// Sets `primary_script_uri`.
  const factory ResourceDeploymentScriptAzureCliScript.primaryScriptUri(
    TfArg<String> primaryScriptUri,
  ) = ResourceDeploymentScriptAzureCliScriptPrimaryScriptUri;

  /// Sets `script_content`.
  const factory ResourceDeploymentScriptAzureCliScript.scriptContent(
    TfArg<String> scriptContent,
  ) = ResourceDeploymentScriptAzureCliScriptContent;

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

/// The [ResourceDeploymentScriptAzureCliScript.primaryScriptUri] choice: sets `primary_script_uri`.
final class ResourceDeploymentScriptAzureCliScriptPrimaryScriptUri
    extends ResourceDeploymentScriptAzureCliScript {
  const ResourceDeploymentScriptAzureCliScriptPrimaryScriptUri(
    this.primaryScriptUri,
  );

  final TfArg<String> primaryScriptUri;

  @internal
  @override
  String get blockKey => 'primary_script_uri';

  @internal
  @override
  Map<String, Object?> encode() => {
    'primary_script_uri': primaryScriptUri.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'primary_script_uri': primaryScriptUri,
  };
}

/// The [ResourceDeploymentScriptAzureCliScript.scriptContent] choice: sets `script_content`.
final class ResourceDeploymentScriptAzureCliScriptContent
    extends ResourceDeploymentScriptAzureCliScript {
  const ResourceDeploymentScriptAzureCliScriptContent(this.scriptContent);

  final TfArg<String> scriptContent;

  @internal
  @override
  String get blockKey => 'script_content';

  @internal
  @override
  Map<String, Object?> encode() => {'script_content': scriptContent.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'script_content': scriptContent};
}

/// Typed helper for the `container` block of
/// `azurerm_resource_deployment_script_azure_cli` (derived from provider schema).
@immutable
final class ResourceDeploymentScriptAzureCliContainer {
  const ResourceDeploymentScriptAzureCliContainer({this.containerGroupName});

  final TfArg<String>? containerGroupName;

  @internal
  Map<String, Object?> encode() => {
    'container_group_name': ?containerGroupName?.toTfJson(),
  };
}

/// Typed helper for the `environment_variable` block of
/// `azurerm_resource_deployment_script_azure_cli` (derived from provider schema).
@immutable
final class ResourceDeploymentScriptAzureCliEnvironmentVariable {
  const ResourceDeploymentScriptAzureCliEnvironmentVariable({
    required this.name,
    this.secureValue,
    this.value,
  });

  final TfArg<String> name;

  final Sensitive<String>? secureValue;

  final TfArg<String>? value;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'secure_value': ?secureValue?.toTfJson(),
    'value': ?value?.toTfJson(),
  };
}

/// Typed helper for the `identity` block of
/// `azurerm_resource_deployment_script_azure_cli` (derived from provider schema).
@immutable
final class ResourceDeploymentScriptAzureCliIdentity {
  const ResourceDeploymentScriptAzureCliIdentity({
    required this.identityIds,
    required this.type,
  });

  final TfArg<List<RefTo<AzurermUserAssignedIdentity>>> identityIds;

  final ResourceDeploymentScriptAzureCliType type;

  @internal
  Map<String, Object?> encode() => {
    'identity_ids': identityIds.encodeAs('id').toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const ResourceDeploymentScriptAzureCliType._(TfArg<String> _)
    implements TfArg<String> {
  ResourceDeploymentScriptAzureCliType.variable(String name)
    : this._(TfArg.variable(name));
  ResourceDeploymentScriptAzureCliType.expression(String template)
    : this._(TfArg.expression(template));
  const ResourceDeploymentScriptAzureCliType.arg(TfArg<String> arg)
    : this._(arg);

  static const userAssigned = ResourceDeploymentScriptAzureCliType._(
    TfArgLiteral('UserAssigned'),
  );

  static const List<ResourceDeploymentScriptAzureCliType> values = [
    userAssigned,
  ];
}

/// Typed helper for the `storage_account` block of
/// `azurerm_resource_deployment_script_azure_cli` (derived from provider schema).
@immutable
final class ResourceDeploymentScriptAzureCliStorageAccount {
  const ResourceDeploymentScriptAzureCliStorageAccount({
    required this.key,
    required this.name,
  });

  final Sensitive<String> key;

  final RefTo<AzurermStorageAccount> name;

  @internal
  Map<String, Object?> encode() => {
    'key': key.toTfJson(),
    'name': name.encodeAs('name').toTfJson(),
  };
}

/// Factory wrapper for `azurerm_resource_deployment_script_azure_cli`.
final class AzurermResourceDeploymentScriptAzureCli extends Resource {
  AzurermResourceDeploymentScriptAzureCli(
    super.localName, {
    ResourceDeploymentScriptAzureCliCleanupPreference? cleanupPreference,
    TfArg<String>? commandLine,
    TfArg<String>? forceUpdateTag,
    required TfArg<String> location,
    required TfArg<String> name,
    required ResourceDeploymentScriptAzureCliScript script,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    required TfArg<String> retentionInterval,
    TfArg<List<String>>? supportingScriptUris,
    TfArg<Map<String, String>>? tags,
    TfArg<String>? timeout,
    required TfArg<String> version,
    ResourceDeploymentScriptAzureCliContainer? container,
    List<ResourceDeploymentScriptAzureCliEnvironmentVariable>?
    environmentVariable,
    ResourceDeploymentScriptAzureCliIdentity? identity,
    ResourceDeploymentScriptAzureCliStorageAccount? storageAccount,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'cleanup_preference': ?cleanupPreference,
           'command_line': ?commandLine,
           'force_update_tag': ?forceUpdateTag,
           'location': location,
           'name': name,
           ...script.argMap,
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'retention_interval': retentionInterval,
           'supporting_script_uris': ?supportingScriptUris,
           'tags': ?tags,
           'timeout': ?timeout,
           'version': version,
           if (container != null)
             'container': TfArg.literal(container.encode()),
           if (environmentVariable != null)
             'environment_variable': TfArg.literal([
               for (final e in environmentVariable) e.encode(),
             ]),
           if (identity != null) 'identity': TfArg.literal(identity.encode()),
           if (storageAccount != null)
             'storage_account': TfArg.literal(storageAccount.encode()),
         },
       );

  static const String tfType = 'azurerm_resource_deployment_script_azure_cli';

  @override
  Set<String> get sensitiveFields =>
      _azurermResourceDeploymentScriptAzureCliSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermResourceDeploymentScriptAzureCli>`.
  RefTo<AzurermResourceDeploymentScriptAzureCli> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `outputs` attribute.
  TfRef<String> get outputs => TfRef.attribute<String>(this, 'outputs');

  /// Reference to `cleanup_preference` attribute.
  TfRef<String> get cleanupPreference =>
      TfRef.attribute<String>(this, 'cleanup_preference');

  /// Reference to `command_line` attribute.
  TfRef<String> get commandLine =>
      TfRef.attribute<String>(this, 'command_line');

  /// Reference to `force_update_tag` attribute.
  TfRef<String> get forceUpdateTag =>
      TfRef.attribute<String>(this, 'force_update_tag');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `primary_script_uri` attribute.
  TfRef<String> get primaryScriptUri =>
      TfRef.attribute<String>(this, 'primary_script_uri');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `retention_interval` attribute.
  TfRef<String> get retentionInterval =>
      TfRef.attribute<String>(this, 'retention_interval');

  /// Reference to `script_content` attribute.
  TfRef<String> get scriptContent =>
      TfRef.attribute<String>(this, 'script_content');

  /// Reference to `supporting_script_uris` attribute.
  TfRef<List<String>> get supportingScriptUris =>
      TfRef.attribute<List<String>>(this, 'supporting_script_uris');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `timeout` attribute.
  TfRef<String> get timeout => TfRef.attribute<String>(this, 'timeout');

  /// Reference to `version` attribute.
  TfRef<String> get version => TfRef.attribute<String>(this, 'version');
}
