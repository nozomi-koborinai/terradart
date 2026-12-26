// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../apigee/google_apigee_environment.dart' show GoogleApigeeEnvironment;
import '../apigee/google_apigee_instance.dart' show GoogleApigeeInstance;

/// Sensitive field paths for `google_apigee_instance_attachment`.
const Set<String> _googleApigeeInstanceAttachmentSensitive = <String>{};

/// Factory wrapper for `google_apigee_instance_attachment`.
///
/// An `Instance attachment` in Apigee.
///
/// Attaches an Apigee **environment** to an [GoogleApigeeInstance].
///
/// **Cost:** no separate Gateway Node Hours SKU beyond the parent
/// instance (`1C2D-8C78-EC58` / `0136-18C1-DD41`). Attachment is
/// binding metadata; environment usage may still accrue on the org.
///
/// Deferred with the never_apply Apigee instance/org Wave (no
/// apply-smoke quickstart).
final class GoogleApigeeInstanceAttachment extends Resource {
  GoogleApigeeInstanceAttachment(
    super.localName, {
    required RefTo<GoogleApigeeInstance> instanceId,
    required RefTo<GoogleApigeeEnvironment> environment,
    TfArg<String>? deletionPolicy,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'instance_id': instanceId.encodeAs('id'),
           'environment': environment.encodeAs('name'),
           'deletion_policy': ?deletionPolicy,
         },
       );

  static const String tfType = 'google_apigee_instance_attachment';

  @override
  Set<String> get sensitiveFields => _googleApigeeInstanceAttachmentSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleApigeeInstanceAttachment>`.
  RefTo<GoogleApigeeInstanceAttachment> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `environment` attribute.
  TfRef<String> get environment => TfRef.attribute<String>(this, 'environment');

  /// Reference to `instance_id` attribute.
  TfRef<String> get instanceId => TfRef.attribute<String>(this, 'instance_id');
}
