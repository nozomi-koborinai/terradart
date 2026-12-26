// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../project/appwrite_project.dart' show AppwriteProject;
import '../proxy/appwrite_proxy_rule.dart';

/// Sensitive field paths for `appwrite_proxy_rule`.
const Set<String> _appwriteProxyRuleSensitive = <String>{};

/// Exactly one of `domain`, `id` on `data.appwrite_proxy_rule`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.domain(...)`.
sealed class DataProxyRuleIdentifier {
  const DataProxyRuleIdentifier();

  /// Sets `domain`.
  const factory DataProxyRuleIdentifier.domain(TfArg<String> domain) =
      DataProxyRuleIdentifierDomain;

  /// Sets `id`.
  const factory DataProxyRuleIdentifier.id(TfArg<String> id) =
      DataProxyRuleIdentifierId;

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

/// The [DataProxyRuleIdentifier.domain] choice: sets `domain`.
final class DataProxyRuleIdentifierDomain extends DataProxyRuleIdentifier {
  const DataProxyRuleIdentifierDomain(this.domain);

  final TfArg<String> domain;

  @internal
  @override
  String get blockKey => 'domain';

  @internal
  @override
  Map<String, Object?> encode() => {'domain': domain.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'domain': domain};
}

/// The [DataProxyRuleIdentifier.id] choice: sets `id`.
final class DataProxyRuleIdentifierId extends DataProxyRuleIdentifier {
  const DataProxyRuleIdentifierId(this.id);

  final TfArg<String> id;

  @internal
  @override
  String get blockKey => 'id';

  @internal
  @override
  Map<String, Object?> encode() => {'id': id.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'id': id};
}

/// Factory wrapper for `appwrite_proxy_rule`.
///
/// Fetches a custom domain proxy rule of an Appwrite project by ID or by
/// domain.
final class DataAppwriteProxyRule extends Data {
  DataAppwriteProxyRule(
    super.localName, {
    required DataProxyRuleIdentifier identifier,
    RefTo<AppwriteProject>? projectId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...identifier.argMap,
           'project_id': ?projectId?.encodeAs('id'),
         },
       );

  static const String tfType = 'appwrite_proxy_rule';

  @override
  Set<String> get sensitiveFields => _appwriteProxyRuleSensitive;

  /// A reference to the `appwrite_proxy_rule` this data source reads, for
  /// arguments typed `RefTo<AppwriteProxyRule>`.
  RefTo<AppwriteProxyRule> get ref => refAs<AppwriteProxyRule>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `branch` attribute.
  TfRef<String> get branch => TfRef.attribute<String>(this, 'branch');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `logs` attribute.
  TfRef<String> get logs => TfRef.attribute<String>(this, 'logs');

  /// Reference to `redirect_resource_type` attribute.
  TfRef<String> get redirectResourceType =>
      TfRef.attribute<String>(this, 'redirect_resource_type');

  /// Reference to `redirect_status_code` attribute.
  TfRef<num> get redirectStatusCode =>
      TfRef.attribute<num>(this, 'redirect_status_code');

  /// Reference to `redirect_url` attribute.
  TfRef<String> get redirectUrl =>
      TfRef.attribute<String>(this, 'redirect_url');

  /// Reference to `renew_at` attribute.
  TfRef<String> get renewAt => TfRef.attribute<String>(this, 'renew_at');

  /// Reference to `resource_id` attribute.
  TfRef<String> get resourceId => TfRef.attribute<String>(this, 'resource_id');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `domain` attribute.
  TfRef<String> get domain => TfRef.attribute<String>(this, 'domain');

  /// Reference to `project_id` attribute.
  TfRef<String> get projectId => TfRef.attribute<String>(this, 'project_id');
}
