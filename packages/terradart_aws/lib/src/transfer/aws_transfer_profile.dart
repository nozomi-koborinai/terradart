// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../transfer/aws_transfer_certificate.dart' show AwsTransferCertificate;

/// Sensitive field paths for `aws_transfer_profile`.
const Set<String> _awsTransferProfileSensitive = <String>{};

/// Transfer Profile enum for `profile_type`.
extension type const TransferProfileType._(TfArg<String> _)
    implements TfArg<String> {
  TransferProfileType.variable(String name) : this._(TfArg.variable(name));
  TransferProfileType.expression(String template)
    : this._(TfArg.expression(template));
  const TransferProfileType.arg(TfArg<String> arg) : this._(arg);

  static const local = TransferProfileType._(TfArgLiteral('LOCAL'));
  static const partner = TransferProfileType._(TfArgLiteral('PARTNER'));

  static const List<TransferProfileType> values = [local, partner];
}

/// Factory wrapper for `aws_transfer_profile`.
final class AwsTransferProfile extends Resource {
  AwsTransferProfile(
    super.localName, {
    required TfArg<String> as2Id,
    TfArg<List<RefTo<AwsTransferCertificate>>>? certificateIds,
    required TransferProfileType profileType,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'as2_id': as2Id,
           'certificate_ids': ?certificateIds?.encodeAs('certificate_id'),
           'profile_type': profileType,
           'region': ?region,
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_transfer_profile';

  @override
  Set<String> get sensitiveFields => _awsTransferProfileSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsTransferProfile>`.
  RefTo<AwsTransferProfile> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `profile_id` attribute.
  TfRef<String> get profileId => TfRef.attribute<String>(this, 'profile_id');

  /// Reference to `as2_id` attribute.
  TfRef<String> get as2Id => TfRef.attribute<String>(this, 'as2_id');

  /// Reference to `certificate_ids` attribute.
  TfRef<List<String>> get certificateIds =>
      TfRef.attribute<List<String>>(this, 'certificate_ids');

  /// Reference to `profile_type` attribute.
  TfRef<String> get profileType =>
      TfRef.attribute<String>(this, 'profile_type');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
