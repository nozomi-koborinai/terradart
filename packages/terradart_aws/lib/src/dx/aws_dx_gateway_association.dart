// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../dx/aws_dx_gateway.dart' show AwsDxGateway;
import '../dx/aws_dx_gateway_association_proposal.dart'
    show AwsDxGatewayAssociationProposal;

/// Sensitive field paths for `aws_dx_gateway_association`.
const Set<String> _awsDxGatewayAssociationSensitive = <String>{};

/// Factory wrapper for `aws_dx_gateway_association`.
final class AwsDxGatewayAssociation extends Resource {
  AwsDxGatewayAssociation(
    super.localName, {
    TfArg<List<String>>? allowedPrefixes,
    TfArg<String>? associatedGatewayId,
    TfArg<String>? associatedGatewayOwnerAccountId,
    required RefTo<AwsDxGateway> dxGatewayId,
    RefTo<AwsDxGatewayAssociationProposal>? proposalId,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'allowed_prefixes': ?allowedPrefixes,
           'associated_gateway_id': ?associatedGatewayId,
           'associated_gateway_owner_account_id':
               ?associatedGatewayOwnerAccountId,
           'dx_gateway_id': dxGatewayId.encodeAs('id'),
           'proposal_id': ?proposalId?.encodeAs('id'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_dx_gateway_association';

  @override
  Set<String> get sensitiveFields => _awsDxGatewayAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsDxGatewayAssociation>`.
  RefTo<AwsDxGatewayAssociation> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `associated_gateway_type` attribute.
  TfRef<String> get associatedGatewayType =>
      TfRef.attribute<String>(this, 'associated_gateway_type');

  /// Reference to `dx_gateway_association_id` attribute.
  TfRef<String> get dxGatewayAssociationId =>
      TfRef.attribute<String>(this, 'dx_gateway_association_id');

  /// Reference to `dx_gateway_owner_account_id` attribute.
  TfRef<String> get dxGatewayOwnerAccountId =>
      TfRef.attribute<String>(this, 'dx_gateway_owner_account_id');

  /// Reference to `transit_gateway_attachment_id` attribute.
  TfRef<String> get transitGatewayAttachmentId =>
      TfRef.attribute<String>(this, 'transit_gateway_attachment_id');

  /// Reference to `allowed_prefixes` attribute.
  TfRef<List<String>> get allowedPrefixes =>
      TfRef.attribute<List<String>>(this, 'allowed_prefixes');

  /// Reference to `associated_gateway_id` attribute.
  TfRef<String> get associatedGatewayId =>
      TfRef.attribute<String>(this, 'associated_gateway_id');

  /// Reference to `associated_gateway_owner_account_id` attribute.
  TfRef<String> get associatedGatewayOwnerAccountId =>
      TfRef.attribute<String>(this, 'associated_gateway_owner_account_id');

  /// Reference to `dx_gateway_id` attribute.
  TfRef<String> get dxGatewayId =>
      TfRef.attribute<String>(this, 'dx_gateway_id');

  /// Reference to `proposal_id` attribute.
  TfRef<String> get proposalId => TfRef.attribute<String>(this, 'proposal_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
