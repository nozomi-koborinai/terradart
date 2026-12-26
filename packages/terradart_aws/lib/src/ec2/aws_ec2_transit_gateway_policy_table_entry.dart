// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_ec2_transit_gateway_policy_table.dart'
    show AwsEc2TransitGatewayPolicyTable;
import '../ec2/aws_ec2_transit_gateway_route_table.dart'
    show AwsEc2TransitGatewayRouteTable;

/// Sensitive field paths for `aws_ec2_transit_gateway_policy_table_entry`.
const Set<String> _awsEc2TransitGatewayPolicyTableEntrySensitive = <String>{};

/// Typed helper for the `policy_rule` block of
/// `aws_ec2_transit_gateway_policy_table_entry` (derived from provider schema).
@immutable
final class Ec2TransitGatewayPolicyTableEntryPolicyRule {
  const Ec2TransitGatewayPolicyTableEntryPolicyRule({
    this.destinationCidrBlock,
    this.destinationPortRange,
    this.protocol,
    this.sourceCidrBlock,
    this.sourcePortRange,
    this.metadata,
  });

  final TfArg<String>? destinationCidrBlock;

  final TfArg<String>? destinationPortRange;

  final TfArg<String>? protocol;

  final TfArg<String>? sourceCidrBlock;

  final TfArg<String>? sourcePortRange;

  final List<Ec2TransitGatewayPolicyTableEntryMetadata>? metadata;

  @internal
  Map<String, Object?> encode() => {
    'destination_cidr_block': ?destinationCidrBlock?.toTfJson(),
    'destination_port_range': ?destinationPortRange?.toTfJson(),
    'protocol': ?protocol?.toTfJson(),
    'source_cidr_block': ?sourceCidrBlock?.toTfJson(),
    'source_port_range': ?sourcePortRange?.toTfJson(),
    if (metadata != null) 'metadata': [for (final e in metadata!) e.encode()],
  };
}

/// Typed helper for the `policy_rule.metadata` block of
/// `aws_ec2_transit_gateway_policy_table_entry` (derived from provider schema).
@immutable
final class Ec2TransitGatewayPolicyTableEntryMetadata {
  const Ec2TransitGatewayPolicyTableEntryMetadata({this.key, this.value});

  final TfArg<String>? key;

  final TfArg<String>? value;

  @internal
  Map<String, Object?> encode() => {
    'key': ?key?.toTfJson(),
    'value': ?value?.toTfJson(),
  };
}

/// Factory wrapper for `aws_ec2_transit_gateway_policy_table_entry`.
final class AwsEc2TransitGatewayPolicyTableEntry extends Resource {
  AwsEc2TransitGatewayPolicyTableEntry(
    super.localName, {
    required TfArg<String> policyRuleNumber,
    TfArg<String>? region,
    required RefTo<AwsEc2TransitGatewayRouteTable> targetRouteTableId,
    required RefTo<AwsEc2TransitGatewayPolicyTable> transitGatewayPolicyTableId,
    List<Ec2TransitGatewayPolicyTableEntryPolicyRule>? policyRule,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'policy_rule_number': policyRuleNumber,
           'region': ?region,
           'target_route_table_id': targetRouteTableId.encodeAs('id'),
           'transit_gateway_policy_table_id': transitGatewayPolicyTableId
               .encodeAs('id'),
           if (policyRule != null)
             'policy_rule': TfArg.literal([
               for (final e in policyRule) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_ec2_transit_gateway_policy_table_entry';

  @override
  Set<String> get sensitiveFields =>
      _awsEc2TransitGatewayPolicyTableEntrySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsEc2TransitGatewayPolicyTableEntry>`.
  RefTo<AwsEc2TransitGatewayPolicyTableEntry> get ref => RefTo.of(this);

  /// Reference to `policy_rule_number` attribute.
  TfRef<String> get policyRuleNumber =>
      TfRef.attribute<String>(this, 'policy_rule_number');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `target_route_table_id` attribute.
  TfRef<String> get targetRouteTableId =>
      TfRef.attribute<String>(this, 'target_route_table_id');

  /// Reference to `transit_gateway_policy_table_id` attribute.
  TfRef<String> get transitGatewayPolicyTableId =>
      TfRef.attribute<String>(this, 'transit_gateway_policy_table_id');
}
