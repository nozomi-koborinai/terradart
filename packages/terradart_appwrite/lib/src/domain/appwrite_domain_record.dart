// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../domain/appwrite_domain.dart' show AppwriteDomain;

/// Sensitive field paths for `appwrite_domain_record`.
const Set<String> _appwriteDomainRecordSensitive = <String>{};

/// Domain Record enum for `type`.
extension type const DomainRecordType._(TfArg<String> _)
    implements TfArg<String> {
  DomainRecordType.variable(String name) : this._(TfArg.variable(name));
  DomainRecordType.expression(String template)
    : this._(TfArg.expression(template));
  const DomainRecordType.arg(TfArg<String> arg) : this._(arg);

  static const a = DomainRecordType._(TfArgLiteral('A'));
  static const aaaa = DomainRecordType._(TfArgLiteral('AAAA'));
  static const alias = DomainRecordType._(TfArgLiteral('ALIAS'));
  static const caa = DomainRecordType._(TfArgLiteral('CAA'));
  static const cname = DomainRecordType._(TfArgLiteral('CNAME'));
  static const https = DomainRecordType._(TfArgLiteral('HTTPS'));
  static const mx = DomainRecordType._(TfArgLiteral('MX'));
  static const ns = DomainRecordType._(TfArgLiteral('NS'));
  static const srv = DomainRecordType._(TfArgLiteral('SRV'));
  static const txt = DomainRecordType._(TfArgLiteral('TXT'));

  static const List<DomainRecordType> values = [
    a,
    aaaa,
    alias,
    caa,
    cname,
    https,
    mx,
    ns,
    srv,
    txt,
  ];
}

/// Factory wrapper for `appwrite_domain_record`.
///
/// Manages a DNS record in the zone Appwrite hosts for an organization domain.
///
/// `MX` records need [priority]; `SRV` records need [priority], [weight] and
/// [port]. The provider rejects those inputs on every other type.
final class AppwriteDomainRecord extends Resource {
  AppwriteDomainRecord(
    super.localName, {
    required RefTo<AppwriteDomain> domainId,
    required TfArg<String> name,
    required DomainRecordType type,
    required TfArg<String> value,
    TfArg<num>? ttl,
    TfArg<num>? priority,
    TfArg<num>? weight,
    TfArg<num>? port,
    TfArg<String>? comment,
    TfArg<String>? organizationId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'domain_id': domainId.encodeAs('id'),
           'name': name,
           'type': type,
           'value': value,
           'ttl': ?ttl,
           'priority': ?priority,
           'weight': ?weight,
           'port': ?port,
           'comment': ?comment,
           'organization_id': ?organizationId,
         },
       );

  static const String tfType = 'appwrite_domain_record';

  @override
  Set<String> get sensitiveFields => _appwriteDomainRecordSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AppwriteDomainRecord>`.
  RefTo<AppwriteDomainRecord> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `domain` attribute.
  TfRef<String> get domain => TfRef.attribute<String>(this, 'domain');

  /// Reference to `locked` attribute.
  TfRef<bool> get locked => TfRef.attribute<bool>(this, 'locked');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `comment` attribute.
  TfRef<String> get comment => TfRef.attribute<String>(this, 'comment');

  /// Reference to `domain_id` attribute.
  TfRef<String> get domainId => TfRef.attribute<String>(this, 'domain_id');

  /// Reference to `organization_id` attribute.
  TfRef<String> get organizationId =>
      TfRef.attribute<String>(this, 'organization_id');

  /// Reference to `port` attribute.
  TfRef<num> get port => TfRef.attribute<num>(this, 'port');

  /// Reference to `priority` attribute.
  TfRef<num> get priority => TfRef.attribute<num>(this, 'priority');

  /// Reference to `ttl` attribute.
  TfRef<num> get ttl => TfRef.attribute<num>(this, 'ttl');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');

  /// Reference to `value` attribute.
  TfRef<String> get value => TfRef.attribute<String>(this, 'value');

  /// Reference to `weight` attribute.
  TfRef<num> get weight => TfRef.attribute<num>(this, 'weight');
}
