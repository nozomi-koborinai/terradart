// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';
import 'package:terradart_google/terradart_google.dart' show GoogleTagsTagValue;

import '../compute/google_compute_region_network_policy.dart'
    show GoogleComputeRegionNetworkPolicy;

/// Sensitive field paths for `google_compute_region_network_policy_traffic_classification_rule`.
const Set<String>
_googleComputeRegionNetworkPolicyTrafficClassificationRuleSensitive =
    <String>{};

/// At most one of `target_service_accounts`, `target_secure_tags` on `google_compute_region_network_policy_traffic_classification_rule`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.targetServiceAccounts(...)`.
sealed class ComputeRegionNetworkPolicyTrafficClassificationRuleTarget {
  const ComputeRegionNetworkPolicyTrafficClassificationRuleTarget();

  /// Sets `target_service_accounts`.
  const factory ComputeRegionNetworkPolicyTrafficClassificationRuleTarget.targetServiceAccounts(
    TfArg<List<String>> targetServiceAccounts,
  ) = ComputeRegionNetworkPolicyTrafficClassificationRuleTargetServiceAccounts;

  /// Sets `target_secure_tags`.
  const factory ComputeRegionNetworkPolicyTrafficClassificationRuleTarget.targetSecureTags(
    List<ComputeRegionNetworkPolicyTrafficClassificationRuleTargetSecureTags>
    targetSecureTags,
  ) = ComputeRegionNetworkPolicyTrafficClassificationRuleTargetSecureTagsChoice;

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

/// The [ComputeRegionNetworkPolicyTrafficClassificationRuleTarget.targetServiceAccounts] choice: sets `target_service_accounts`.
final class ComputeRegionNetworkPolicyTrafficClassificationRuleTargetServiceAccounts
    extends ComputeRegionNetworkPolicyTrafficClassificationRuleTarget {
  const ComputeRegionNetworkPolicyTrafficClassificationRuleTargetServiceAccounts(
    this.targetServiceAccounts,
  );

  final TfArg<List<String>> targetServiceAccounts;

  @internal
  @override
  String get blockKey => 'target_service_accounts';

  @internal
  @override
  Map<String, Object?> encode() => {
    'target_service_accounts': targetServiceAccounts.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'target_service_accounts': targetServiceAccounts,
  };
}

/// The [ComputeRegionNetworkPolicyTrafficClassificationRuleTarget.targetSecureTags] choice: sets `target_secure_tags`.
final class ComputeRegionNetworkPolicyTrafficClassificationRuleTargetSecureTagsChoice
    extends ComputeRegionNetworkPolicyTrafficClassificationRuleTarget {
  const ComputeRegionNetworkPolicyTrafficClassificationRuleTargetSecureTagsChoice(
    this.targetSecureTags,
  );

  final List<
    ComputeRegionNetworkPolicyTrafficClassificationRuleTargetSecureTags
  >
  targetSecureTags;

  @internal
  @override
  String get blockKey => 'target_secure_tags';

  @internal
  @override
  Map<String, Object?> encode() => {
    'target_secure_tags': [for (final e in targetSecureTags) e.encode()],
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'target_secure_tags': TfArg.literal([
      for (final e in targetSecureTags) e.encode(),
    ]),
  };
}

/// Typed helper for the `action` block of
/// `google_compute_region_network_policy_traffic_classification_rule` (derived from provider schema).
@immutable
final class ComputeRegionNetworkPolicyTrafficClassificationRuleAction {
  const ComputeRegionNetworkPolicyTrafficClassificationRuleAction({
    this.dscpMode,
    this.dscpValue,
    this.trafficClass,
    this.type,
  });

  final ComputeRegionNetworkPolicyTrafficClassificationRuleDscpMode? dscpMode;

  final TfArg<num>? dscpValue;

  final ComputeRegionNetworkPolicyTrafficClassificationRuleTrafficClass?
  trafficClass;

  final ComputeRegionNetworkPolicyTrafficClassificationRuleType? type;

  @internal
  Map<String, Object?> encode() => {
    'dscp_mode': ?dscpMode?.toTfJson(),
    'dscp_value': ?dscpValue?.toTfJson(),
    'traffic_class': ?trafficClass?.toTfJson(),
    'type': ?type?.toTfJson(),
  };
}

/// `dscp_mode` — derived from the provider schema description.
extension type const ComputeRegionNetworkPolicyTrafficClassificationRuleDscpMode._(
  TfArg<String> _
)
    implements TfArg<String> {
  ComputeRegionNetworkPolicyTrafficClassificationRuleDscpMode.variable(
    String name,
  ) : this._(TfArg.variable(name));
  ComputeRegionNetworkPolicyTrafficClassificationRuleDscpMode.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const ComputeRegionNetworkPolicyTrafficClassificationRuleDscpMode.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const auto =
      ComputeRegionNetworkPolicyTrafficClassificationRuleDscpMode._(
        TfArgLiteral('AUTO'),
      );
  static const custom =
      ComputeRegionNetworkPolicyTrafficClassificationRuleDscpMode._(
        TfArgLiteral('CUSTOM'),
      );

  static const List<ComputeRegionNetworkPolicyTrafficClassificationRuleDscpMode>
  values = [auto, custom];
}

/// `traffic_class` — derived from the provider schema description.
extension type const ComputeRegionNetworkPolicyTrafficClassificationRuleTrafficClass._(
  TfArg<String> _
)
    implements TfArg<String> {
  ComputeRegionNetworkPolicyTrafficClassificationRuleTrafficClass.variable(
    String name,
  ) : this._(TfArg.variable(name));
  ComputeRegionNetworkPolicyTrafficClassificationRuleTrafficClass.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const ComputeRegionNetworkPolicyTrafficClassificationRuleTrafficClass.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const tc1 =
      ComputeRegionNetworkPolicyTrafficClassificationRuleTrafficClass._(
        TfArgLiteral('TC1'),
      );
  static const tc2 =
      ComputeRegionNetworkPolicyTrafficClassificationRuleTrafficClass._(
        TfArgLiteral('TC2'),
      );
  static const tc3 =
      ComputeRegionNetworkPolicyTrafficClassificationRuleTrafficClass._(
        TfArgLiteral('TC3'),
      );
  static const tc4 =
      ComputeRegionNetworkPolicyTrafficClassificationRuleTrafficClass._(
        TfArgLiteral('TC4'),
      );
  static const tc5 =
      ComputeRegionNetworkPolicyTrafficClassificationRuleTrafficClass._(
        TfArgLiteral('TC5'),
      );
  static const tc6 =
      ComputeRegionNetworkPolicyTrafficClassificationRuleTrafficClass._(
        TfArgLiteral('TC6'),
      );

  static const List<
    ComputeRegionNetworkPolicyTrafficClassificationRuleTrafficClass
  >
  values = [tc1, tc2, tc3, tc4, tc5, tc6];
}

/// `type` — derived from the provider schema description.
extension type const ComputeRegionNetworkPolicyTrafficClassificationRuleType._(
  TfArg<String> _
)
    implements TfArg<String> {
  ComputeRegionNetworkPolicyTrafficClassificationRuleType.variable(String name)
    : this._(TfArg.variable(name));
  ComputeRegionNetworkPolicyTrafficClassificationRuleType.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const ComputeRegionNetworkPolicyTrafficClassificationRuleType.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const applyTrafficClassification =
      ComputeRegionNetworkPolicyTrafficClassificationRuleType._(
        TfArgLiteral('apply_traffic_classification'),
      );

  static const List<ComputeRegionNetworkPolicyTrafficClassificationRuleType>
  values = [applyTrafficClassification];
}

/// Typed helper for the `match` block of
/// `google_compute_region_network_policy_traffic_classification_rule` (derived from provider schema).
@immutable
final class ComputeRegionNetworkPolicyTrafficClassificationRuleMatch {
  const ComputeRegionNetworkPolicyTrafficClassificationRuleMatch({
    this.destIpRanges,
    this.srcIpRanges,
    required this.layer4Configs,
  });

  final TfArg<List<String>>? destIpRanges;

  final TfArg<List<String>>? srcIpRanges;

  final List<ComputeRegionNetworkPolicyTrafficClassificationRuleLayer4Configs>
  layer4Configs;

  @internal
  Map<String, Object?> encode() => {
    'dest_ip_ranges': ?destIpRanges?.toTfJson(),
    'src_ip_ranges': ?srcIpRanges?.toTfJson(),
    'layer4_configs': [for (final e in layer4Configs) e.encode()],
  };
}

/// Typed helper for the `match.layer4_configs` block of
/// `google_compute_region_network_policy_traffic_classification_rule` (derived from provider schema).
@immutable
final class ComputeRegionNetworkPolicyTrafficClassificationRuleLayer4Configs {
  const ComputeRegionNetworkPolicyTrafficClassificationRuleLayer4Configs({
    required this.ipProtocol,
    this.ports,
  });

  final TfArg<String> ipProtocol;

  final TfArg<List<String>>? ports;

  @internal
  Map<String, Object?> encode() => {
    'ip_protocol': ipProtocol.toTfJson(),
    'ports': ?ports?.toTfJson(),
  };
}

/// Typed helper for the `target_secure_tags` block of
/// `google_compute_region_network_policy_traffic_classification_rule` (derived from provider schema).
@immutable
final class ComputeRegionNetworkPolicyTrafficClassificationRuleTargetSecureTags {
  const ComputeRegionNetworkPolicyTrafficClassificationRuleTargetSecureTags({
    this.name,
  });

  final RefTo<GoogleTagsTagValue>? name;

  @internal
  Map<String, Object?> encode() => {'name': ?name?.encodeAs('id').toTfJson()};
}

/// Factory wrapper for `google_compute_region_network_policy_traffic_classification_rule`.
///
/// Represents a traffic classification rule that describes one or more match
/// conditions along with the action to be taken when traffic matches this
/// condition.
final class GoogleComputeRegionNetworkPolicyTrafficClassificationRule
    extends Resource {
  GoogleComputeRegionNetworkPolicyTrafficClassificationRule(
    super.localName, {
    TfArg<String>? deletionPolicy,
    TfArg<String>? description,
    TfArg<bool>? disabled,
    required RefTo<GoogleComputeRegionNetworkPolicy> networkPolicy,
    required TfArg<num> priority,
    TfArg<String>? project,
    TfArg<String>? region,
    TfArg<String>? ruleName,
    ComputeRegionNetworkPolicyTrafficClassificationRuleTarget? target,
    ComputeRegionNetworkPolicyTrafficClassificationRuleAction? action,
    required ComputeRegionNetworkPolicyTrafficClassificationRuleMatch match,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'deletion_policy': ?deletionPolicy,
           'description': ?description,
           'disabled': ?disabled,
           'network_policy': networkPolicy.encodeAs('name'),
           'priority': priority,
           'project': ?project,
           'region': ?region,
           'rule_name': ?ruleName,
           ...?target?.argMap,
           if (action != null) 'action': TfArg.literal(action.encode()),
           'match': TfArg.literal(match.encode()),
         },
       );

  static const String tfType =
      'google_compute_region_network_policy_traffic_classification_rule';

  @override
  Set<String> get sensitiveFields =>
      _googleComputeRegionNetworkPolicyTrafficClassificationRuleSensitive;

  @override
  String get defaultProvider => 'google-beta';

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleComputeRegionNetworkPolicyTrafficClassificationRule>`.
  RefTo<GoogleComputeRegionNetworkPolicyTrafficClassificationRule> get ref =>
      RefTo.of(this);

  /// Reference to `kind` attribute.
  TfRef<String> get kindAttr => TfRef.attribute<String>(this, 'kind');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `creation_timestamp` attribute.
  TfRef<String> get creationTimestamp =>
      TfRef.attribute<String>(this, 'creation_timestamp');

  /// Reference to `rule_tuple_count` attribute.
  TfRef<num> get ruleTupleCount =>
      TfRef.attribute<num>(this, 'rule_tuple_count');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `disabled` attribute.
  TfRef<bool> get disabled => TfRef.attribute<bool>(this, 'disabled');

  /// Reference to `network_policy` attribute.
  TfRef<String> get networkPolicy =>
      TfRef.attribute<String>(this, 'network_policy');

  /// Reference to `priority` attribute.
  TfRef<num> get priority => TfRef.attribute<num>(this, 'priority');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `rule_name` attribute.
  TfRef<String> get ruleName => TfRef.attribute<String>(this, 'rule_name');

  /// Reference to `target_service_accounts` attribute.
  TfRef<List<String>> get targetServiceAccounts =>
      TfRef.attribute<List<String>>(this, 'target_service_accounts');
}
