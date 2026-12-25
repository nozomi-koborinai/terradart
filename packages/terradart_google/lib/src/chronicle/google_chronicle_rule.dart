// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../chronicle/google_chronicle_data_access_scope.dart'
    show GoogleChronicleDataAccessScope;

/// Sensitive field paths for `google_chronicle_rule`.
const Set<String> _googleChronicleRuleSensitive = <String>{};

/// Factory wrapper for `google_chronicle_rule`.
///
/// The Rule resource represents a user-created rule.
///
/// Chronicle (Google SecOps) **detection rule** — YARA-L (or equivalent)
/// rule text compiled against a Chronicle instance.
///
/// **Cost / apply:** gcp-cost: Chronicle `144D-4907-2A21` Bytes of data
/// ingested in US for the Enterprise Plus package SKU `0310-AEE4-5DC1`
/// **$6.58/GBy** (plus dollar-based SecOps commitments). billing-behavior:
/// rules sit on an entitlement-gated Chronicle instance; pairing with
/// [GoogleChronicleRuleDeployment] / [GoogleChronicleRetrohunt] drives
/// detection and historical reprocessing against billed ingestion. Not
/// applyable on `terradart-validate`. **Never** wire into apply-smoke.
///
/// Enable `chronicle.googleapis.com` before apply. [instance] is the
/// Chronicle instance ID in [location] (e.g. `us`). Set [text] to the
/// rule body; [ruleId] is optional (server may assign).
final class GoogleChronicleRule extends Resource {
  GoogleChronicleRule(
    super.localName, {
    TfArg<String>? text,
    required TfArg<String> location,
    required TfArg<String> instance,
    TfArg<String>? ruleId,
    RefTo<GoogleChronicleDataAccessScope>? scope,
    TfArg<String>? etag,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'text': ?text,
           'location': location,
           'instance': instance,
           'rule_id': ?ruleId,
           'scope': ?scope?.encodeAs('id'),
           'etag': ?etag,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_chronicle_rule';

  @override
  Set<String> get sensitiveFields => _googleChronicleRuleSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleChronicleRule>`.
  RefTo<GoogleChronicleRule> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `allowed_run_frequencies` attribute.
  TfRef<List<String>> get allowedRunFrequencies =>
      TfRef.attribute<List<String>>(this, 'allowed_run_frequencies');

  /// Reference to `author` attribute.
  TfRef<String> get author => TfRef.attribute<String>(this, 'author');

  /// Reference to `compilation_diagnostics` attribute.
  TfRef<List<Map<String, Object?>>> get compilationDiagnostics =>
      TfRef.attribute<List<Map<String, Object?>>>(
        this,
        'compilation_diagnostics',
      );

  /// Reference to `compilation_state` attribute.
  TfRef<String> get compilationState =>
      TfRef.attribute<String>(this, 'compilation_state');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `data_tables` attribute.
  TfRef<List<String>> get dataTables =>
      TfRef.attribute<List<String>>(this, 'data_tables');

  /// Reference to `display_name` attribute.
  TfRef<String> get displayName =>
      TfRef.attribute<String>(this, 'display_name');

  /// Reference to `metadata` attribute.
  TfRef<Map<String, String>> get metadata =>
      TfRef.attribute<Map<String, String>>(this, 'metadata');

  /// Reference to `near_real_time_live_rule_eligible` attribute.
  TfRef<bool> get nearRealTimeLiveRuleEligible =>
      TfRef.attribute<bool>(this, 'near_real_time_live_rule_eligible');

  /// Reference to `reference_lists` attribute.
  TfRef<List<String>> get referenceLists =>
      TfRef.attribute<List<String>>(this, 'reference_lists');

  /// Reference to `revision_create_time` attribute.
  TfRef<String> get revisionCreateTime =>
      TfRef.attribute<String>(this, 'revision_create_time');

  /// Reference to `revision_id` attribute.
  TfRef<String> get revisionId => TfRef.attribute<String>(this, 'revision_id');

  /// Reference to `severity` attribute.
  TfRef<List<Map<String, Object?>>> get severity =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'severity');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `instance` attribute.
  TfRef<String> get instance => TfRef.attribute<String>(this, 'instance');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `rule_id` attribute.
  TfRef<String> get ruleId => TfRef.attribute<String>(this, 'rule_id');

  /// Reference to `scope` attribute.
  TfRef<String> get scope => TfRef.attribute<String>(this, 'scope');

  /// Reference to `text` attribute.
  TfRef<String> get text => TfRef.attribute<String>(this, 'text');
}
