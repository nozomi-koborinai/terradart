// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../dx/aws_dx_gateway.dart' show AwsDxGateway;

/// Sensitive field paths for `aws_dx_gateway_association_proposal`.
const Set<String> _awsDxGatewayAssociationProposalSensitive = <String>{};

/// Factory wrapper for `aws_dx_gateway_association_proposal`.
final class AwsDxGatewayAssociationProposal extends Resource {
  AwsDxGatewayAssociationProposal(
    super.localName, {
    TfArg<List<String>>? allowedPrefixes,
    required TfArg<String> associatedGatewayId,
    required RefTo<AwsDxGateway> dxGatewayId,
    required RefTo<AwsDxGateway> dxGatewayOwnerAccountId,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'allowed_prefixes': ?allowedPrefixes,
           'associated_gateway_id': associatedGatewayId,
           'dx_gateway_id': dxGatewayId.encodeAs('id'),
           'dx_gateway_owner_account_id': dxGatewayOwnerAccountId.encodeAs(
             'owner_account_id',
           ),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_dx_gateway_association_proposal';

  @override
  Set<String> get sensitiveFields => _awsDxGatewayAssociationProposalSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsDxGatewayAssociationProposal>`.
  RefTo<AwsDxGatewayAssociationProposal> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `associated_gateway_owner_account_id` attribute.
  TfRef<String> get associatedGatewayOwnerAccountId =>
      TfRef.attribute<String>(this, 'associated_gateway_owner_account_id');

  /// Reference to `associated_gateway_type` attribute.
  TfRef<String> get associatedGatewayType =>
      TfRef.attribute<String>(this, 'associated_gateway_type');

  /// Reference to `allowed_prefixes` attribute.
  TfRef<List<String>> get allowedPrefixes =>
      TfRef.attribute<List<String>>(this, 'allowed_prefixes');

  /// Reference to `associated_gateway_id` attribute.
  TfRef<String> get associatedGatewayId =>
      TfRef.attribute<String>(this, 'associated_gateway_id');

  /// Reference to `dx_gateway_id` attribute.
  TfRef<String> get dxGatewayId =>
      TfRef.attribute<String>(this, 'dx_gateway_id');

  /// Reference to `dx_gateway_owner_account_id` attribute.
  TfRef<String> get dxGatewayOwnerAccountId =>
      TfRef.attribute<String>(this, 'dx_gateway_owner_account_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
