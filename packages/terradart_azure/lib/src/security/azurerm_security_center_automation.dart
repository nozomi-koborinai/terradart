// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_security_center_automation`.
const Set<String> _azurermSecurityCenterAutomationSensitive = <String>{
  'action.connection_string',
  'action.trigger_url',
};

/// Typed helper for the `action` block of
/// `azurerm_security_center_automation` (derived from provider schema).
@immutable
final class SecurityCenterAutomationAction {
  const SecurityCenterAutomationAction({
    this.connectionString,
    required this.resourceId,
    this.triggerUrl,
    required this.type,
  });

  final Sensitive<String>? connectionString;

  final TfArg<String> resourceId;

  final Sensitive<String>? triggerUrl;

  final SecurityCenterAutomationType type;

  @internal
  Map<String, Object?> encode() => {
    'connection_string': ?connectionString?.toTfJson(),
    'resource_id': resourceId.toTfJson(),
    'trigger_url': ?triggerUrl?.toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const SecurityCenterAutomationType._(TfArg<String> _)
    implements TfArg<String> {
  SecurityCenterAutomationType.variable(String name)
    : this._(TfArg.variable(name));
  SecurityCenterAutomationType.expression(String template)
    : this._(TfArg.expression(template));
  const SecurityCenterAutomationType.arg(TfArg<String> arg) : this._(arg);

  static const eventHub = SecurityCenterAutomationType._(
    TfArgLiteral('EventHub'),
  );
  static const logicApp = SecurityCenterAutomationType._(
    TfArgLiteral('LogicApp'),
  );
  static const workspace = SecurityCenterAutomationType._(
    TfArgLiteral('Workspace'),
  );

  static const List<SecurityCenterAutomationType> values = [
    eventHub,
    logicApp,
    workspace,
  ];
}

/// Typed helper for the `source` block of
/// `azurerm_security_center_automation` (derived from provider schema).
@immutable
final class SecurityCenterAutomationSource {
  const SecurityCenterAutomationSource({
    required this.eventSource,
    this.ruleSet,
  });

  final SecurityCenterAutomationEventSource eventSource;

  final List<SecurityCenterAutomationRuleSet>? ruleSet;

  @internal
  Map<String, Object?> encode() => {
    'event_source': eventSource.toTfJson(),
    if (ruleSet != null) 'rule_set': [for (final e in ruleSet!) e.encode()],
  };
}

/// `event_source` — derived from the provider schema description.
extension type const SecurityCenterAutomationEventSource._(TfArg<String> _)
    implements TfArg<String> {
  SecurityCenterAutomationEventSource.variable(String name)
    : this._(TfArg.variable(name));
  SecurityCenterAutomationEventSource.expression(String template)
    : this._(TfArg.expression(template));
  const SecurityCenterAutomationEventSource.arg(TfArg<String> arg)
    : this._(arg);

  static const alerts = SecurityCenterAutomationEventSource._(
    TfArgLiteral('Alerts'),
  );
  static const assessments = SecurityCenterAutomationEventSource._(
    TfArgLiteral('Assessments'),
  );
  static const assessmentsSnapshot = SecurityCenterAutomationEventSource._(
    TfArgLiteral('AssessmentsSnapshot'),
  );
  static const regulatoryComplianceAssessment =
      SecurityCenterAutomationEventSource._(
        TfArgLiteral('RegulatoryComplianceAssessment'),
      );
  static const regulatoryComplianceAssessmentSnapshot =
      SecurityCenterAutomationEventSource._(
        TfArgLiteral('RegulatoryComplianceAssessmentSnapshot'),
      );
  static const secureScoreControls = SecurityCenterAutomationEventSource._(
    TfArgLiteral('SecureScoreControls'),
  );
  static const secureScoreControlsSnapshot =
      SecurityCenterAutomationEventSource._(
        TfArgLiteral('SecureScoreControlsSnapshot'),
      );
  static const secureScores = SecurityCenterAutomationEventSource._(
    TfArgLiteral('SecureScores'),
  );
  static const secureScoresSnapshot = SecurityCenterAutomationEventSource._(
    TfArgLiteral('SecureScoresSnapshot'),
  );
  static const subAssessments = SecurityCenterAutomationEventSource._(
    TfArgLiteral('SubAssessments'),
  );
  static const subAssessmentsSnapshot = SecurityCenterAutomationEventSource._(
    TfArgLiteral('SubAssessmentsSnapshot'),
  );

  static const List<SecurityCenterAutomationEventSource> values = [
    alerts,
    assessments,
    assessmentsSnapshot,
    regulatoryComplianceAssessment,
    regulatoryComplianceAssessmentSnapshot,
    secureScoreControls,
    secureScoreControlsSnapshot,
    secureScores,
    secureScoresSnapshot,
    subAssessments,
    subAssessmentsSnapshot,
  ];
}

/// Typed helper for the `source.rule_set` block of
/// `azurerm_security_center_automation` (derived from provider schema).
@immutable
final class SecurityCenterAutomationRuleSet {
  const SecurityCenterAutomationRuleSet({required this.rule});

  final List<SecurityCenterAutomationRule> rule;

  @internal
  Map<String, Object?> encode() => {
    'rule': [for (final e in rule) e.encode()],
  };
}

/// Typed helper for the `source.rule_set.rule` block of
/// `azurerm_security_center_automation` (derived from provider schema).
@immutable
final class SecurityCenterAutomationRule {
  const SecurityCenterAutomationRule({
    required this.expectedValue,
    required this.operator,
    required this.propertyPath,
    required this.propertyType,
  });

  final TfArg<String> expectedValue;

  final SecurityCenterAutomationOperator operator;

  final TfArg<String> propertyPath;

  final SecurityCenterAutomationPropertyType propertyType;

  @internal
  Map<String, Object?> encode() => {
    'expected_value': expectedValue.toTfJson(),
    'operator': operator.toTfJson(),
    'property_path': propertyPath.toTfJson(),
    'property_type': propertyType.toTfJson(),
  };
}

/// `operator` — derived from the provider schema description.
extension type const SecurityCenterAutomationOperator._(TfArg<String> _)
    implements TfArg<String> {
  SecurityCenterAutomationOperator.variable(String name)
    : this._(TfArg.variable(name));
  SecurityCenterAutomationOperator.expression(String template)
    : this._(TfArg.expression(template));
  const SecurityCenterAutomationOperator.arg(TfArg<String> arg) : this._(arg);

  static const contains = SecurityCenterAutomationOperator._(
    TfArgLiteral('Contains'),
  );
  static const endsWith = SecurityCenterAutomationOperator._(
    TfArgLiteral('EndsWith'),
  );
  static const equals = SecurityCenterAutomationOperator._(
    TfArgLiteral('Equals'),
  );
  static const greaterThan = SecurityCenterAutomationOperator._(
    TfArgLiteral('GreaterThan'),
  );
  static const greaterThanOrEqualTo = SecurityCenterAutomationOperator._(
    TfArgLiteral('GreaterThanOrEqualTo'),
  );
  static const lesserThan = SecurityCenterAutomationOperator._(
    TfArgLiteral('LesserThan'),
  );
  static const lesserThanOrEqualTo = SecurityCenterAutomationOperator._(
    TfArgLiteral('LesserThanOrEqualTo'),
  );
  static const notEquals = SecurityCenterAutomationOperator._(
    TfArgLiteral('NotEquals'),
  );
  static const startsWith = SecurityCenterAutomationOperator._(
    TfArgLiteral('StartsWith'),
  );

  static const List<SecurityCenterAutomationOperator> values = [
    contains,
    endsWith,
    equals,
    greaterThan,
    greaterThanOrEqualTo,
    lesserThan,
    lesserThanOrEqualTo,
    notEquals,
    startsWith,
  ];
}

/// `property_type` — derived from the provider schema description.
extension type const SecurityCenterAutomationPropertyType._(TfArg<String> _)
    implements TfArg<String> {
  SecurityCenterAutomationPropertyType.variable(String name)
    : this._(TfArg.variable(name));
  SecurityCenterAutomationPropertyType.expression(String template)
    : this._(TfArg.expression(template));
  const SecurityCenterAutomationPropertyType.arg(TfArg<String> arg)
    : this._(arg);

  static const boolean = SecurityCenterAutomationPropertyType._(
    TfArgLiteral('Boolean'),
  );
  static const integer = SecurityCenterAutomationPropertyType._(
    TfArgLiteral('Integer'),
  );
  static const number = SecurityCenterAutomationPropertyType._(
    TfArgLiteral('Number'),
  );
  static const string = SecurityCenterAutomationPropertyType._(
    TfArgLiteral('String'),
  );

  static const List<SecurityCenterAutomationPropertyType> values = [
    boolean,
    integer,
    number,
    string,
  ];
}

/// Factory wrapper for `azurerm_security_center_automation`.
///
/// Manages Security Center Automation and Continuous Export. This resource
/// supports three types of destination in the `action`, Logic Apps, Log
/// Analytics and Event Hubs.
final class AzurermSecurityCenterAutomation extends Resource {
  AzurermSecurityCenterAutomation(
    super.localName, {
    TfArg<String>? description,
    TfArg<bool>? enabled,
    required TfArg<String> location,
    required TfArg<String> name,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    required TfArg<List<String>> scopes,
    TfArg<Map<String, String>>? tags,
    required List<SecurityCenterAutomationAction> action,
    required List<SecurityCenterAutomationSource> source,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'description': ?description,
           'enabled': ?enabled,
           'location': location,
           'name': name,
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'scopes': scopes,
           'tags': ?tags,
           'action': TfArg.literal([for (final e in action) e.encode()]),
           'source': TfArg.literal([for (final e in source) e.encode()]),
         },
       );

  static const String tfType = 'azurerm_security_center_automation';

  @override
  Set<String> get sensitiveFields => _azurermSecurityCenterAutomationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermSecurityCenterAutomation>`.
  RefTo<AzurermSecurityCenterAutomation> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `scopes` attribute.
  TfRef<List<String>> get scopes =>
      TfRef.attribute<List<String>>(this, 'scopes');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
