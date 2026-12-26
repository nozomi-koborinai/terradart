// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../route53recoverycontrolconfig/aws_route53recoverycontrolconfig_control_panel.dart'
    show AwsRoute53recoverycontrolconfigControlPanel;
import '../route53recoverycontrolconfig/aws_route53recoverycontrolconfig_routing_control.dart'
    show AwsRoute53recoverycontrolconfigRoutingControl;

/// Sensitive field paths for `aws_route53recoverycontrolconfig_safety_rule`.
const Set<String> _awsRoute53recoverycontrolconfigSafetyRuleSensitive =
    <String>{};

/// Exactly one of `asserted_controls`, `gating_controls` on `aws_route53recoverycontrolconfig_safety_rule`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.assertedControls(...)`.
sealed class Route53recoverycontrolconfigSafetyRuleControls {
  const Route53recoverycontrolconfigSafetyRuleControls();

  /// Sets `asserted_controls`.
  const factory Route53recoverycontrolconfigSafetyRuleControls.assertedControls(
    TfArg<List<RefTo<AwsRoute53recoverycontrolconfigRoutingControl>>>
    assertedControls,
  ) = Route53recoverycontrolconfigSafetyRuleAssertedControls;

  /// Sets `gating_controls`.
  const factory Route53recoverycontrolconfigSafetyRuleControls.gatingControls(
    TfArg<List<RefTo<AwsRoute53recoverycontrolconfigRoutingControl>>>
    gatingControls,
  ) = Route53recoverycontrolconfigSafetyRuleGatingControls;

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

/// The [Route53recoverycontrolconfigSafetyRuleControls.assertedControls] choice: sets `asserted_controls`.
final class Route53recoverycontrolconfigSafetyRuleAssertedControls
    extends Route53recoverycontrolconfigSafetyRuleControls {
  const Route53recoverycontrolconfigSafetyRuleAssertedControls(
    this.assertedControls,
  );

  final TfArg<List<RefTo<AwsRoute53recoverycontrolconfigRoutingControl>>>
  assertedControls;

  @internal
  @override
  String get blockKey => 'asserted_controls';

  @internal
  @override
  Map<String, Object?> encode() => {
    'asserted_controls': assertedControls.encodeAs('arn').toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'asserted_controls': assertedControls.encodeAs('arn'),
  };
}

/// The [Route53recoverycontrolconfigSafetyRuleControls.gatingControls] choice: sets `gating_controls`.
final class Route53recoverycontrolconfigSafetyRuleGatingControls
    extends Route53recoverycontrolconfigSafetyRuleControls {
  const Route53recoverycontrolconfigSafetyRuleGatingControls(
    this.gatingControls,
  );

  final TfArg<List<RefTo<AwsRoute53recoverycontrolconfigRoutingControl>>>
  gatingControls;

  @internal
  @override
  String get blockKey => 'gating_controls';

  @internal
  @override
  Map<String, Object?> encode() => {
    'gating_controls': gatingControls.encodeAs('arn').toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'gating_controls': gatingControls.encodeAs('arn'),
  };
}

/// Typed helper for the `rule_config` block of
/// `aws_route53recoverycontrolconfig_safety_rule` (derived from provider schema).
@immutable
final class Route53recoverycontrolconfigSafetyRuleConfig {
  const Route53recoverycontrolconfigSafetyRuleConfig({
    required this.inverted,
    required this.threshold,
    required this.type,
  });

  final TfArg<bool> inverted;

  final TfArg<num> threshold;

  final Route53recoverycontrolconfigSafetyRuleType type;

  @internal
  Map<String, Object?> encode() => {
    'inverted': inverted.toTfJson(),
    'threshold': threshold.toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const Route53recoverycontrolconfigSafetyRuleType._(
  TfArg<String> _
)
    implements TfArg<String> {
  Route53recoverycontrolconfigSafetyRuleType.variable(String name)
    : this._(TfArg.variable(name));
  Route53recoverycontrolconfigSafetyRuleType.expression(String template)
    : this._(TfArg.expression(template));
  const Route53recoverycontrolconfigSafetyRuleType.arg(TfArg<String> arg)
    : this._(arg);

  static const atleast = Route53recoverycontrolconfigSafetyRuleType._(
    TfArgLiteral('ATLEAST'),
  );
  static const and = Route53recoverycontrolconfigSafetyRuleType._(
    TfArgLiteral('AND'),
  );
  static const or = Route53recoverycontrolconfigSafetyRuleType._(
    TfArgLiteral('OR'),
  );

  static const List<Route53recoverycontrolconfigSafetyRuleType> values = [
    atleast,
    and,
    or,
  ];
}

/// Factory wrapper for `aws_route53recoverycontrolconfig_safety_rule`.
final class AwsRoute53recoverycontrolconfigSafetyRule extends Resource {
  AwsRoute53recoverycontrolconfigSafetyRule(
    super.localName, {
    required Route53recoverycontrolconfigSafetyRuleControls controls,
    required RefTo<AwsRoute53recoverycontrolconfigControlPanel> controlPanelArn,
    required TfArg<String> name,
    TfArg<Map<String, String>>? tags,
    TfArg<List<RefTo<AwsRoute53recoverycontrolconfigRoutingControl>>>?
    targetControls,
    required TfArg<num> waitPeriodMs,
    required Route53recoverycontrolconfigSafetyRuleConfig ruleConfig,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...controls.argMap,
           'control_panel_arn': controlPanelArn.encodeAs('arn'),
           'name': name,
           'tags': ?tags,
           'target_controls': ?targetControls?.encodeAs('arn'),
           'wait_period_ms': waitPeriodMs,
           'rule_config': TfArg.literal(ruleConfig.encode()),
         },
       );

  static const String tfType = 'aws_route53recoverycontrolconfig_safety_rule';

  @override
  Set<String> get sensitiveFields =>
      _awsRoute53recoverycontrolconfigSafetyRuleSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsRoute53recoverycontrolconfigSafetyRule>`.
  RefTo<AwsRoute53recoverycontrolconfigSafetyRule> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `asserted_controls` attribute.
  TfRef<List<String>> get assertedControls =>
      TfRef.attribute<List<String>>(this, 'asserted_controls');

  /// Reference to `control_panel_arn` attribute.
  TfRef<String> get controlPanelArn =>
      TfRef.attribute<String>(this, 'control_panel_arn');

  /// Reference to `gating_controls` attribute.
  TfRef<List<String>> get gatingControls =>
      TfRef.attribute<List<String>>(this, 'gating_controls');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `target_controls` attribute.
  TfRef<List<String>> get targetControls =>
      TfRef.attribute<List<String>>(this, 'target_controls');

  /// Reference to `wait_period_ms` attribute.
  TfRef<num> get waitPeriodMs => TfRef.attribute<num>(this, 'wait_period_ms');
}
