// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../netapp/google_netapp_volume.dart' show GoogleNetappVolume;

/// Sensitive field paths for `google_netapp_volume_quota_rule`.
const Set<String> _googleNetappVolumeQuotaRuleSensitive = <String>{};

/// Netapp Volume Quota Rule enum for `type`.
extension type const NetappVolumeQuotaRuleType._(TfArg<String> _)
    implements TfArg<String> {
  NetappVolumeQuotaRuleType.variable(String name)
    : this._(TfArg.variable(name));
  NetappVolumeQuotaRuleType.expression(String template)
    : this._(TfArg.expression(template));
  const NetappVolumeQuotaRuleType.arg(TfArg<String> arg) : this._(arg);

  static const individualUserQuota = NetappVolumeQuotaRuleType._(
    TfArgLiteral('INDIVIDUAL_USER_QUOTA'),
  );
  static const individualGroupQuota = NetappVolumeQuotaRuleType._(
    TfArgLiteral('INDIVIDUAL_GROUP_QUOTA'),
  );
  static const defaultUserQuota = NetappVolumeQuotaRuleType._(
    TfArgLiteral('DEFAULT_USER_QUOTA'),
  );
  static const defaultGroupQuota = NetappVolumeQuotaRuleType._(
    TfArgLiteral('DEFAULT_GROUP_QUOTA'),
  );

  static const List<NetappVolumeQuotaRuleType> values = [
    individualUserQuota,
    individualGroupQuota,
    defaultUserQuota,
    defaultGroupQuota,
  ];
}

/// Factory wrapper for `google_netapp_volume_quota_rule`.
///
/// QuotaRule specifies the maximum capacity a user or group can use within a
/// volume. They can be used for creating default and individual quota rules.
///
/// NetApp Volumes **quota rule** on a [GoogleNetappVolume].
///
/// **Cost:** gcp-cost: no Cloud Billing Catalog SKU under `FC86-5113-7C81`
/// (list_skus keyword quota → 0). billing-behavior: quota metadata only —
/// volume capacity is carved from a never_apply pool. Deferred with the
/// pool Wave (no apply-smoke quickstart).
final class GoogleNetappVolumeQuotaRule extends Resource {
  GoogleNetappVolumeQuotaRule(
    super.localName, {
    required TfArg<String> name,
    required RefTo<GoogleNetappVolume> volumeName,
    required NetappVolumeQuotaRuleType type,
    required TfArg<num> diskLimitMib,
    TfArg<String>? target,
    TfArg<String>? location,
    TfArg<String>? description,
    TfArg<Map<String, String>>? labels,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'volume_name': volumeName.encodeAs('name'),
           'type': type,
           'disk_limit_mib': diskLimitMib,
           'target': ?target,
           'location': ?location,
           'description': ?description,
           'labels': ?labels,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_netapp_volume_quota_rule';

  @override
  Set<String> get sensitiveFields => _googleNetappVolumeQuotaRuleSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleNetappVolumeQuotaRule>`.
  RefTo<GoogleNetappVolumeQuotaRule> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `state_details` attribute.
  TfRef<String> get stateDetails =>
      TfRef.attribute<String>(this, 'state_details');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `disk_limit_mib` attribute.
  TfRef<num> get diskLimitMib => TfRef.attribute<num>(this, 'disk_limit_mib');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `target` attribute.
  TfRef<String> get target => TfRef.attribute<String>(this, 'target');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');

  /// Reference to `volume_name` attribute.
  TfRef<String> get volumeName => TfRef.attribute<String>(this, 'volume_name');
}
