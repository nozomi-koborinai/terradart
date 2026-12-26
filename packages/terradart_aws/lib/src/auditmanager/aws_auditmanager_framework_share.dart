// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../auditmanager/aws_auditmanager_framework.dart'
    show AwsAuditmanagerFramework;

/// Sensitive field paths for `aws_auditmanager_framework_share`.
const Set<String> _awsAuditmanagerFrameworkShareSensitive = <String>{};

/// Factory wrapper for `aws_auditmanager_framework_share`.
final class AwsAuditmanagerFrameworkShare extends Resource {
  AwsAuditmanagerFrameworkShare(
    super.localName, {
    TfArg<String>? comment,
    required TfArg<String> destinationAccount,
    required TfArg<String> destinationRegion,
    required RefTo<AwsAuditmanagerFramework> frameworkId,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'comment': ?comment,
           'destination_account': destinationAccount,
           'destination_region': destinationRegion,
           'framework_id': frameworkId.encodeAs('id'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_auditmanager_framework_share';

  @override
  Set<String> get sensitiveFields => _awsAuditmanagerFrameworkShareSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsAuditmanagerFrameworkShare>`.
  RefTo<AwsAuditmanagerFrameworkShare> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `comment` attribute.
  TfRef<String> get comment => TfRef.attribute<String>(this, 'comment');

  /// Reference to `destination_account` attribute.
  TfRef<String> get destinationAccount =>
      TfRef.attribute<String>(this, 'destination_account');

  /// Reference to `destination_region` attribute.
  TfRef<String> get destinationRegion =>
      TfRef.attribute<String>(this, 'destination_region');

  /// Reference to `framework_id` attribute.
  TfRef<String> get frameworkId =>
      TfRef.attribute<String>(this, 'framework_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
