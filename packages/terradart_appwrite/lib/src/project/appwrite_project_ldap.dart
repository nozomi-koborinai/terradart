// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../project/appwrite_project.dart' show AppwriteProject;

/// Sensitive field paths for `appwrite_project_ldap`.
const Set<String> _appwriteProjectLdapSensitive = <String>{'bind_password_wo'};

/// Project Ldap enum for `encryption`.
extension type const ProjectLdapEncryption._(TfArg<String> _)
    implements TfArg<String> {
  ProjectLdapEncryption.variable(String name) : this._(TfArg.variable(name));
  ProjectLdapEncryption.expression(String template)
    : this._(TfArg.expression(template));
  const ProjectLdapEncryption.arg(TfArg<String> arg) : this._(arg);

  static const none = ProjectLdapEncryption._(TfArgLiteral('none'));
  static const ldaps = ProjectLdapEncryption._(TfArgLiteral('ldaps'));
  static const starttls = ProjectLdapEncryption._(TfArgLiteral('starttls'));

  static const List<ProjectLdapEncryption> values = [none, ldaps, starttls];
}

/// Factory wrapper for `appwrite_project_ldap`.
///
/// Manages a project's LDAP directory, which users can sign in with using their
/// directory username and password. Appwrite Cloud only. Every project has one
/// LDAP configuration, so creating this resource takes it over rather than
/// creating anything, and destroying it disables LDAP sign-in and clears the
/// configuration. Use one per project: two would overwrite each other.
final class AppwriteProjectLdap extends Resource {
  AppwriteProjectLdap(
    super.localName, {
    required TfArg<List<String>> hosts,
    TfArg<num>? port,
    ProjectLdapEncryption? encryption,
    TfArg<String>? certificate,
    TfArg<bool>? verification,
    required TfArg<String> baseDn,
    TfArg<String>? bindDn,
    Sensitive<String>? bindPasswordWo,
    TfArg<num>? bindPasswordWoVersion,
    TfArg<String>? userFilter,
    TfArg<String>? requiredGroupDn,
    TfArg<String>? idAttribute,
    TfArg<String>? emailAttribute,
    TfArg<String>? nameAttribute,
    TfArg<String>? phoneAttribute,
    TfArg<num>? timeout,
    TfArg<bool>? enabled,
    RefTo<AppwriteProject>? projectId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'hosts': hosts,
           'port': ?port,
           'encryption': ?encryption,
           'certificate': ?certificate,
           'verification': ?verification,
           'base_dn': baseDn,
           'bind_dn': ?bindDn,
           'bind_password_wo': ?bindPasswordWo,
           'bind_password_wo_version': ?bindPasswordWoVersion,
           'user_filter': ?userFilter,
           'required_group_dn': ?requiredGroupDn,
           'id_attribute': ?idAttribute,
           'email_attribute': ?emailAttribute,
           'name_attribute': ?nameAttribute,
           'phone_attribute': ?phoneAttribute,
           'timeout': ?timeout,
           'enabled': ?enabled,
           'project_id': ?projectId?.encodeAs('id'),
         },
       );

  static const String tfType = 'appwrite_project_ldap';

  @override
  Set<String> get sensitiveFields => _appwriteProjectLdapSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AppwriteProjectLdap>`.
  RefTo<AppwriteProjectLdap> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `base_dn` attribute.
  TfRef<String> get baseDn => TfRef.attribute<String>(this, 'base_dn');

  /// Reference to `bind_dn` attribute.
  TfRef<String> get bindDn => TfRef.attribute<String>(this, 'bind_dn');

  /// Reference to `bind_password_wo_version` attribute.
  TfRef<num> get bindPasswordWoVersion =>
      TfRef.attribute<num>(this, 'bind_password_wo_version');

  /// Reference to `certificate` attribute.
  TfRef<String> get certificate => TfRef.attribute<String>(this, 'certificate');

  /// Reference to `email_attribute` attribute.
  TfRef<String> get emailAttribute =>
      TfRef.attribute<String>(this, 'email_attribute');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `encryption` attribute.
  TfRef<String> get encryption => TfRef.attribute<String>(this, 'encryption');

  /// Reference to `hosts` attribute.
  TfRef<List<String>> get hosts => TfRef.attribute<List<String>>(this, 'hosts');

  /// Reference to `id_attribute` attribute.
  TfRef<String> get idAttribute =>
      TfRef.attribute<String>(this, 'id_attribute');

  /// Reference to `name_attribute` attribute.
  TfRef<String> get nameAttribute =>
      TfRef.attribute<String>(this, 'name_attribute');

  /// Reference to `phone_attribute` attribute.
  TfRef<String> get phoneAttribute =>
      TfRef.attribute<String>(this, 'phone_attribute');

  /// Reference to `port` attribute.
  TfRef<num> get port => TfRef.attribute<num>(this, 'port');

  /// Reference to `project_id` attribute.
  TfRef<String> get projectId => TfRef.attribute<String>(this, 'project_id');

  /// Reference to `required_group_dn` attribute.
  TfRef<String> get requiredGroupDn =>
      TfRef.attribute<String>(this, 'required_group_dn');

  /// Reference to `timeout` attribute.
  TfRef<num> get timeout => TfRef.attribute<num>(this, 'timeout');

  /// Reference to `user_filter` attribute.
  TfRef<String> get userFilter => TfRef.attribute<String>(this, 'user_filter');

  /// Reference to `verification` attribute.
  TfRef<bool> get verification => TfRef.attribute<bool>(this, 'verification');
}
