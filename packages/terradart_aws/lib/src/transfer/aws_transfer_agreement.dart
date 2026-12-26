// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../iam/aws_iam_role.dart' show AwsIamRole;
import '../transfer/aws_transfer_profile.dart' show AwsTransferProfile;
import '../transfer/aws_transfer_server.dart' show AwsTransferServer;

/// Sensitive field paths for `aws_transfer_agreement`.
const Set<String> _awsTransferAgreementSensitive = <String>{};

/// Factory wrapper for `aws_transfer_agreement`.
final class AwsTransferAgreement extends Resource {
  AwsTransferAgreement(
    super.localName, {
    required RefTo<AwsIamRole> accessRole,
    required TfArg<String> baseDirectory,
    TfArg<String>? description,
    required RefTo<AwsTransferProfile> localProfileId,
    required RefTo<AwsTransferProfile> partnerProfileId,
    TfArg<String>? region,
    required RefTo<AwsTransferServer> serverId,
    TfArg<Map<String, String>>? tags,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'access_role': accessRole.encodeAs('arn'),
           'base_directory': baseDirectory,
           'description': ?description,
           'local_profile_id': localProfileId.encodeAs('profile_id'),
           'partner_profile_id': partnerProfileId.encodeAs('profile_id'),
           'region': ?region,
           'server_id': serverId.encodeAs('id'),
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_transfer_agreement';

  @override
  Set<String> get sensitiveFields => _awsTransferAgreementSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsTransferAgreement>`.
  RefTo<AwsTransferAgreement> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `agreement_id` attribute.
  TfRef<String> get agreementId =>
      TfRef.attribute<String>(this, 'agreement_id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `access_role` attribute.
  TfRef<String> get accessRole => TfRef.attribute<String>(this, 'access_role');

  /// Reference to `base_directory` attribute.
  TfRef<String> get baseDirectory =>
      TfRef.attribute<String>(this, 'base_directory');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `local_profile_id` attribute.
  TfRef<String> get localProfileId =>
      TfRef.attribute<String>(this, 'local_profile_id');

  /// Reference to `partner_profile_id` attribute.
  TfRef<String> get partnerProfileId =>
      TfRef.attribute<String>(this, 'partner_profile_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `server_id` attribute.
  TfRef<String> get serverId => TfRef.attribute<String>(this, 'server_id');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
