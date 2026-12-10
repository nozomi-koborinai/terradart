// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';
import '../waf/appwrite_waf_rule.dart';
import '../project/appwrite_project.dart' show AppwriteProject;

/// Sensitive field paths for `appwrite_waf_rule`.
const Set<String> _appwriteWafRuleSensitive = <String>{};

/// Factory wrapper for `appwrite_waf_rule`.
///
/// Fetches a web application firewall (WAF) rule on an Appwrite Cloud project
/// by ID.
final class DataAppwriteWafRule extends Data {
  static const String tfType = 'appwrite_waf_rule';

  DataAppwriteWafRule(
    super.localName, {
    required TfArg<String> id,
    RefTo<AppwriteProject>? projectId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'id': id, 'project_id': ?projectId?.encodeAs('id')},
       );

  @override
  Set<String> get sensitiveFields => _appwriteWafRuleSensitive;

  /// A reference to the `appwrite_waf_rule` this data source reads, for
  /// arguments typed `RefTo<AppwriteWafRule>`.
  RefTo<AppwriteWafRule> get ref =>
      RefTo.read(this); // ignore: invalid_use_of_internal_member

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `attempts` attribute.
  TfRef<num> get attempts => TfRef.attribute<num>(this, 'attempts');

  /// Reference to `attempts_interval` attribute.
  TfRef<num> get attemptsInterval =>
      TfRef.attribute<num>(this, 'attempts_interval');

  /// Reference to `challenge_type` attribute.
  TfRef<String> get challengeType =>
      TfRef.attribute<String>(this, 'challenge_type');

  /// Reference to `conditions` attribute.
  TfRef<List<String>> get conditions =>
      TfRef.attribute<List<String>>(this, 'conditions');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `difficulty` attribute.
  TfRef<num> get difficulty => TfRef.attribute<num>(this, 'difficulty');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `interval` attribute.
  TfRef<num> get interval => TfRef.attribute<num>(this, 'interval');

  /// Reference to `key` attribute.
  TfRef<String> get key => TfRef.attribute<String>(this, 'key');

  /// Reference to `limit` attribute.
  TfRef<num> get limit => TfRef.attribute<num>(this, 'limit');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `max_bucket_size` attribute.
  TfRef<num> get maxBucketSize => TfRef.attribute<num>(this, 'max_bucket_size');

  /// Reference to `priority` attribute.
  TfRef<num> get priority => TfRef.attribute<num>(this, 'priority');

  /// Reference to `resource_id` attribute.
  TfRef<String> get resourceId => TfRef.attribute<String>(this, 'resource_id');

  /// Reference to `resource_type` attribute.
  TfRef<String> get resourceType =>
      TfRef.attribute<String>(this, 'resource_type');

  /// Reference to `status_code` attribute.
  TfRef<num> get statusCode => TfRef.attribute<num>(this, 'status_code');

  /// Reference to `strategy` attribute.
  TfRef<String> get strategy => TfRef.attribute<String>(this, 'strategy');

  /// Reference to `ttl` attribute.
  TfRef<num> get ttl => TfRef.attribute<num>(this, 'ttl');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `project_id` attribute.
  TfRef<String> get projectId => TfRef.attribute<String>(this, 'project_id');
}
