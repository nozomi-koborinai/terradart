// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../project/appwrite_project.dart' show AppwriteProject;

/// Sensitive field paths for `appwrite_proxy_rule`.
const Set<String> _appwriteProxyRuleSensitive = <String>{};

/// Proxy Rule Redirect Resource enum for `redirect_resource_type`.
extension type const ProxyRuleRedirectResourceType._(TfArg<String> _)
    implements TfArg<String> {
  ProxyRuleRedirectResourceType.variable(String name)
    : this._(TfArg.variable(name));
  ProxyRuleRedirectResourceType.expression(String template)
    : this._(TfArg.expression(template));
  const ProxyRuleRedirectResourceType.arg(TfArg<String> arg) : this._(arg);

  static const site = ProxyRuleRedirectResourceType._(TfArgLiteral('site'));
  static const function = ProxyRuleRedirectResourceType._(
    TfArgLiteral('function'),
  );

  static const List<ProxyRuleRedirectResourceType> values = [site, function];
}

/// Proxy Rule enum for `type`.
extension type const ProxyRuleType._(TfArg<String> _) implements TfArg<String> {
  ProxyRuleType.variable(String name) : this._(TfArg.variable(name));
  ProxyRuleType.expression(String template)
    : this._(TfArg.expression(template));
  const ProxyRuleType.arg(TfArg<String> arg) : this._(arg);

  static const site = ProxyRuleType._(TfArgLiteral('site'));
  static const function = ProxyRuleType._(TfArgLiteral('function'));
  static const api = ProxyRuleType._(TfArgLiteral('api'));
  static const redirect = ProxyRuleType._(TfArgLiteral('redirect'));
  static const smtp = ProxyRuleType._(TfArgLiteral('smtp'));

  static const List<ProxyRuleType> values = [
    site,
    function,
    api,
    redirect,
    smtp,
  ];
}

/// Factory wrapper for `appwrite_proxy_rule`.
///
/// Manages a custom domain proxy rule: serving an Appwrite site, function or
/// the Appwrite API on a domain, redirecting a domain to a URL, or executing a
/// function for email the domain receives.
final class AppwriteProxyRule extends Resource {
  AppwriteProxyRule(
    super.localName, {
    TfArg<String>? branch,
    required TfArg<String> domain,
    RefTo<AppwriteProject>? projectId,
    ProxyRuleRedirectResourceType? redirectResourceType,
    TfArg<num>? redirectStatusCode,
    TfArg<String>? redirectUrl,
    TfArg<String>? resourceId,
    required ProxyRuleType type,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'branch': ?branch,
           'domain': domain,
           'project_id': ?projectId?.encodeAs('id'),
           'redirect_resource_type': ?redirectResourceType,
           'redirect_status_code': ?redirectStatusCode,
           'redirect_url': ?redirectUrl,
           'resource_id': ?resourceId,
           'type': type,
         },
       );

  static const String tfType = 'appwrite_proxy_rule';

  @override
  Set<String> get sensitiveFields => _appwriteProxyRuleSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AppwriteProxyRule>`.
  RefTo<AppwriteProxyRule> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `logs` attribute.
  TfRef<String> get logs => TfRef.attribute<String>(this, 'logs');

  /// Reference to `renew_at` attribute.
  TfRef<String> get renewAt => TfRef.attribute<String>(this, 'renew_at');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `branch` attribute.
  TfRef<String> get branch => TfRef.attribute<String>(this, 'branch');

  /// Reference to `domain` attribute.
  TfRef<String> get domain => TfRef.attribute<String>(this, 'domain');

  /// Reference to `project_id` attribute.
  TfRef<String> get projectId => TfRef.attribute<String>(this, 'project_id');

  /// Reference to `redirect_resource_type` attribute.
  TfRef<String> get redirectResourceType =>
      TfRef.attribute<String>(this, 'redirect_resource_type');

  /// Reference to `redirect_status_code` attribute.
  TfRef<num> get redirectStatusCode =>
      TfRef.attribute<num>(this, 'redirect_status_code');

  /// Reference to `redirect_url` attribute.
  TfRef<String> get redirectUrl =>
      TfRef.attribute<String>(this, 'redirect_url');

  /// Reference to `resource_id` attribute.
  TfRef<String> get resourceId => TfRef.attribute<String>(this, 'resource_id');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');
}
