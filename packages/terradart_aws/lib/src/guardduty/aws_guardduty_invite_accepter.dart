// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../guardduty/aws_guardduty_detector.dart' show AwsGuarddutyDetector;

/// Sensitive field paths for `aws_guardduty_invite_accepter`.
const Set<String> _awsGuarddutyInviteAccepterSensitive = <String>{};

/// Factory wrapper for `aws_guardduty_invite_accepter`.
final class AwsGuarddutyInviteAccepter extends Resource {
  AwsGuarddutyInviteAccepter(
    super.localName, {
    required RefTo<AwsGuarddutyDetector> detectorId,
    required TfArg<String> masterAccountId,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'detector_id': detectorId.encodeAs('id'),
           'master_account_id': masterAccountId,
           'region': ?region,
         },
       );

  static const String tfType = 'aws_guardduty_invite_accepter';

  @override
  Set<String> get sensitiveFields => _awsGuarddutyInviteAccepterSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsGuarddutyInviteAccepter>`.
  RefTo<AwsGuarddutyInviteAccepter> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `detector_id` attribute.
  TfRef<String> get detectorId => TfRef.attribute<String>(this, 'detector_id');

  /// Reference to `master_account_id` attribute.
  TfRef<String> get masterAccountId =>
      TfRef.attribute<String>(this, 'master_account_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
