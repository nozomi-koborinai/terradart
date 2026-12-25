// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `google_apigee_security_profile_v2`.
const Set<String> _googleApigeeSecurityProfileV2Sensitive = <String>{};

/// Typed helper for the `profile_assessment_configs` block of
/// `google_apigee_security_profile_v2` (derived from provider schema).
@immutable
final class ApigeeSecurityProfileV2ProfileAssessmentConfigs {
  const ApigeeSecurityProfileV2ProfileAssessmentConfigs({
    required this.assessment,
    required this.weight,
  });

  final TfArg<String> assessment;

  final ApigeeSecurityProfileV2Weight weight;

  @internal
  Map<String, Object?> encode() => {
    'assessment': assessment.toTfJson(),
    'weight': weight.toTfJson(),
  };
}

/// `weight` — derived from the provider schema description.
extension type const ApigeeSecurityProfileV2Weight._(TfArg<String> _)
    implements TfArg<String> {
  ApigeeSecurityProfileV2Weight.variable(String name)
    : this._(TfArg.variable(name));
  ApigeeSecurityProfileV2Weight.expression(String template)
    : this._(TfArg.expression(template));
  const ApigeeSecurityProfileV2Weight.arg(TfArg<String> arg) : this._(arg);

  static const minor = ApigeeSecurityProfileV2Weight._(TfArgLiteral('MINOR'));
  static const moderate = ApigeeSecurityProfileV2Weight._(
    TfArgLiteral('MODERATE'),
  );
  static const major = ApigeeSecurityProfileV2Weight._(TfArgLiteral('MAJOR'));

  static const List<ApigeeSecurityProfileV2Weight> values = [
    minor,
    moderate,
    major,
  ];
}

/// Factory wrapper for `google_apigee_security_profile_v2`.
///
/// Security profile for risk assessment version 2 in Apigee.
///
/// Apigee **security profile v2** — Advanced API Security assessment profile.
///
/// **Cost / apply:** gcp-cost: Apigee `1C2D-8C78-EC58` Advanced API Security
/// Add-on request SKU `572E-C6FE-7BB3` **$0.00035/request** (subscription
/// variant `39EF-C4B0-1015`). billing-behavior: requires never_apply
/// [GoogleApigeeOrganization] plus Advanced API Security entitlement.
/// Debt-only on `terradart-validate`. **Never** wire into apply-smoke.
final class GoogleApigeeSecurityProfileV2 extends Resource {
  GoogleApigeeSecurityProfileV2(
    super.localName, {
    required TfArg<String> profileId,
    required TfArg<String> orgId,
    TfArg<String>? description,
    required List<ApigeeSecurityProfileV2ProfileAssessmentConfigs>
    profileAssessmentConfigs,
    TfArg<String>? deletionPolicy,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'profile_id': profileId,
           'org_id': orgId,
           'description': ?description,
           'profile_assessment_configs': TfArg.literal([
             for (final e in profileAssessmentConfigs) e.encode(),
           ]),
           'deletion_policy': ?deletionPolicy,
         },
       );

  static const String tfType = 'google_apigee_security_profile_v2';

  @override
  Set<String> get sensitiveFields => _googleApigeeSecurityProfileV2Sensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleApigeeSecurityProfileV2>`.
  RefTo<GoogleApigeeSecurityProfileV2> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `org_id` attribute.
  TfRef<String> get orgId => TfRef.attribute<String>(this, 'org_id');

  /// Reference to `profile_id` attribute.
  TfRef<String> get profileId => TfRef.attribute<String>(this, 'profile_id');
}
