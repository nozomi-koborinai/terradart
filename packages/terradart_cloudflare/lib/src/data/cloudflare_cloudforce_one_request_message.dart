// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../cloudforce_one/cloudflare_cloudforce_one_request.dart'
    show CloudflareCloudforceOneRequest;
import '../cloudforce_one/cloudflare_cloudforce_one_request_message.dart';

/// Sensitive field paths for `cloudflare_cloudforce_one_request_message`.
const Set<String> _cloudflareCloudforceOneRequestMessageSensitive = <String>{};

/// Data Cloudforce One Request Message Sort enum for `sort_order`.
extension type const DataCloudforceOneRequestMessageSortOrder._(TfArg<String> _)
    implements TfArg<String> {
  DataCloudforceOneRequestMessageSortOrder.variable(String name)
    : this._(TfArg.variable(name));
  DataCloudforceOneRequestMessageSortOrder.expression(String template)
    : this._(TfArg.expression(template));
  const DataCloudforceOneRequestMessageSortOrder.arg(TfArg<String> arg)
    : this._(arg);

  static const asc = DataCloudforceOneRequestMessageSortOrder._(
    TfArgLiteral('asc'),
  );
  static const desc = DataCloudforceOneRequestMessageSortOrder._(
    TfArgLiteral('desc'),
  );

  static const List<DataCloudforceOneRequestMessageSortOrder> values = [
    asc,
    desc,
  ];
}

/// Factory wrapper for `cloudflare_cloudforce_one_request_message`.
///
/// Accepted Permissions
///
/// - `Cloudforce One Write`
final class DataCloudflareCloudforceOneRequestMessage extends Data {
  DataCloudflareCloudforceOneRequestMessage(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    TfArg<String>? after,
    TfArg<String>? before,
    required TfArg<num> page,
    required TfArg<num> perPage,
    required RefTo<CloudflareCloudforceOneRequest> requestId,
    TfArg<String>? sortBy,
    DataCloudforceOneRequestMessageSortOrder? sortOrder,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': ?accountId?.encodeAs('id'),
           'after': ?after,
           'before': ?before,
           'page': page,
           'per_page': perPage,
           'request_id': requestId.encodeAs('id'),
           'sort_by': ?sortBy,
           'sort_order': ?sortOrder,
         },
       );

  static const String tfType = 'cloudflare_cloudforce_one_request_message';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareCloudforceOneRequestMessageSensitive;

  /// A reference to the `cloudflare_cloudforce_one_request_message` this data source reads, for
  /// arguments typed `RefTo<CloudflareCloudforceOneRequestMessage>`.
  RefTo<CloudflareCloudforceOneRequestMessage> get ref =>
      refAs<CloudflareCloudforceOneRequestMessage>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `author` attribute.
  TfRef<String> get author => TfRef.attribute<String>(this, 'author');

  /// Reference to `content` attribute.
  TfRef<String> get content => TfRef.attribute<String>(this, 'content');

  /// Reference to `created` attribute.
  TfRef<String> get created => TfRef.attribute<String>(this, 'created');

  /// Reference to `is_follow_on_request` attribute.
  TfRef<bool> get isFollowOnRequest =>
      TfRef.attribute<bool>(this, 'is_follow_on_request');

  /// Reference to `updated` attribute.
  TfRef<String> get updated => TfRef.attribute<String>(this, 'updated');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `after` attribute.
  TfRef<String> get after => TfRef.attribute<String>(this, 'after');

  /// Reference to `before` attribute.
  TfRef<String> get before => TfRef.attribute<String>(this, 'before');

  /// Reference to `page` attribute.
  TfRef<num> get page => TfRef.attribute<num>(this, 'page');

  /// Reference to `per_page` attribute.
  TfRef<num> get perPage => TfRef.attribute<num>(this, 'per_page');

  /// Reference to `request_id` attribute.
  TfRef<String> get requestId => TfRef.attribute<String>(this, 'request_id');

  /// Reference to `sort_by` attribute.
  TfRef<String> get sortBy => TfRef.attribute<String>(this, 'sort_by');

  /// Reference to `sort_order` attribute.
  TfRef<String> get sortOrder => TfRef.attribute<String>(this, 'sort_order');
}
