// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../secure/google_secure_source_manager_repository.dart'
    show GoogleSecureSourceManagerRepository;

/// Sensitive field paths for `google_secure_source_manager_hook`.
const Set<String> _googleSecureSourceManagerHookSensitive = <String>{
  'sensitive_query_string',
};

/// Secure Source Manager Hook enum for `events`.
extension type const SecureSourceManagerHookEvents._(TfArg<String> _)
    implements TfArg<String> {
  SecureSourceManagerHookEvents.variable(String name)
    : this._(TfArg.variable(name));
  SecureSourceManagerHookEvents.expression(String template)
    : this._(TfArg.expression(template));
  const SecureSourceManagerHookEvents.arg(TfArg<String> arg) : this._(arg);
  SecureSourceManagerHookEvents.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const push = SecureSourceManagerHookEvents._(TfArgLiteral('PUSH'));
  static const pullRequest = SecureSourceManagerHookEvents._(
    TfArgLiteral('PULL_REQUEST'),
  );
  static const pullRequestComment = SecureSourceManagerHookEvents._(
    TfArgLiteral('PULL_REQUEST_COMMENT'),
  );

  static const List<SecureSourceManagerHookEvents> values = [
    push,
    pullRequest,
    pullRequestComment,
  ];
}

/// Typed helper for the `push_option` block of
/// `google_secure_source_manager_hook` (derived from provider schema).
@immutable
final class SecureSourceManagerHookPushOption {
  const SecureSourceManagerHookPushOption({this.branchFilter});

  final TfArg<String>? branchFilter;

  @internal
  Map<String, Object?> encode() => {'branch_filter': ?branchFilter?.toTfJson()};
}

/// Factory wrapper for `google_secure_source_manager_hook`.
///
/// Hook is a user-defined HTTP callback triggered by an event.
///
/// Secure Source Manager **webhook hook** — HTTP callback on repository
/// events.
///
/// **Cost / apply:** gcp-cost: no hook SKU under Secure Source Manager
/// `ADD4-3782-815A` (instance Fixed Pricing only, e.g. `9B40-B4AA-D8EE`
/// **$1000/mo**). billing-behavior: requires a never_apply
/// [GoogleSecureSourceManagerInstance] (+ repository). Debt-only on
/// `terradart-validate`. **Never** wire into apply-smoke.
final class GoogleSecureSourceManagerHook extends Resource {
  GoogleSecureSourceManagerHook(
    super.localName, {
    required TfArg<String> hookId,
    required TfArg<String> location,
    required RefTo<GoogleSecureSourceManagerRepository> repositoryId,
    required TfArg<String> targetUri,
    List<SecureSourceManagerHookEvents>? events,
    TfArg<bool>? disabled,
    Sensitive<String>? sensitiveQueryString,
    SecureSourceManagerHookPushOption? pushOption,
    TfArg<bool>? serviceAccountAuth,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'hook_id': hookId,
           'location': location,
           'repository_id': repositoryId.encodeAs('repository_id'),
           'target_uri': targetUri,
           'events': ?events?.encode(),
           'disabled': ?disabled,
           'sensitive_query_string': ?sensitiveQueryString,
           if (pushOption != null)
             'push_option': TfArg.literal(pushOption.encode()),
           'service_account_auth': ?serviceAccountAuth,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_secure_source_manager_hook';

  @override
  Set<String> get sensitiveFields => _googleSecureSourceManagerHookSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleSecureSourceManagerHook>`.
  RefTo<GoogleSecureSourceManagerHook> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `uid` attribute.
  TfRef<String> get uid => TfRef.attribute<String>(this, 'uid');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `disabled` attribute.
  TfRef<bool> get disabled => TfRef.attribute<bool>(this, 'disabled');

  /// Reference to `events` attribute.
  TfRef<List<String>> get events =>
      TfRef.attribute<List<String>>(this, 'events');

  /// Reference to `hook_id` attribute.
  TfRef<String> get hookId => TfRef.attribute<String>(this, 'hook_id');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `repository_id` attribute.
  TfRef<String> get repositoryId =>
      TfRef.attribute<String>(this, 'repository_id');

  /// Reference to `sensitive_query_string` attribute.
  TfRef<String> get sensitiveQueryString =>
      TfRef.attribute<String>(this, 'sensitive_query_string');

  /// Reference to `service_account_auth` attribute.
  TfRef<bool> get serviceAccountAuth =>
      TfRef.attribute<bool>(this, 'service_account_auth');

  /// Reference to `target_uri` attribute.
  TfRef<String> get targetUri => TfRef.attribute<String>(this, 'target_uri');
}
