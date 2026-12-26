// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../iam/aws_iam_role.dart' show AwsIamRole;
import '../pinpointsmsvoicev2/aws_pinpointsmsvoicev2_opt_out_list.dart'
    show AwsPinpointsmsvoicev2OptOutList;
import '../pinpointsmsvoicev2/aws_pinpointsmsvoicev2_phone_number.dart'
    show AwsPinpointsmsvoicev2PhoneNumber;

/// Sensitive field paths for `aws_pinpointsmsvoicev2_pool`.
const Set<String> _awsPinpointsmsvoicev2PoolSensitive = <String>{};

/// Pinpointsmsvoicev2 Pool Message enum for `message_type`.
extension type const Pinpointsmsvoicev2PoolMessageType._(TfArg<String> _)
    implements TfArg<String> {
  Pinpointsmsvoicev2PoolMessageType.variable(String name)
    : this._(TfArg.variable(name));
  Pinpointsmsvoicev2PoolMessageType.expression(String template)
    : this._(TfArg.expression(template));
  const Pinpointsmsvoicev2PoolMessageType.arg(TfArg<String> arg) : this._(arg);

  static const transactional = Pinpointsmsvoicev2PoolMessageType._(
    TfArgLiteral('TRANSACTIONAL'),
  );
  static const promotional = Pinpointsmsvoicev2PoolMessageType._(
    TfArgLiteral('PROMOTIONAL'),
  );

  static const List<Pinpointsmsvoicev2PoolMessageType> values = [
    transactional,
    promotional,
  ];
}

/// Factory wrapper for `aws_pinpointsmsvoicev2_pool`.
final class AwsPinpointsmsvoicev2Pool extends Resource {
  AwsPinpointsmsvoicev2Pool(
    super.localName, {
    TfArg<bool>? deletionProtectionEnabled,
    TfArg<String>? isoCountryCode,
    required Pinpointsmsvoicev2PoolMessageType messageType,
    RefTo<AwsPinpointsmsvoicev2OptOutList>? optOutListName,
    required TfArg<List<RefTo<AwsPinpointsmsvoicev2PhoneNumber>>>
    originationIdentities,
    TfArg<String>? region,
    TfArg<bool>? selfManagedOptOutsEnabled,
    TfArg<bool>? sharedRoutesEnabled,
    TfArg<Map<String, String>>? tags,
    TfArg<String>? twoWayChannelArn,
    RefTo<AwsIamRole>? twoWayChannelRole,
    TfArg<bool>? twoWayEnabled,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'deletion_protection_enabled': ?deletionProtectionEnabled,
           'iso_country_code': ?isoCountryCode,
           'message_type': messageType,
           'opt_out_list_name': ?optOutListName?.encodeAs('name'),
           'origination_identities': originationIdentities.encodeAs('arn'),
           'region': ?region,
           'self_managed_opt_outs_enabled': ?selfManagedOptOutsEnabled,
           'shared_routes_enabled': ?sharedRoutesEnabled,
           'tags': ?tags,
           'two_way_channel_arn': ?twoWayChannelArn,
           'two_way_channel_role': ?twoWayChannelRole?.encodeAs('arn'),
           'two_way_enabled': ?twoWayEnabled,
         },
       );

  static const String tfType = 'aws_pinpointsmsvoicev2_pool';

  @override
  Set<String> get sensitiveFields => _awsPinpointsmsvoicev2PoolSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsPinpointsmsvoicev2Pool>`.
  RefTo<AwsPinpointsmsvoicev2Pool> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `tags_all` attribute.
  TfRef<Map<String, String>> get tagsAll =>
      TfRef.attribute<Map<String, String>>(this, 'tags_all');

  /// Reference to `deletion_protection_enabled` attribute.
  TfRef<bool> get deletionProtectionEnabled =>
      TfRef.attribute<bool>(this, 'deletion_protection_enabled');

  /// Reference to `iso_country_code` attribute.
  TfRef<String> get isoCountryCode =>
      TfRef.attribute<String>(this, 'iso_country_code');

  /// Reference to `message_type` attribute.
  TfRef<String> get messageType =>
      TfRef.attribute<String>(this, 'message_type');

  /// Reference to `opt_out_list_name` attribute.
  TfRef<String> get optOutListName =>
      TfRef.attribute<String>(this, 'opt_out_list_name');

  /// Reference to `origination_identities` attribute.
  TfRef<List<String>> get originationIdentities =>
      TfRef.attribute<List<String>>(this, 'origination_identities');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `self_managed_opt_outs_enabled` attribute.
  TfRef<bool> get selfManagedOptOutsEnabled =>
      TfRef.attribute<bool>(this, 'self_managed_opt_outs_enabled');

  /// Reference to `shared_routes_enabled` attribute.
  TfRef<bool> get sharedRoutesEnabled =>
      TfRef.attribute<bool>(this, 'shared_routes_enabled');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `two_way_channel_arn` attribute.
  TfRef<String> get twoWayChannelArn =>
      TfRef.attribute<String>(this, 'two_way_channel_arn');

  /// Reference to `two_way_channel_role` attribute.
  TfRef<String> get twoWayChannelRole =>
      TfRef.attribute<String>(this, 'two_way_channel_role');

  /// Reference to `two_way_enabled` attribute.
  TfRef<bool> get twoWayEnabled =>
      TfRef.attribute<bool>(this, 'two_way_enabled');
}
