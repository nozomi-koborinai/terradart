// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../apigee/google_apigee_envgroup.dart' show GoogleApigeeEnvgroup;
import '../apigee/google_apigee_environment.dart' show GoogleApigeeEnvironment;

/// Sensitive field paths for `google_apigee_envgroup_attachment`.
const Set<String> _googleApigeeEnvgroupAttachmentSensitive = <String>{};

/// Factory wrapper for `google_apigee_envgroup_attachment`.
///
/// An `Environment Group attachment` in Apigee.
///
/// Apigee **envgroup ↔ environment attachment**.
///
/// **Cost:** gcp-cost: no attachment SKU under Apigee `1C2D-8C78-EC58`.
/// billing-behavior: binding metadata — environment usage bills the
/// never_apply [GoogleApigeeEnvironment]. Deferred with the org Wave.
final class GoogleApigeeEnvgroupAttachment extends Resource {
  GoogleApigeeEnvgroupAttachment(
    super.localName, {
    required RefTo<GoogleApigeeEnvgroup> envgroupId,
    required RefTo<GoogleApigeeEnvironment> environment,
    TfArg<String>? deletionPolicy,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'envgroup_id': envgroupId.encodeAs('id'),
           'environment': environment.encodeAs('name'),
           'deletion_policy': ?deletionPolicy,
         },
       );

  static const String tfType = 'google_apigee_envgroup_attachment';

  @override
  Set<String> get sensitiveFields => _googleApigeeEnvgroupAttachmentSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleApigeeEnvgroupAttachment>`.
  RefTo<GoogleApigeeEnvgroupAttachment> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `envgroup_id` attribute.
  TfRef<String> get envgroupId => TfRef.attribute<String>(this, 'envgroup_id');

  /// Reference to `environment` attribute.
  TfRef<String> get environment => TfRef.attribute<String>(this, 'environment');
}
