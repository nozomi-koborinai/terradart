import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:test/test.dart';

import 'provider_hints_azurerm.dart';

void main() {
  test('scans SDKv2 StringInSlice, vendored enums and relation rules', () {
    final root = Directory.systemTemp.createTempSync('azurerm_hints_');
    addTearDown(() => root.deleteSync(recursive: true));
    void write(String rel, String src) {
      final file = File(p.join(root.path, rel));
      file.parent.createSync(recursive: true);
      file.writeAsStringSync(src);
    }

    write('go.mod', 'module github.com/hashicorp/terraform-provider-azurerm\n');
    write('internal/provider/provider.go', 'package provider\n');
    write(
      'vendor/github.com/hashicorp/go-azure-sdk/resource-manager/demo/constants.go',
      '''
package demo

type WidgetKind string

const (
	WidgetKindA WidgetKind = "a"
	WidgetKindB WidgetKind = "b"
)

func PossibleValuesForWidgetKind() []string {
	return []string{
		string(WidgetKindA),
		string(WidgetKindB),
	}
}

type Encoding string

const EncodingUTFEight Encoding = "UTF8"

func PossibleValuesForEncoding() []string {
	return []string{
		string(EncodingUTFEight),
	}
}
''',
    );
    write('internal/services/demo/registration.go', '''
package demo

func (r Registration) SupportedDataSources() map[string]*Resource {
	return map[string]*Resource{
		"azurerm_widget": dataSourceWidget(),
	}
}

func (r Registration) SupportedResources() map[string]*Resource {
	return map[string]*Resource{
		"azurerm_widget": resourceWidget(),
		"azurerm_typed":  resourceTyped(),
	}
}
''');
    write('internal/services/demo/helpers/auth_schema.go', '''
package helpers

import (
	"github.com/hashicorp/go-azure-sdk/resource-manager/demo"
	"github.com/hashicorp/terraform-plugin-sdk/v2/helper/validation"
)

func AuthSchema() *Schema {
	return &Schema{
		Type: TypeList,
		Elem: &Resource{
			Schema: map[string]*Schema{
				"convention": {
					Type: TypeString,
					ValidateFunc: validation.StringInSlice(demo.PossibleValuesForWidgetKind(), false),
					Description: "Possible values include `WidgetKindA`, `WidgetKindB`.",
				},
			},
		},
	}
}
''');
    write('internal/services/demo/widget_resource.go', '''
package demo

import (
	"github.com/hashicorp/go-azure-sdk/resource-manager/demo"
	"github.com/hashicorp/terraform-plugin-sdk/v2/helper/validation"
	"github.com/hashicorp/terraform-provider-azurerm/internal/services/demo/helpers"
)

var modes = []string{"on", "off"}

const (
	ShapeRound  = "round"
	ShapeSquare = "square"
)

func dataSourceWidget() *Resource {
	return &Resource{
		Schema: map[string]*Schema{
			"kind": {
				Type: TypeString,
				ValidateFunc: validation.StringInSlice([]string{"data", "only"}, false),
			},
		},
	}
}

func resourceWidget() *Resource {
	return &Resource{
		Schema: resourceWidgetSchema(),
	}
}

func resourceWidgetSchema() map[string]*Schema {
	allowedMethods := []string{"GET", "PUT"}
	return map[string]*Schema{
			"auth_mode": {
				Type: TypeString,
				ValidateFunc: validation.StringInSlice([]string{
					string(demo.WidgetKindA),
					string(demo.WidgetKindB),
				}, false),
			},
			"encoding": {
				Type: TypeString,
				ValidateFunc: validation.StringInSlice(demo.PossibleValuesForEncoding(), false),
			},
			"shape": {
				Type: TypeString,
				ValidateFunc: validation.StringInSlice([]string{ShapeRound, ShapeSquare}, false),
			},
			"method": {
				Type: TypeString,
				ValidateFunc: validation.StringInSlice(allowedMethods, false),
			},
			"computed": {
				Type: TypeString,
				ValidateFunc: validation.StringInSlice(append(modes, "auto"), false),
			},
			"kind": {
				Type: TypeString,
				ValidateFunc: validation.StringInSlice(demo.PossibleValuesForWidgetKind(), false),
			},
			"mode": {
				Type: TypeString,
				ValidateFunc: validation.StringInSlice(modes, true),
			},
			"owner": {
				Type: TypeString,
				ValidateFunc: validation.Any(
					validation.IsUUID,
					validation.StringInSlice([]string{"super", "user"}, false),
				),
			},
			"address_space": {
				Type: TypeList,
				ExactlyOneOf: []string{"address_space", "ip_address_pool"},
			},
			"ip_address_pool": {
				Type: TypeList,
				ExactlyOneOf: []string{"address_space", "ip_address_pool"},
			},
			"name": {
				Type: TypeString,
				ConflictsWith: []string{"name_prefix"},
			},
			"name_prefix": {
				Type: TypeString,
				ConflictsWith: []string{"name"},
			},
			"encryption": {
				Type: TypeList,
				Elem: &Resource{
					Schema: encryptionSchema(),
				},
			},
			"auth": helpers.AuthSchema(),
			"auth_slot": helpers.AuthSchema(),
			"retention": retentionSchema(),
			"circuit_breaker_rule": {
				Type: TypeList,
				Elem: &Resource{
					Schema: map[string]*Schema{
						"failure_condition": {
							Type: TypeList,
							Elem: &Resource{
								Schema: map[string]*Schema{
									"count": {
										Type: TypeInt,
										ExactlyOneOf: []string{"circuit_breaker_rule.0.failure_condition.0.count", "circuit_breaker_rule.0.failure_condition.0.percentage"},
									},
									"percentage": {
										Type: TypeInt,
										ExactlyOneOf: []string{"circuit_breaker_rule.0.failure_condition.0.count", "circuit_breaker_rule.0.failure_condition.0.percentage"},
									},
								},
							},
						},
					},
				},
			},
		}
}

func retentionSchema() *Schema {
	return &Schema{
		Type: TypeList,
		Elem: &Resource{
			Schema: map[string]*Schema{
				"unit": {
					Type: TypeString,
					ValidateFunc: validation.StringInSlice([]string{"Day", "Hour"}, false),
				},
			},
		},
	}
}

func encryptionSchema() map[string]*Schema {
	return map[string]*Schema{
		"enforcement": {
			Type: TypeString,
			ValidateFunc: validation.StringInSlice([]string{"allow", "drop"}, false),
		},
	}
}
''');
    write('internal/services/demo/widget_data_source.go', '''
package demo

import "github.com/hashicorp/terraform-plugin-sdk/v2/helper/validation"

type WidgetDataSource struct{}

func (r WidgetDataSource) ResourceType() string { return "azurerm_widget" }

func (r WidgetDataSource) Arguments() map[string]*Schema {
	return map[string]*Schema{
		"kind": {
			Type: TypeString,
			ValidateFunc: validation.StringInSlice([]string{"data", "only"}, false),
		},
	}
}
''');
    write('internal/services/demo/typed_resource.go', '''
package demo

import "github.com/hashicorp/terraform-plugin-sdk/v2/helper/validation"

type TypedResource struct{}

func (r TypedResource) ResourceType() string { return "azurerm_typed" }

func (r TypedResource) Arguments() map[string]*Schema {
	return map[string]*Schema{
		"sku": {
			Type: TypeString,
			ValidateFunc: validation.StringInSlice([]string{"basic", "standard"}, false),
		},
	}
}

func resourceTyped() *Resource { return nil }
''');

    expect(isAzurermProviderSource(root), isTrue);
    final scan = scanAzurermProvider(root);
    final widget = scan.byType['azurerm_widget']!;
    final hints = {for (final h in widget.hints) h.dotted: h};

    expect(hints.keys, containsAll(['kind', 'mode', 'encryption.enforcement']));
    expect(hints.containsKey('owner'), isFalse);
    expect(hints['kind']!.values, ['a', 'b']);
    expect(hints['kind']!.caseInsensitive, isFalse);
    expect(hints['mode']!.values, ['on', 'off']);
    expect(hints['mode']!.caseInsensitive, isTrue);
    expect(hints['encryption.enforcement']!.values, ['allow', 'drop']);
    expect(hints['auth_mode']!.values, ['a', 'b']);
    expect(hints['encoding']!.values, ['UTF8']);
    expect(hints['shape']!.values, ['round', 'square']);
    expect(hints['method']!.values, ['GET', 'PUT']);
    expect(hints['computed']!.values, ['on', 'off', 'auto']);
    expect(scan.unresolvedSites, isEmpty);
    expect(hints['auth.convention']!.values, ['a', 'b']);
    expect(hints['auth_slot.convention']!.values, ['a', 'b']);
    expect(hints['retention.unit']!.values, ['Day', 'Hour']);
    expect(
      widget.groups.map((g) => g.map((m) => m.join('.')).toList()),
      unorderedEquals([
        ['address_space', 'ip_address_pool'],
        [
          'circuit_breaker_rule.failure_condition.count',
          'circuit_breaker_rule.failure_condition.percentage',
        ],
      ]),
    );
    expect(widget.atMostOne.map((g) => g.map((m) => m.join('.')).toList()), [
      ['name', 'name_prefix'],
    ]);

    final typed = scan.byType['azurerm_typed']!;
    expect(typed.hints.single.values, ['basic', 'standard']);
    expect(typed.sourcePath, endsWith('typed_resource.go'));
    expect(scan.byType.containsKey('azurerm_widget'), isTrue);
    expect(
      scan.byType['azurerm_widget']!.sourcePath,
      endsWith('widget_resource.go'),
    );

    expect(scan.dataSourcesByType.keys, ['azurerm_widget']);
    final widgetData = scan.dataSourcesByType['azurerm_widget']!;
    expect(widgetData.sourcePath, endsWith('widget_data_source.go'));
    expect(widgetData.hints.single.dotted, 'kind');
    expect(widgetData.hints.single.values, ['data', 'only']);
  });

  test('scans pkg.RegisterResource and pkg.RegisterDataSource registrations', () {
    final root = Directory.systemTemp.createTempSync('azurerm_hints_sel_');
    addTearDown(() => root.deleteSync(recursive: true));
    void write(String rel, String src) {
      final file = File(p.join(root.path, rel));
      file.parent.createSync(recursive: true);
      file.writeAsStringSync(src);
    }

    write('go.mod', 'module github.com/hashicorp/terraform-provider-azurerm\n');
    write('internal/provider/provider.go', 'package provider\n');
    write(
      'vendor/github.com/hashicorp/go-azure-sdk/resource-manager/demo/constants.go',
      'package demo\n',
    );
    write('internal/services/demo/registration.go', '''
package demo

import (
	ra "github.com/hashicorp/terraform-provider-azurerm/internal/services/demo/resources/role"
)

func (r Registration) SupportedDataSources() map[string]*Resource {
	return map[string]*Resource{
		"azurerm_client_config": ra.RegisterDataSource(),
		"azurerm_shared":        ra.RegisterDataSource(),
	}
}

func (r Registration) SupportedResources() map[string]*Resource {
	return map[string]*Resource{
		"azurerm_role_assignment": ra.RegisterResource(),
		"azurerm_shared":          ra.RegisterResource(),
	}
}
''');
    write('internal/services/demo/resources/role/resource.go', '''
package role

import "github.com/hashicorp/terraform-plugin-sdk/v2/helper/validation"

func RegisterResource() *Resource {
	return &Resource{
		Schema: roleSchema(),
	}
}

func roleSchema() map[string]*Schema {
	return map[string]*Schema{
		"principal_type": {
			Type: TypeString,
			ValidateFunc: validation.StringInSlice([]string{"User", "Group"}, false),
		},
		"name": {
			Type: TypeString,
			ConflictsWith: []string{"name_prefix"},
		},
		"name_prefix": {
			Type: TypeString,
			ConflictsWith: []string{"name"},
		},
	}
}
''');
    write('internal/services/demo/resources/role/data_source.go', '''
package role

import "github.com/hashicorp/terraform-plugin-sdk/v2/helper/validation"

func RegisterDataSource() *Resource {
	return &Resource{
		Schema: map[string]*Schema{
			"tenant_mode": {
				Type: TypeString,
				ValidateFunc: validation.StringInSlice([]string{"single", "multi"}, false),
			},
		},
	}
}
''');
    write('internal/services/demo/named_resource.go', '''
package demo

import "github.com/hashicorp/terraform-plugin-sdk/v2/helper/validation"

var namedType = "azurerm_named"

type NamedResource struct{}

func (r NamedResource) ResourceType() string { return namedType }

func (r NamedResource) Arguments() map[string]*Schema {
	return map[string]*Schema{
		"sku": {
			Type: TypeString,
			ValidateFunc: validation.StringInSlice([]string{"basic", "standard"}, false),
		},
	}
}
''');

    final scan = scanAzurermProvider(root);
    final role = scan.byType['azurerm_role_assignment'];
    expect(role, isNotNull);
    expect(role!.sourcePath, endsWith('resources/role/resource.go'));
    expect(role.hints.single.dotted, 'principal_type');
    expect(role.hints.single.values, ['User', 'Group']);
    expect(role.atMostOne.map((g) => g.map((m) => m.join('.')).toList()), [
      ['name', 'name_prefix'],
    ]);

    final client = scan.dataSourcesByType['azurerm_client_config'];
    expect(client, isNotNull);
    expect(client!.sourcePath, endsWith('resources/role/data_source.go'));
    expect(client.hints.single.dotted, 'tenant_mode');
    expect(client.hints.single.values, ['single', 'multi']);

    final shared = scan.byType['azurerm_shared'];
    expect(shared, isNotNull);
    expect(shared!.hints.single.dotted, 'principal_type');
    final sharedData = scan.dataSourcesByType['azurerm_shared'];
    expect(sharedData, isNotNull);
    expect(sharedData!.hints.single.dotted, 'tenant_mode');
    expect(sharedData.atMostOne, isEmpty);

    final named = scan.byType['azurerm_named'];
    expect(named, isNotNull);
    expect(named!.hints.single.values, ['basic', 'standard']);

    expect(scan.byType.keys, [
      'azurerm_named',
      'azurerm_role_assignment',
      'azurerm_shared',
    ]);
    expect(scan.dataSourcesByType.keys, [
      'azurerm_client_config',
      'azurerm_shared',
    ]);
  });

  test('evaluates value sets built in code', () {
    final root = Directory.systemTemp.createTempSync('azurerm_hints_eval_');
    addTearDown(() => root.deleteSync(recursive: true));
    void write(String rel, String src) {
      final file = File(p.join(root.path, rel));
      file.parent.createSync(recursive: true);
      file.writeAsStringSync(src);
    }

    write('go.mod', 'module github.com/hashicorp/terraform-provider-azurerm\n');
    write('internal/provider/provider.go', 'package provider\n');
    write(
      'vendor/github.com/hashicorp/go-azure-sdk/resource-manager/demo/constants.go',
      '''
package demo

type Op string

const (
	OpEqual    Op = "Equal"
	OpContains Op = "Contains"
)

func PossibleValuesForOp() []string {
	return []string{string(OpEqual), string(OpContains)}
}

type Sku string

const (
	SkuEnterpriseOne Sku = "Enterprise_E1"
	SkuBalancedThree Sku = "Balanced_B3"
	SkuBalancedOne   Sku = "Balanced_B1"
)

func PossibleValuesForSku() []string {
	return []string{string(SkuEnterpriseOne), string(SkuBalancedThree), string(SkuBalancedOne)}
}

type Action string

const (
	ActionRead  Action = "Microsoft.KeyVault/read"
	ActionWrite Action = "Microsoft.KeyVault/write"
)

func PossibleActionValues() []Action {
	return []Action{ActionRead, ActionWrite}
}

type Freq string

const (
	FreqOne    Freq = "1s"
	FreqAlways Freq = "always"
)

func PossibleValuesForFreq() []string {
	return []string{string(FreqOne), string(FreqAlways)}
}

type Template string

const TemplateAccountClosed Template = "accountClosedDeveloper"
''',
    );
    write('internal/services/demo/registration.go', '''
package demo

func (r Registration) SupportedResources() map[string]*Resource {
	return map[string]*Resource{
		"azurerm_demo": resourceDemo(),
	}
}
''');
    write('internal/services/demo/helpers/shared.go', '''
package helpers

const NegatedPrefix = "Not"

func OperatorValues(values []string) []string {
	result := make([]string, 0, len(values)*2)
	for _, value := range values {
		result = append(result, value, NegatedPrefix+value)
	}
	return result
}

var basicSkus = []string{"B1", "B2"}

var premiumSkus = []string{"P1v3"}

func AllSkus() []string {
	all := make([]string, 0)
	all = append(all, basicSkus...)
	all = append(all, premiumSkus...)
	return all
}
''');
    write('internal/services/demo/resource.go', '''
package demo

import (
	"net/http"
	"slices"
	"strings"

	"github.com/hashicorp/go-azure-sdk/resource-manager/demo"
	"github.com/hashicorp/terraform-provider-azurerm/internal/services/demo/helpers"
	"github.com/hashicorp/terraform-plugin-sdk/v2/helper/validation"
	"golang.org/x/text/cases"
	"golang.org/x/text/language"
)

type Tier struct {
	Name    string
	Minimum int
}

func tiers() []Tier {
	return []Tier{
		{Name: "Premium-40", Minimum: 48},
		{Name: "Premium-125", Minimum: 16},
	}
}

func tierNames() []string {
	names := make([]string, 0)
	for _, tier := range tiers() {
		names = append(names, tier.Name)
	}
	return names
}

func supportedSkus() []string {
	out := make([]string, 0)
	for _, sku := range demo.PossibleValuesForSku() {
		if strings.HasPrefix(sku, "Enterprise_") {
			continue
		}
		out = append(out, sku)
	}
	slices.Sort(out)
	return out
}

func frequencies() []string {
	res := make([]string, 0)
	for _, freq := range demo.PossibleValuesForFreq() {
		if freq != string(demo.FreqAlways) {
			res = append(res, freq)
		}
	}
	return res
}

func titleCase(input string) string {
	return cases.Title(language.English, cases.NoLower).String(input)
}

func remote() []string {
	return fetchFromApi()
}

func resourceDemo() *Resource {
	return &Resource{
		Schema: map[string]*Schema{
			"operator": {
				Type:         TypeString,
				ValidateFunc: validation.StringInSlice(helpers.OperatorValues(demo.PossibleValuesForOp()), false),
			},
			"plan_sku": {
				Type:         TypeString,
				ValidateFunc: validation.StringInSlice(helpers.AllSkus(), false),
			},
			"method": {
				Type: TypeString,
				ValidateFunc: validation.StringInSlice([]string{
					http.MethodGet,
					http.MethodPost,
				}, false),
			},
			"action": {
				Type: TypeString,
				ValidateFunc: validation.StringInSlice(func() (res []string) {
					for _, v := range demo.PossibleActionValues() {
						res = append(res, string(v))
					}
					return
				}(), false),
			},
			"tier": {
				Type:         TypeString,
				ValidateFunc: validation.StringInSlice(tierNames(), false),
			},
			"sku": {
				Type:         TypeString,
				ValidateFunc: validation.StringInSlice(supportedSkus(), false),
			},
			"frequency": {
				Type:         TypeString,
				ValidateFunc: validation.StringInSlice(frequencies(), false),
			},
			"template": {
				Type: TypeString,
				ValidateFunc: validation.StringInSlice([]string{
					titleCase(string(demo.TemplateAccountClosed)),
				}, false),
			},
			"remote": {
				Type:         TypeString,
				ValidateFunc: validation.StringInSlice(remote(), false),
			},
		},
	}
}
''');

    final scan = scanAzurermProvider(root);
    final hints = {
      for (final hint in scan.byType['azurerm_demo']!.hints)
        hint.dotted: hint.values,
    };
    expect(hints, {
      'operator': ['Equal', 'NotEqual', 'Contains', 'NotContains'],
      'plan_sku': ['B1', 'B2', 'P1v3'],
      'method': ['GET', 'POST'],
      'action': ['Microsoft.KeyVault/read', 'Microsoft.KeyVault/write'],
      'tier': ['Premium-40', 'Premium-125'],
      'sku': ['Balanced_B1', 'Balanced_B3'],
      'frequency': ['1s'],
      'template': ['AccountClosedDeveloper'],
    });
    expect(scan.unresolvedSites, ['azurerm_demo remote']);
  });

  test(
    'scans qualified Schema calls, local schema maps and + slice elements',
    () {
      final root = Directory.systemTemp.createTempSync('azurerm_hints_qual_');
      addTearDown(() => root.deleteSync(recursive: true));
      void write(String rel, String src) {
        final file = File(p.join(root.path, rel));
        file.parent.createSync(recursive: true);
        file.writeAsStringSync(src);
      }

      write(
        'go.mod',
        'module github.com/hashicorp/terraform-provider-azurerm\n',
      );
      write('internal/provider/provider.go', 'package provider\n');
      write(
        'vendor/github.com/hashicorp/go-azure-sdk/resource-manager/demo/constants.go',
        '''
package demo

type Kind string

const (
	KindAlpha Kind = "Alpha"
	KindBeta  Kind = "Beta"
)

type Reason string

const (
	ReasonOne Reason = "One"
)
''',
      );
      write('internal/services/demo/registration.go', '''
package demo

import (
	"github.com/hashicorp/terraform-provider-azurerm/internal/services/demo/resources/policy"
	"github.com/hashicorp/terraform-provider-azurerm/internal/services/demo/resources/vault"
)

func (r Registration) SupportedDataSources() map[string]*Resource {
	return map[string]*Resource{
		"azurerm_policy": policy.RegisterDataSource(),
	}
}

func (r Registration) SupportedResources() map[string]*Resource {
	return map[string]*Resource{
		"azurerm_vault": vault.RegisterResource(),
	}
}
''');
      write('internal/services/demo/helpers/policy.go', '''
package helpers

func PolicyDataSourceSchema() map[string]*pluginsdk.Schema {
	return map[string]*pluginsdk.Schema{
		"display_name": {
			Type:         pluginsdk.TypeString,
			Optional:     true,
			ExactlyOneOf: []string{"name", "display_name"},
		},
		"name": {
			Type:         pluginsdk.TypeString,
			Optional:     true,
			ExactlyOneOf: []string{"name", "display_name"},
		},
	}
}
''');
      write('internal/services/demo/resources/policy/data_source.go', '''
package policy

import (
	"github.com/hashicorp/terraform-provider-azurerm/internal/services/demo/helpers"
)

func RegisterDataSource() *pluginsdk.Resource {
	return &pluginsdk.Resource{
		Schema: helpers.PolicyDataSourceSchema(),
	}
}
''');
      write('internal/services/demo/resources/vault/resource.go', '''
package vault

import (
	"github.com/hashicorp/go-azure-sdk/resource-manager/demo"
	"github.com/hashicorp/terraform-plugin-sdk/v2/helper/validation"
)

func RegisterResource() *pluginsdk.Resource {
	return &pluginsdk.Resource{
		Schema: vaultSchema(),
	}
}

func vaultSchema() map[string]*pluginsdk.Schema {
	s := map[string]*pluginsdk.Schema{
		"classification": {
			Type: pluginsdk.TypeString,
			ValidateFunc: validation.StringInSlice([]string{
				string(demo.KindAlpha),
				string(demo.KindBeta) + "_" + string(demo.ReasonOne),
			}, false),
		},
	}
	return s
}
''');

      final scan = scanAzurermProvider(root);
      final policyData = scan.dataSourcesByType['azurerm_policy'];
      expect(policyData, isNotNull);
      expect(
        policyData!.groups.map((g) => g.map((m) => m.join('.')).toList()),
        [
          ['display_name', 'name'],
        ],
      );

      final vault = scan.byType['azurerm_vault'];
      expect(vault, isNotNull);
      expect(vault!.hints.single.dotted, 'classification');
      expect(vault.hints.single.values, ['Alpha', 'Beta_One']);
      expect(scan.unresolvedSites, isEmpty);
    },
  );

  test('reads vendored commonschema identity helpers and flags unreadable ones', () {
    final root = Directory.systemTemp.createTempSync('azurerm_hints_identity_');
    addTearDown(() => root.deleteSync(recursive: true));
    void write(String rel, String src) {
      final file = File(p.join(root.path, rel));
      file.parent.createSync(recursive: true);
      file.writeAsStringSync(src);
    }

    write('go.mod', 'module github.com/hashicorp/terraform-provider-azurerm\n');
    write('internal/provider/provider.go', 'package provider\n');
    write(
      'vendor/github.com/hashicorp/go-azure-sdk/resource-manager/demo/constants.go',
      'package demo\n',
    );
    write(
      'vendor/github.com/hashicorp/go-azure-helpers/resourcemanager/identity/constants.go',
      '''
package identity

type Type string

const (
	TypeSystemAssigned             Type = "SystemAssigned"
	TypeUserAssigned               Type = "UserAssigned"
	TypeSystemAssignedUserAssigned Type = "SystemAssigned, UserAssigned"
)
''',
    );
    write(
      'vendor/github.com/hashicorp/go-azure-helpers/resourcemanager/commonschema/identity.go',
      '''
package commonschema

import (
	"github.com/hashicorp/go-azure-helpers/resourcemanager/identity"
	"github.com/hashicorp/terraform-plugin-sdk/v2/helper/schema"
	"github.com/hashicorp/terraform-plugin-sdk/v2/helper/validation"
)

func SystemAssignedUserAssignedIdentityOptional() *schema.Schema {
	return &schema.Schema{
		Type:     schema.TypeList,
		Optional: true,
		Elem: &schema.Resource{
			Schema: map[string]*schema.Schema{
				"type": {
					Type:     schema.TypeString,
					Required: true,
					ValidateFunc: validation.StringInSlice([]string{
						string(identity.TypeUserAssigned),
						string(identity.TypeSystemAssigned),
						string(identity.TypeSystemAssignedUserAssigned),
					}, false),
				},
			},
		},
	}
}

func SystemAssignedIdentityComputed() *schema.Schema {
	return &schema.Schema{
		Type:     schema.TypeList,
		Computed: true,
		Elem: &schema.Resource{
			Schema: map[string]*schema.Schema{
				"type": {
					Type:     schema.TypeString,
					Computed: true,
				},
			},
		},
	}
}

func OpaqueIdentityOptional() *schema.Schema {
	return &schema.Schema{
		Type:     schema.TypeList,
		Optional: true,
		Elem: &schema.Resource{
			Schema: map[string]*schema.Schema{
				"type": {
					Type:         schema.TypeString,
					Required:     true,
					ValidateFunc: customValidator,
				},
			},
		},
	}
}
''',
    );
    write('internal/services/demo/registration.go', '''
package demo

func (r Registration) SupportedResources() map[string]*Resource {
	return map[string]*Resource{
		"azurerm_combined":   resourceCombined(),
		"azurerm_custom":     resourceCustom(),
		"azurerm_computed":   resourceComputed(),
		"azurerm_unreadable": resourceUnreadable(),
	}
}
''');
    write('internal/services/demo/resources.go', '''
package demo

import (
	"github.com/hashicorp/go-azure-helpers/resourcemanager/commonschema"
	"github.com/hashicorp/go-azure-helpers/resourcemanager/identity"
	"github.com/hashicorp/terraform-plugin-sdk/v2/helper/schema"
	"github.com/hashicorp/terraform-plugin-sdk/v2/helper/validation"
)

func resourceCombined() *Resource {
	return &Resource{
		Schema: map[string]*Schema{
			"identity": commonschema.SystemAssignedUserAssignedIdentityOptional(),
		},
	}
}

func resourceCustom() *Resource {
	return &Resource{
		Schema: map[string]*Schema{
			"identity": customIdentitySchema(),
		},
	}
}

func customIdentitySchema() *schema.Schema {
	s := commonschema.SystemAssignedUserAssignedIdentityOptional()
	s.Elem.(*schema.Resource).Schema["type"].ValidateFunc = validation.StringInSlice([]string{
		string(identity.TypeSystemAssigned),
		string(identity.TypeSystemAssignedUserAssigned),
	}, false)
	return s
}

func resourceComputed() *Resource {
	return &Resource{
		Schema: map[string]*Schema{
			"identity": commonschema.SystemAssignedIdentityComputed(),
		},
	}
}

func resourceUnreadable() *Resource {
	return &Resource{
		Schema: map[string]*Schema{
			"missing_identity": commonschema.NoSuchIdentityOptional(),
			"opaque_identity":  commonschema.OpaqueIdentityOptional(),
		},
	}
}
''');

    final scan = scanAzurermProvider(root);
    expect(
      scan.byType['azurerm_combined']!.hints.single.dotted,
      'identity.type',
    );
    expect(scan.byType['azurerm_combined']!.hints.single.values, [
      'UserAssigned',
      'SystemAssigned',
      'SystemAssigned, UserAssigned',
    ]);
    expect(scan.byType['azurerm_custom']!.hints.single.dotted, 'identity.type');
    expect(scan.byType['azurerm_custom']!.hints.single.values, [
      'SystemAssigned',
      'SystemAssigned, UserAssigned',
    ]);
    expect(scan.byType.containsKey('azurerm_computed'), isFalse);
    expect(
      scan.unresolvedSites,
      unorderedEquals([
        'azurerm_unreadable missing_identity',
        'azurerm_unreadable opaque_identity.type',
      ]),
    );
  });

  test(
    'follows delegated Arguments() bases, helpers and parameterized field helpers, and flags unreadable delegations',
    () {
      final root = Directory.systemTemp.createTempSync('azurerm_delegated_');
      addTearDown(() => root.deleteSync(recursive: true));

      void write(String rel, String src) {
        final file = File(p.join(root.path, rel));
        file.parent.createSync(recursive: true);
        file.writeAsStringSync(src);
      }

      write(
        'go.mod',
        'module github.com/hashicorp/terraform-provider-azurerm\n',
      );
      write('internal/provider/provider.go', 'package provider\n');
      write(
        'vendor/github.com/hashicorp/go-azure-sdk/resource-manager/demo/constants.go',
        '''
package demo

type Kind string

const (
	KindAlpha Kind = "Alpha"
	KindBeta  Kind = "Beta"
)

func PossibleValuesForKind() []string {
	return []string{string(KindAlpha), string(KindBeta)}
}
''',
      );
      write(
        'vendor/github.com/hashicorp/go-azure-helpers/resourcemanager/identity/constants.go',
        '''
package identity

type Type string

const (
	TypeSystemAssigned Type = "SystemAssigned"
	TypeUserAssigned   Type = "UserAssigned"
)
''',
      );
      write(
        'vendor/github.com/hashicorp/go-azure-helpers/resourcemanager/commonschema/identity.go',
        '''
package commonschema

import (
	"github.com/hashicorp/go-azure-helpers/resourcemanager/identity"
	"github.com/hashicorp/terraform-plugin-sdk/v2/helper/schema"
	"github.com/hashicorp/terraform-plugin-sdk/v2/helper/validation"
)

func SystemOrUserAssignedIdentityOptional() *schema.Schema {
	return &schema.Schema{
		Type:     schema.TypeList,
		Optional: true,
		Elem: &schema.Resource{
			Schema: map[string]*schema.Schema{
				"type": {
					Type:     schema.TypeString,
					Required: true,
					ValidateFunc: validation.StringInSlice([]string{
						string(identity.TypeUserAssigned),
						string(identity.TypeSystemAssigned),
					}, false),
				},
			},
		},
	}
}
''',
      );
      write('internal/services/demo/helpers/base.go', '''
package helpers

import (
	"maps"

	"github.com/hashicorp/go-azure-helpers/resourcemanager/commonschema"
	"github.com/hashicorp/go-azure-sdk/resource-manager/demo"
	"github.com/hashicorp/terraform-provider-azurerm/internal/tf/pluginsdk"
	"github.com/hashicorp/terraform-provider-azurerm/internal/tf/validation"
)

type BaseResource struct{}

func (br BaseResource) Arguments(fields map[string]*pluginsdk.Schema) map[string]*pluginsdk.Schema {
	output := map[string]*pluginsdk.Schema{
		"identity": commonschema.SystemOrUserAssignedIdentityOptional(),
		"mode": {
			Type:         pluginsdk.TypeString,
			Optional:     true,
			ValidateFunc: validation.StringInSlice([]string{"BaseA", "BaseB"}, false),
		},
		"kind": {
			Type:         pluginsdk.TypeString,
			Optional:     true,
			ValidateFunc: validation.StringInSlice(demo.PossibleValuesForKind(), false),
		},
	}
	maps.Copy(output, fields)
	return output
}

func CommonHelperArgs(tag string) map[string]*pluginsdk.Schema {
	args := map[string]*pluginsdk.Schema{
		"primary_script_uri": {
			Type:         pluginsdk.TypeString,
			Optional:     true,
			ExactlyOneOf: []string{"primary_script_uri", "script_content"},
		},
		"script_content": {
			Type:         pluginsdk.TypeString,
			Optional:     true,
			ExactlyOneOf: []string{"primary_script_uri", "script_content"},
		},
		"condition": {
			Type:     pluginsdk.TypeList,
			Optional: true,
			Elem: &pluginsdk.Resource{
				Schema: map[string]*pluginsdk.Schema{
					"alert": ConditionSchema(
						demo.PossibleValuesForKind(),
						nil,
						[]string{"condition.0.alert", "condition.0.severity"},
					),
					"severity": ConditionSchema(
						[]string{string(demo.KindAlpha)},
						[]string{"Sev0", "Sev1"},
						[]string{"condition.0.alert", "condition.0.severity"},
					),
				},
			},
		},
	}
	return args
}

func ConditionSchema(operatorValidateItems, valuesValidateItems []string, atLeastOneOf []string) *pluginsdk.Schema {
	operatorValidateFunc := validation.StringIsNotEmpty
	valuesValidateFunc := validation.StringIsNotEmpty
	if len(operatorValidateItems) > 0 {
		operatorValidateFunc = validation.StringInSlice(operatorValidateItems, false)
	}
	if len(valuesValidateItems) > 0 {
		valuesValidateFunc = validation.StringInSlice(valuesValidateItems, false)
	}
	return &pluginsdk.Schema{
		Type:         pluginsdk.TypeList,
		Optional:     true,
		AtLeastOneOf: atLeastOneOf,
		Elem: &pluginsdk.Resource{
			Schema: map[string]*pluginsdk.Schema{
				"operator": {
					Type:         pluginsdk.TypeString,
					Required:     true,
					ValidateFunc: operatorValidateFunc,
				},
				"values": {
					Type: pluginsdk.TypeList,
					Elem: &pluginsdk.Schema{
						Type:         pluginsdk.TypeString,
						ValidateFunc: valuesValidateFunc,
					},
				},
			},
		},
	}
}
''');
      write('internal/services/demo/resources/child_base/resource.go', '''
package child_base

import (
	"github.com/hashicorp/terraform-provider-azurerm/internal/services/demo/helpers"
	"github.com/hashicorp/terraform-provider-azurerm/internal/tf/pluginsdk"
	"github.com/hashicorp/terraform-provider-azurerm/internal/tf/validation"
)

type Resource struct {
	base helpers.BaseResource
}

func (r Resource) ResourceType() string {
	return "azurerm_child_base"
}

func (r Resource) Arguments() map[string]*pluginsdk.Schema {
	schema := map[string]*pluginsdk.Schema{
		"mode": {
			Type:         pluginsdk.TypeString,
			Optional:     true,
			ValidateFunc: validation.StringInSlice([]string{"ChildOnly"}, false),
		},
	}
	return r.base.Arguments(schema)
}
''');
      write('internal/services/demo/resources/child_helper/resource.go', '''
package child_helper

import (
	"github.com/hashicorp/terraform-provider-azurerm/internal/services/demo/helpers"
	"github.com/hashicorp/terraform-provider-azurerm/internal/tf/pluginsdk"
	"github.com/hashicorp/terraform-provider-azurerm/internal/tf/validation"
)

type Resource struct{}

func (r Resource) ResourceType() string {
	return "azurerm_child_helper"
}

func (r Resource) Arguments() map[string]*pluginsdk.Schema {
	arguments := helpers.CommonHelperArgs("cli")
	arguments["extra"] = &pluginsdk.Schema{
		Type:         pluginsdk.TypeString,
		Optional:     true,
		ValidateFunc: validation.StringInSlice([]string{"One", "Two"}, false),
	}
	return arguments
}
''');
      write('internal/services/demo/resources/unreadable_base/resource.go', '''
package unreadable_base

import (
	"github.com/hashicorp/terraform-provider-azurerm/internal/tf/pluginsdk"
)

type Resource struct {
	base external.UnknownBase
}

func (r Resource) ResourceType() string {
	return "azurerm_unreadable_base"
}

func (r Resource) Arguments() map[string]*pluginsdk.Schema {
	schema := map[string]*pluginsdk.Schema{}
	return r.base.Arguments(schema)
}
''');
      write(
        'internal/services/demo/resources/unreadable_helper/resource.go',
        '''
package unreadable_helper

import (
	"github.com/hashicorp/terraform-provider-azurerm/internal/services/demo/helpers"
	"github.com/hashicorp/terraform-provider-azurerm/internal/tf/pluginsdk"
)

type Resource struct{}

func (r Resource) ResourceType() string {
	return "azurerm_unreadable_helper"
}

func (r Resource) Arguments() map[string]*pluginsdk.Schema {
	args := helpers.NoSuchHelper()
	return args
}
''',
      );

      final scan = scanAzurermProvider(root);
      final baseHints = {
        for (final h in scan.byType['azurerm_child_base']!.hints)
          h.dotted: h.values,
      };
      expect(baseHints, {
        'identity.type': ['UserAssigned', 'SystemAssigned'],
        'mode': ['ChildOnly'],
        'kind': ['Alpha', 'Beta'],
      });

      final helperType = scan.byType['azurerm_child_helper']!;
      final helperHints = {
        for (final h in helperType.hints) h.dotted: h.values,
      };
      expect(helperHints, {
        'condition.alert.operator': ['Alpha', 'Beta'],
        'condition.severity.operator': ['Alpha'],
        'condition.severity.values': ['Sev0', 'Sev1'],
        'extra': ['One', 'Two'],
      });
      expect(helperType.groups, [
        [
          ['primary_script_uri'],
          ['script_content'],
        ],
      ]);

      expect(
        scan.unresolvedSites,
        unorderedEquals([
          'azurerm_unreadable_base Arguments',
          'azurerm_unreadable_helper Arguments',
        ]),
      );
    },
  );

  test('brackets inside Go string literals do not skew schema scanning', () {
    final root = Directory.systemTemp.createTempSync('azurerm_str_brackets_');
    addTearDown(() => root.deleteSync(recursive: true));
    void write(String rel, String src) {
      final file = File(p.join(root.path, rel));
      file.parent.createSync(recursive: true);
      file.writeAsStringSync(src);
    }

    write('go.mod', 'module github.com/hashicorp/terraform-provider-azurerm\n');
    write('internal/provider/provider.go', 'package provider\n');
    Directory(
      p.join(root.path, 'vendor/github.com/hashicorp/go-azure-sdk'),
    ).createSync(recursive: true);
    write('internal/services/demo/registration.go', '''
package demo

func (r Registration) SupportedResources() map[string]*Resource {
	return map[string]*Resource{
		"azurerm_bracket_doc": resourceBracketDoc(),
	}
}
''');
    write('internal/services/demo/bracket_doc_resource.go', '''
package demo

func resourceBracketDoc() *pluginsdk.Resource {
	return &pluginsdk.Resource{
		Schema: map[string]*pluginsdk.Schema{
			"delimiter": {
				Type:         pluginsdk.TypeString,
				Description:  "Use } or ) to close",
				Default:      "{",
				ValidateFunc: validation.StringInSlice([]string{"(", ")", "plain"}, false),
			},
			"mode": {
				Type:         pluginsdk.TypeString,
				ValidateFunc: validation.StringInSlice([]string{"Fast", "Safe"}, false),
			},
		},
	}
}
''');

    final scan = scanAzurermProvider(root);
    final hints = {
      for (final h in scan.byType['azurerm_bracket_doc']!.hints)
        h.dotted: h.values,
    };
    expect(hints, {
      'delimiter': ['(', ')', 'plain'],
      'mode': ['Fast', 'Safe'],
    });
  });
}
