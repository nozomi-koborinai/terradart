import 'dart:io';

import 'package:terradart_azure/app_service.dart';
import 'package:terradart_azure/catalog.dart';
import 'package:terradart_azure/compute.dart';
import 'package:terradart_azure/data.dart';
import 'package:terradart_azure/key_vault.dart';
import 'package:terradart_azure/network.dart';
import 'package:terradart_azure/provider.dart';
import 'package:terradart_azure/resource.dart';
import 'package:terradart_azure/site_recovery.dart';
import 'package:terradart_azure/storage.dart';
import 'package:terradart_azure/subnet.dart';
import 'package:test/test.dart';

import '../../terradart_core/test/helpers/provider_synth_helpers.dart';

const _credentialArgs = {
  'client_id',
  'client_id_file_path',
  'client_certificate',
  'client_certificate_path',
  'client_certificate_password',
  'client_secret',
  'client_secret_file_path',
  'oidc_request_token',
  'oidc_request_url',
  'oidc_token',
  'oidc_token_file_path',
  'ado_pipeline_service_connection_id',
};

const _everySetting = AzureProvider(
  subscriptionId: '00000000-0000-0000-0000-000000000000',
  tenantId: '11111111-1111-1111-1111-111111111111',
  auxiliaryTenantIds: ['22222222-2222-2222-2222-222222222222'],
  environment: .usgovernment,
  metadataHost: 'https://management.azure.com',
  useOidc: true,
  useMsi: false,
  msiEndpoint: 'http://127.0.0.1:8080',
  msiApiVersion: '2018-02-01',
  useCli: false,
  useAksWorkloadIdentity: true,
  partnerId: 'partner',
  disableCorrelationRequestId: true,
  disableTerraformPartnerId: true,
  resourceProviderRegistrations: .none,
  resourceProvidersToRegister: ['Microsoft.Compute'],
  storageUseAzuread: true,
  features: AzureFeatures(
    keyVault: AzureKeyVaultFeatures(purgeSoftDeleteOnDestroy: false),
    resourceGroup: AzureResourceGroupFeatures(
      preventDeletionIfContainsResources: true,
    ),
  ),
);

final class _BareStack extends Stack {
  _BareStack() : super(providers: const [AzureProvider()]);
}

final class _UnconfiguredStack extends Stack {
  _UnconfiguredStack()
    : super(providers: const [AzureProvider.unconfigured()]) {
    add(_resourceGroup('app'));
  }
}

final class _ConfigurationAliasStack extends Stack {
  _ConfigurationAliasStack() : super(providers: const []) {
    final eu = addConfigurationAlias(
      const AzureProvider.unconfigured(alias: 'eu'),
    );
    add(_resourceGroup('eu', provider: eu));
  }
}

AzurermResourceGroup _resourceGroup(String name, {StackProvider? provider}) =>
    AzurermResourceGroup(
      name,
      location: const .literal('eastus'),
      name: .literal(name),
      provider: provider,
    );

final class _TestStack extends Stack {
  _TestStack() : super(providers: [_everySetting]) {
    add(
      AzurermResourceGroup(
        'app',
        location: const .literal('eastus'),
        name: const .literal('app'),
      ),
    );
  }
}

final class _LookupStack extends Stack {
  _LookupStack() : super(providers: const [AzureProvider()]) {
    add(
      DataAzurermRoleDefinition(
        'reader',
        lookup: const .name(.literal('Reader')),
      ),
    );
    add(
      DataAzurermManagementGroup(
        'root',
        identifier: const .displayName(.literal('Tenant Root Group')),
      ),
    );
    add(
      DataAzurermOracleDatabaseSystemVersions(
        'exadata',
        location: const .literal('eastus'),
        shape: const .shapeFamily(.exadata),
      ),
    );
    add(
      DataAzurermOracleDatabaseSystemVersions(
        'any',
        location: const .literal('eastus'),
      ),
    );
  }
}

final class _NestedReferenceStack extends Stack {
  _NestedReferenceStack() : super(providers: const [AzureProvider()]) {
    final group = add(_resourceGroup('app'));
    final network = add(
      AzurermVirtualNetwork(
        'app',
        addressing: const .addressSpace(.literal(['10.0.0.0/16'])),
        location: const .literal('eastus'),
        name: const .literal('app'),
        resourceGroupName: group.ref,
      ),
    );
    final subnet = add(
      AzurermSubnet(
        'app',
        addressing: const .addressPrefixes(.literal(['10.0.1.0/24'])),
        name: const .literal('app'),
        resourceGroupName: group.ref,
        virtualNetworkName: network.ref,
      ),
    );
    final shared = add(
      DataAzurermSubnet(
        'shared',
        name: const .literal('shared'),
        resourceGroupName: .literal('shared'),
        virtualNetworkName: .literal('shared'),
      ),
    );
    add(
      AzurermNetworkInterface(
        'app',
        ipConfiguration: [
          for (final (name, subnetId) in <(String, RefTo<AzurermSubnet>)>[
            ('resource', subnet.ref),
            ('data', shared.ref),
            ('literal', .literal('/subscriptions/s/subnets/other')),
            ('arg', .arg(subnet.id)),
          ])
            NetworkInterfaceIpConfiguration(
              name: .literal(name),
              privateIpAddressAllocation: .dynamic,
              subnetId: subnetId,
            ),
        ],
        location: const .literal('eastus'),
        name: const .literal('app'),
        resourceGroupName: group.ref,
      ),
    );
    add(
      AzurermLinuxWebApp(
        'app',
        location: const .literal('eastus'),
        name: const .literal('app'),
        resourceGroupName: group.ref,
        servicePlanId: .literal('plan'),
        siteConfig: .new(
          ipRestriction: [.new(virtualNetworkSubnetId: subnet.ref)],
        ),
        virtualNetworkSubnetId: subnet.ref,
      ),
    );
    add(
      AzurermKeyVault(
        'app',
        location: const .literal('eastus'),
        name: const .literal('app'),
        networkAcls: .new(
          bypass: .azureServices,
          defaultAction: .deny,
          virtualNetworkSubnetIds: .literal([subnet.ref, shared.ref]),
        ),
        rbacAuthorizationEnabled: const .literal(true),
        resourceGroupName: group.ref,
        skuName: .standard,
        tenantId: const .literal('tenant'),
      ),
    );
  }
}

final class _OneResourceStack extends Stack {
  _OneResourceStack(Resource resource)
    : super(providers: const [AzureProvider()]) {
    add(resource);
  }
}

Map<String, dynamic> _synthedArgs(Resource resource, Set<String> keys) {
  final resources =
      _OneResourceStack(resource).synth().tfJson['resource']
          as Map<String, dynamic>;
  final body =
      (resources[resource.terraformType]
              as Map<String, dynamic>)[resource.localName]
          as Map<String, dynamic>;
  return {
    for (final MapEntry(:key, :value) in body.entries)
      if (keys.contains(key)) key: value,
  };
}

const _osSourceKeys = {
  'admin_username',
  'os_managed_disk_id',
  'source_image_id',
  'source_image_reference',
};

const _diskReplicationKeys = {
  'default_log_storage_account_id',
  'default_recovery_disk_type',
  'managed_disk',
};

AzurermLinuxVirtualMachine _linuxVm(LinuxVirtualMachineOsSource osSource) =>
    AzurermLinuxVirtualMachine(
      'vm',
      osSource: osSource,
      location: const .literal('eastus'),
      name: const .literal('vm'),
      networkInterfaceIds: .literal([.literal('nic')]),
      resourceGroupName: .literal('app'),
      size: const .literal('Standard_B1s'),
      osDisk: const LinuxVirtualMachineOsDisk(caching: .readWrite),
    );

AzurermWindowsVirtualMachine _windowsVm(
  WindowsVirtualMachineOsSource osSource,
) => AzurermWindowsVirtualMachine(
  'vm',
  osSource: osSource,
  location: const .literal('eastus'),
  name: const .literal('vm'),
  networkInterfaceIds: .literal([.literal('nic')]),
  resourceGroupName: .literal('app'),
  size: const .literal('Standard_B1s'),
  osDisk: const WindowsVirtualMachineOsDisk(caching: .readWrite),
);

AzurermSiteRecoveryVmwareReplicatedVm _vmwareVm(
  SiteRecoveryVmwareReplicatedVmDiskReplication diskReplication,
) => AzurermSiteRecoveryVmwareReplicatedVm(
  'replica',
  applianceName: const .literal('appliance'),
  diskReplication: diskReplication,
  name: const .literal('replica'),
  physicalServerCredentialName: const .literal('credential'),
  recoveryReplicationPolicyId: .literal('policy'),
  recoveryVaultId: .literal('vault'),
  sourceVmName: const .literal('source'),
  targetResourceGroupId: .literal('rg'),
  targetVmName: const .literal('target'),
);

final _fixtureDir = providerFixtureDir('source_azure');

void main() {
  test('synths the azurerm provider with the exact fixture pin', () {
    final json = _TestStack().synth().tfJson;
    final required =
        ((json['terraform'] as Map<String, dynamic>)['required_providers']
                as Map<String, dynamic>)['azurerm']
            as Map<String, dynamic>;
    expect(required['source'], 'hashicorp/azurerm');
    expect(required['version'], kAzureProviderVersionConstraint);
    expect(
      kAzureProviderVersionConstraint,
      File('$_fixtureDir/provider_version.txt').readAsStringSync().trim(),
    );
    expect(
      kAzureProviderVersionConstraint,
      matches(RegExp(r'^\d+\.\d+\.\d+$')),
    );
  });

  test('catalog lists every resource and data source at the pin', () {
    final schema = providerFixtureSchema(_fixtureDir);
    expect(
      catalogTypes(terradartAzureCatalog, CatalogKind.resource),
      (schema['resource_schemas'] as Map).keys.toSet(),
    );
    expect(
      catalogTypes(terradartAzureCatalog, CatalogKind.dataSource),
      (schema['data_source_schemas'] as Map).keys.toSet(),
    );
  });

  test('credentials cannot appear in synth output by construction', () {
    final keys = jsonKeysDeep(_TestStack().synth().tfJson).toSet();
    expect(keys.intersection(_credentialArgs), isEmpty);
    final source = File('lib/src/azure_provider.dart').readAsStringSync();
    for (final key in _credentialArgs) {
      expect(source, isNot(contains("'$key'")), reason: key);
    }
  });

  test('a data source sets only the argument its sealed lookup names', () {
    final data = _LookupStack().synth().tfJson['data'] as Map<String, dynamic>;
    expect(data['azurerm_role_definition'], {
      'reader': {'name': 'Reader'},
    });
    expect(data['azurerm_management_group'], {
      'root': {'display_name': 'Tenant Root Group'},
    });
    expect(data['azurerm_oracle_database_system_versions'], {
      'exadata': {'location': 'eastus', 'shape_family': 'EXADATA'},
      'any': {'location': 'eastus'},
    });
  });

  test('a nested subnet input takes a reference and emits its id', () {
    final resources =
        _NestedReferenceStack().synth().tfJson['resource']
            as Map<String, dynamic>;
    final nic =
        (resources['azurerm_network_interface'] as Map<String, dynamic>)['app']
            as Map<String, dynamic>;
    expect(
      {
        for (final c in nic['ip_configuration'] as List)
          (c as Map)['name']: c['subnet_id'],
      },
      {
        'resource': r'${azurerm_subnet.app.id}',
        'data': r'${data.azurerm_subnet.shared.id}',
        'literal': '/subscriptions/s/subnets/other',
        'arg': r'${azurerm_subnet.app.id}',
      },
    );
  });

  test('a subnet input of another name takes a reference, in a list too', () {
    final resources =
        _NestedReferenceStack().synth().tfJson['resource']
            as Map<String, dynamic>;
    final app = (resources['azurerm_linux_web_app'] as Map)['app'] as Map;
    expect(app['virtual_network_subnet_id'], r'${azurerm_subnet.app.id}');
    expect(app['site_config'], {
      'ip_restriction': [
        {'virtual_network_subnet_id': r'${azurerm_subnet.app.id}'},
      ],
    });
    final vault = (resources['azurerm_key_vault'] as Map)['app'] as Map;
    expect((vault['network_acls'] as Map)['virtual_network_subnet_ids'], [
      r'${azurerm_subnet.app.id}',
      r'${data.azurerm_subnet.shared.id}',
    ]);
  });

  test('features is always emitted, including when omitted', () {
    expect(providerBlockOf(_TestStack(), 'azurerm')['features'], [
      {
        'key_vault': [
          {'purge_soft_delete_on_destroy': false},
        ],
        'resource_group': [
          {'prevent_deletion_if_contains_resources': true},
        ],
      },
    ]);
    final bare =
        (_BareStack().synth().tfJson['provider']
                as Map<String, dynamic>)['azurerm']
            as Map<String, dynamic>;
    expect(bare['features'], [<String, Object?>{}]);
  });

  test('an unconfigured provider emits no provider block', () {
    final json = _UnconfiguredStack().synth().tfJson;
    expect(json.containsKey('provider'), isFalse);
    final required =
        (json['terraform'] as Map<String, dynamic>)['required_providers']
            as Map<String, dynamic>;
    expect(required['azurerm'], {
      'source': kAzureProviderSource,
      'version': kAzureProviderVersionConstraint,
    });
  });

  test('an unconfigured alias registers as a configuration alias', () {
    final json = _ConfigurationAliasStack().synth().tfJson;
    expect(json.containsKey('provider'), isFalse);
    final required =
        ((json['terraform'] as Map<String, dynamic>)['required_providers']
                as Map<String, dynamic>)['azurerm']
            as Map<String, dynamic>;
    expect(required['configuration_aliases'], ['azurerm.eu']);
    final group =
        ((json['resource'] as Map<String, dynamic>)['azurerm_resource_group']
                as Map<String, dynamic>)['eu']
            as Map<String, dynamic>;
    expect(group['provider'], 'azurerm.eu');
  });

  test('environment and resource provider registrations emit wire values', () {
    final block = providerBlockOf(_TestStack(), 'azurerm');
    expect(block['environment'], 'usgovernment');
    expect(block['resource_provider_registrations'], 'none');
    expect(
      [
        for (final e in AzureEnvironment.values)
          AzureProvider(environment: e).configArgs['environment'],
      ],
      ['public', 'usgovernment', 'china'],
    );
    expect(
      [
        for (final r in AzureResourceProviderRegistrations.values)
          AzureProvider(
            resourceProviderRegistrations: r,
          ).configArgs['resource_provider_registrations'],
      ],
      ['core', 'extended', 'all', 'none', 'legacy'],
    );
  });

  test('a Linux VM image source sets the admin user and an image id', () {
    final vm = _linuxVm(
      const .image(
        adminUsername: .literal('azureuser'),
        sourceImage: .sourceImageId(.literal('image')),
      ),
    );
    expect(_synthedArgs(vm, _osSourceKeys), {
      'admin_username': 'azureuser',
      'source_image_id': 'image',
    });
  });

  test('a Linux VM image source can name a marketplace image', () {
    final vm = _linuxVm(
      const .image(
        adminUsername: .literal('azureuser'),
        sourceImage: .sourceImageReference(
          LinuxVirtualMachineSourceImageReference(
            offer: .literal('ubuntu-24_04-lts'),
            publisher: .literal('Canonical'),
            sku: .literal('server'),
            version: .literal('latest'),
          ),
        ),
      ),
    );
    expect(_synthedArgs(vm, _osSourceKeys), {
      'admin_username': 'azureuser',
      'source_image_reference': {
        'offer': 'ubuntu-24_04-lts',
        'publisher': 'Canonical',
        'sku': 'server',
        'version': 'latest',
      },
    });
  });

  test('a Linux VM on a managed OS disk sets only that disk', () {
    final vm = _linuxVm(const .osManagedDiskId(.literal('disk')));
    expect(_synthedArgs(vm, _osSourceKeys), {'os_managed_disk_id': 'disk'});
  });

  test('a Windows VM image source sets the admin user and an image id', () {
    final vm = _windowsVm(
      const .image(
        adminUsername: .literal('azureuser'),
        sourceImage: .sourceImageId(.literal('image')),
      ),
    );
    expect(_synthedArgs(vm, _osSourceKeys), {
      'admin_username': 'azureuser',
      'source_image_id': 'image',
    });
  });

  test('a VMware replicated VM with disk defaults sets both defaults', () {
    final vm = _vmwareVm(
      .defaults(
        defaultLogStorageAccountId: .literal('logs'),
        defaultRecoveryDiskType: .premiumLrs,
      ),
    );
    expect(_synthedArgs(vm, _diskReplicationKeys), {
      'default_log_storage_account_id': 'logs',
      'default_recovery_disk_type': 'Premium_LRS',
    });
  });

  test('a VMware replicated VM with managed disks sets only those', () {
    final vm = _vmwareVm(
      const .managedDisk([
        SiteRecoveryVmwareReplicatedVmManagedDisk(
          diskId: .literal('disk'),
          targetDiskType: .literal('Premium_LRS'),
        ),
      ]),
    );
    expect(_synthedArgs(vm, _diskReplicationKeys), {
      'managed_disk': [
        {'disk_id': 'disk', 'target_disk_type': 'Premium_LRS'},
      ],
    });
  });

  test('managed identity type enum synthesizes the provider wire values', () {
    final account = AzurermStorageAccount(
      'app',
      accountReplicationType: .lrs,
      accountTier: .standard,
      identity: const StorageAccountIdentity(type: .systemAssignedUserAssigned),
      location: const .literal('eastus'),
      name: const .literal('appstorage'),
      resourceGroupName: .literal('app'),
    );
    expect(_synthedArgs(account, const {'identity'}), {
      'identity': {'type': 'SystemAssigned, UserAssigned'},
    });
  });

  test(
    'policy assignment identity enum and deployment script sealed group synthesize wire values',
    () {
      final policy = AzurermResourcePolicyAssignment(
        'enforce',
        identity: const ResourcePolicyAssignmentIdentity(type: .systemAssigned),
        location: const .literal('eastus'),
        name: const .literal('enforce-policy'),
        policyDefinitionId: const .literal(
          '/providers/Microsoft.Authorization/policyDefinitions/00000000-0000-0000-0000-000000000000',
        ),
        resourceId: const .literal(
          '/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/app/providers/Microsoft.Storage/storageAccounts/appstorage',
        ),
      );
      expect(_synthedArgs(policy, const {'identity'}), {
        'identity': {'type': 'SystemAssigned'},
      });

      final script = AzurermResourceDeploymentScriptAzureCli(
        'run',
        cleanupPreference: .onSuccess,
        identity: const ResourceDeploymentScriptAzureCliIdentity(
          type: .userAssigned,
          identityIds: .literal([]),
        ),
        location: const .literal('eastus'),
        name: const .literal('run-script'),
        resourceGroupName: .literal('app'),
        retentionInterval: const .literal('P1D'),
        script: const .scriptContent(.literal('echo ok')),
        version: const .literal('2.40.0'),
      );
      expect(
        _synthedArgs(script, const {
          'cleanup_preference',
          'identity',
          'script_content',
        }),
        {
          'cleanup_preference': 'OnSuccess',
          'identity': {'type': 'UserAssigned', 'identity_ids': <Object>[]},
          'script_content': 'echo ok',
        },
      );
    },
  );
}
