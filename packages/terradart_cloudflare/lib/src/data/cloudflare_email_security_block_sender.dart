// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../email/cloudflare_email_security_block_sender.dart';

/// Sensitive field paths for `cloudflare_email_security_block_sender`.
const Set<String> _cloudflareEmailSecurityBlockSenderSensitive = <String>{};

/// Exactly one of `pattern_id`, `filter` on `data.cloudflare_email_security_block_sender`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.patternId(...)`.
sealed class DataEmailSecurityBlockSenderLookup {
  const DataEmailSecurityBlockSenderLookup();

  /// Sets `pattern_id`.
  const factory DataEmailSecurityBlockSenderLookup.patternId(
    TfArg<String> patternId,
  ) = DataEmailSecurityBlockSenderLookupPatternId;

  /// Sets `filter`.
  const factory DataEmailSecurityBlockSenderLookup.filter(
    DataEmailSecurityBlockSenderFilter filter,
  ) = DataEmailSecurityBlockSenderLookupFilter;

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

/// The [DataEmailSecurityBlockSenderLookup.patternId] choice: sets `pattern_id`.
final class DataEmailSecurityBlockSenderLookupPatternId
    extends DataEmailSecurityBlockSenderLookup {
  const DataEmailSecurityBlockSenderLookupPatternId(this.patternId);

  final TfArg<String> patternId;

  @internal
  @override
  String get blockKey => 'pattern_id';

  @internal
  @override
  Map<String, Object?> encode() => {'pattern_id': patternId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'pattern_id': patternId};
}

/// The [DataEmailSecurityBlockSenderLookup.filter] choice: sets `filter`.
final class DataEmailSecurityBlockSenderLookupFilter
    extends DataEmailSecurityBlockSenderLookup {
  const DataEmailSecurityBlockSenderLookupFilter(this.filter);

  final DataEmailSecurityBlockSenderFilter filter;

  @internal
  @override
  String get blockKey => 'filter';

  @internal
  @override
  Map<String, Object?> encode() => {'filter': filter.encode()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'filter': TfArg.literal(filter.encode()),
  };
}

/// Typed helper for the `filter` block of
/// `cloudflare_email_security_block_sender` (derived from provider schema).
@immutable
final class DataEmailSecurityBlockSenderFilter {
  const DataEmailSecurityBlockSenderFilter({
    this.direction,
    this.expired,
    this.order,
    this.pattern,
    this.patternType,
    this.search,
  });

  final DataEmailSecurityBlockSenderDirection? direction;

  final TfArg<bool>? expired;

  final DataEmailSecurityBlockSenderOrder? order;

  final TfArg<String>? pattern;

  final DataEmailSecurityBlockSenderFilterPatternType? patternType;

  final TfArg<String>? search;

  @internal
  Map<String, Object?> encode() => {
    'direction': ?direction?.toTfJson(),
    'expired': ?expired?.toTfJson(),
    'order': ?order?.toTfJson(),
    'pattern': ?pattern?.toTfJson(),
    'pattern_type': ?patternType?.toTfJson(),
    'search': ?search?.toTfJson(),
  };
}

/// `direction` — derived from the provider schema description.
extension type const DataEmailSecurityBlockSenderDirection._(TfArg<String> _)
    implements TfArg<String> {
  DataEmailSecurityBlockSenderDirection.variable(String name)
    : this._(TfArg.variable(name));
  DataEmailSecurityBlockSenderDirection.expression(String template)
    : this._(TfArg.expression(template));
  const DataEmailSecurityBlockSenderDirection.arg(TfArg<String> arg)
    : this._(arg);

  static const asc = DataEmailSecurityBlockSenderDirection._(
    TfArgLiteral('asc'),
  );
  static const desc = DataEmailSecurityBlockSenderDirection._(
    TfArgLiteral('desc'),
  );

  static const List<DataEmailSecurityBlockSenderDirection> values = [asc, desc];
}

/// `order` — derived from the provider schema description.
extension type const DataEmailSecurityBlockSenderOrder._(TfArg<String> _)
    implements TfArg<String> {
  DataEmailSecurityBlockSenderOrder.variable(String name)
    : this._(TfArg.variable(name));
  DataEmailSecurityBlockSenderOrder.expression(String template)
    : this._(TfArg.expression(template));
  const DataEmailSecurityBlockSenderOrder.arg(TfArg<String> arg) : this._(arg);

  static const pattern = DataEmailSecurityBlockSenderOrder._(
    TfArgLiteral('pattern'),
  );
  static const createdAt = DataEmailSecurityBlockSenderOrder._(
    TfArgLiteral('created_at'),
  );

  static const List<DataEmailSecurityBlockSenderOrder> values = [
    pattern,
    createdAt,
  ];
}

/// `pattern_type` — derived from the provider schema description.
extension type const DataEmailSecurityBlockSenderFilterPatternType._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataEmailSecurityBlockSenderFilterPatternType.variable(String name)
    : this._(TfArg.variable(name));
  DataEmailSecurityBlockSenderFilterPatternType.expression(String template)
    : this._(TfArg.expression(template));
  const DataEmailSecurityBlockSenderFilterPatternType.arg(TfArg<String> arg)
    : this._(arg);

  static const email = DataEmailSecurityBlockSenderFilterPatternType._(
    TfArgLiteral('EMAIL'),
  );
  static const domain = DataEmailSecurityBlockSenderFilterPatternType._(
    TfArgLiteral('DOMAIN'),
  );
  static const ip = DataEmailSecurityBlockSenderFilterPatternType._(
    TfArgLiteral('IP'),
  );
  static const unknown = DataEmailSecurityBlockSenderFilterPatternType._(
    TfArgLiteral('UNKNOWN'),
  );

  static const List<DataEmailSecurityBlockSenderFilterPatternType> values = [
    email,
    domain,
    ip,
    unknown,
  ];
}

/// Factory wrapper for `cloudflare_email_security_block_sender`.
///
/// Accepted Permissions
///
/// - `Cloud Email Security: Read` - `Cloud Email Security: Write`
final class DataCloudflareEmailSecurityBlockSender extends Data {
  DataCloudflareEmailSecurityBlockSender(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required DataEmailSecurityBlockSenderLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': accountId.encodeAs('id'), ...lookup.argMap},
       );

  static const String tfType = 'cloudflare_email_security_block_sender';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareEmailSecurityBlockSenderSensitive;

  /// A reference to the `cloudflare_email_security_block_sender` this data source reads, for
  /// arguments typed `RefTo<CloudflareEmailSecurityBlockSender>`.
  RefTo<CloudflareEmailSecurityBlockSender> get ref =>
      refAs<CloudflareEmailSecurityBlockSender>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `comments` attribute.
  TfRef<String> get comments => TfRef.attribute<String>(this, 'comments');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `expires_at` attribute.
  TfRef<String> get expiresAt => TfRef.attribute<String>(this, 'expires_at');

  /// Reference to `is_regex` attribute.
  TfRef<bool> get isRegex => TfRef.attribute<bool>(this, 'is_regex');

  /// Reference to `last_modified` attribute.
  TfRef<String> get lastModified =>
      TfRef.attribute<String>(this, 'last_modified');

  /// Reference to `modified_at` attribute.
  TfRef<String> get modifiedAt => TfRef.attribute<String>(this, 'modified_at');

  /// Reference to `pattern` attribute.
  TfRef<String> get pattern => TfRef.attribute<String>(this, 'pattern');

  /// Reference to `pattern_type` attribute.
  TfRef<String> get patternType =>
      TfRef.attribute<String>(this, 'pattern_type');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `pattern_id` attribute.
  TfRef<String> get patternId => TfRef.attribute<String>(this, 'pattern_id');
}
