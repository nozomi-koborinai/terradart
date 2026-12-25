// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../securityposture/google_securityposture_posture.dart'
    show GoogleSecurityposturePosture;

/// Sensitive field paths for `google_securityposture_posture_deployment`.
const Set<String> _googleSecurityposturePostureDeploymentSensitive = <String>{};

/// Factory wrapper for `google_securityposture_posture_deployment`.
///
/// Represents a deployment of a security posture on a resource. A posture
/// contains user curated policy sets. A posture can be deployed on a project or
/// on a folder or on an organization. To deploy a posture we need to populate
/// the posture's name and its revision_id in the posture deployment
/// configuration. Every update to a deployed posture generates a new
/// revision_id. Thus, the updated revision_id should be used in the respective
/// posture deployment's configuration to deploy that posture on a resource.
///
/// Leftover factory on the apply-excluded path
/// (synth + `terraform validate` only).
///
/// Needs an organization / folder / billing account /
/// external artifact that standalone terradart-validate
/// cannot supply. Do not apply.
final class GoogleSecurityposturePostureDeployment extends Resource {
  GoogleSecurityposturePostureDeployment(
    super.localName, {
    TfArg<String>? deletionPolicy,
    TfArg<String>? description,
    required TfArg<String> location,
    required TfArg<String> parent,
    required TfArg<String> postureDeploymentId,
    required RefTo<GoogleSecurityposturePosture> postureId,
    required TfArg<String> postureRevisionId,
    required TfArg<String> targetResource,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'deletion_policy': ?deletionPolicy,
           'description': ?description,
           'location': location,
           'parent': parent,
           'posture_deployment_id': postureDeploymentId,
           'posture_id': postureId.encodeAs('name'),
           'posture_revision_id': postureRevisionId,
           'target_resource': targetResource,
         },
       );

  static const String tfType = 'google_securityposture_posture_deployment';

  @override
  Set<String> get sensitiveFields =>
      _googleSecurityposturePostureDeploymentSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleSecurityposturePostureDeployment>`.
  RefTo<GoogleSecurityposturePostureDeployment> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `desired_posture_id` attribute.
  TfRef<String> get desiredPostureId =>
      TfRef.attribute<String>(this, 'desired_posture_id');

  /// Reference to `desired_posture_revision_id` attribute.
  TfRef<String> get desiredPostureRevisionId =>
      TfRef.attribute<String>(this, 'desired_posture_revision_id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `failure_message` attribute.
  TfRef<String> get failureMessage =>
      TfRef.attribute<String>(this, 'failure_message');

  /// Reference to `reconciling` attribute.
  TfRef<bool> get reconciling => TfRef.attribute<bool>(this, 'reconciling');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `parent` attribute.
  TfRef<String> get parent => TfRef.attribute<String>(this, 'parent');

  /// Reference to `posture_deployment_id` attribute.
  TfRef<String> get postureDeploymentId =>
      TfRef.attribute<String>(this, 'posture_deployment_id');

  /// Reference to `posture_id` attribute.
  TfRef<String> get postureId => TfRef.attribute<String>(this, 'posture_id');

  /// Reference to `posture_revision_id` attribute.
  TfRef<String> get postureRevisionId =>
      TfRef.attribute<String>(this, 'posture_revision_id');

  /// Reference to `target_resource` attribute.
  TfRef<String> get targetResource =>
      TfRef.attribute<String>(this, 'target_resource');
}
