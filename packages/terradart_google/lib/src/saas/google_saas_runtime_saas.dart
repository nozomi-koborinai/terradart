// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `google_saas_runtime_saas`.
const Set<String> _googleSaasRuntimeSaasSensitive = <String>{};

/// Typed helper for the `application_template` block of
/// `google_saas_runtime_saas` (derived from provider schema).
@immutable
final class SaasRuntimeSaasApplicationTemplate {
  const SaasRuntimeSaasApplicationTemplate({
    required this.applicationTemplate,
    this.revision,
  });

  final TfArg<String> applicationTemplate;

  final TfArg<String>? revision;

  @internal
  Map<String, Object?> encode() => {
    'application_template': applicationTemplate.toTfJson(),
    'revision': ?revision?.toTfJson(),
  };
}

/// Typed helper for the `locations` block of
/// `google_saas_runtime_saas` (derived from provider schema).
@immutable
final class SaasRuntimeSaasLocations {
  const SaasRuntimeSaasLocations({this.name});

  final TfArg<String>? name;

  @internal
  Map<String, Object?> encode() => {'name': ?name?.toTfJson()};
}

/// Factory wrapper for `google_saas_runtime_saas`.
///
/// A Saas resource is the top-level representation of a SaaS service managed by
/// a producer. It contains a list of locations where the service is available,
/// which is used by the Rollout system to generate a rollout plan.
final class GoogleSaasRuntimeSaas extends Resource {
  GoogleSaasRuntimeSaas(
    super.localName, {
    required TfArg<String> saasId,
    required TfArg<String> location,
    List<SaasRuntimeSaasLocations>? locations,
    SaasRuntimeSaasApplicationTemplate? applicationTemplate,
    TfArg<Map<String, String>>? labels,
    TfArg<Map<String, String>>? annotations,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'saas_id': saasId,
           'location': location,
           if (locations != null)
             'locations': TfArg.literal([
               for (final e in locations) e.encode(),
             ]),
           if (applicationTemplate != null)
             'application_template': TfArg.literal(
               applicationTemplate.encode(),
             ),
           'labels': ?labels,
           'annotations': ?annotations,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_saas_runtime_saas';

  @override
  Set<String> get sensitiveFields => _googleSaasRuntimeSaasSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleSaasRuntimeSaas>`.
  RefTo<GoogleSaasRuntimeSaas> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `blueprint_repo` attribute.
  TfRef<String> get blueprintRepo =>
      TfRef.attribute<String>(this, 'blueprint_repo');

  /// Reference to `conditions` attribute.
  TfRef<List<Map<String, Object?>>> get conditions =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'conditions');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `effective_annotations` attribute.
  TfRef<Map<String, String>> get effectiveAnnotations =>
      TfRef.attribute<Map<String, String>>(this, 'effective_annotations');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `error` attribute.
  TfRef<List<Map<String, Object?>>> get error =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'error');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `uid` attribute.
  TfRef<String> get uid => TfRef.attribute<String>(this, 'uid');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `annotations` attribute.
  TfRef<Map<String, String>> get annotations =>
      TfRef.attribute<Map<String, String>>(this, 'annotations');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `saas_id` attribute.
  TfRef<String> get saasId => TfRef.attribute<String>(this, 'saas_id');
}
